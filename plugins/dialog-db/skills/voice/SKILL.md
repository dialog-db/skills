---
name: voice
description: >-
  The shared writing voice of a design corpus (a `design/` folder of
  explorations, specifications, and explainers, in any project), with a check
  pass that tests a draft through a bundled POSIX shell script, `check.sh`. The
  explore, research, specify, explain, and define skills load it before they
  draft, and run its check pass before they finish. Use it directly when
  someone asks to write, revise, or check a document of a design corpus in this
  voice.
allowed-tools:
  - Bash(sh "${CLAUDE_SKILL_DIR}/check.sh" *)
---

# Voice

Write for a person who was not in the conversation and who wants to understand
the work. This skill gives the rules for drafting, and a check pass for the
draft. The skill that loaded it gives examples of good prose for its kind of
document. An example shows where to leave a default of rule 11, and its note
points at what to learn from it. Every other rule still holds for the words an
example happens to use, so a stock word or a passive inside an example is still
a tell.

## While you draft

1. Say what happens, and when. Lead with the actor and what it does: "The
   daemon keeps the material and does every operation with it." When a rule has
   a condition, state the case in which the thing happens. Keep a negative
   sentence for a real prohibition or an error, and pair it with the rule that
   holds. Readers take in what is the case faster than what is not. In a
   specification the same framing keeps the requirement: "A component must
   import `sapling:dom/host-element` to read DOM messages."
2. Use words the reader already knows. When the design needs a term, borrow an
   established one from another field and name the field, such as an HTTP
   request or React's commit. Otherwise, describe the thing in plain words:
   "until the component next waits". A word becomes a formal term only when a
   person decides it should, with the `dialog-db:define` skill, and a common
   word keeps its common meaning. The corpus's `glossary.md` lists the terms in
   use.
3. Teach before you compress. Give each concept a short explanation where it
   first appears, in the sentence that introduces it or the next one. Open with
   a scenario in everyday words, such as who does what and what they see, then
   the mechanism, with real values. Rich Hickey's word for this is succinct:
   brief, clear, and complete.
4. Put the subject first, then the verb, then the object, in the active voice.
   Name the actor, so the reader meets the actor before the action.
5. Use one word for one concept through a whole document. Change the word only
   when the concept changes, because a second word makes the reader look for a
   second thing.
6. State the fact, and let the reader judge its importance. A claim names
   something the reader can check: a count, a file, a measurement, a rule.
   Write "measured" for what you measured and "reasoned" for what you reasoned.
7. Make each sentence add something new to the reader. Start with the point,
   and end once you have made it.
8. Join two clauses with a word, such as because, so, but, or for example, or
   write two sentences. A word names the relation between the clauses, so the
   prose of a corpus uses words in place of dashes and semicolons.
9. Put a condition before the instruction it governs: "If the build fails, read
   the log." In a procedure, give one instruction for each step, in the order
   the reader acts.
10. Let formatting carry structure. Headings name sections, lists hold parallel
    items, and tables compare. A paragraph or a list item opens with its first
    sentence, in plain type. An explainer may use an occasional bold label.
11. Start from these defaults. A sentence has 25 words or fewer, or 20 in a
    numbered step. The verbs of obligation and ability are can, will, and must.
    Write words out in full, without contractions. The check script
    warns when a draft leaves a default, and the examples of each kind of
    document show where leaving it reads better. In a specification, must, must
    not, should, and may carry the meanings that specification 000 gives them.
12. Use American spelling.
13. Write each heading in sentence case, with a capital only on its first word
    and on proper names, and choose its form by the job of its section:
    - A section that establishes one rule gets a claim: "Reference cycles can
      leak memory" (the Rust Book).
    - A section about a part, a format, or a procedure gets a noun phrase:
      "Host parsing" (the WHATWG URL Standard).
    - A section that answers one question gets a question-word clause: "When to
      encode or decode" (RFC 3986). The answer can change while the heading
      stays.
    - A document's title names its subject. An exploration's title states its
      problem as one sentence: who is affected, what fails, and when, with no
      remedy. An explainer's title reads naturally after an implied "about",
      and states the newcomer's question or the idea in plain words.
    - A fixed section, such as Goals or History, keeps its name.

    Sibling headings share one form. Each heading makes sense on its own,
    because other documents cite a heading by its text, so it names its
    subject in place of "it" or "this". A heading uses a term only when the
    glossary defines it. A section heading stays near eight words or fewer.

## The check pass

Run it once your changes for the session are complete, after any cold read and
any update to an index, on each file you changed:

1. Run `sh "${CLAUDE_SKILL_DIR}/check.sh" FILE...`. Another skill runs it as
   `sh "${CLAUDE_PLUGIN_ROOT}/skills/voice/check.sh" FILE...`.
   If the Claude paths are unavailable, resolve [check.sh](check.sh) next to
   this `SKILL.md` and pass its absolute path to `sh`.
   - The script takes the kind of each file from its folder. To set it, add
     `--kind exploration|specification|explainer|prose` anywhere on the
     command line.
   - It prints one finding on each line, as `FILE:LINE: error: ...` or
     `FILE:LINE: warning: ...`.
   - It exits with status 0 when it finds no error, 4 when it finds one, and 2
     when the command line is wrong or a path is missing. On status 2, fix the
     command.
   - When the machine has Nix, the script runs itself inside a Nix shell with
     GNU tools, and its first run there can take a minute to fetch them. Set
     `VOICE_CHECK_SKIP_NIX=1` to use the tools of the system instead.
2. Fix each error. An error marks one of these:
   - a link to a later document that came out of this one, or a link to a file
     that does not exist
   - a "Builds on" entry that breaks the status rule
   - a specification header with a missing field or an unknown status
   - an "Open:" note in a proposed or accepted specification
   - an em-dash or a semicolon in prose
   - a bold label in a specification or an exploration
3. When an error looks wrong, or the person wants to keep the text as it is,
   report the error to the person and move on.
4. Read each warning. Fix the sentence where the warning points at a real
   problem, such as a long sentence that carries two ideas, or two negatives
   that hide the case in which something happens. Keep the sentence where it
   reads better as it is.
5. Read [check.md](check.md), then read the draft once against its catalogue. A
   strong tell needs a fix on one sighting. A weak tell needs a fix only when
   other tells appear near it. Fix a tell by stating the point directly, and add
   no fact, name, or number while you fix it.
6. In a specification, a fix keeps each requirement word, its actor, and its
   condition. When the clearest rewrite would change one of them, report the
   sentence to the person instead of rewriting it.
7. Run the script again on the files you changed.
8. If the script fails to start, do steps 2 to 6 by reading, and tell the
   person that the script did not run.

Tell the person what you fixed, and which warnings you kept and why.

To review a document that someone else wrote, run the same pass and report the
findings to the person. Edit the document when the person asks.

## Credits

The rules draw on [SimpleEnglish] by AminBlg and [humanizer] by Siqi Chen, both
under the MIT License. [CREDITS.md](CREDITS.md) holds their notices.

[SimpleEnglish]: https://github.com/AminBlg/SimpleEnglish
[humanizer]: https://github.com/blader/humanizer
