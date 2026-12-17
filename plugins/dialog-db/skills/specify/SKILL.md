---
name: specify
description: >-
  Write or revise the numbered specifications of a design corpus
  (`design/specification/`, in any project). A specification states what an
  implementation must do, so that a person outside the work can build a
  compatible one. Use it when an exploration reaches a decision and someone
  asks to specify it, when a decided change has to land in existing
  specifications, when a corpus needs its foundation (specification 000), or
  when someone asks to review a specification. The explore skill works out
  problems, and the explain skill writes introductions.
allowed-tools:
  - Bash(sh "${CLAUDE_PLUGIN_ROOT}/skills/voice/check.sh" *)
---

# Specify

A specification states what an implementation must do, so that a person who
was not part of the work can build a compatible implementation. It states the
design as it stands, written as if the design had always been the intent. The
reasons for the design stay in its explorations, and Git keeps the history of
the text.

## Before you write

1. Read `${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`, and find the corpus as
   it describes. If the plugin root variable is unavailable, resolve
   `../../shared/design-corpus.md` relative to this `SKILL.md`.
2. Load the `dialog-db:voice` skill.
3. Read [specification.md](specification.md) for the header, the sections, and
   the rules, and [voice.md](voice.md) for the examples.

## Writing

1. Read `specification/README.md` and specification 000. Specification 000
   comes first: when the corpus lacks it, write it with the person, from
   [foundation.md](foundation.md). Every later specification builds on it, so
   the others wait until it exists.
2. Read the specifications that this work builds on or changes, and the entry of
   each one in the index, in case a later document revised or replaced it.
3. Read what the person points you to in the exploration: its `README.md` for
   the problem, the approach, and the decisions in its history, and the
   `design-*.md` matrices whose decisions this specification records. Take the
   requirements from those decisions. Read its `claims.md` to check that the
   specification contradicts no known fact, and keep the facts about one
   implementation out of the requirements.
4. Settle with the person which specifications change. For each question,
   recommend an answer, give its reason and its source, and let the person
   decide.
5. When a question needs a decision that the exploration lacks, write the
   decision into the exploration first: an entry in its history under the
   person's name, with the reason, and a `design-{decision}.md` matrix when the
   question has real alternatives. Then write the specification. When the
   person leaves the question open, write an "Open:" note where the rule
   belongs, with a link to the exploration. A specification moves to proposed
   only once its "Open:" notes are gone.
6. Classify each change to a specification that lists an implementation, in the
   terms of Hickey's talk [Spec-ulation]:
   - Growth: the specification provides more, requires less, or fixes a bug.
     Growth revises the specification in place.
   - Breakage: the specification requires more, provides less, or gives a name a
     different meaning. Tell the person, and offer two paths. The text can be
     re-imagined in place, and then each listed implementation conforms to an
     older commit, which you say. Or a new specification can stand beside the
     old one, so the old and the new coexist, and the index marks the old one
     "replaced by" the new. Lean toward the new specification as
     implementations spread, especially implementations that the authors do
     not control. Lean toward re-imagining while the design is young and its
     ground is still moving. The person decides, and the reason goes into the
     exploration.
7. Write in the voice of a specification, as specification.md describes. A new
   specification takes the next free number, starts as a draft, and fills every
   field of its header. Its "Explored in" line links first to the exploration
   it came from. When a person decides that the specification introduces or
   retires a term, record it with the `dialog-db:define` skill.
8. For an intricate procedure with invariants, offer the person a throwaway
   simulator, as specification.md describes.
9. Update the index in `specification/README.md`.
10. Offer a cold read at the end of a session that changed a specification.
    Suggest one strongly before a person moves a draft to proposed, and on any
    change to an accepted specification. Give a general-purpose subagent the
    paths of the changed specifications and of the specifications they build
    on, and tell it to read those files and nothing else. Ask it to:
    - restate each term in its own words
    - list each place where it had to guess
    - list each statement that a second, independent implementation could
      satisfy only by copying the first one's internals

    Close each gap, then offer another round. Most specifications need one to
    three.
11. Run the check pass of the `dialog-db:voice` skill on each file you changed.

## Status and numbers

- A person sets each status. A draft moves to proposed or to declined, and a
  proposed specification moves to accepted or to declined. Before you suggest
  a move to accepted, report whether any implementation or simulator passes the
  conformance cases.
- After any change of status, run the check on the whole `specification/`
  folder, because a declined specification breaks every specification that
  builds on it.
- When two drafts claim the same number, the one that merges second takes the
  next free number. Rename its file, search the corpus for each link to it and
  each "specification {number}" that cites it, update them, and run the check on
  the whole corpus.
- After a change, list the explainers whose "Explains:" line names a changed
  specification, from the map in `explainer/README.md`, and suggest the
  `dialog-db:explain` skill for them.

## Reviewing

To review a specification that someone else wrote, read it against
specification.md, run the check pass, and offer a cold read. Report what you
find to the person, and edit the specification when the person asks.

[Spec-ulation]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/Spec_ulation.md
