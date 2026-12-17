# Planning and measuring

Use what the question needs. A count of bytes needs one run and a commit. A
claim about speed needs most of this file.

## The notes

The notes are working material on the research branch. They can be terse, as
long as another person can resume from them.

```markdown
# {The question, in one sentence}

- Helps decide: {the decision, with the exploration when there is one}
- Baseline: {what it is measured against, at a commit}

## Hypotheses

1. {What we expect, and why.}
   - Confirmed by: {a result}
   - Refuted by: {a result}
   - Between the two: {what it means, and who judges it}
2. {A second one, when the question is about a cause.}

## Result table

{The table the report will hold, with every cell empty.}

## Datasets

{Each dataset: where it came from, how to make it again, and its hash.}

## Log

### {date}: {the question this experiment asks}

Expect. What it will show, and why it is worth running.

Observed. What happened, with the numbers, the commit, and the command.

Next. What this rules out, and what to try now.
```

New entries go at the end. When a later result contradicts an entry, write a
new entry that says so, and leave the earlier one as it is.

## Design the experiment

- Change one thing at a time. When a branch changes more than the part under
  test, also measure the branch with the old part in place. Each change then
  shows apart.
- Leave out whatever the hypothesis does not mention: frameworks, plugins,
  application code.
- Measure what people do. Prefer the queries and commands of a real application
  to a single point lookup.
- Choose more than one measure when the decision turns on more than one. A
  format that saves space can slow each read. Each criterion of the matrix that
  a measurement can fill is a candidate.
- Run every approach under comparison, including the ones you expect to lose.
  One that loses on size can win on writes.
- Test at several sizes, such as 1, 10, and 100 times, when growth is part of
  the question.

## Fix the dataset

- Give every variant the same dataset. Generate or export it once, from a
  recorded seed when it is synthetic, and identify it by its hash.
- Shape synthetic data like real data: how many records there are, and how they
  link to each other. Say which real data the shape came from.
- Keep datasets out of version control. Commit the generator, or the steps that
  make the dataset again.
- Treat a copy of someone's data as private. It can hold credentials. Work on a
  copy, and keep its contents out of the notes, the logs, and the evidence.
- Check that all variants compute the same answer, and discard a run in which
  they disagree.

## Check each number

A number is evidence only when it measures what it claims to, and when it could
have come out the other way.

- See the measurement fail. Take the change out, and confirm that the result
  goes away. A test that passes with and without the fix shows nothing about
  the fix.
- Look for input that flatters the result: a dataset that fits in a cache, a
  size that lines up with a constant in the code, a single lookup key. Vary it.
- Subtract the setup, the copying, and the allocation that belong to something
  else.
- Account for every output. Find out what an unexpected warning means before
  you decide that it is unrelated.
- Reproduce a result that someone reports to you before you build on it.

## Measure time

- Run each variant at least three times, and report the median with the lowest
  and the highest. Treat a difference smaller than that spread as noise.
- Interleave the variants: A, B, C, A, B, C. Drift in the machine then falls on
  all of them alike.
- Compare runs from one session on one machine. Numbers from different days
  drift apart.
- Keep the machine otherwise idle, with no build and no other benchmark.
- Report cold and warm separately where a cache matters.
- Prefer a count to a clock when one answers the question: bytes written,
  blocks read, instructions. Say when a count improved and the time did not.

Follow the project's own rules on benchmarks too. The recorded baselines of a
performance gate belong to its maintainers, so leave them as they are unless a
maintainer approves the change.
