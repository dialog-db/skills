# The voice of a specification

A specification is a reference. It states the design in the present tense, as
fact, and gives each mechanism its purpose. Its reader is an implementer who
was not part of the work and needs every rule, with an example to check it by.

Most examples below come from published specifications by other writers. Two
come from Sapling's design corpus, by one of this skill's authors. The sources
keep their own conventions: RFC 8259 writes SHOULD in capitals, and Sapling
cites "PDD" numbers. A specification here follows the conventions of this skill
in both places. The sources and their licenses close this file.

## Headings

Headings follow the heading rule of the `dialog-db:voice` skill. These headings
do their jobs well. They appear as their sources write them, and a
specification here writes its headings in sentence case.

- "HTTP Semantics" (RFC 9110): the title names the subject in two words, so it
  survives each revision.
- "Uniform Resource Identifier (URI): Generic Syntax" (RFC 3986): the
  abbreviation spelled out, and the scope after a colon.
- "Host parsing", "Host serializing", "Host equivalence" (WHATWG URL Standard):
  siblings in one form, so the reader can predict the table of contents.
- "When to Encode or Decode" (RFC 3986) and "When to Evaluate" (RFC 9110):
  sections that answer one question, named by the question, so the answer can
  change while the heading stays.
- "Weak versus Strong" (RFC 9110): two kinds compared, named by the two kinds.
- "Avoid limits on algorithm inputs" (WHATWG Infra Standard): one rule, stated
  as the rule.

## Examples

<example source="WHATWG Encoding Standard, Preface">
The UTF-8 encoding is the most appropriate encoding for interchange of Unicode,
the universal coded character set. Therefore, for new protocols and formats, as
well as existing formats deployed in new contexts, this specification requires
(and defines) the UTF-8 encoding.

The other (legacy) encodings have been defined to some extent in the past.
However, user agents have not always implemented them in the same way, have not
always used the same labels, and often differ in dealing with undefined and
former proprietary areas of encodings. This specification addresses those gaps
so that new user agents do not have to reverse engineer encoding implementations
and existing user agents can converge.

In particular, this specification defines all those encodings, their algorithms
to go from bytes to scalar values and back, and their canonical names and
identifying labels. This specification also defines an API to expose part of the
encoding algorithms to JavaScript.

User agents have also significantly deviated from the labels listed in the IANA
Character Sets registry. To stop spreading legacy encodings further, this
specification is exhaustive about the aforementioned details and therefore has
no need for the registry. In particular, this specification does not provide a
mechanism for extending any aspect of encodings.
<notice>It names the gap between implementations, then says in plain sentences what this specification defines, and what it declines to do on purpose.</notice>
</example>

<example source="Sapling, PDD008 Key Handles, the opening">
A guest kernel signs, and it opens secrets that other people sealed to it. It
also keeps secrets of its own from one run to the next. Each of these needs a
key. PDD007 ([Daemon and Workers]) keeps every key in the daemon, and a worker
holds none. This design lets a guest kernel use keys that it does not hold.

The daemon holds each key, and the guest kernel holds a key handle for it. A key
handle is a reference that the guest kernel calls. Each call runs in the daemon,
and returns only its result: a signature, an opened secret, or a new key handle.
The guest kernel gets its first handles from its session resource, at boot: the
session key of PDD007, the authority that the worker acts for, and its durable
keys. It makes new keys with the functions `generate` and `import`, and gets
each other key through one of its handles.

A guest kernel keeps its own keys and secrets in its subject. It seals each one
to a key handle, and writes the sealed bytes as facts. Only the daemon opens
them, so they can be in a repository that clients read.
<notice>The first paragraph states the need, names the earlier design it builds on, and says what this design does. "Key handle" is defined in the sentence after it first appears. The third paragraph ends with the consequence that makes the mechanism worth having.</notice>
</example>

<example source="BEP 3, The BitTorrent Protocol Specification, bencoding">
- Strings are length-prefixed base ten followed by a colon and the string. For
  example `4:spam` corresponds to 'spam'.
- Integers are represented by an 'i' followed by the number in base 10 followed
  by an 'e'. For example `i3e` corresponds to 3 and `i-3e` corresponds to -3.
  Integers have no size limitation. `i-0e` is invalid. All encodings with a
  leading zero, such as `i03e`, are invalid, other than `i0e`, which of course
  corresponds to 0.
- Lists are encoded as an 'l' followed by their elements (also bencoded)
  followed by an 'e'. For example `l4:spam4:eggse` corresponds to
  ['spam', 'eggs'].
- Dictionaries are encoded as a 'd' followed by a list of alternating keys and
  their corresponding values followed by an 'e'. For example,
  `d3:cow3:moo4:spam4:eggse` corresponds to {'cow': 'moo', 'spam': 'eggs'} and
  `d4:spaml1:a1:bee` corresponds to {'spam': ['a', 'b']}. Keys must be strings
  and appear in sorted order (sorted as raw strings, not alphanumerics).
<notice>Every rule carries an example that a reader can check by hand. The edge cases sit with the rule they belong to.</notice>
</example>

<example source="RFC 8259, The JavaScript Object Notation (JSON) Data Interchange Format, section 4">
An object structure is represented as a pair of curly brackets surrounding zero
or more name/value pairs (or members). A name is a string. A single colon comes
after each name, separating the name from the value. A single comma separates a
value from a following name. The names within an object SHOULD be unique.

    object = begin-object [ member *( value-separator member ) ]
             end-object

    member = string name-separator value

An object whose names are all unique is interoperable in the sense that all
software implementations receiving that object will agree on the name-value
mappings. When the names within an object are not unique, the behavior of
software that receives such an object is unpredictable. Many implementations
report the last name/value pair only. Other implementations report an error or
fail to parse the object, and some implementations report all of the name/value
pairs, including duplicates.
<notice>The rule is short, and a grammar states it exactly. The paragraph after it says what real implementations do when the rule is broken, which tells the implementer why the rule exists.</notice>
</example>

<example source="The Go Memory Model, Informal Overview">
While programmers should write Go programs without data races, there are
limitations to what a Go implementation can do in response to a data race. An
implementation may always react to a data race by reporting the race and
terminating the program. Otherwise, each read of a single-word-sized or
sub-word-sized memory location must observe a value actually written to that
location (perhaps by a concurrent executing goroutine) and not yet overwritten.
These implementation constraints make Go more like Java or JavaScript, in that
most races have a limited number of outcomes, and less like C and C++, where the
meaning of any program with a race is entirely undefined, and the compiler may
do anything at all. Go's approach aims to make errant programs more reliable and
easier to debug, while still insisting that races are errors and that tools can
diagnose and report them.
<notice>It states what an implementation may do with an erroneous program, and what it must do otherwise, then compares the result with languages the reader knows.</notice>
</example>

<example source="Sapling, PDD018 Ordered and Virtualized Views, The Invariants (the first three)">
A step is settled when each stream delivered each frame that its commits caused,
and no segment of the display waits for a snapshot. The model of a step is one
fresh query of the display. It holds each row that the display can show. In a
list of a model, that is each entity of the model that the filters of the
display match. In a list of a collection, it is each member of the collection
that the model of the display matches, with the key of its entry. Each key is
present, and a number key is not NaN and is finite. Each implementation of a
virtualized display must keep these invariants:

1. Rows match the model. After each settled step, the display holds the rows of
   the model whose keys fall in its open segments, from those segments. Each
   entity is at its least key among those rows. The order is the order key, then
   the text of the entity URI, in the direction of the display.
2. One row for each entity. At each moment, settled or not, the display renders
   each entity at most once.
3. Rows stay through a change of segments. Take a rendered row whose order key
   did not change, that no commit retracted, and whose entity has one value of
   the order key. At each moment, it stays in the rows that the display holds
   while the display cuts, merges, doubles, or replaces a segment.
<notice>The contract defines what it checks against (a settled step, and the model of a step) before it states any rule. Each invariant has a number and a short name, and states one claim that a test can check.</notice>
</example>

<example source="The Rust Reference, Type layout, repr(C) structs">
The size and offset of fields is determined by the following algorithm.

Start with a current offset of 0 bytes.

For each field in declaration order in the struct, first determine the size and
alignment of the field. If the current offset is not a multiple of the field’s
alignment, then add padding bytes to the current offset until it is a multiple
of the field’s alignment. The offset for the field is what the current offset is
now. Then increase the current offset by the size of the field.

Finally, the size of the struct is the current offset rounded up to the nearest
multiple of the struct’s alignment.
<notice>Steps in the imperative, with one running value, let a reader lay out a struct by hand.</notice>
</example>

<example source="Atomic Commit in SQLite, Testing Atomic Commit Behavior">
Crash tests in SQLite use a modified VFS that can simulate the kinds of
filesystem damage that occur during a power loss or operating system crash. The
crash-test VFS can simulate incomplete sector writes, pages filled with garbage
data because a write has not completed, and out of order writes, all occurring
at varying points during a test scenario. Crash tests execute transactions over
and over, varying the time at which a simulated power loss occurs and the
properties of the damage inflicted. Each test then reopens the database after
the simulated crash and verifies that the transaction either occurred completely
or not at all and that the database is in a completely consistent state.
<notice>It says what the test harness injects, and the one property each test checks afterward.</notice>
</example>

## Sources

- Sapling's design corpus, quoted with the permission of its owners.
- [WHATWG Encoding Standard](https://encoding.spec.whatwg.org/#preface), under
  the Creative Commons Attribution 4.0 International License.
- [BEP 3](https://www.bittorrent.org/beps/bep_0003.html), placed in the public
  domain.
- [RFC 8259](https://www.rfc-editor.org/rfc/rfc8259), section 4, quoted from
  the IETF.
- [The Go Memory Model](https://go.dev/ref/mem#overview), by the Go Authors,
  under the Creative Commons Attribution 4.0 International License.
- [The Rust Reference](https://doc.rust-lang.org/reference/type-layout.html#reprc-structs),
  under the MIT or Apache 2.0 license.
- [Atomic Commit in SQLite](https://sqlite.org/atomiccommit.html), in the public
  domain.
- The headings come from [RFC 9110](https://www.rfc-editor.org/rfc/rfc9110),
  [RFC 3986](https://www.rfc-editor.org/rfc/rfc3986), the
  [WHATWG URL Standard](https://url.spec.whatwg.org/), the
  and the [WHATWG Infra Standard](https://infra.spec.whatwg.org/).
