# The files of an exploration

An exploration is a folder under `exploration/`. Its `README.md` is the top
story, and the other files appear when a phase needs them. Each file holds one
kind of material, so that a person can find it, read it, and disagree with it.

## The index: `exploration/README.md`

Write it the first time the corpus gets an exploration, and keep it current at
the end of each sitting. It sorts explorations by state. Committed explorations
appear in the order of their phase, each with a line on what remains, or
"nothing left to decide". An entry also carries any forward pointer, such as
"revised by {exploration}".

```markdown
# Explorations

An exploration records how people worked out a problem and an approach to it,
following Rich Hickey's talk
[Design in Practice](https://www.youtube.com/watch?v=c5QF2HjHLSE)
([transcript](https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md)).
Each exploration is a folder, and its README.md is the top story: a title, a
description of the situation, a problem statement, and the approach once a
person decides it. The other files in the folder hold the work that led there.

An exploration has a state and a phase. The state records what a person
decided about the problem: undecided, committed, deferred, or abandoned. The
phase records how far the work reached: Describe, Diagnose, Delimit,
Direction, Design, or Develop.

## Undecided

- [Title of the exploration](folder-name/README.md), in Diagnose: one line on
  where it stands.

## Committed

- [Title of the exploration](folder-name/README.md), in Design: what remains.
  Revised by [another exploration](another-folder/README.md).

## Deferred

## Abandoned
```

## The top story: `exploration/{name}/README.md`

The title starts as a symptom or a feature request. Once the exploration
reaches Delimit, the title becomes its problem, stated as one sentence: who is
affected, what fails, and when, with no remedy. The index copies the title
exactly. The phase and the state sit on lines under the title, so links to the
top story keep working as the phase moves.

```markdown
# A replica cannot read what it held once a pull moves its head

- Phase: Diagnose
- State: undecided

## Reflective inquiry

- What we know: ...
- What we need to know: ...
- Where we are: ...
- Where we are going: ...

## Description

The situation, with each claim about its cause written as "X says Y".

## Problem

The unmet objective of the people involved, and its cause. It names no remedy.

## Approach

Filled in once a person decides it, with that person's name and the date.

## Vocabulary

Present only when a person decided on a term during this exploration: each
term with its one-sentence meaning and its source, and each retired term with
what replaces it.

## Files

Each file of the folder, with one line on what it holds.

## History

### {date}, {phase}: what the sitting found or decided

Asked. The questions that moved the work, and the answers as given.

Learned. What is understood now that was not before, and the claims that
changed kind.

Decided. What a person decided, under that person's name: the column chosen,
each yellow or red cell whose cost the person accepts, and each hypothesis and
opinion the decision rests on. Or what can still decide it.

Backtracked. Only when it happened: from which phase to which, and why.
```

A new entry goes at the end of the history. Its heading says what the sitting
found or decided, such as "2026-11-12, Design: the extent is the pull's
argument". When a decision reverses an earlier one, it gets its own entry, its
heading says so, and the earlier entry stays.

## The other files

Each of these files opens with a heading that names its kind, such as
"# Claims", followed by a link to the top story. A new title in the top story
then leaves them correct.

- `use-cases.md`: one row for each thing a person can accomplish once the
  design solves the problem. The How column stays empty until Design.

  ```markdown
  | Problem: {the problem statement}       | How (given the design) | Notes |
  | -------------------------------------- | ---------------------- | ----- |
  | A person can read a held key offline.  |                        |       |
  ```

- `direction.md`: the strategy matrix, as [method.md](method.md) describes.

  ```markdown
  Decision: {what is being decided}. For: {the problem statement}.

  | Criterion          | A. Status quo: {one line} | B. {title}: {one line} |
  | ------------------ | ------------------------- | ---------------------- |
  | Fits the use cases | how, in words             | 🟢 how, in words       |
  | {a cost or a risk} | ...                       | ? not known yet        |
  ```

- `design-{decision}.md`: one matrix for each implementation decision, in the
  same form.
- `claims.md`: every claim the exploration rests on.

  ```markdown
  | Claim | Kind | Backing | Status |
  | ----- | ---- | ------- | ------ |
  | ...   | fact | a file, a number, or a measurement that a reader can follow | holds |
  | ...   | hypothesis | the result that confirms it, the result that refutes it, and the code that measures it, linked at a commit | open |
  | ...   | opinion | whose, and when | |
  ```

  A hypothesis becomes a fact when its evidence arrives. A refuted hypothesis
  stays in the table, marked refuted, so that the next person finds it. When a
  decision rests on an open hypothesis, the history says so.
- `prior-art.md`: how other systems handle the same problem, each claim linked
  to that system's own documentation and marked as reported, not measured.
- `evidence/{name}.md`: a report of what research measured, with its data and
  charts in `evidence/{name}/`. The `dialog-db:research` skill writes it, and
  the claims and the matrix cells link to it. Its presence means that the
  research is complete.
- `diagrams/`: diagrams of the problem first, then of the solution.
