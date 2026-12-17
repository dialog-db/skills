# The evidence report

The report is the product of the research, and the only part of it that the
corpus keeps. A reader must be able to judge it years later, when the branch is
old and the people have moved on. So the numbers are in the report, and links
lead only to more detail.

It records findings. The choice between approaches belongs to a person, in the
exploration, where criteria that no experiment measures count too. Write "B
reads 30% fewer blocks than A", and leave "so we should build B" to them.

## Template

```markdown
# Evidence: {the question, such as "how many blocks an offline read needs"}

Evidence for [{the title of the exploration}](../README.md).

- Measured: {date or dates}, by {name}
- Code: [{branch}]({link at a commit})
- Baseline: [{what it is}]({link at a commit})
- Dataset: {name, size, and hash}
- Data: [{what it holds, such as the results of each run}]({name}/{file})

## Finding

The answer in a few sentences, with the numbers that carry it. Say whether the
hypothesis was confirmed, refuted, or left undecided.

## Expectations

The hypothesis, and the results that were to confirm and to refute it, as they
stood before the first run. When any of them changed, say what changed, when,
and why.

## Results

The result table, filled in, with units, the number of runs, and the spread.
Every variant appears, on every measure.

## Method

How the experiment works, in a few sentences of prose: what each variant does
differently, the workload, the shape and size of the dataset, and what was
counted or timed, from where to where. Then the machine, the versions, and the
commands that run it on the branch.

## Limits

What these numbers do not show: cases nobody ran, hypotheses nobody tested,
results nobody could explain, runs that were set aside and why, and what would
make the finding stop holding.
```

While the report waits on a branch, with no exploration yet, leave out the line
that links to one.

## Rules

- Write the Method for a reader who has lost the branch. They can build an
  experiment in the same spirit from the prose alone, and compare its results
  with these. Keep it concise, and leave the details of the code to the link.
- Give each report one question. Two questions get two reports.
- Keep measured apart from reasoned. "Reads took 14% fewer instructions" is
  measured. "Because the copy is gone" is reasoned, until an experiment shows
  it.
- Report results that argue against the hypothesis as prominently as the ones
  that support it.
- Describe the code as it was at the commit. A measurement stays true of what
  it measured, and says less about the code as it changes.
- Leave a finished report as it is, apart from corrections, which carry a date.
  When someone measures again, write a new report that links to the old one, and
  point the claim at the new one.

## Data and charts

Put what a reader needs to check the report in `evidence/{name}/`: the results
of each run as CSV or JSON, and the charts. Leave out datasets, profiles, and
build output. Before you commit a file there, confirm that it holds no
credentials and nothing from a private dataset.

Every number in a chart also appears in a table. Use a chart when the shape is
the point, such as growth or a crossover:

- For one series, use a Mermaid `xychart-beta` bar chart, which GitHub draws.
  It has no legend, so give each chart one measure, with the variants along the
  x axis.
- For several series, use an SVG with a legend, written by a script on the
  research branch.

Start a bar chart's axis at zero, and name the dataset in the caption. A
terminal draws neither Mermaid nor SVG, so show the person a rendered image
when your tools allow it, and the table either way.

## An example to learn from

<example source="Dialog DB, research/read-stream-size.md, Report">
Before #806, against main at `f65891b`, this change alone took the stream
from 12,432 bytes to 3,136 and the point scenarios 14% to 21% fewer
instructions, with nothing above its spread and no allocation added to a
plain read. The wall clock did not move by anything the runs could tell
from noise, because most of what callgrind counted for the moves is
`rep movsb`, which it counts one instruction a byte.
<notice>It names the baseline by its commit and gives both sizes. Then it says that the time did not improve, and why the count overstates the gain.</notice>
</example>

The same topic is candid about its expectations: "The bars below were written
after the size breakdown and the first `read-point` count were in, not before."
A reader can weigh the result with that in mind.

The example comes from [Dialog DB](https://github.com/dialog-db/dialog-db),
under the Mozilla Public License 2.0.
