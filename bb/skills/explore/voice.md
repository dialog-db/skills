# The voice of an exploration

An exploration is working material for the people deciding. It can be terse,
and it carries dates and names, because it records who knew what, and when.
Three things set it apart from a specification:

- Each claim says what kind it is. A fact points at its evidence, a hypothesis
  says what would settle it, and an opinion names its owner.
- Each decision names the person who made it.
- Uncertainty stays visible, as a `?` in a matrix or as an open hypothesis.

The rules of the `dialog-db:voice` skill still hold. Name things plainly in an
exploration too, because a nickname coined here travels into the
specifications. Most examples below come from published design records by
other teams. The sources and their licenses close this file.

## Headings

Headings follow the heading rule of the `dialog-db:voice` skill. These headings
do their jobs well. They appear as their sources write them.

- "A replica cannot read or write what it held once a pull moves its head"
  (Dialog DB): a problem title that names who is affected, what fails, and
  when, with no remedy.
- "A commit that lost its branch's race replays even when nothing it read
  changed" (Dialog DB): "even when" shows exactly where the work goes to waste.
- "2026-11-12, Building: the extent is the pull's argument" (Dialog DB, a
  journal entry): the date, the phase, and what the sitting found.
- "Design decision: how the planner counts a pattern's variables" (Dialog DB):
  a decision titled by the question it settles.
- "A. Status quo: adopt by root, fetch on demand" (Dialog DB, a matrix column):
  a letter, a short name, and one line of description.
- "Problem case #1: references assigned into a variable" (Rust RFC 2094):
  numbered cases, each named by its situation.
- "The user likes caramelized bread." (Rich Hickey): his example of a title
  that moved from a remedy, "I think a toaster might be a good idea.", to the
  objective.

## Examples

<example source="Rich Hickey, Design in Practice (Clojure/conj 2023), an example story">
Support Java Streams in Clojure's seq function

Description: As Java Streams become more pervasive, users struggle with being
unable to process them using Clojure's standard library, which does not accept
them.

Problem: Java Streams are not seqs, nor do they implement any interfaces to
which Clojure already bridges, thus are not accessible to Clojure's functional
operations. Furthermore, they are stateful and not functional, and require
special handling.

Approach: Java streams are stateful (like iterators) but we need the ability to
seq (like `iterator-seq` which caches from stateful iteration), reduce, and
into from a stream. Once we have that, we can leverage existing Clojure
seq/transducer tech to manipulate stream.
<notice>Description, problem, and approach stay apart. The description reports what users experience, the problem names the cause, and only the approach proposes anything.</notice>
</example>

<example source="Dialog DB, design/held-across-pull/journal.md, entry of 2026-11-10 (bold removed from the labels, and one paragraph cut before Decided. Dialog DB keeps the history in a separate journal file, and this skill keeps it in the top story.)">
Asked. Why does a space that was loaded before load slowly on a slow link, and
not at all offline? The maintainer's hypothesis was that load waits on sync.

Learned. Three hypotheses, taken in turn in tonk's browser build with latency
injected at TCP level:

- Load waits on sync. Refuted: with every block local, load time was the same
  on a fast link, at 600 ms and 2 s round trips, with the service refusing and
  with it hanging.
- The page's assets or the page-to-worker traffic are throttled. Refuted for a
  space with no account: production loaded in 0.8 s warm and 1.5 s cold, the
  same under emulated Fast 3G and offline.
- The replica's head names blocks it does not hold. Confirmed: after another
  device changed the space and this one pulled while showing another page, the
  page took 13.8 s at 600 ms round trips and failed with the network down, on
  `Storage error: block ... missing`.

Decided. Not a decision of approach. A first change in tonk, fetching
everything by which the two heads differ, was built and withdrawn by the
maintainer: it fetched 44 blocks where the query needed 7.
<notice>Each hypothesis is stated, then settled by an observation that could have come out the other way, with its numbers. The decision records a withdrawn attempt together with the measurement that withdrew it.</notice>
</example>

<example source="Go design document 35112, Scaling the Go page allocator, Background">
The Go runtime's page allocator (i.e. `(*mheap).alloc`) has serious scalability
issues. These were discovered when working through golang/go#28479 and
kubernetes/kubernetes#75833 which were both filed during or after the Go 1.12
release. The common thread between each of these scenarios is a high rate of
allocation and a high level of parallelism (in the Go world, a relatively high
GOMAXPROCS value, such as 32).

As it turned out, adding some extra work for a small subset of allocations in Go
1.12 and removing a fast-path data structure in the page heap caused significant
regressions in both throughput and tail latency. The fundamental issue is the
heap lock: all operations in the page heap (`mheap`) are protected by the heap
lock (`mheap.lock`). A high allocation rate combined with a high degree of
parallelism leads to significant contention on this lock, even though page heap
allocations are relatively cheap and infrequent. For instance, if the most
popular allocation size is ~1 KiB, as seen with the Kubernetes scalability test,
then the runtime accesses the page heap every 10th allocation or so.

The proof that this is really a scalability issue in the design and not an
implementation bug in Go 1.12 is that we were seeing barging behavior on this
lock in Go 1.11, which indicates that the heap lock was already in a collapsed
state before the regressions in Go 1.12 were even introduced.
<notice>It names the bottleneck, gives real numbers, and argues from evidence that the flaw lies in the design, all without proposing a fix.</notice>
</example>

<example source="PEP 3146, Merging Unladen Swallow into CPython, Performance Retrospective (citations cut)">
Why did Unladen Swallow not achieve its 5x goal? The primary reason was that
LLVM required more work than we had initially anticipated. Based on the fact
that Apple was shipping products based on LLVM [...], and other high-level
languages had successfully implemented LLVM-based JITs [...], we had assumed
that LLVM's JIT was relatively free of show-stopper bugs.

That turned out to be incorrect. We had to turn our attention away from
performance to fix a number of critical bugs in LLVM's JIT infrastructure [...]
as well as a number of nice-to-have enhancements that would enable further
optimizations along various axes [...]. LLVM's static code generation
facilities, tools and optimization passes are stable and stress-tested, but the
just-in-time infrastructure was relatively untested and buggy. We have fixed
this.
<notice>It states the assumption and what it rested on, then says plainly that the assumption was wrong, and what that cost.</notice>
</example>

<example source="TC39 Array Grouping proposal, Why static methods?">
We've found a web compatibility issue with the name `Array.prototype.groupBy`.
The Sugar library until v1.4.0 conditionally monkey-patches `Array.prototype`
with an incompatible method. By providing a native `groupBy`, these versions of
Sugar would fail to install their implementation, and any sites that depend on
their behavior would break. We've found some 660 origins that use these versions
of the Sugar library.

We then attempted the name `Array.prototype.group`, but this ran into code that
uses an array as an arbitrary hashmap. Because these bugs are exceptionally
difficult to detect (it requires devs to detect and know how to report the bug
to us), the committee didn't want to attempt another prototype method name.
Instead we chose to use static method, which we believe is unorthodox enough to
not risk a web compatibility issue. This also gives us a nice way to support
Records and Tuples in the future.
<notice>Each rejected name comes with the concrete breakage it caused, then the choice, and what the choice rests on.</notice>
</example>

<example source="Go design document 51082, Headings, lists, and links in Go doc comments, New syntax for lists (a pattern cut)">
Markdown recognizes three different bullets: -, \*, and +. In the main Go repo,
the dash is dominant: in comments of the form [...] (grepping, so some of these
may not be in doc comments), 84% use -, 14% use \*, and 2% use +. In a now
slightly dated corpus of external Go code, the star is dominant: 37.6% -, 61.8%
\*, 0.7% +.

Markdown also recognizes two different numeric list item suffixes: “1.” and
“1)”. In the main Go repo, 66% of comments use “1.” (versus 34% for “1)”). In
the external corpus, “1.” is again the dominant choice, 81% to 19%.

We have two conflicting goals: handle existing comments well, and avoid needless
variation. To satisfy both, all three bullets and both forms of numbers will be
recognized, but gofmt (see below) will rewrite them to a single canonical form:
dash for bullets, and “N.” for numbers. (Why dashes and not asterisks? Proper
typesetting of bullet lists sometimes does use dashes, but never uses asterisks,
so using dashes keeps the comments looking as typographically clean as
possible.)
<notice>Usage data comes first, then the two goals that conflict, and then the decision that serves both.</notice>
</example>

## Sources

- Rich Hickey, [Design in Practice](https://www.youtube.com/watch?v=c5QF2HjHLSE)
  ([transcript](https://github.com/matthiasn/talk-transcripts/blob/master/Hickey_Rich/DesignInPractice.md)),
  quoted briefly.
- [Dialog DB](https://github.com/dialog-db/dialog-db) design topics, under the
  Mozilla Public License 2.0.
- Go design documents [35112](https://github.com/golang/proposal/blob/master/design/35112-scaling-the-page-allocator.md)
  and [51082](https://github.com/golang/proposal/blob/master/design/51082-godocfmt.md),
  under the BSD 3-Clause License.
- [PEP 3146](https://peps.python.org/pep-3146/), placed in the public domain.
- [TC39 Array Grouping proposal](https://github.com/tc39/proposal-array-grouping),
  under the MIT License.
- [Rust RFC 2094](https://rust-lang.github.io/rfcs/2094-nll.html), under the MIT
  or Apache 2.0 license.
