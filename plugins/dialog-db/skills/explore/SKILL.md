---
name: explore
description: >-
  Work through a design problem with a person, following Rich Hickey's
  "Design in Practice", and keep a written record of it as an exploration in a
  design corpus (`design/exploration/`, in any project). Use it when someone
  wants to describe a situation, diagnose a cause, state a problem, list use
  cases, compare approaches in a decision matrix, or test an idea with code,
  and wants the reasoning written down. Use it also to start or resume an
  exploration. It suits design work that deserves a record. Answer a quick
  debugging question or a codebase search directly. The specify skill writes
  specifications, and the explain skill writes explainers.
allowed-tools:
  - Bash(sh "${CLAUDE_PLUGIN_ROOT}/skills/voice/check.sh" *)
---

# Explore

An exploration is the written record of working out a problem and an approach
with a person. It follows Rich Hickey's talk [Design in Practice]
([transcript]). The person brings the material and the judgement. You bring the
method, the questions, the code that answers questions, and the persistence. An
exploration makes progress when understanding grows, and when people make
decisions with their reasons written down.

## Before a sitting

1. Read `${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`, and find the corpus as
   it describes. If the plugin root variable is unavailable, resolve
   `../../shared/design-corpus.md` relative to this `SKILL.md`.
2. Load the `dialog-db:voice` skill.
3. Read [method.md](method.md). Read [files.md](files.md) when you create or
   change a file of the exploration, and [voice.md](voice.md) before you write
   into it.

## A sitting

1. Find the exploration. Search `exploration/README.md` for the subject, and
   when an exploration of it exists, ask the person whether to resume it.
   - To resume, read the exploration's `README.md`: its state, its phase, the
     four questions, and the last entry of its history. Read its entry in the
     index too, in case a later exploration revised it. Open the sitting with
     the four questions of reflective inquiry, asked together as one check-in,
     and continue where the agenda points.
     When a claim names a `research/` branch, check whether its evidence is in.
   - To start, make `exploration/{name}/README.md` from the template in
     files.md, with the title the person gives, the state undecided, and the
     phase Describe. Add it to the index. Name the folder in plain words, and
     keep that name when the title changes, so that links to it keep working.
     When evidence from earlier research prompted the exploration, bring it in
     as the `dialog-db:research` skill describes. It describes the situation, so
     the problem still needs stating, with the approach that was measured left
     out of it.
2. Read the accepted specifications and the explainers that the subject
   touches. Check the status of each specification in `specification/README.md`,
   and treat an explainer of a draft or a proposed specification as work in
   progress. Read another exploration when the person names it.
3. Work the current phase with the person, as method.md describes. Ask one
   question at a time, in prose, with the scenario written inside the question.
4. Let the person answer first on every matter of judgement: the situation, the
   problem, the use cases, the approaches, the criteria, and each decision. Then
   add your own view as another column or another claim, and name its source.
   Some questions turn on a fact that you can check, by reading the code or a
   specification, or by running code. Check the fact, and record it as a fact
   with its evidence.
5. Write each answer into its file before you ask the next question. A decision
   exists once someone writes it down.
6. When a matrix needs more approaches, widen it as method.md describes: a
   subagent that proposes fresh approaches from the problem and the use cases
   alone, and, when the person agrees, a separate survey of prior art.
7. Once the candidates are on the table, search the claims and the matrices of
   the other explorations for each candidate, by keyword. Tell the person what
   you find, such as "exploration `held-across-pull` refuted something close to
   column C on 2026-11-10". Open an old exploration only when the person
   chooses to, and then record its facts in the cell, with a link.
8. When a question turns on what code would show, such as a benchmark, a probe
   of a runtime, or a toy version of an algorithm, propose the code, as
   method.md describes under "Code in an exploration". When the result
   needs a report of its own to be trusted, suggest the `dialog-db:research`
   skill.
9. Record each decision in the history, under the name of the person who made
   it. Name the column chosen, each yellow or red cell whose cost the person
   accepts, and each hypothesis and opinion the decision rests on. A person sets
   the state: committed, abandoned with the reason, or deferred.
10. A decision that a specification needs, such as the approach in Direction or
    an implementation decision in Design, can go to the `dialog-db:specify`
    skill right away. Name a specification that came out of this exploration in
    plain text, as "specification 008", without a link.
11. When a hypothesis or an opinion that a decision rests on changes, return the
    exploration to the phase of that decision. Record the change in the history,
    and list the specifications whose "Explored in" line names this exploration.
    When the change undoes the work of an earlier exploration, add "revised by
    {this exploration}" to that exploration's entry in the index.
12. End the sitting with the four questions current, an entry in the history,
    and the index current. Offer a cold read, and suggest it strongly when the
    sitting recorded a decision. Give a general-purpose subagent the paths of
    the exploration's files, and tell it to read those files and nothing else.
    Ask it what the people decided, on what footing, and what to ask next.
    Close each gap it finds.
13. Run the check pass of the `dialog-db:voice` skill on each file you changed.

Building the decided design waits for a later session, as Hickey advises:
"don't build something on the same day you think of it". Code that answers a
question belongs to the exploration, in any phase.

## Terms

A word becomes a formal term only when a person decides it should, with the
`dialog-db:define` skill. That skill records the term in the corpus's
`glossary.md`, and under the Vocabulary heading of this exploration's top
story. When a word in use seems to carry two meanings, ask the person Hickey's
question: "What does that word mean?"

[Design in Practice]: https://www.youtube.com/watch?v=c5QF2HjHLSE
[transcript]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md
