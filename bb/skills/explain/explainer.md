# Writing an explainer

An explainer is an introduction. Its reader is a newcomer who wants to
understand a decided and specified part of the system before reading its
specifications. The [Diátaxis] framework calls this kind of writing
explanation, and describes it as "understanding-oriented". An explainer can
sound warmer than a specification, and it reads as a conversation with a
colleague.

## Where explainers live

Explainers sit in topic folders, one folder for each topic, such as
`keys-and-authority/` or `sharing-and-sync/`. Group them by what a newcomer
wants to understand. A specification can appear under more than one topic. A
`journeys/` folder can hold explainers that follow one person through several
topics, such as "Ana invites Ben to a space".

The explainer for the whole system sits at the top of `explainer/`, in a file
named for the system, `{system}.md`. It holds the vision of the system and the
principles that every specification agrees with. The principles guide the
people who write designs, so they live where people learn the ideas.

## The shape of an explainer

```markdown
# Who holds a key, and why

Explains: [specification 008 (Key handles)](../../specification/008-key-handles.md),
[specification 012 (Workers)](../../specification/012-workers.md).

People and their situation first. Then the mechanism, with real values. Then
the constraints that shaped the design, stated as part of the design. Each
exact rule links to the specification that states it.
```

- Title the explainer by its subject, so that the title reads naturally after
  an implied "about": "Who holds a key, and why".
- Open with the line "Explains:", which links to each specification that the
  explainer explains. The explainer for the whole system writes "Explains: the
  system as a whole".
- Use the terms of the corpus's `glossary.md`, and introduce none. An explainer
  has no Vocabulary heading.
- Open the prose with a person in a situation, or with something the reader
  already knows. A web browser is one such opening.
- Define each new term in the sentence that introduces it, or in the next one.
- Walk through the mechanism in the order things happen, with real values.
- State the constraints that shaped the design as part of the design: "A pull
  fetches only the nodes on paths to leaves the replica already holds."
- Leave each exact rule to the specification, and link to it.

Diátaxis asks explanation to "consider alternatives, counter-examples or
multiple different approaches". An explainer here departs from that on
purpose. The alternatives that people weighed and ruled out stay in the
explorations, and the explainer brings the reader into what people decided.
One case calls for an exception. Sometimes a conspicuous detail of the
specification runs against the common sense of the reader the explainer
serves. Then the explainer can answer "why not X?" in a sentence or two. It
states the constraint behind the detail, and links back to the exploration
where people weighed X. Whether a detail needs this is the writer's judgement
about the reader.

## The shape of the explainer for the whole system

These sections come from the vision document of Sapling, a project of one of
this skill's authors, which its author wrote largely by hand:

1. An opening that says what the system is, often through something the reader
   already knows.
2. One sentence that orients the reader, in the first person: "This document
   expresses my hope for {system}. It names the parts of the system, the
   principles that hold them together, and the order in which the project
   builds them."
3. Why: the stakes, in the first person.
4. An analogy that carries the reader from the familiar to the new, and says
   where the analogy stops.
5. Participants: each role, by what it is to the people who use the system.
6. The parts of the system, and the scope.
7. Principles: "Later specifications agree with these principles."
8. The path: the order in which the project builds the parts.
9. References.

The explainer for the whole system may use the first person. It may also list
the system's pillars: its few core commitments, each a short statement with a
sentence or two below it. Every explainer may use an occasional bold label.

## The map: `explainer/README.md`

Write it when the corpus gets its first explainer, and keep it current. It is
for navigation.

```markdown
# Explainers

An explainer introduces a part of the system to a newcomer. It starts from
people and what they want to do, walks through how the design serves them, and
links to the specifications that state the exact rules. Explainers set no
requirements.

Start with [the explainer for the whole system]({system}.md). It holds the
vision and the principles.

| Topic              | Explainer                                                         | Explains               |
| ------------------ | ----------------------------------------------------------------- | ---------------------- |
| keys-and-authority | [Who holds a key, and why](keys-and-authority/who-holds-a-key.md) | specification 008, 012 |
```

[Diátaxis]: https://diataxis.fr/explanation/
