# The voice of an explainer

An explainer is an introduction, and it sounds like one. It opens with people
and their situation, or with something the reader already knows, and it walks
through the design in the order things happen, with real values. It can use a
contraction or an occasional bold label when they make the text more
welcoming, and the explainer for the whole system can speak in the first
person.

Most examples below come from published explanations by other writers. Two
come from Sapling's vision document, which its author wrote largely by hand.
The sources and their licenses close this file.

## Headings

Headings follow the heading rule of the `dialog-db:voice` skill. These headings
do their jobs well. They appear as their sources write them, and an explainer
here writes its headings in sentence case.

- "Errors are values" (Go blog): the whole idea in three words.
- "What is Ownership?" (Rust Book): the newcomer's own question.
- "Refutability: Whether a Pattern Might Fail to Match" (Rust Book): the term,
  then its meaning in plain words.
- "Reference Cycles Can Leak Memory" (Rust Book): a claim the newcomer can
  check.
- "About user authentication" (Diátaxis): an explanation's title reads
  naturally after an implied "about".

## Examples

<example source="Sapling, PDD000, the opening">
Sapling runs software that lives in [Dialog DB]. It runs on the desktop, on
Linux and on macOS.

A web browser is a user agent. It acts for the person who uses it, and it is
built on [HTTP]. Sapling is a user agent in the same mold, and it is built on
Dialog DB. Dialog DB is a local-first database. It stores everything as claims.
A claim is one fact: an entity, an attribute, and a value. In Dialog DB, the
software a person sees and uses is made of claims too. A view is a description
of how to present one kind of data, and it is stored next to the data it
presents.
<notice>The analogy carries the reader from something familiar, a browser that acts for its user and is built on HTTP, to the new thing. Each new term is defined in the sentence that introduces it.</notice>
</example>

<example source="Sapling, PDD000, Why">
The quality of our lives can be significantly affected by:

- Our network of relationships
- Our agency to wield tools

Today, the tools a person uses to produce and consume software are shaped by
whoever owns the platform where that software is deployed. The platform owner
decides what the software can do, where the data lives, and who can see it. The
person adapts to the platform. In many jurisdictions this hierarchy is codified
by law. The act of modifying software to suit one's own needs is criminalized.

Sapling proposes a different way of relating to software. The person owns their
data and their device. The software is encoded in the data. The person may
freely read, modify and delete their data at their leisure.

People, or non-person actors like software agents, form relationships with each
other and may delegate revokable authority to each other so that data may be
shared. People exchange their data hand-to-hand through a network of others they
know and trust.

Sapling dreams of a humanist network.
<notice>The stakes come first, in plain words about people and their power over the software they use. The last line states the hope in one sentence.</notice>
</example>

<example source="WHATWG Streams Standard, Introduction (cuts marked)">
Large swathes of the web platform are built on streaming data: that is, data
that is created, processed, and consumed in an incremental fashion, without ever
reading all of it into memory. The Streams Standard provides a common set of
APIs for creating and interfacing with such streaming data, embodied in readable
streams, writable streams, and transform streams.

[...]

This standard provides the base stream primitives which other parts of the web
platform can use to expose their streaming data. For example, [FETCH] exposes
Response bodies as ReadableStream instances. More generally, the platform is
full of streaming abstractions waiting to be expressed as streams: multimedia
streams, file streams, inter-global communication, and more benefit from being
able to process data incrementally instead of buffering it all into memory and
processing it in one go. By providing the foundation for these streams to be
exposed to developers, the Streams Standard enables use cases like:

- Video effects: piping a readable video stream through a transform stream that
  applies effects in real time.
- Decompression: piping a file stream through a transform stream that
  selectively decompresses files from a .tgz archive, turning them into img
  elements as the user scrolls through an image gallery.
- Image decoding: piping an HTTP response stream through a transform stream that
  decodes bytes into bitmap data, and then through another transform that
  translates bitmaps into PNGs.
<notice>The core idea is defined in the sentence that introduces it: "that is, data that is created, processed, and consumed in an incremental fashion". A familiar instance follows, and the use cases are small scenes.</notice>
</example>

<example source="TC39 Signals proposal, Example - A VanillaJS Counter (a note cut)">
Given a variable, `counter`, you want to render into the DOM whether the counter
is even or odd. Whenever the `counter` changes, you want to update the DOM with
the latest parity. In Vanilla JS, you might have something like this:

```js
let counter = 0;
const setCounter = (value) => {
  counter = value;
  render();
};

const isEven = () => (counter & 1) == 0;
const parity = () => isEven() ? "even" : "odd";
const render = () => element.innerText = parity();

// Simulate external updates to counter...
setInterval(() => setCounter(counter + 1), 1000);
```

[...]

This has a number of problems...

- The `counter` setup is noisy and boilerplate-heavy.
- The `counter` state is tightly coupled to the rendering system.
- If the `counter` changes but `parity` does not (e.g. counter goes from 2 to
  4), then we do unnecessary computation of the parity and unnecessary
  rendering.
- What if another part of our UI just wants to render when the `counter`
  updates?
- What if another part of our UI is dependent on `isEven` or `parity` alone?
<notice>Before the proposal says anything about signals, it shows the code a reader writes today, and lists concretely what goes wrong with it.</notice>
</example>

<example source="The Rust Programming Language, chapter 17, Parallelism and Concurrency (figures cut)">
Consider the different ways a team could split up work on a software project.
You could assign a single member multiple tasks, assign each member one task, or
use a mix of the two approaches.

When an individual works on several different tasks before any of them is
complete, this is _concurrency_. One way to implement concurrency is similar to
having two different projects checked out on your computer, and when you get
bored or stuck on one project, you switch to the other. You’re just one person,
so you can’t make progress on both tasks at the exact same time, but you can
multitask, making progress on one at a time by switching between them (see
Figure 17-1).

[...]

When the team splits up a group of tasks by having each member take one task and
work on it alone, this is _parallelism_. Each person on the team can make
progress at the exact same time (see Figure 17-2).

[...]

In both of these workflows, you might have to coordinate between different
tasks. Maybe you thought the task assigned to one person was totally independent
from everyone else’s work, but it actually requires another person on the team
to finish their task first. Some of the work could be done in parallel, but some
of it was actually _serial_: it could only happen in a series, one task after
the other, as in Figure 17-3.
<notice>A familiar picture, a team splitting up work, carries three terms, and each term is defined in the sentence that names it.</notice>
</example>

<example source="Go blog, Strings, bytes, runes and characters in Go, Code points, characters, and runes">
We've been very careful so far in how we use the words "byte" and "character".
That's partly because strings hold bytes, and partly because the idea of
"character" is a little hard to define. The Unicode standard uses the term "code
point" to refer to the item represented by a single value. The code point
U+2318, with hexadecimal value 2318, represents the symbol ⌘. (For lots more
information about that code point, see its Unicode page.)

To pick a more prosaic example, the Unicode code point U+0061 is the lower case
Latin letter 'A': a.

But what about the lower case grave-accented letter 'A', à? That's a character,
and it's also a code point (U+00E0), but it has other representations. For
example we can use the "combining" grave accent code point, U+0300, and attach
it to the lower case letter a, U+0061, to create the same character à. In
general, a character may be represented by a number of different sequences of
code points, and therefore different sequences of UTF-8 bytes.
<notice>Real values follow the definition at once, and the example of the letter with a grave accent shows the general rule before the rule is stated.</notice>
</example>

<example source="Go blog, Toward Go 2, Example: Leap seconds (an aside cut)">
Suppose you want to time how long an event takes. You write down the start time,
run the event, write down the end time, and then subtract the start time from
the end time. If the event took ten milliseconds, the subtraction gives a result
of ten milliseconds, perhaps plus or minus a small measurement error.

```go
start := time.Now()       // 3:04:05.000
event()
end := time.Now()         // 3:04:05.010

elapsed := end.Sub(start) // 10 ms
```

This obvious procedure can fail during a leap second. When our clocks are not
quite in sync with the daily rotation of the Earth, a leap second [...] is
inserted just before midnight. Unlike leap years, leap seconds follow no
predictable pattern, which makes them hard to fit into programs and APIs.
Instead of trying to represent the occasional 61-second minute, operating
systems typically implement a leap second by turning the clock back one second
just before what would have been midnight, so that 11:59pm and 59 seconds
happens twice. This clock reset makes time appear to move backward, so that our
ten-millisecond event might be timed as taking negative 990 milliseconds.

```go
start := time.Now()       // 11:59:59.995
event()
end := time.Now()         // 11:59:59.005 (really 11:59:60.005)

elapsed := end.Sub(start) // –990 ms
```
<notice>The same code gives 10 ms, then -990 ms, so the reader sees the stakes before any fix appears.</notice>
</example>

<example source="Atomic Commit in SQLite, Acquiring A Read Lock">
Before SQLite can write to a database, it must first read the database to see
what is there already. Even if it is just appending new data, SQLite still has
to read in the database schema from the "sqlite_schema" table so that it can
know how to parse the INSERT statements and discover where in the database file
the new information should be stored.

The first step toward reading from the database file is obtaining a shared lock
on the database file. A "shared" lock allows two or more database connections to
read from the database file at the same time. But a shared lock prevents another
database connection from writing to the database file while we are reading it.
This is necessary because if another database connection were writing to the
database file at the same time we are reading from the database file, we might
read some data before the change and other data after the change. This would
make it appear as if the change made by the other process is not atomic.
<notice>"Shared lock" is defined in the sentence that introduces it, and then the failure it prevents is spelled out.</notice>
</example>

## Sources

- Sapling's vision document, quoted with the permission of its owner.
- [WHATWG Streams Standard](https://streams.spec.whatwg.org/), under the
  Creative Commons Attribution 4.0 International License.
- [TC39 Signals proposal](https://github.com/tc39/proposal-signals), under the
  MIT License.
- [The Rust Programming Language](https://doc.rust-lang.org/book/ch17-00-async-await.html),
  under the MIT or Apache 2.0 license.
- The Go blog posts [Strings, bytes, runes and characters in Go](https://go.dev/blog/strings)
  and [Toward Go 2](https://go.dev/blog/toward-go2), by the Go Authors, under
  the Creative Commons Attribution 4.0 International License.
- [Atomic Commit in SQLite](https://sqlite.org/atomiccommit.html), in the public
  domain.
- The headings come from the [Go blog](https://go.dev/blog/errors-are-values),
  [The Rust Programming Language](https://doc.rust-lang.org/book/), and
  [Diátaxis](https://diataxis.fr/explanation/).
