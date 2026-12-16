# Writing a specification

A specification is a reference for an implementer. Every requirement that an
implementation must meet is in the specification, or in a specification it
builds on. Specification 000 of each corpus holds the conventions in full. This
file gives the rules that the skill writes by.

## The header

```markdown
# 008 Key handles

- Status: draft
- Builds on: [specification 000](000-foundation.md), [specification 004](004-daemon-and-workers.md)
- Implementations: none
- Explored in: [exploration/key-handles](../exploration/key-handles/README.md)
```

- Status is one of draft, proposed, accepted, and declined. A person sets it. A
  draft moves to proposed or to declined. A proposed specification moves to
  accepted or to declined. Accepted and declined are final. An accepted
  specification still grows in place, and a revision merges once a person
  accepts it. A declined specification keeps its number and its text.
- Builds on lists lower-numbered specifications, each at this one's status or
  further along: draft, then proposed, then accepted. A declined specification
  supports nothing. Specification 000 writes "none".
- Implementations lists each implementation with a link and the commit of this
  specification that it implements, or says "none".
- Explored in links to each exploration that shaped the current text, the one
  the specification came from first, or says "none".

## Numbers and names

- The file name is the number in three digits, then the title in lowercase
  words joined by hyphens: `008-key-handles.md`.
- A new specification takes the next free number when it first merges, as a
  draft. When two drafts claim the same number, the one that merges second
  takes the next number. A number is never reused.
- Cite a specification as "specification 008 (Key handles)" the first time,
  and as "specification 008" after that. From another project, add the name of
  the project: "Sapling specification 008".

## Sections

A specification has these sections, in this order. Their names stay fixed.

1. Introduction: the need in a sentence or two, the specifications this one
   builds on, and what this one does.
2. Goals: what the design achieves, one item for each goal.
3. Non-goals: what the design leaves to other specifications, stated plainly.
4. Vocabulary, present only when the specification introduces or retires
   terms: each term it introduces, with a one-sentence definition, and each
   term it retires, with what replaces it. A term enters only when a person
   decides to formalize it, with the `dialog-db:define` skill, which also
   records it in the corpus's `glossary.md`. The definition here repeats the
   glossary's word for word, so that the specification reads on its own.
   Everything else uses plain words, or the terms the glossary already holds.
5. Sections named for their subject: the rules, the formats, the contracts,
   and the algorithms. Each heading takes the form that rule 13 of the
   `dialog-db:voice` skill gives for its job: a claim for a section that
   establishes one rule, a noun phrase for a part, a format, or a procedure,
   and a question-word clause for a section that answers one question.
6. Security and privacy considerations: what the design protects, from whom,
   and what it leaves to an implementation. Most specifications have this
   section. When the section stays empty, it says why.
7. Conformance: the cases that a conformance suite tests, each with a concrete
   setup and the criterion that makes it pass. A case's heading names what
   makes it pass, the way a test's name does: "A request with an unknown field
   succeeds".
8. References, in two lists. Normative references are those an implementer
   must read: the specifications this one builds on, and outside standards.
   Informative references add background, including the explorations.

## Rules

- Write in the present tense, as if the design had always been the intent.
  Give the purpose of each mechanism, so the reader understands what it is for.
  The comparison with other designs stays in the exploration.
- State promises. Every statement holds for any conforming implementation, so
  a second, independent implementation can meet it without copying the first.
  Name the interface exactly: a wire format, a grammar, a schema, or an
  interface definition such as WIT is the promise itself. Keep the types,
  functions, modules, and files of one implementation out of the text.
- Use must, must not, should, and may to set requirements, in lowercase, with
  the meanings that specification 000 gives them. Use them where interoperation
  depends on the requirement, and leave the method to the implementation, as
  RFC 2119 asks. Other sentences use can, will, and might. Examples and notes
  set no requirements.
- When two statements disagree, specification 000's order of precedence says
  which one an implementer follows. A disagreement is a defect, and the next
  revision fixes it.
- Within each section about a format, a message, or a procedure, state what a
  conforming implementation does with input that breaks a rule, and what it
  does when a step fails partway, including the state left behind. Give each
  such behavior a conformance case. Choose the cases by judgement: the ones
  most likely to happen, and the ones where two implementations would most
  likely diverge. The aim is the cases that matter most, and exhaustive
  coverage and formal verification lie outside it. Input that an
  implementation does not recognize follows the convention of specification
  000.
- Name the places where the specification expects to grow, such as an
  extensible set of message kinds, so that implementations know where new
  things will appear.
- Specify an intricate procedure twice, as a contract and as an algorithm.
  - The contract gives the definitions, then the invariants. Each invariant has
    a number and a short name, and states one claim that a test can check. The
    invariants become conformance cases.
  - The algorithm takes this form: "To {verb phrase}, given {parameter}
    ({type}), ..., perform the following steps. They return a {type}." Number
    its steps, and keep them easy to follow. It shows one way to keep the
    contract, and an implementation can use any method that keeps it.
  - A throwaway simulator, checked against the invariants, catches the edge
    cases that prose misses. Offer one for a procedure like this, and model
    each new rule in the simulator before you write it into the prose. Its code
    stays outside the corpus, and the exploration links to it at a commit.
- Give each rule an example that a reader can check by hand.
- Name the people in a user story, with their situation: "As a person who
  keeps a busy chat in a space on a laptop, Ana ...".

## The index: `specification/README.md`

Write it when the corpus gets its first specification, and keep it current. It
is for navigation, and the conventions live in specification 000.

```markdown
# Specifications

A specification states what an implementation must do, so that a person who
was not part of the work can build a compatible implementation. Start with
[specification 000](000-foundation.md), which holds the conventions that every
specification follows: the requirement words, the order of precedence, the
statuses, and how specifications build on each other.

| Number | Title      | Status | Implementations | Explored in | Notes |
| ------ | ---------- | ------ | --------------- | ----------- | ----- |
| 000    | Foundation | draft  | none            | none        |       |
```

The Notes column carries the forward pointers, such as "replaced by
specification 014" or "revised by exploration `held-across-pull`".
