# WCAS crosslab note — attack on W7's two hypotheses (H1 Bridge / H2 RemainingCycles)

Date: 2026-12-31 (America/Whitehorse). Work identity:
`collatz-w7-wcas-bridge-20261231`. Lab served: WST Collatz lab.
Full record: `labs/wst-collatz-lab/docs/LTS-W7-WCAS-ATTACK-20261231.md`
(sha256 `363bf85ef2818e2d1e830afdc53794e5d5c15b19fa5b09dda638d10711700a87`).
Directed by Hugh, Dec 31, 2026, 9:20 AM ("cant you use wcas to go
further on those"). MIT, (c) Us / TBI.

## Targets (exact statements in the full record)

W7 (`labs/wst-collatz-lab/lean/desk/W7R1H2Reduction.lean`, sha
`89f48291…`) reduces the LeftToSolve cycle step
`CollatzConjecture.collatz_conjecture.R1.H2` to two hypotheses:
`H1` — every positive periodic point of the unaccelerated map has an
odd point on its cycle that is a return point of a single accelerated
word; `H2` — every odd return point of a non-all-ones word equals 1.

## Signature matching (corpus queried first)

`query_index.py --corpus wcas-crosslab` (cycle / return-point /
fixed-point query): hits were descent-side `a_prev_eq1` segment
notes only. Grep of this store: `RemainingCycles` absent,
`BridgeHypothesis` only in Collatz-lab W7 docs. **No atlas match, no
transport for either hypothesis.** Partial matches, all
descent-side instruments with a statement mismatch for cycles:
PeriodicBlocks (affine §7 exclusion, same `(P, D, S)` signature,
non-descending blocks), W4 displacement gates + G2 census
(first-crossing words), inverse-branch gate (least-non-descender
prefixes), P2 cutoff windows (descent failures). W7's own proved
`blockReturns_fixed_point` supplies H2's form reduction:
return point `x = S / (2 ^ A − 3 ^ k)`, `2 ^ A > 3 ^ k` forced.

## Verdicts

**H1 — REDUCED, reduction QUALIFIED.** New module
`labs/wst-collatz-lab/lean-modular/CollatzModular/W7BridgeLemmas.lean`
(sha256 `9892791c1c69b8b05311df776f609d753016a002a8d3cf744002857f7a99bf0d`):
`exists_odd_iterate` (odd point on every positive periodic orbit —
discharged), `exists_iterate_back` (same-cycle reachability —
discharged), `block_identity` (closed form for the relational block
form `BlockEq`), and the capstone `bridge_of_block_decomp`: H1
follows from the single named remainder `hC` (block decomposition
of a periodic orbit at an odd point, in `BlockEq` form). Fleet Lean
`wst-lean:v4.35.0` on prod3: compile rc 0; axioms exactly the
standard set (`propext`, `Classical.choice`, `Quot.sound`;
`block_identity` needs `propext` only); sorryAx absent; no
native_decide. Receipts: recurrence share
`w7-wcas-probe-20261231/` (`w7bridge3.out`, `w7audit2.out`). Root
`CollatzModular.lean` import wiring + chain recompile still owed.
Missing for `hC`: the odd-subsequence collection induction over a
periodic orbit — elementary, no new mathematics (construction in
the full record).

**H2 — NARROWED (exact enumeration at range).** Exact probe on
prod3 (pid 2670624, rc 0; script sha256
`256a6f85639a48fa680a5c0b8f44574b0bc343d8720db82f853599136a8e4d6e`,
log in `w7-wcas-probe-20261231/probe.log`): 5,537,208 words across
three boxes (k ≤ 10, A ≤ 21; k ≤ 13, witnesses ≤ 3; k ≤ 20,
witnesses ≤ 2) plus length-1 (a ≤ 300) and length-2 (a, b ≤ 200)
sweeps and the family `[2]^k` to k = 60. The only words with
`2 ^ A − 3 ^ k ∣ wordOffset w` are exactly `[2]^k`, quotient
exactly 1 — in range the return equation has no nontrivial
candidate at all. Computational evidence at range, not proof;
consistent with the classical literature (Steiner 1977; Simons
2005; Simons–de Weger 2005, no m-cycles for m ≤ 68), which covers
more range than the boxes. Full discharge is OBSTRUCTED by the
named missing witness: a general divisibility exclusion for
return words — the no-nontrivial-cycles theorem in return-equation
form. Supporting probe results: cycle census of starts
1..200,000 reaches the unique cycle {1, 2, 4}; the block closed
form held on 50,000 genuine-orbit checks, 0 failures; genuine
return hits exactly `(1, [2]^k)`.

## Feed to the atlas

Typed signatures recorded: H1 = (periodic orbit) → (odd point,
return word, same-cycle pair of iterates); discharged components
A (odd point) and B (reachability) are reusable for any future
cycle-side step. H2 = return-equation divisibility
`d = 2 ^ A − 3 ^ k ∣ S`; its candidate space in range is the
singleton trivial family — any future cycle claim in this programme
must first pass this divisibility filter.
