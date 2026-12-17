#!/bin/sh
# Check Markdown prose against the voice of a design corpus.
#
# Usage: sh check.sh [--kind KIND] FILE_OR_FOLDER...
#
# KIND is exploration, specification, explainer, or prose, and --kind can come
# anywhere on the command line. Without it, the kind of each file comes from its
# path: a file under exploration/, specification/, or explainer/ takes that
# kind, and any other file is prose. A folder stands for every .md file inside
# it.
#
# Each finding prints as "FILE:LINE: error: ..." or "FILE:LINE: warning: ...".
# An error marks something that is almost always wrong, and the writer fixes
# it, or reports it to a person when it looks wrong to report. A warning needs
# judgement. The exit status is 0 when there is no error, 4 when there is at
# least one error, and 2 when the command line is wrong or a path is missing.
#
# The script uses only POSIX features of sh, awk, sed, grep, find, sort, and
# tr, so the same commands run with GNU, BSD, and BusyBox tools. When Nix is
# present, the script first runs itself again inside a Nix shell with GNU tools
# from the machine's nixpkgs registry entry, so that machines with Nix check
# with GNU tools. The first run can take a while to fetch them. When that Nix
# shell cannot start, for example offline with nothing cached, the script uses
# the tools of the system. Set VOICE_CHECK_SKIP_NIX=1 to skip the Nix step.

if [ -z "${VOICE_CHECK_SKIP_NIX:-}" ] && command -v nix >/dev/null 2>&1; then
  VOICE_CHECK_SKIP_NIX=1
  export VOICE_CHECK_SKIP_NIX
  nix --extra-experimental-features 'nix-command flakes' shell \
    nixpkgs#coreutils nixpkgs#findutils nixpkgs#gawk nixpkgs#gnugrep \
    nixpkgs#gnused --command sh "$0" "$@"
  status=$?
  case $status in
    0 | 2 | 4) exit "$status" ;;
  esac
  echo "check.sh: the Nix shell did not start (status $status), so the check uses the tools of this system." >&2
fi

LC_ALL=C
export LC_ALL

usage() {
  echo "usage: sh check.sh [--kind exploration|specification|explainer|prose] FILE_OR_FOLDER..." >&2
  exit 2
}

tmp=$(mktemp -d 2>/dev/null || mktemp -d -t check) || exit 2
trap 'rm -rf "$tmp"' EXIT
trap 'exit 2' INT TERM
files=$tmp/files
findings=$tmp/findings
: >"$files"
: >"$findings"

kind_flag=""
expect_kind=""
count_paths=0
for arg in "$@"; do
  if [ -n "$expect_kind" ]; then
    kind_flag=$arg
    expect_kind=""
    continue
  fi
  case $arg in
    --kind) expect_kind=1 ;;
    --kind=*) kind_flag=${arg#--kind=} ;;
    *)
      count_paths=$((count_paths + 1))
      if [ -d "$arg" ]; then
        find "$arg" -type f -name '*.md' | sort >>"$files"
      elif [ -f "$arg" ]; then
        printf '%s\n' "$arg" >>"$files"
      else
        echo "check.sh: $arg is neither a file nor a folder" >&2
        exit 2
      fi
      ;;
  esac
done
[ -z "$expect_kind" ] || usage
case $kind_flag in
  '' | exploration | specification | explainer | prose) ;;
  *) usage ;;
esac
[ "$count_paths" -ge 1 ] || usage

tab=$(printf '\t')
emdash=$(printf '\342\200\224')
rsquo=$(printf '\342\200\231')
ldquo=$(printf '\342\200\234')
rdquo=$(printf '\342\200\235')

# Print the kind of a file from the folder it sits in.
path_kind() {
  case /$1 in
    */exploration/*) echo exploration ;;
    */specification/*) echo specification ;;
    */explainer/*) echo explainer ;;
    *) echo prose ;;
  esac
}

# Print the kind of a file being checked: the --kind flag, or its folder.
kind_of() {
  if [ -n "$kind_flag" ]; then
    echo "$kind_flag"
  else
    path_kind "$1"
  fi
}

# Print the three-digit number of a numbered specification file, or nothing.
spec_number() {
  basename "$1" | sed -n 's/^\([0-9][0-9][0-9]\)-.*\.md$/\1/p'
}

# Print the value of the first field "- FIELD:" or "FIELD:" above the first
# "## " heading of a file, with any bold or italic marks removed. A value can
# wrap onto the lines that follow it, up to a blank line, a heading, or the
# next list item.
header_value() {
  awk -v field="$2" '
    { line = $0; gsub(/[*_][*_]/, "", line) }
    found && (line ~ /^[ \t]*$/ || line ~ /^#/ || line ~ /^- /) { exit }
    found { value = value " " line; next }
    line ~ /^## / { exit }
    index(line, "- " field ":") == 1 { value = substr(line, length(field) + 4); found = 1 }
    index(line, field ":") == 1 { value = substr(line, length(field) + 2); found = 1 }
    END { if (found) { sub(/^[ \t]+/, "", value); print value } }
  ' "$1"
}

# Print each specification number that a "Builds on" value names, once: the
# number in "specification NNN" and the number of a link to "NNN-....md".
builds_on_numbers() {
  echo "$1" | awk '
    {
      rest = $0
      while (match(rest, /specification [0-9][0-9][0-9]/)) {
        print substr(rest, RSTART + RLENGTH - 3, 3)
        rest = substr(rest, RSTART + RLENGTH)
      }
      rest = $0
      while (match(rest, /[0-9][0-9][0-9]-[^ )]*[.]md/)) {
        print substr(rest, RSTART, 3)
        rest = substr(rest, RSTART + RLENGTH)
      }
    }
  ' | sort -u
}

# Print the folder name of the first exploration that an "Explored in" value
# names: the exploration a specification came from.
first_exploration() {
  echo "$1" | awk '
    match($0, /exploration\/[^]\/) ]+/) { print substr($0, RSTART + 12, RLENGTH - 12) }
  '
}

# Print the rank of a status: draft 0, proposed 1, accepted 2.
status_rank() {
  case $1 in
    draft) echo 0 ;;
    proposed) echo 1 ;;
    accepted) echo 2 ;;
    *) echo -1 ;;
  esac
}

# Print a number without its leading zeros.
decimal() {
  n=$(echo "$1" | sed 's/^0*//')
  echo "${n:-0}"
}

# Print the numbered specification file with number $2 in folder $1.
spec_file() {
  for candidate in "$1"/"$2"-*.md; do
    if [ -f "$candidate" ]; then
      echo "$candidate"
      return
    fi
  done
}

finding() {
  # finding FILE LINE SEVERITY MESSAGE
  printf '%s:%s: %s: %s\n' "$1" "$2" "$3" "$4" >>"$findings"
}

# The prose checks. They print findings directly, and print each link target
# as "LINK<TAB>LINE<TAB>TARGET" for the link checks that follow.
prose_check() {
  awk -v kind="$2" -v file="$1" -v emdash="$emdash" -v rsquo="$rsquo" \
    -v ldquo="$ldquo" -v rdquo="$rdquo" '
    function report(line, severity, message) {
      printf "%s:%d: %s: %s\n", file, line, severity, message
    }
    function normalized(text,   t) {
      t = tolower(text)
      gsub(rsquo, q, t)
      gsub("[^a-z" q "]+", " ", t)
      return " " t " "
    }
    function is_negative(word) {
      return word in negatives || word ~ ("n" q "t$")
    }
    # The line that holds character "offset" of the current paragraph.
    function line_at(offset,   k, found) {
      found = piece_line[1]
      for (k = 1; k <= npieces; k++)
        if (piece_start[k] <= offset) found = piece_line[k]
      return found
    }
    function sentences(text,   rest, consumed, sentence, line, n, parts, w, i, first, count) {
      rest = text
      consumed = 0
      while (rest ~ /[^ \t]/) {
        match(rest, /[^ \t]/)
        line = line_at(consumed + RSTART)
        if (match(rest, sentence_end)) {
          sentence = substr(rest, 1, RSTART + RLENGTH - 1)
          rest = substr(rest, RSTART + RLENGTH)
        } else {
          sentence = rest
          rest = ""
        }
        consumed += length(sentence)
        n = split(sentence, parts, " ")
        if (n > limit) report(line, "warning", "a sentence of " n " words (the default is " limit " or fewer)")
        n = split(normalized(sentence), w, " ")
        first = w[1]
        count = 0
        for (i = 1; i <= n; i++) if (is_negative(w[i])) count++
        if (is_negative(first))
          report(line, "warning", "a sentence that starts with \"" first "\"")
        else if (count >= 1 && first in conditions)
          report(line, "warning", "a negative inside a condition (state the case in which the thing happens)")
        if (count >= 2)
          report(line, "warning", "a sentence with " count " negatives")
        if (normalized(sentence) ~ passive)
          report(line, "warning", "a probable passive (name the actor)")
      }
    }
    function flush() {
      if (para != "") sentences(para)
      para = ""
      npieces = 0
      limit = 25
    }
    function word_checks(text, line,   norm, i) {
      norm = normalized(text)
      for (i = 1; i <= nstock; i++)
        if (index(norm, " " stock[i] " ")) report(line, "warning", "a stock phrase: \"" stock[i] "\"")
      if (index(norm, " would ")) report(line, "warning", "\"would\" (the defaults are can, will, and must)")
      if (index(norm, " could ")) report(line, "warning", "\"could\" (the defaults are can, will, and must)")
      if (kind != "specification" && index(norm, " should "))
        report(line, "warning", "\"should\" (outside a specification the defaults are can, will, and must)")
      if (kind != "explainer" && (norm ~ contraction || norm ~ contraction_s))
        report(line, "warning", "a contraction")
    }
    BEGIN {
      q = "\047"
      sentence_end = "[.!?][\"" q ")]*[ \t]+"
      contraction = "n" q "t |" q "re |" q "ve |" q "ll |" q "m |" q "d "
      contraction_s = " (it|that|there|here|what|who|let|he|she)" q "s "
      passive = " (is|are|was|were|be|been|being) ([a-z]+ly )?([a-z]+ed|known|given|made|built|kept|held|sent|seen|done|written|taken|found|shown|chosen|drawn|broken|hidden|bound|run|left|lost|meant|told|thought|understood) "
      split("no not never nothing none nobody nowhere neither nor without cannot", list, " ")
      for (i in list) negatives[list[i]] = 1
      split("if when whenever unless once while", list, " ")
      for (i in list) conditions[list[i]] = 1
      nstock = split("leverage|leverages|leveraging|utilize|utilizes|seamless|seamlessly|robust|crucial|pivotal|delve|delves|tapestry|testament|showcase|showcases|underscore|underscores|vibrant|meticulous|meticulously|comprehensive|powerful|game changer|in order to|it is worth noting|plays a key role|plays a crucial role", stock, "|")
      fence = 0; front = 0; comment = 0; para = ""; npieces = 0; limit = 25
      prev_blank = 1; icode = 0; in_list = 0
    }
    NR == 1 && $0 == "---" { front = 1; next }
    front { if ($0 == "---") front = 0; next }
    /^[ \t]*(```|~~~)/ { flush(); fence = !fence; prev_blank = 0; next }
    fence { next }
    {
      line = $0
      if (comment) { if (index(line, "-->")) comment = 0; next }
      gsub(/<!--.*-->/, "", line)
      if (index(line, "<!--")) { comment = 1; next }

      # An indented code block: four spaces or a tab, after a blank line or
      # more indented code, outside a list.
      if ((line ~ /^(    |\t)/) && (prev_blank || icode) && !in_list) { icode = 1; prev_blank = 0; next }
      icode = 0
      if (line ~ /^[ \t]*$/) { flush(); prev_blank = 1; next }
      prev_blank = 0

      gsub(/`[^`]*`/, "", line)

      # Collect the link targets, then drop them from the text.
      rest = line
      while (match(rest, /[]][(][^)]*[)]/)) {
        target = substr(rest, RSTART + 2, RLENGTH - 3)
        sub(/[ \t].*$/, "", target)
        printf "LINK\t%d\t%s\n", NR, target
        rest = substr(rest, RSTART + RLENGTH)
      }
      if (match(line, /^[ \t]*[[][^]]+[]]:[ \t]*/)) {
        target = substr(line, RSTART + RLENGTH)
        sub(/[ \t].*$/, "", target)
        printf "LINK\t%d\t%s\n", NR, target
        flush()
        next
      }
      gsub(/[]][(][^)]*[)]/, "]", line)
      gsub(/https?:\/\/[^ \t)>]+/, "", line)
      gsub(/&[#a-zA-Z0-9]+;/, "", line)

      if (index(line, emdash)) report(NR, "error", "an em-dash (join the clauses with a word, or write two sentences)")
      if (line ~ /[^ \t-][ \t]+--[ \t]+[^ \t-]/) report(NR, "error", "a double hyphen used as a dash")
      if (index(line, ";")) report(NR, "error", "a semicolon (join the clauses with a word, or write two sentences)")
      if (index(line, ldquo) || index(line, rdquo)) report(NR, "warning", "curly quotation marks")
      if (line ~ /^[ \t]*([-*+][ \t]+|[0-9]+[.)][ \t]+)?[*][*][^*]+[*][*]/) {
        if (kind == "specification" || kind == "exploration")
          report(NR, "error", "a bold label at the start of a paragraph or list item")
        else if (kind == "prose")
          report(NR, "warning", "a bold label at the start of a paragraph or list item")
      }
      if (kind == "specification" && line ~ /^[ \t]*([-*+][ \t]+)?Open:/)
        printf "OPEN\t%d\n", NR

      if (line ~ /^[ \t]*[#|>]/) { flush(); in_list = 0; word_checks(line, NR); next }
      if (line ~ /^[ \t]*([-*+]|[0-9]+[.)])[ \t]+/) {
        flush()
        in_list = 1
        if (line ~ /^[ \t]*[0-9]+[.)][ \t]+/) limit = 20
        sub(/^[ \t]*([-*+]|[0-9]+[.)])[ \t]+/, "", line)
      } else if (line !~ /^[ \t]/) {
        if (para == "") in_list = 0
      }
      gsub(/[*_]+/, "", line)
      word_checks(line, NR)
      npieces++
      piece_start[npieces] = length(para) + 1
      piece_line[npieces] = NR
      para = para " " line
    }
    END { flush() }
  ' "$1"
}

while IFS= read -r file; do
  kind=$(kind_of "$file")
  dir=$(dirname "$file")
  prose_check "$file" "$kind" >"$tmp/out"
  grep -v "^LINK$tab" "$tmp/out" | grep -v "^OPEN$tab" >>"$findings"

  number=$(spec_number "$file")

  # A draft can hold an "Open:" note where a rule is missing. A proposed or
  # accepted specification holds none.
  if [ "$kind" = specification ] && [ -n "$number" ]; then
    status=$(header_value "$file" Status)
    case $status in
      proposed | accepted)
        grep "^OPEN$tab" "$tmp/out" | while IFS="$tab" read -r tag line; do
          finding "$file" "$line" error "an \"Open:\" note in a $status specification"
        done
        ;;
    esac
  fi

  # A README.md that indexes a folder may name any document in it, so the
  # checks on forward links skip it. The README.md of one exploration is its
  # top story, and those checks apply to it.
  is_index=""
  if [ "$(basename "$file")" = README.md ] &&
    [ "$(basename "$(dirname "$dir")")" != exploration ]; then
    is_index=1
  fi

  exploration_name=""
  if [ "$kind" = exploration ] && [ -z "$is_index" ]; then
    exploration_name=$(echo "/$file" | sed -n 's|.*/exploration/\([^/]*\)/.*|\1|p')
  fi

  grep "^LINK$tab" "$tmp/out" | while IFS="$tab" read -r tag line target; do
    case $target in
      '' | '#'* | *://* | mailto:*) continue ;;
    esac
    path=$dir/${target%%#*}
    [ -d "$path" ] && path=$path/README.md
    if [ ! -f "$path" ]; then
      finding "$file" "$line" error "a link to $target, which does not exist"
      continue
    fi
    [ -n "$is_index" ] && continue
    # Resolve "." and ".." so that the folders in the path are the real ones.
    path=$(cd "$(dirname "$path")" && pwd)/$(basename "$path")
    target_kind=$(path_kind "$path")
    target_number=$(spec_number "$path")
    if [ "$kind" = specification ] && [ -n "$number" ]; then
      if [ "$target_kind" = specification ] && [ -n "$target_number" ] &&
        [ "$(decimal "$target_number")" -gt "$(decimal "$number")" ]; then
        finding "$file" "$line" error "a link forward to specification $target_number, which comes after this one"
      fi
      if [ "$target_kind" = explainer ]; then
        case " $(header_value "$path" Explains) " in
          *"specification $number"[!0-9]* | *"/$number-"* | *"($number-"*)
            finding "$file" "$line" error "a link forward to an explainer that explains this specification"
            ;;
        esac
      fi
    fi
    if [ -n "$exploration_name" ] && [ "$target_kind" = specification ] &&
      [ -n "$target_number" ]; then
      origin=$(first_exploration "$(header_value "$path" "Explored in")")
      if [ "$origin" = "$exploration_name" ]; then
        finding "$file" "$line" error "a link forward to specification $target_number, which came out of this exploration (name it in plain text)"
      fi
    fi
  done

  # The header of a numbered specification.
  if [ "$kind" = specification ] && [ -n "$number" ]; then
    for field in Status "Builds on" Implementations "Explored in"; do
      if [ -z "$(header_value "$file" "$field")" ]; then
        finding "$file" 1 error "the header has no \"- $field:\" line"
      fi
    done
    case $status in
      '' | draft | proposed | accepted | declined) ;;
      *) finding "$file" 1 error "the status \"$status\" is none of draft, proposed, accepted, and declined" ;;
    esac
    if [ -n "$status" ] && [ "$status" != declined ]; then
      own_rank=$(status_rank "$status")
      for base_number in $(builds_on_numbers "$(header_value "$file" "Builds on")"); do
        if [ "$(decimal "$base_number")" -ge "$(decimal "$number")" ]; then
          finding "$file" 1 error "builds on specification $base_number, which is not lower-numbered than $number"
          continue
        fi
        base_file=$(spec_file "$dir" "$base_number")
        if [ -z "$base_file" ]; then
          finding "$file" 1 error "builds on specification $base_number, which this folder does not hold"
          continue
        fi
        base_status=$(header_value "$base_file" Status)
        if [ "$base_status" = declined ]; then
          finding "$file" 1 error "builds on specification $base_number, which was declined"
        elif [ "$(status_rank "$base_status")" -lt "$own_rank" ]; then
          finding "$file" 1 error "builds on specification $base_number, which is $base_status, while this one is $status"
        fi
      done
    fi
  fi
done <"$files"

errors=$(grep -c ': error: ' "$findings")
warnings=$(grep -c ': warning: ' "$findings")
count=$(wc -l <"$files" | tr -d ' ')
cat "$findings"
plural() {
  if [ "$1" -eq 1 ]; then echo "1 $2"; else echo "$1 $2s"; fi
}
echo "$(plural "$errors" error) and $(plural "$warnings" warning) in $(plural "$count" file)"
[ "$errors" -eq 0 ] || exit 4
exit 0
