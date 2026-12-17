---
name: define
description: >-
  Help a person sift the jargon of a design corpus (`design/`, in any project)
  and decide which words to formalize as terms, replace, or retire, keeping
  the corpus's `design/glossary.md` and each document's Vocabulary heading in
  step. Use it when someone asks to review the vocabulary of a corpus, define
  or settle a term, rename or retire a term, or check that terms are used
  consistently. Use it also when a cold reader could not restate a term. It
  records the decisions a person makes, and adds no term on its own.
allowed-tools:
  - Bash(sh "${CLAUDE_PLUGIN_ROOT}/skills/voice/check.sh" *)
---

# Define

To define a word is to settle where its meaning begins and ends: the Latin
_dēfīniō_ means "limit, settle". Rich Hickey puts the practice in a few lines:
"terms are inevitable in tech", define each one "in one place", "use uniformly
and consistently", and "when terms break, fix or abandon". In this skill, a
person settles each term. The agent gathers the evidence, shows the options,
and records what the person decides.

## Before a sitting

1. Read `${CLAUDE_PLUGIN_ROOT}/shared/design-corpus.md`, and find the corpus as
   it describes. If the plugin root variable is unavailable, resolve
   `../../shared/design-corpus.md` relative to this `SKILL.md`.
2. Load the `dialog-db:voice` skill.
3. Read [terms.md](terms.md) for the glossary, the Vocabulary heading, and the
   rules for a definition.

## A sitting

1. Settle the scope with the person: one document, a set of documents, or the
   whole corpus.
2. Read `glossary.md` and the documents in scope.
3. Call out two kinds of candidate, and only these:
   - a word that the documents use with a special, domain-specific meaning in
     many places
   - a concept that comes up in several places, which a name might help

   For each candidate, show the places it appears, with a quote or two in
   context, and any meaning the word already has outside the project, in a
   named field or in the dictionary.
4. Report the inconsistencies that the glossary makes visible: two words used
   for one concept, one word used for two concepts, a term in use that the
   glossary lacks, and a term in the glossary that no document uses.
5. Let the person decide each candidate and each inconsistency. The options
   are:
   - leave the word as ordinary English, with its common meaning
   - use an established term from another field, and name the field
   - describe the thing in plain words
   - formalize a term, with the name the person chooses
   - retire a term, and say what replaces it
6. Apply each decision, as terms.md describes:
   - A formalized term goes into `glossary.md`, and under the Vocabulary
     heading of the document that the person names as introducing it, usually
     the exploration or specification at hand.
   - A retired term leaves `glossary.md`. The Vocabulary heading of the
     retiring document records the retirement, and the documents that used the
     term are rewritten in place.
   - A term that names part of an interface, such as a field or a message, is
     part of a promise. Renaming or retiring it is breakage under the change
     rules of specification 000, so the person decides it through the
     `dialog-db:specify` skill.
7. When an exploration that introduced a term is abandoned, raise the term with
   the person, who keeps it or retires it.
8. Run the check pass of the `dialog-db:voice` skill on each file you changed.

## Reviewing

To review the vocabulary of a corpus, run steps 1 to 4, and report what you
find to the person. Change the glossary and the documents when the person
decides.
