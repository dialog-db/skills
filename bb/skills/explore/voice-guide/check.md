# The catalogue of tells

Read this file during the check pass, once a draft exists. A pattern named while
you draft tends to plant itself in the draft, so this catalogue waits for the
check.

Each entry names a pattern, says what it costs the reader, and gives the repair.
The first section holds repairs of the owners' own sentences. The rest adapt the
catalogue of [humanizer], which builds on Wikipedia's [Signs of AI writing], and
the rules of [SimpleEnglish].

A tell counts in proportion to how rarely a careful writer makes it on purpose.
An entry marked strong needs a fix on one sighting. An entry marked weak alone
needs a fix only when other tells appear in the same passage. Weigh an unmarked
entry by what it costs the reader.

When you repair a tell, keep every supported claim. Add no fact, name, number,
or citation that the source did not give. In a specification, keep each
requirement word, its actor, and its condition.

## Repairs of the owners' sentences

<example>
<before>When a component imports no `sapling:dom/host-element`, it reads no DOM message.</before>
<after>A component is only expected to read DOM messages when it imports `sapling:dom/host-element`.</after>
<notice>The original hides its rule behind two negatives, and most readers cannot parse it on the first pass. The repair states the case in which the component reads DOM messages. In a specification, the same framing keeps the requirement and drops the hedge: "A component must import `sapling:dom/host-element` to read DOM messages."</notice>
</example>

<example>
<before>The material never leaves the place that keeps it.</before>
<after>The daemon keeps the material and does every operation with it.</after>
<notice>The actor comes first and the verb says what it does. That the material stays put follows from the sentence.</notice>
</example>

<example>
<before>... its slice.</before>
<after>... until the component next waits.</after>
<notice>The phrase describes an event the reader can picture. A coined noun would ask the reader to learn a word that exists only in this project.</notice>
</example>

<example>
<before>Headless isn't an afterthought.</before>
<after>First-class headless CLI support.</after>
<notice>It says what the product has.</notice>
</example>

<example>
<before>As a person, ...</before>
<after>As a person with a local replica of a space on her laptop, Ana ...</after>
<notice>A named person in a concrete situation lets the reader picture who acts, and where.</notice>
</example>

## Framing

1. A negative frame (strong). A sentence says what never happens, or what
   nothing does, or stacks two negatives, or hides a negative inside a
   condition: "When a peer has no key, it sends nothing." The reader has to
   invert it to learn the rule. Restate it as the case in which the thing
   happens, with the actor first.
2. A coined term (strong). A noun that only this conversation knows, such as
   "slice", "decoy knob", or "the pact". Replace it with an established term
   from a named field, or with a plain description.
3. Compression (strong). A sentence leans on context the reader lacks, or packs
   several ideas into a row of keywords. Explain the concept where it first
   appears, and give each idea its own sentence.
4. An inverted opening (strong). "Central to X is Y", "What makes it work is
   Y". Put the subject first: "Y is central to X".

## Staging

5. Not X but Y (strong). A contrast against something nobody claimed: "It is
   not just a cache, it is a contract", "This does not mean X. It means Y.", or
   a clipped tail such as ", no guessing". The negative half adds weight and no
   claim. State the point directly. Keep a contrast when the reader really holds
   the belief it corrects, or when both halves carry information.
6. A closer that repeats (strong). A one-line paragraph that restates the one
   before it ("That is the real win."), or a sentence that names what an
   example just showed. Cut it, or replace it with a new fact.
7. A saying that sounds deep (strong). "At its core", "the real question is",
   "X is the language of Y". Replace it with the specific claim.
8. A run-up (strong). "Let us dive in", "Here is the thing", "Now let us look
   at". Start with the point.
9. Arguing with no one (strong). A rebuttal of an objection or an option that
   appears nowhere else. Cut it, or state the claim it holds. Keep an objection
   the text answers in full, and keep an option the reader would actually
   weigh.

## Rhythm

10. A forced triad. Three items because three sounds finished. Give as many as
    the facts give.
11. Repeated openings. Several sentences or list items that open the same way.
    Let the content decide each opening.
12. Dashes (weak alone in general prose, and an error in a corpus document). An
    em-dash or a double hyphen used as the joint between clauses. Name the
    relation with a word, or write two sentences.
13. Stacked qualifiers (weak alone). Qualifier after qualifier on one claim,
    such as "could potentially possibly". Keep one, or none. Ordinary hedges
    such as "perhaps" or "tends to" are human habits, and stay.
14. Hyphenated pairs (weak alone). A compound that keeps its hyphen after the
    noun it modifies: "the report is high-quality". Keep the hyphen before the
    noun ("a high-quality report"), and for words the dictionary always
    hyphenates.
15. A missing actor (weak alone). A passive sentence that hides who acts, such
    as "The request is handled". Name the actor: "The daemon handles the
    request."

## Inflation

16. Stock words. Leverage, utilize, robust, seamless, crucial, pivotal, delve,
    tapestry, testament, showcase, underscore, vibrant, meticulous,
    comprehensive, powerful. Replace each with the plain word or with the fact:
    use for leverage and utilize, to for in order to, before for prior to.
    Delete a stock word that carries no fact.
17. Inflated significance. "A pivotal moment", "marks a shift". State what
    changed.
18. A vague association. "Aligns with", "speaks to", "in the context of". Name
    the relation.
19. A shallow "-ing" rider. ", making it easy to ..." after a comma. Write a new
    sentence with its own subject.
20. Sales language. "Unlock", "empower", "best-in-class". State the capability.
21. Borrowed authority. "Experts agree", "studies show", with no source. Cite
    the source, or drop the claim.
22. Avoiding "is". "Serves as", "stands as", "functions as". Use is, are, or
    has.

## Formatting

23. Bold as decoration. A bold label on every item, or bold for emphasis. Let
    the first sentence carry the item. An explainer may keep an occasional
    label.
24. A decorative heading. A heading over one or two sentences, or a heading
    with nothing under it but more headings. Merge the section into its
    neighbor. A fixed section and a conformance case keep their headings
    however short they are.
25. Curly quotation marks in Markdown source (weak alone). Use straight quotes.

## Leftovers

26. Chat residue (strong). "Certainly!", "I hope this helps", "Let me know".
    Cut it.
27. A knowledge-limit disclaimer. "As of my last update". Check the fact, or cut
    the claim.
28. A heading repeated in the first sentence, or a first sentence that
    comments on the heading, such as "This is the center of the security
    model." Start with new information.
29. Writing about the document (weak alone). "This section describes ...".
    Describe the subject instead. The explainer for a whole system may open with
    one sentence that orients the reader, such as "This document expresses my
    hope for Sapling."
30. The wrong reader. The text re-explains what the reader already has, so the
    point arrives last. Lead with the point the reader came for.

## Headings

31. An "of" chain (strong). A heading built from nouns joined by "of", often
    around a noun made from a verb: "The renewal of the lease of a client".
    Name the actor and the act: "Each client renews its lease".
32. A metaphor equation (strong). "X is a Y", where Y is a figure of speech:
    "A token is a ticket", "The cache is a mirror". State the rule the section
    establishes: "A token grants one request", "The cache keeps a copy of each
    page it serves".
33. A heading that names nothing (strong). It leans on its document, or only
    counts: "What makes it hold", "Why this shape", "The fourth review round".
    Name the subject: "Why the server checks the signature before the body".
34. A problem title that names a remedy (strong, in an exploration). The title
    states what to build in place of what is wrong. Hickey's example moves
    from "I think a toaster might be a good idea." to "The user likes
    caramelized bread." A gerund that names an activity, such as "Importing a
    large dataset", has the same flaw. State who is affected, what fails, and
    when.
35. A pun, a slogan, or an emoji (strong). "The cover story", "Fearless
    concurrency". State the subject in plain words: "Measuring test coverage",
    "Concurrency with threads, messages, and shared state".
36. A conformance case named by its setup alone. "Empty body", "Two writers".
    Name what makes it pass: "A request with an empty body succeeds", "The
    second writer waits until the first commits".
37. Sibling headings in mixed forms or mixed case. One claim among noun phrases,
    or "A client opens a session" beside "A Client Closes a Session". Give
    siblings one form, in sentence case.
38. A pronoun or an ellipsis in a heading. "It is like a web browser..."
    followed by "...but it is not a web browser" splits one sentence across
    two headings. Each one needs the document to say what "it" is, and the
    second describes the system by what it is not. Give each heading its own
    subject, and say what the thing is: "The system acts for its user, as a
    web browser does".

[humanizer]: https://github.com/blader/humanizer
[Signs of AI writing]: https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing
[SimpleEnglish]: https://github.com/AminBlg/SimpleEnglish
