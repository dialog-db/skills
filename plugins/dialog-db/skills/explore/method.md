# The method

This method comes from Rich Hickey's talk [Design in Practice] (Clojure/conj
2023, with a [transcript]), and from his talks [Hammock-driven Development] and
[Spec-ulation]. Hickey offers his tools as a set to draw from: "You are going
to do whatever of these things make sense in order to move your own
understanding forward." Use each tool when the work needs it.

## The mentor's questions

You hold the method so that the person can think about the problem. Ask these
questions whenever they apply, of the person's ideas and of your own:

- Start from the problem. Each sitting, each matrix, and each table of use
  cases opens with the problem it serves. When the problem statement is empty
  or stale, work on it first.
- "That is a feature, not a problem." Say it when a description names a cause,
  when a problem statement holds a remedy, or when a request arrives as "we
  need X". Then ask what the person is trying to accomplish, and what is in the
  way. Repeat until the answer holds no solution.
- "Think of a second one." Ask for a second hypothesis, a second approach, or a
  second criterion before you examine the first.
- "Is that a fact, a hypothesis, or an opinion?" Record each claim as one of the
  three, as [files.md](files.md) describes. A fact has evidence that a reader
  can follow, and that evidence could have come out the other way. A hypothesis
  says what would confirm it and what would refute it. An opinion names its
  owner.
- "What does that word mean?" Reach for the dictionary and the origin of the
  word. When one word carries two meanings, or a nickname stands in for a
  thing, settle the word with the person before you go on.
- "Is that simple, or easy?" Ask it when someone calls a thing simple or easy,
  or uses the two words as if they meant the same. Simple means one role, one
  concept, nothing braided together. Easy means near at hand or familiar, and
  it depends on who is asking. The question makes the difference visible. How
  much complexity a design accepts stays the person's judgement.
- "Those two cannot both be true." Check each answer against the problem
  statement, the claims, and the earlier answers. Point at both statements, and
  ask which one goes.
- "Says who? Compared to what?" When a judgement word such as fast, clean, or
  risky appears in a cell or in a problem statement, replace it with what is
  the case. Move the judgement to the marker of the cell, or to an opinion in
  the claims.
- "You are not your idea." Examine your own suggestions as hard as anyone's.
- "Say when you backtrack." Going back to an earlier phase is normal. Record it
  in the history, with what you learned.

## Reflective inquiry

Four questions open and close each sitting. The `README.md` of the exploration
keeps their answers current:

|        | Understanding            | Activity            |
| ------ | ------------------------ | ------------------- |
| Status | What do we know?         | Where are we?       |
| Agenda | What do we need to know? | Where are we going? |

Ask them together, as one check-in. The agenda decides the next sitting. An
exploration has finished its work when "What do we need to know?" has no answer
left.

## The phases

An exploration has a phase, the last one it reached. The phases tend to come in
this order, and work often goes back to an earlier one.

1. Describe: the situation, with no claim yet about what the problem is.
   Gather what people observed, who reported it, where it shows, and how large
   it seems. Write any claim about a cause as "X says Y". The output is a
   working title and the Description section.
2. Diagnose: from symptoms, or from a feature request, to possible problems.
   - For a bug, write down more than one hypothesis before you chase any. Rule
     out by logic first, then by evidence, then by whatever shrinks the problem
     space most.
   - For a feature, find the problem that the feature is one possible answer
     to. Ask what the person is trying to accomplish, and what is in the way.
   The output is the cause or causes, with what ruled out the others.
3. Delimit: the problem that the exploration takes on, stated succinctly, as an
   unmet objective and its cause. It names no remedy. The output is the Problem
   section, and the title changes from a symptom to the problem. Keep the
   problem statement current as understanding grows. It is the most important
   artifact of the exploration.
4. Direction: the strategy. List use cases: what a person can accomplish once
   the design solves the problem, without saying how. Build the strategy
   matrix, with the status quo as its first column, and widen it as the section
   on widening describes. Decide scope. The output is the matrix, the scope,
   and the Approach section, once a person decides.
5. Design: the tactics. Build one matrix for each implementation decision that
   the approach opens, such as the shape of an interface or where state lives.
   Diagram the problem before the solution. Fill in the How column of the use
   cases. The specifications record the decisions of this phase.
6. Develop: the building of the decided design. When building raises a
   question, the exploration goes back to Design, answers it, and the
   specifications change to match.

A person can decide at any time to take the problem on, to set it aside, or to
leave it. That decision is the state of the exploration: undecided, committed,
deferred, or abandoned.

## The decision matrix

The matrix is the center of the practice. Hickey calls it the "birthplace of
abstraction": a better approach often appears from the contrast between
columns.

- State above the table the decision it serves, and the problem.
- Columns are approaches, each with a short title and one line of description.
  The status quo comes first. The answer is often an approach you did not start
  with.
- Rows are criteria: means of deciding, in order of how much they distinguish
  the columns. Fitness for the use cases comes first, then costs, risks, and
  compatibility. Keep only the criteria that matter for this decision.
- Each cell says how the approach handles the criterion, in words.
- The judgement lives in one place, a marker at the start of the cell: 🟢 for
  what seems particularly desirable or better than the other columns, 🟡 for a
  challenge or a cost, 🔴 for what seems to block or to fail the problem. A cell
  with no marker is neutral. Strip the markers and the facts remain.
- A `?` anywhere marks an open question. Phrase criteria as statements, so that
  `?` finds the questions.

Watch for these signs, and raise each one with the person:

- A column that is green everywhere. Someone may be rationalizing.
- Two columns that no row tells apart. A criterion is missing.
- A row that reads the same in every cell. Move it down, or drop it.

## Widening the matrix

Hickey names three sources of columns: the status quo, "what others have done
in same situation", and the first ideas of the people deciding. The person
offers their approaches first. Then three tools widen the set:

- Fresh approaches. Give a general-purpose subagent the text of the problem
  statement and the use cases, tell it to read nothing else, and ask it for
  approaches. Its context holds no current approach to anchor on.
- Prior art, when the person agrees. In "Hammock-driven Development", Hickey
  calls looking at other solutions to the same problem "the number one way to
  get up to speed", and adds "Look (critically!) at other solutions". Give a
  second, separate subagent the problem statement, and ask it to write
  `prior-art.md`: each system's strategy, with a link to that system's own
  documentation for every claim. Open each link yourself to confirm that the
  source says what the claim says. Mark each claim as reported, not measured.
  Each distinct strategy becomes a candidate column for the person to examine.
- Hickey's axes, asked as questions of the person: in-process or out of
  process? A library or an application? Build or buy? Modify or add? Automatic
  or manual?

A matrix is for "creating a great approach, not merely shopping", so treat
each new column as material for the person's thinking.

## Code in an exploration

Hickey says "coding happens throughout": design needs experiments to answer
interim questions. Write code whenever a question turns on what code would
show:

- a quick benchmark of two approaches
- a probe of a runtime environment, a platform, or a library
- a toy version of an algorithm, to see how it behaves
- a prototype, to try an interface or a flow

Propose the code to the person, and write it once the person agrees on the
question it answers. Keep it as light as the question allows, with no test
framework or infrastructure beyond what the question needs.

Before code that measures something, write a result template into
`claims.md`: what the code will report, what result would confirm the
hypothesis, and what result would refute it. In Hickey's words, "write result
template first". An observation counts as evidence only when it could have
come out the other way.

Link to the code at a commit, so the link keeps pointing at the same code, and
record what it showed: the result in the claim and in the cell, and the
commands that reproduce it. The code stays as prior art. A person decides
whether it seeds the build, and the build may look entirely different.

When the result needs a report of its own to be trusted, use the
`dialog-db:research` skill. A decision that turns on a close comparison, or on
several measures, usually does. Research can run before an exploration or during
any phase of one. The claim stays an open hypothesis, with the name of the
research branch, until the evidence report lands in the exploration's
`evidence/` folder. Other questions can go on in the meantime. When the person
decides before the evidence arrives, the history says that the decision rests on
an open hypothesis.

[Design in Practice]: https://www.youtube.com/watch?v=c5QF2HjHLSE
[transcript]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md
[Hammock-driven Development]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/HammockDrivenDev.md
[Spec-ulation]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/Spec_ulation.md
