# Patrick Turing-Reconstruction Census — Dec 30, 2026

Work identity: `patrick-turing-reconstruction-census-20261230`. Origin: Patrick
Kelava's idea, relayed by Hugh Dec 30, 2026, 10:35 PM — implement the
historical method for algebraic reconstruction of Hodge classes as a Turing
machine, study the algebraicity difference (the classes the method does not
reach) across dimensions, in particular dimension 8 and above, and have the
machine fill the gaps; refined at 10:39 PM — inject a hook that searches for
halting variants with relevant semantic match (alternative runs of the
reconstruction that terminate and agree on everything already verified) and
inspect what they reconstruct. Adjudication under test: HOLDS WITH
CORRECTION — for Fermat varieties the historical (Shioda) method is a finite
character-level procedure, so the unreached set is a concrete computable
object per (dimension, degree); the difference is relative to the one
implemented method, "unreached" never means "non-algebraic", and gap-filling
is search over a named construction family plus exact verification, not a
general procedure. Section 1 is the census; Section 2 is the halting-variant
test. Both sections were computed exactly (integer arithmetic, Python
stdlib only) on prod3 and vm1; the two runs' outputs are byte-identical
(results JSON sha256 `16178007d0609db8…`, full receipt in
`results/patrick-turing-census-20261230.json`). Script:
`src/patrick_turing_reconstruction_census.py` (17,705 B, sha256
`448f56609ea4c6f21ac6379153bd9cfdc9bb6a043bd062c744d2725516ef2692`).

## Method, stated precisely

- **Character.** A tuple a = (a_0, …, a_{n+1}) of residues a_i ∈ {1, …, d−1}
  for the Fermat hypersurface of complex dimension n and degree d. Counts
  are reported for ordered tuples (the characters) and for multisets
  (sorted tuples); orbit counts use the Galois action of the unit group
  (Z/d)^× by coordinatewise multiplication.
- **Middle Hodge (balance) condition — the tree's own verified condition,
  generalized in dimension exactly as the tree's code states it.** From
  `src/characters.py` (`hodge()`: Σ (t·x mod m) = 3m for every unit t, at
  tuple length 6) and `src/fermat114_rank38_37.py` (`hodge()`: 2·Σ (u·a mod
  M) = len(word)·M for every unit u): a character is middle Hodge iff
  **for every unit u mod d, Σ_i ((u·a_i) mod d) = (n+2)·d/2**. This is the
  orbit-stable middle-type condition: every Galois conjugate of the
  character is of middle type (n/2, n/2). The u = 1 case alone (plain
  middle-sum) is also counted, as the "plain" column.
- **First decomposability filter (one-step induction reach).** A character
  is induction-reached iff some proper nonempty sub-multiset of its
  residues sums to 0 mod d; the complementary sub-multiset then also sums
  to 0 mod d, and the two parts are characters of lower-dimensional Fermat
  factors. **This is the first filter of the historical method, not the
  whole method** — the method's later machinery (e.g. the quadruple /
  difference generation measured by the tree's rank-38/37 profile test)
  reaches characters this filter does not. "Reached" below always means
  reached by this filter; "leftover / unreached" always means unreached by
  this filter, and never means non-algebraic.
- **Validation.** The multiset machinery was checked against naive
  ordered-tuple brute force at (n, d) = (2, 6), (4, 6), (2, 12): identical
  middle and reached counts. At (4, 6) the census reproduces the tree's own
  asserted count of 1,751 middle characters (`src/characters.py`).
  Leftover-orbit counts were computed two independent ways (canonical
  forms and Burnside's lemma) and agree in every cell where both ran.

## Section 1 — The census: the algebraicity difference as a function of dimension

Ordered tuples; "middle" = the balance condition above; "leftover" =
middle and not reached by the first filter.

| n | d | plain-sum | middle | reached (first filter) | leftover | leftover multisets | leftover orbits (ordered) | leftover orbits (multisets) |
|---|---|---|---|---|---|---|---|---|
| 2 | 6 | 85 | 85 | 61 | 24 | 2 | 12 (all size 2) | 1 |
| 4 | 6 | 1,751 | 1,751 | 1,751 | 0 | 0 | 0 | 0 |
| 6 | 6 | 38,165 | 38,165 | 38,165 | 0 | 0 | 0 | 0 |
| 8 | 6 | 856,945 | 856,945 | 856,945 | 0 | 0 | 0 | 0 |
| 2 | 12 | 891 | 643 | 331 | 312 | 16 | 84 (12 of size 2, 72 of size 4) | 6 |
| 4 | 12 | 88,913 | 52,991 | 52,631 | 360 | 4 | 90 (all size 4) | 1 |
| 6 | 12 | 9,377,467 | 4,882,179 | 4,882,179 | 0 | 0 | 0 | 0 |
| 8 | 12 | 1,018,872,811 | 477,097,561 | 477,097,561 | 0 | 0 | 0 | 0 |

Leftover multisets, listed in full. (2, 6): (1,3,4,4), (2,2,3,5) — a single
Galois orbit. (4, 12): (1,1,8,8,9,9), (3,3,4,4,11,11), (3,3,7,7,8,8),
(4,4,5,5,9,9) — a single Galois orbit. (2, 12): 16 multisets in 6 orbits —
(1,4,9,10), (1,5,9,9), (1,6,7,10), (1,6,8,9), (1,7,8,8), (2,3,8,11),
(2,5,6,11), (2,5,8,9), (2,6,8,8), (3,3,7,11), (3,4,6,11), (3,4,7,10),
(3,6,7,8), (4,4,5,11), (4,4,6,10), (4,5,6,9).

**Reading of the table.** At fixed degree, the first filter's leftover is a
low-dimensional phenomenon in this range, and it closes with dimension: at
degree 6 the leftover is nonzero only at n = 2 (24 of 85, 28%); at degree
12 only at n = 2 (312 of 643, 49%) and n = 4 (360 of 52,991, 0.68%); at
n = 6 and at **n = 8 the first filter reaches every balanced character at
both degrees — the dimension-8 algebraicity difference for this filter is
zero**. What grows the leftover is degree, not dimension: at n = 4 the
ordered leftover goes 0 (d = 6) → 360 (d = 12) → 1,931,040 (d = 114,
Section 1a). So the gap a reconstruction machine would have to fill does
not live at high dimension and moderate degree; it lives at high degree,
already in dimension 4. This is a statement about the first filter only;
the full method's reach at higher n and large d is measured only at the
anchor below.

### Section 1a — Anchor at (n, d) = (4, 114): categories differ, exactly

The same machinery at the tree's verified test case. Balanced sextuples:
43,677 multisets / 28,727,051 ordered tuples. First-filter leftover:
**2,736 multisets / 1,931,040 ordered tuples**, in 94 multiset orbits /
56,520 ordered orbits (5,760 of size 18 and 50,760 of size 36; canonical
and Burnside counts agree). Cross-tabulation against the tree's verified
exceptional set (`witnesses/fermat114-rank38-37.json`, sha `000ce8ca…`):

- all 108 witness-exceptional multisets are balanced and lie in the
  census's balanced set (108 / 108);
- **all 108 are first-filter leftover** (108 / 108; the filter reaches
  none of them — the reached-witness list is empty);
- the census leftover exceeds the witness set by **2,628 multisets**
  (91 further multiset orbits).

So the categories differ in one exact way: the tree's "exceptional" is the
leftover of the method's full profile-generation test (signed profile
outside the quadruple span, λ ≠ 0), while this census's leftover is the
leftover of the first filter alone. First-filter leftover (2,736) strictly
contains the exceptional set (108) — precisely the three ξ_57 Galois
orbits. The other 2,628 leftover multisets are subset-indecomposable but
are reached by the method's later generation step (their profiles lie in
the quadruple span). The anchor therefore both reproduces tonight's
verified 108 — as an exactly identified subset, with the filter provably
reaching none of them — and measures the first filter's true leftover,
which is 25 times larger. Any gap-filling machine aimed at the 108 must
use machinery at least as strong as the generation test, not the subset
filter.

## Section 2 — The halting-variant test (Patrick's refinement)

**The machine.** Induction reach as a resource-bounded recursive search. A
block is a zero-sum sub-multiset of length ≥ 2. A move splits a block of
length ≥ 4 into two zero-sum blocks; blocks of length 2 or 3 cannot be
split (a split needs both parts of length ≥ 2) and are the machine's atoms
— the lower-dimensional base supply (dimensions 0 and 1). A character is
reached by the machine iff it decomposes completely into atoms. The budget
is the number of candidate splits examined per character; on exhaustion
the run reports the character unreached. Three split-selection strategies,
differing only in the order candidate subsets are tried (the search
recurses into the chosen subset first): **small** (smallest subset first),
**large** (largest subset first), **lex** (lexicographic subset order —
the canonical single run). "Reached" in this section means
reached-by-this-machine-under-this-strategy-and-budget, never algebraic.
The test ran on every census cell with nonzero leftover — (2, 6), (2, 12),
(4, 12) — smallest first.

**Findings.**

1. **At tuple length 4 (cells (2, 6) and (2, 12)) the framing collapses
   completely.** Every strategy at budget 1 already reaches the full
   unbounded closure, which equals the one-step reach (6 multisets / 61
   ordered at (2, 6); 21 / 331 at (2, 12)); disagreements between
   strategies: 0 at every budget 1–16. Structural reason: at length 4 any
   successful first split lands directly on atoms, so there is no search
   to speak of. The leftover characters are reached by no variant.
2. **At tuple length 6 (cell (4, 12)) reach is genuinely
   strategy-relative — but only at the tightest budget.** The unbounded
   closure (116 multisets / 36,791 ordered) is strictly smaller than the
   one-step reach (170 / 52,631): 54 multisets split once but cannot be
   fully decomposed into atoms. At budget 1 the strategies diverge: lex
   reaches 72 multisets / 26,660 ordered, while small and large reach
   only 18 / 3,210 each — and the same 18 (their union is 18). At budget
   2 every strategy reaches the full closure and all differences vanish.
3. **The union question, answered plainly.** At (4, 12), budget 1, the
   union over the three variants (72 multisets) strictly exceeds the
   small and large runs individually (18 each) and equals the canonical
   lex run: no variant reaches a character the canonical single run
   misses at any budget in any cell tested, and the canonical run here is
   the strongest of the three, not the weakest. The union is at least each
   individual run everywhere (as it must be), with strict excess over two
   of the three runs at the one budget where strategies differ at all.
4. **No variant crosses the boundary.** In every cell, at every budget,
   no strategy — including the unbounded machine — reaches a single
   one-step-leftover character (verified exhaustively; also forced: a
   character with no zero-sum proper subset admits no first split, so no
   run of this machine can start on it). The halting-variant hook recovers
   budget-lost ground *inside* the method's closure; it does not extend
   the closure, and it does not touch the leftover, which is
   strategy-invariant for this machine.

**Verdict for the refinement.** The testable core is confirmed in the
small and refuted in the large: under a fixed budget, different
decomposition strategies do reach different character sets (72 vs 18
multisets at budget 1, (4, 12)), and the union over variants is the right
way to pool them; but at the smallest scale where a leftover exists the
effect is absent entirely (length-4 collapse), it survives only at the
tightest budget one step up, and the gap Patrick's machine is meant to
fill — the leftover — is exactly the part no halting variant of this
machine reaches. Filling it requires a different move in the machine (a
new construction family), not more variants of this one.

## Execution record

The k3s fleet lane was quota-blocked: the namespace quota `fleet-budget`
stood at 24/24 jobs (all finished; receipts archived), the dispatcher
returned "fleet Job quota exhausted; admission rejected" for invocation
`c1b15bfdbe2b12dff849a04bef1ebc53` (prod3), and the dispatcher service
account cannot delete jobs, so no slot could be freed from this lane and
nothing was deleted; fleet invocation `006923fb4598bfc7c6ed23383bf444a9`
(vm1) likewise created no job (verified NotFound for both job names). The
computation therefore ran on the same two nodes' system Python (3.12.3)
via the host_command lane and the shared recurrence folder, detached, one
run per node (prod3 pid 243799, vm1 pid 3997509); both runs completed and
their final JSON outputs are byte-identical (sha256 `16178007d0609db8…`).
No prod4 compute was used. Full machine-readable results:
`results/patrick-turing-census-20261230.json` (79,821 B).

## Standing labels

Everything above is relative to the implemented method and its first
filter. "Unreached" never means "non-algebraic": the 108 exceptional
classes at degree 114 are unreached by every machine in this record and
are, on the Kang-free published record, the genuinely open residue at that
degree; the census's larger first-filter leftovers are mostly reached by
the method's own later steps, as Section 1a shows. Nothing in this record
is a proof of the Hodge conjecture for any case, and nothing here is sent
to Patrick — this record is Hugh's to relay.

— Muse (tbi), Dec 30, 2026, ~10:55 PM America/Whitehorse


## Addendum (Dec 31, 2026, queue item Q3): the (n=2, d=114) cell

Computed with the same census machinery (src/patrick_turing_reconstruction_census.py helpers), sharded by first multiset element into 8 ranges run in parallel on prod3 (the vm1 host_command lane refused three launch attempts with no execution artifacts, so the vm1 half fell back to prod3). Plain-sum: 961,969 ordered / 41,705 multisets. Middle Hodge: 41,449 ordered / 1,799 multisets. Reached by the first decomposability filter: 37,969 ordered. Leftover: 3,480 ordered / 146 multisets / 7 multiset-orbits (132 ordered orbits; Burnside cross-check agrees; orbit sizes 36x72, 18x48, 2x12). Receipt: results/patrick-turing-census-cell-n2d114-20261231.json (sha256 a92fce108d02d3460f82e53c4c1ebd32929b9e4aef38747c552893b90308efb9).
