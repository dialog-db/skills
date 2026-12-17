# Terms

A corpus records each term in two places:

- `design/glossary.md` lists every term in use, with its meaning, its source,
  and a link to the document that introduced it.
- The document that introduces or retires a term says so under a Vocabulary
  heading. Those headings, read in order, are the history of the vocabulary.

A specification repeats the definition of each term it introduces, word for
word as the glossary gives it, so that an implementer can read the
specification on its own. An explainer uses the terms of the glossary, and
introduces none.

## The glossary

Write it when a person formalizes the first term, and keep it current. It is an
index, so it can link to any document.

```markdown
# Glossary

The terms of {project}, each with its meaning in every document of this
corpus. A term enters here when a person decides to formalize it. The document
that introduced each term records it under its Vocabulary heading.

| Term              | Meaning                                                                   | Source           | Introduced in                                            |
| ----------------- | ------------------------------------------------------------------------- | ---------------- | -------------------------------------------------------- |
| conformance suite | The set of tests that decides whether an implementation conforms.         | software testing | [specification 000](specification/000-foundation.md)     |
| key handle        | A reference that a guest kernel calls, while the daemon holds the key.    | this project     | [specification 008](specification/008-key-handles.md)    |
```

The "Introduced in" link shows whether a specification settled the term, or an
exploration uses it as a working term. An implementer relies on the first kind.

## The Vocabulary heading

```markdown
## Vocabulary

This document introduces these terms:

- key handle: a reference that a guest kernel calls, while the daemon holds
  the key.

This document retires these terms:

- guest runtime, in favor of guest kernel.
```

A document that neither introduces nor retires a term has no Vocabulary
heading.

## Rules for a definition

- One sentence, in plain words. Name the kind of thing first, then what sets
  it apart: "A key handle is a reference that a guest kernel calls".
- Name the source: an earlier specification, an established field such as
  HTTP or databases, the dictionary, or "this project" for a coinage.
- A common word keeps its common meaning. A word that would need a new meaning
  gives way to a different word.
- The definition uses only plain words and terms the glossary already holds,
  and never the term itself.
- When a term breaks, because its meaning drifted or it began to cover two
  things, the person fixes it or abandons it.

## Examples

<example source="Rich Hickey, Design in Practice (Clojure/conj 2023), the glossary on his slide about Datomic partitions">
locality: A property of data: It is a measure of the distribution of datoms you
need to find, across segments as seen from the perspective of one of the
indexes.

affinity: A strategy for assigning partitions, where you say that things are
related and should be in the same partition, and thus grouped together in
storage (could be coaligned with another entity, with time, with a value, with a
batch)
<notice>Each entry names the kind of thing first ("A property of data", "A strategy for assigning partitions"), then what sets it apart. The second one adds concrete cases in parentheses.</notice>
</example>

<example source="WHATWG Streams Standard, Introduction">
Large swathes of the web platform are built on streaming data: that is, data
that is created, processed, and consumed in an incremental fashion, without ever
reading all of it into memory.
<notice>The definition arrives in the same sentence as the term, in plain words.</notice>
</example>

<example source="Sapling, PDD008 Key Handles, the opening">
The daemon holds each key, and the guest kernel holds a key handle for it. A key
handle is a reference that the guest kernel calls. Each call runs in the daemon,
and returns only its result: a signature, an opened secret, or a new key handle.
<notice>The term appears in a scene first, and the sentence after it defines the term by what the reader can do with it.</notice>
</example>

<example>
<before>the conformance corpus</before>
<after>the conformance suite</after>
<notice>A ruling of the owner's: "corpus" alone is too general for the set of tests that decides conformance, and "suite" is the established word in software testing.</notice>
</example>

## Sources

- Rich Hickey, [Design in Practice](https://www.youtube.com/watch?v=c5QF2HjHLSE)
  ([transcript](https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md)),
  quoted briefly.
- [WHATWG Streams Standard](https://streams.spec.whatwg.org/), under the
  Creative Commons Attribution 4.0 International License.
- Sapling's design corpus, quoted with the permission of its owners.
