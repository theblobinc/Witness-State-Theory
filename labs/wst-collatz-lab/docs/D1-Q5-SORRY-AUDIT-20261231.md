# D1 Q5 sorry-token watch item — static resolution (Dec 31, 2026)

Work id: `collatz-d1-q5-sorry-audit-20261231`. Lane discipline: read-only with
respect to the running D1 port queue — no staged or ported file was edited, no
compile was launched, and the queue's build directory was not touched. All
analysis is static: the staged sources in `lean/valbuena-port/src/`, the
harness import graph (recurrence share `d1-port-20261231/graph.json`, sha256
`607b5ae357e46eacd43dc354202c9eaa74bc2d05f2da65d9838a7574a248b186`), and
`lean/valbuena-port/STATUS.json` (generated 2026-12-31T21:06:50Z).

## 1. The sorry-bearing module and declaration

Exactly one staged module carries a `sorry` token:

- Module `FormalConjectures.Wikipedia.CollatzConjecture`, file
  `lean/valbuena-port/src/formal-basins-native/source/FormalConjectures/Wikipedia/CollatzConjecture.lean`,
  source sha256 `cc45c97c70147327f010caf8d827ad1eb5030ed5686872330188a13a3f6971c8`,
  dependency layer 1, port status COMPILED (vm1, 2026-12-31T20:51:35Z).
- The sorry-bearing declaration is the theorem
  `CollatzConjecture.collatz_conjecture` (file lines 54–55): the canonical
  Collatz statement, proved `by sorry`. Its only attributes are
  `@[category research open, AMS 11 37]` — it is not a simp lemma, not an
  instance, and not a class projection.
- The same file's other declaration, the definition
  `CollatzConjecture.collatzStep` (line 44), is sorry-free. This distinction
  is the whole question: the file is imported for its definition, and the
  audit below shows the theorem is never used.

## 2. The two importing Basic modules — what they actually reference

The import graph gives exactly two direct dependents of the sorry module in
the entire 1,530-module scope, matching the launch record:

- `Erdos1135.Basic` (layer 2, COMPILED prod3 2026-12-31T20:51:51Z, source
  sha256 `cf8f99310847c1e3aeb4019a1dee229e5c437f0619495ac2818f3af8139a9d99`)
- `Erdos1135SecondScale.Basic` (layer 2, COMPILED prod3 2026-12-31T20:52:12Z,
  source sha256 `0f479b3dfa1146595b6458dc79e40e01665b79a826685a0dda497bc2a7d59bb5`)

Read in full, each Basic module references exactly one declaration from the
sorry module: `CollatzConjecture.collatzStep`, bound as the local abbreviation
`collatzStep`. Each then states the Collatz proposition independently as its
own definition `collatzProp` (a `Prop` built from the local `collatzStep`),
with `collatzProp_def` proved by `rfl`. Neither module names
`CollatzConjecture.collatz_conjecture` anywhere.

## 3. Import-graph reachability (necessary, not sufficient)

The entry-point module is `OrdinaryPredecessorPolynomialFloor`
(`formal-periodic-census/source/OrdinaryPredecessorPolynomialFloor.lean`,
layer 121, port status PENDING). Its transitive in-scope import closure
contains 1,494 of the 1,530 staged modules, and it DOES include the sorry
module — module-level reachability is therefore positive, via (shortest
paths):

- Entry → ActualBasinPolynomialFloor → ActualBasinPeriodicMean →
  BasinAdjacentVariation → BasinIndicatorTransport →
  NativeWeightedPassageComparison → NativeTaoProbabilityBridge →
  Erdos1135.Tao.Section3 → Erdos1135.Tao.ThresholdAssembly →
  Erdos1135.Tao.Statement → Erdos1135.Basic →
  FormalConjectures.Wikipedia.CollatzConjecture (12 modules).
- The same closure also reaches `Erdos1135SecondScale.Basic` (path length
  20) and hence the sorry module a second way.

In total 866 staged modules transitively import the sorry module. So the
watch item could not be cleared at module level; it turns entirely on
declaration-level usage, which is §4.

## 4. Declaration-level reference scan (the deciding evidence)

Method: a complete textual scan of all 1,530 staged source files for the
sorry-bearing declaration's name and for every qualified reference into its
namespace.

- The identifier `collatz_conjecture` occurs exactly ONCE in the entire
  staged scope: its own declaration line (line 54 of the sorry module). No
  file — in the entry closure or anywhere else — references
  `CollatzConjecture.collatz_conjecture`, by qualified name, by unqualified
  name under an `open`, or by any other textual route.
- Every qualified reference `CollatzConjecture.<name>` in the scope (18 hits
  across 6 modules: the two Basics, `Erdos1135.CollatzStep`,
  `Erdos1135.Parity`, and their SecondScale counterparts) names
  `CollatzConjecture.collatzStep` — the sorry-free definition — and nothing
  else.
- `collatzProp` (the Basics' own restated proposition) occurs only inside
  the two Basic modules themselves; no downstream module even consumes the
  restated proposition, let alone the sorry theorem. The `type_of%` wrapper
  the Basic doc comments mention appears in no staged file as code (the two
  hits are the doc comments themselves).

## 5. Complete sorry / admit / axiom inventory of the staged scope

Verified by direct scan of all 1,530 staged sources (not taken from the
launch record), and in agreement with the harness graph's census flags:

- `sorry` tokens: exactly 1 — line 55 of
  `FormalConjectures/Wikipedia/CollatzConjecture.lean`, the declaration in
  §1. No other staged file contains the token.
- `admit` tokens: 2 hits, both the English verb "admit" inside doc comments
  in `Erdos1135.Tao.Renewal.Prop78Case3EventualScale` and its SecondScale
  counterpart ("…packet and depth cutoff admit one source-independent…").
  Neither is the `admit` tactic; there is no tactic `admit` in the scope.
- Custom `axiom` declarations: 0. A scan for declaration-position `axiom`
  across all 1,530 files returns nothing, and the graph census flags
  `axiom_decl` false for every module. The launch record's claim on this
  point is confirmed.
- `sorryAx` mentions: 0.

## 6. Verdict

**CLEAN — at the source/declaration-reference level.** The sorry-bearing
declaration `CollatzConjecture.collatz_conjecture` sits inside the entry
point's module-import closure, but it is referenced by no declaration in the
staged scope: the only cross-module use of its home module is of the
sorry-free `collatzStep` definition, through the two Basic modules. On this
evidence no theorem in the entry closure — indeed no theorem anywhere in
the 1,530-file port scope — can carry a source-level dependence on the
sorry-bearing declaration, so nothing in the closure rests on it.

Evidence level, stated precisely: this is a complete static scan of the
staged sources plus the harness import graph. It is the strongest evidence
available before compilation, and it is not the Q5 axiom audit itself. What
remains for Q5 proper is the environment-level confirmation — `#print
axioms` on the entry point's theorems once the entry point compiles —
which cannot exist yet: at the STATUS snapshot used here the entry point
is PENDING, and of its 1,494-module closure 126 modules are COMPILED,
1,117 PENDING, 227 BLOCKED-DEP, and 24 FAILED. That audit stays on the Q5
list as the definitive receipt; this record resolves the watch item's
question (does any closure depend on the sorry-bearing declaration?) at
the static level, and the audit is expected to confirm, not to discover.

## 7. Q5 watch-item entry for QUALIFICATION.md (recorded here)

The fix-pass lane (`collatz-d1-port-fixpass-20261231`) is the live writer
of `lean/valbuena-port/QUALIFICATION.md` in this window, so — per the
lane instruction — the Q5 entry is recorded here rather than appended
into that file concurrently. Entry text:

> Q5 watch item (sorry token) — statically resolved Dec 31, 2026, verdict
> CLEAN at source/declaration level: the sole sorry in scope is
> `CollatzConjecture.collatz_conjecture` in
> `FormalConjectures.Wikipedia.CollatzConjecture`; it is inside the entry
> closure's import graph (via both Basic modules) but referenced by no
> declaration in the 1,530-file scope — the Basics and all downstream
> modules use only the sorry-free `CollatzConjecture.collatzStep`. Full
> inventory and evidence: `docs/D1-Q5-SORRY-AUDIT-20261231.md`. The
> entry-point `#print axioms` audit remains the definitive Q5 receipt
> once the entry point compiles.
