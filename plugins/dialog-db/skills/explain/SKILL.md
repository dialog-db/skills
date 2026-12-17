---
name: explain
description: >-
  Write or revise an explainer document in a design corpus
  (`design/explainer/`, in any project): an introduction for a newcomer to a
  design that is decided and specified, which links to the specifications that
  state the exact rules. Use it when someone asks to write or update an
  explainer, an introduction, an overview, or a vision document for a system or
  one of its areas, or when specifications changed and their explainers need
  to catch up. When someone asks in conversation how something works, answer
  directly.
allowed-tools:
  - Bash(sh "${CLAUDE_PLUGIN_ROOT}/skills/voice/check.sh" *)
---

# Explain

An explainer makes a design plain. It starts from people and what they want to
do, and walks through how the design serves them. It links to the
specifications that state the exact rules, and sets no requirements of its
own. When an explainer and an accepted specification disagree, the
specification holds, and the explainer changes.

## Before you write

1. Read `${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`, and find the corpus as
   it describes. If the plugin root variable is unavailable, resolve
   `../../shared/design-corpus.md` relative to this `SKILL.md`.
2. Load the `dialog-db:voice` skill.
3. Read [explainer.md](explainer.md) for the shape of an explainer, and
   [voice.md](voice.md) for the examples.

## Writing

1. Read `explainer/README.md`, the specifications that the explainer covers,
   and the status of each one in `specification/README.md`. An explainer of a
   draft or a proposed specification is work in progress, like the
   specification it explains. Read an exploration when the person names one.
2. The explainer for the whole system comes first. When the corpus lacks one,
   offer to write it with the person. It holds the vision and the principles,
   and it opens with "Explains: the system as a whole". It can exist before
   specification 000, and its map links each specification once that
   specification exists.
3. Every other explainer explains at least one specification. When the area
   still waits for its first specification, tell the person, and offer the
   `dialog-db:explore` or `dialog-db:specify` skill instead.
4. Settle with the person the topic folder, the specifications the explainer
   explains, the reader it is for, and the scenario that opens it. For each
   question, recommend an answer with its reason, and let the person decide.
5. Write in the voice of an explainer, as explainer.md describes. The explainer
   opens with its "Explains:" line.
6. Update the map in `explainer/README.md`.
7. Give each new or revised explainer a cold read. Give a general-purpose
   subagent the path of the explainer, and tell it to read that file and
   nothing else. Ask it to tell the story back, and to list each place where it
   lost the thread. Close each gap.
8. Run the check pass of the `dialog-db:voice` skill on each file you changed.

## Reviewing

To review an explainer that someone else wrote, read it against explainer.md,
run the check pass, and offer a cold read. Report what you find to the person,
and edit the explainer when the person asks.
