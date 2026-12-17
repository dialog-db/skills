---
name: research
description: >-
  Answer a design question with measurements: write down a hypothesis and an
  empty result table, run the experiment on a branch, and produce an evidence
  report that an exploration keeps (`design/exploration/{name}/evidence/`, in
  any project). Use it when someone asks for a spike, a benchmark, an
  evaluation, an experiment, or hard numbers to inform a design, or asks which
  of two designs is faster or smaller, before an exploration starts or during
  one. Use it also to resume research on a `research/` branch, or to bring
  finished evidence into an exploration. The explore skill works out problems
  and records decisions, runs small probes itself, and surveys prior art. When
  someone asks a quick question about how existing code performs, answer
  directly.
allowed-tools:
  - Bash(sh "${CLAUDE_PLUGIN_ROOT}/skills/voice/check.sh" *)
---

# Research

Research answers a question that reasoning alone could not settle, by running
code and measuring what happens. It produces evidence: a report of what was
measured, with its data. An exploration keeps the evidence and cites it, and
people make their decisions there. The code stays on a branch.

The method is the one Rich Hickey sketches in [Design in Practice]
([transcript]), where he points to Stuart Halloway's talk
[Debugging with the Scientific Method] for the rest.

## Ongoing or complete

Research is complete when its evidence report exists. Until then it is
ongoing. Write the report only once the results are in, and keep the plan and
the partial results in the notes. Record no other status.

## Where things live

- The code lives on a branch, named `research/{name}` unless the project has
  its own convention. The branch is long-lived: it stays unmerged, so that the
  main branch stays free of experiments, and people keep it so that links to it
  still work. When an exploration is open in this checkout, put the research
  branch in a second worktree, and write the evidence in the checkout that holds
  the exploration.
- The notes live on that branch, in `research/{name}/notes.md`. They hold the
  question, the hypotheses, the empty result table, and a dated log.
- The evidence lives in the exploration, as `evidence/{name}.md`, with its data
  and charts in `evidence/{name}/`. When no exploration exists yet, it waits on
  the branch, in `research/{name}/evidence/`, in the same form.

Evidence enters the corpus only through an exploration. Evidence that no
exploration takes in stays out of the corpus.

Commit the notes and the code on the research branch as you go, and before a
session stops. Push only when the person asks. When a session ends with commits
that exist only on this machine, say so once.

## Before you start

1. Read `${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`, and look for the corpus
   as it describes. If the plugin root variable is unavailable, resolve
   `../../shared/design-corpus.md` relative to this `SKILL.md` or read
   `shared/design-corpus.md` with BB's `dialog_db_read` tool. Research that comes
   before an exploration can run without a corpus, so create one only when an
   exploration starts.
2. Load the `voice` skill (`dialog-db:voice` in Claude Code). In the BB harness,
   read `skills/voice/SKILL.md` with `dialog_db_read`.
3. Read [measuring.md](measuring.md) before you plan an experiment, and
   [evidence.md](evidence.md) before you write a report.
4. Look for earlier work on the question. Search the local and the remote
   branches for `research/*`, and search the claims and the `evidence/` folders
   of the explorations by keyword. Tell the person what you find. To resume,
   read the notes, and continue from the last entry of the log.

## Plan

Use research when the result needs a report of its own to be trusted. When one
quick probe can settle the question, run the probe, and record the result in the
claim it tests, or tell the person when there is no exploration.

Settle the plan with the person, one question at a time, and write each answer
into the notes. [measuring.md](measuring.md) holds the template.

1. State the question in one sentence, and say what its answer will help
   someone decide. Inside an exploration, take both from the open hypothesis in
   `claims.md`, or from the `?` in a matrix. When nobody can say what the
   answer will change, tell the person, and suggest the `dialog-db:explore`
   skill first.
2. Write the hypothesis. When the question is about a cause, ask for a second
   one, and rule out what logic or the documentation can rule out. Then take up
   one at a time, starting with the experiment that rules out the most for the
   least work. When the question compares designs, ask what else can explain the
   difference you expect, and plan for it.
3. Name the baseline, which is usually the status quo at a commit.
4. Ask the person what result will confirm the hypothesis, what result will
   refute it, and what lies between, as numbers where the question allows. You
   can suggest values and say where they come from. The person sets them.
5. Write the result table with its cells empty. Hickey's test is "If this sheet
   were filled in we'd know X". Read the table with the person, and change it
   until it passes.
6. Commit the notes before the first run that counts, so that the history shows
   the expectations came before the results.

Inside an exploration, make sure `claims.md` holds the hypothesis, marked open,
with the name of the branch.

## Run

1. Write the least code that fills the table.
2. Before each experiment, write in the log what it will show and why it is
   worth running. Afterwards, write what you observed, with the commit.
3. Check each number as measuring.md describes before you rely on it.
4. Show the person results as they arrive. Say which are first looks and which
   count.
5. When a result contradicts the hypothesis, check the measurement first. If it
   holds, record the refutation, and finish the table. Halloway is blunt about
   99 pieces of evidence in favor and one against: "If you have that one little
   piece of evidence that says 'you're dead', you're dead!"
6. When the question or an expectation turns out to be wrong, change it with
   the person. Keep the old text in the log, with the reason, because the
   report mentions the change.

## Finish

1. Research is ready to finish when the table is full, whichever way the answer
   came out. A refuted hypothesis is as useful as a confirmed one, and "the
   difference is inside the noise" is an answer too. When the person wants to
   stop sooner, agree on a narrower question that the results do answer, or
   leave the research ongoing.
2. Commit the code, so that the report can link to it at a commit.
3. Write the report, as [evidence.md](evidence.md) describes. It says what the
   measurements show, and leaves what to do about it to the exploration.
4. Offer a cold read. Give a general-purpose subagent the paths of the report
   and its data, and tell it to read those files and nothing else. Ask it what
   was measured, what the numbers show, what they leave open, and how to build
   the experiment again without the branch. Close each gap it finds.
5. Bring the evidence into its exploration. When there is none, suggest starting
   one now to house it, through the `dialog-db:explore` skill. The person can
   also add it to an exploration that exists, leave it on the branch for now, or
   discard it.
6. Run the check pass of the `dialog-db:voice` skill on the report, and on each
   file of the corpus that you changed. For a report that waits on the branch,
   add `--kind exploration`, and commit the report there.

## Bring evidence into an exploration

1. When the report waits on a branch, copy it and its folder into the
   exploration's `evidence/`, and add the link to the top story.
2. Check the report against the present. When the code it measured has changed
   since, tell the person what changed, and offer to run it again.
3. Update `claims.md`, and add the claim when it has no row yet. A confirmed
   hypothesis becomes a fact. A refuted one stays, marked refuted. One that the
   results left undecided stays open, with what can still settle it. Link each
   to the report.
4. Put the facts into the matrix cells that they bear on, in words, with a
   link. Ask the person whether each cell's marker still holds. An exploration
   with no matrix yet takes the facts from its claims once it reaches Direction.
5. In the top story, list the report under Files, add what it taught under
   Learned in the history, and update "What we know" and "What we need to know".
6. When the evidence changes a hypothesis or an opinion that a decision rests
   on, tell the person, and return to that decision with the
   `dialog-db:explore` skill. As Hickey says in [Hammock-driven Development],
   "When the facts change, do not dig in."

[Design in Practice]: https://www.youtube.com/watch?v=c5QF2HjHLSE
[transcript]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md
[Hammock-driven Development]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/HammockDrivenDev.md
[Debugging with the Scientific Method]: https://github.com/matthiasn/talk-transcripts/blob/master/Halloway_Stuart/DebuggingWithTheScientificMethod.md
