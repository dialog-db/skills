# The design corpus

The `explore`, `research`, `specify`, and `explain` skills share this file. It
describes the folder they write, how to find it, which way links point, how much
weight each kind of document carries, and who decides.

## What the corpus holds

A design corpus is one folder of a repository, named `design/` unless the person
chose another name. Any project can keep one. It holds three kinds of document,
in the order that work produces them:

1. An exploration is the record of working out a problem and an approach with a
   person, following Rich Hickey's talk [Design in Practice] ([transcript]).
   The `explore` skill writes explorations under `exploration/`. An exploration
   can hold evidence: reports of measurements, which the `research` skill
   produces before the exploration or during it.
2. A specification states what an implementation must do, so that a person who
   was not part of the work can build a compatible implementation. Each
   specification has a number. Specification 000 is the foundation: it holds the
   conventions and the process that every later specification follows. The
   `specify` skill writes specifications under `specification/`.
3. An explainer introduces part of the system to a newcomer, and links to the
   specifications that state the exact rules. The explainer for the whole system
   holds its vision and its principles. The `explain` skill writes explainers
   under `explainer/`.

The three share one vocabulary. The corpus's `glossary.md` lists every term in
use, each with its meaning and a link to the document that introduced it. The
`define` skill keeps it, with a person deciding each term.

```
design/
  README.md                  the overview, with the link that marks the corpus
  glossary.md                every term in use, with its meaning
  exploration/
    README.md                the index of explorations, by state
    {name}/README.md         the top story of one exploration
    {name}/...               its other files, as its phases need them
    {name}/evidence/         reports of what research measured, with their data
  specification/
    README.md                the index of specifications
    000-foundation.md        the conventions and the process
    {number}-{title}.md      each later specification
  explainer/
    README.md                the map from topics to specifications
    {system}.md              the vision and the principles
    {topic}/{title}.md       each other explainer
```

Each folder's `README.md` is for navigation. It says in a paragraph what the
folder holds, then lists every document in it, and it sets no rules. The rules
live in specification 000, the vision lives in the explainer for the whole
system, and the terms live in `glossary.md`.

## Find the corpus

Do these steps before you read or write a document:

1. If `design/README.md` links to `https://github.com/dialog-db/skills`, the
   corpus is `design/`.
2. Otherwise, search the `README.md` files of the repository for that link. A
   folder is a corpus when its `README.md` holds the link and the folder holds
   `exploration/`, `specification/`, or `explainer/`. Use the corpus you find.
   If you find more than one, ask the person which one to use.
3. If you find no corpus, ask the person where to create it, and suggest
   `design/`. When `design/` already holds something else, suggest another
   name. Write the parent `README.md` from the template below, then the
   subfolder that your skill needs, from its own template.

A repository can also hold design documents in another layout, such as an older
corpus. Leave them as they are. A project moves them into its corpus on its own
schedule.

## Links point backward in time

Each document links to documents that existed before it. A later document names
the earlier one, so a reader follows the chain from the newest work back to its
reasons.

- An exploration links to the explorations, specifications, and explainers that
  existed before it. A specification that came out of an exploration is newer
  than it, so the exploration names that specification in plain text, as
  "specification 008", without a link.
- A specification builds on lower-numbered specifications. Its "Explored in"
  line links to each exploration that shaped it, the one it came from first.
- An explainer links to the specifications it explains, and to any earlier
  document.
- A document can cite an earlier declined specification or an abandoned
  exploration when the context calls for it.
- The `README.md` of a folder is an index, so it lists every document in its
  folder. Its entry for an older document carries the forward pointers: "revised
  by {exploration}" or "replaced by specification {number}".
- `glossary.md` is an index too, so it links to any document.

## How much each document weighs

- An accepted specification states what is true of the design. A draft or a
  proposed specification is work in progress. A declined specification is a
  record of a decision.
- An explainer introduces the design and gives the reasons for its shape. An
  explainer of a draft or a proposed specification is work in progress too. When
  an explainer and an accepted specification disagree, the specification holds
  and the explainer needs a revision.
- An exploration holds the history: what people knew, thought, and tried. Old
  reasoning pulls new work toward it, so read an exploration when a person names
  it, or when your skill works in it.
- An evidence report states what was measured, of the code at one commit. It
  supports a decision and makes none. Evidence belongs to the exploration whose
  folder holds it, and another exploration cites it with a link.
- Before you rely on a document you opened directly, read its entry in its
  folder's index. The entry tells you whether a later document revised or
  replaced it.

## People decide

- A decision belongs to the person who made it: in this session, or as recorded
  under that person's name in the history of an exploration. Write a new
  decision only when a person makes it.
- At the first decision of a session, ask the person for the name to record,
  and suggest the `user.name` of their git configuration.
- Name the source of each recommendation you make: a document, something the
  person said, the result of code you ran, or your own reasoning.
- A person sets the state of an exploration and the status of a specification.
- A word becomes a formal term only when a person decides it should. The skills
  volunteer no terms. The `define` skill records a decided term in
  `glossary.md`, and under a "Vocabulary" heading in the document that
  introduces it.

## Template for the parent README.md

```markdown
# Design

This folder holds the design of {project}. It follows the conventions of the
[design skills](https://github.com/dialog-db/skills).

- [Explorations](exploration/README.md) record how people worked out a problem
  and an approach to it, following Rich Hickey's talk
  [Design in Practice](https://www.youtube.com/watch?v=c5QF2HjHLSE)
  ([transcript](https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md)).
- [Specifications](specification/README.md) state what an implementation must
  do. Specification 000 holds the conventions that every later one follows.
- [Explainers](explainer/README.md) introduce the system to a newcomer, and link
  to the specifications that state the exact rules.
- The [glossary](glossary.md) lists every term in use, with its meaning.

Work flows in that order. An exploration comes first. A specification records
what an exploration decided, and names the exploration in its header. An
explainer introduces specifications. Each document links to documents that
existed before it.
```

[Design in Practice]: https://www.youtube.com/watch?v=c5QF2HjHLSE
[transcript]: https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md
