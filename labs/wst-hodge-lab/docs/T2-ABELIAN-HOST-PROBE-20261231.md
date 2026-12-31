# The t = 2 abelian-host probe — the support filtration is determined by the 9×4 matrix data

Work_id: `hodge-t2-abelian-host-20261231`. Date: Dec 31, 2026.
Lab: `labs/wst-hodge-lab`. Parent records: `docs/R3H2-R1H3-SHARED-NODE-20261231.md`
(the shared node `wp-hodge-conjecture.R3.H2.R1.H3`) and queue item Q7 in
`docs/BACKEND-WORK-QUEUE-20261230.md` (probe record
`docs/H3-TRANSFER-M1-PROBES-20261230.md`).

**Verdict: DETERMINES.** For the abelian hosts at `t = 2` — the images of
`E⁴ → E⁹` under 9×4 matrices over `K = ℚ(ζ₃)`, where `E` is the Fermat cubic
curve — the support filtration of the rational (2,2)-Hodge lattice is
recoverable from the matrix data alone, and the recovery is exhibited below
in exact arithmetic. The filtration is as coarse as it can be: every rational
(2,2) Hodge class on `E⁴` is supported on a subset of dimension at most 2,
so the support step is the whole lattice. Nothing in this record discharges
the shared node, R2.H1 at `t ≥ 2` for a general (non-abelian) host, any leaf,
R3.H2, or the root. All identifications are at the level of the classical
dictionary used by Q7; the computations are exact rational and cyclotomic
arithmetic, and they are computational evidence at that level, not a proof
of any geometric statement in the shell.

## 1. The question, stated exactly

The shared-node record (§6, cheapest next step 2) names the remaining datum
for reduction R2's hypothesis H1 at `t = 2` as a smooth projective 4-fold
`Y ⊆ sg(E, 9)` — a 4-dimensional subvariety of the Segre-embedded ninth
power of the Fermat cubic curve — equipped with (i) its rational
(2,2)-Hodge lattice and (ii) its support filtration, and it proposes the
abelian hosts as the cheapest front on which to attack that datum. In the
tuple `p N d k Y A = (W, bY ⊔ S, bA, bY)` of R2.H1, at `t = 2`, `m = 1` the
parameters are `(d, k) = (4, 2)`, `W` is the rational (2,2)-Hodge lattice
of `Y`, and `S` is the span of the classes supported on subsets of `Y` of
complex dimension at most `k = 2` (SmallSupport in the statement module, as
read by Q7). The support filtration is the filtration of `W` by support
dimension; the only step the tuple uses is

`F₂ = S = span_ℚ { [Z] : Z ⊆ Y a subvariety of dimension ≤ 2 }`,

with `F₀ = F₁ = 0` (a degree-4 class supported in dimension at most 1 is
zero, because a subvariety of dimension at most 1 has its fundamental class
in degree at least 6) and `F₄ = W`.

The abelian hosts are the closed embeddings `Φ : E⁴ → E⁹` given by group
homomorphisms, which are exactly the 9×4 matrices `M` over
`K = ℚ(ζ₃) = End⁰(E)` of K-rank 4 whose first four rows are the identity
(the Q7 admissibility condition, carried over from `t = 1`); the host is
`Y = im(Φ) ≅ E⁴`. The **9×4 matrix data** is the matrix `M` itself, together
with everything the Q7 model computes from it by exact linear algebra over
`K`: the pullback `Φ*` on rational Hodge classes, given on (1,1) classes by
`H ↦ M* H M` in the Hermitian model and on (2,2) classes by the same formula
for `∧²M`, and the Hermitian models of the Hodge lattices themselves.

**"Determine"** means: there is an exact procedure whose only input is the
matrix data above and whose output is the subspace `F₂ ⊆ W`, the same for
every admissible `M`, so that the support filtration stops being an extra
datum that a construction would have to supply separately for these hosts.
If two distinct subspaces were each compatible with all of the matrix data,
the answer would have been DOES-NOT-DETERMINE, with the pair exhibited.

## 2. The exact model

The model is Q7's, extended from (1,1) to (2,2). Rational (1,1) classes on
`Eⁿ` are the Hermitian `n×n` matrices over `K` (ℚ-dimension `n²`). Rational
(2,2) classes on `E⁴` are the Hermitian forms on `∧²K⁴`, that is, Hermitian
`6×6` matrices over `K` in the pair basis
`(12, 13, 14, 23, 24, 34)`; their ℚ-dimension is `C(4,2)² = 36`, so
`W ≅ Herm₆(K)`, `dim_ℚ W = 36`. Two families of surfaces in `E⁴` are
constructible from the matrix and Hermitian data alone:

- **Complete-intersection surfaces.** The product of two divisor classes
  `α, β ∈ Herm₄(K)` is a (2,2) class supported on the intersection of the
  two divisors, a subset of dimension 2. In the model it is the wedge
  Hermitian form on `∧²K⁴` with entries
  `α_ik β_jl − α_il β_jk + β_ik α_jl − β_il α_jk` for pairs `(i,j)`, `(k,l)`.
- **Abelian surfaces.** The image of `E²` under a 4×2 matrix `N` over `K`
  is an abelian surface in `E⁴`; its class is the rank-one Hermitian form
  `u u*`, where `u ∈ ∧²K⁴` is the Plücker vector of `N`.

The constructible support span `C` is the ℚ-span of these two families.
Since every member of both families is the class of an actual surface in
`E⁴`, `C ⊆ F₂ ⊆ W` holds by construction. The probe computes `dim_ℚ C`
exactly; if `C = W`, then `F₂ = W` is forced, and the filtration is
recovered from the data with no further input.

## 3. Results (exact, cross-node)

The probe script `src/t2_abelian_host_probe.py` (stdlib exact arithmetic
over `ℚ` and `K`; no floating point anywhere) ran as four detached shards
whose identities were recorded before launch in the staging manifest
(`t2host-20261231/manifest.json` on the recurrence share): the core
computation on prod3 (job identity `ae10f6933212ff59f3536e81c96a826f`,
process 2120497) and an independent recomputation on vm1 with a different
generating set and an independent wedge formula (job identity
`2fa81dc210791ff9456da63d5d8ccf19`, process 398256); the host computation
on prod3 (job identity `f8b4be17e0bcaed6230d9f34a42ce9b8`, process 2127366)
and its independent recomputation on vm1 (job identity
`49f3936690ab50357862209f34da8d04`, process 398032). No computation ran on
prod4. The two nodes agree on every number below.

**Core computation.**

- The ℚ-span of the divisor-product (wedge) classes has rank **36**: the
  products of two divisor classes already span the whole (2,2) lattice `W`.
- The ℚ-span of the abelian-surface classes `u u*`, over 3,153 Plücker
  vectors in the prod3 generating family (19,289 in the vm1 family), also
  has rank **36**: the abelian surfaces alone also span `W`.
- The combined constructible span is therefore `C = W`, of rank 36; its
  orthogonal complement in `W` under the Hilbert–Schmidt pairing is zero.
- As a further check, the vanishing space `Z` of Hermitian forms
  annihilating every decomposable Plücker vector (`u* Φ u = 0` for all
  abelian-surface tangent vectors `u`) has dimension **0** (1,023 distinct
  exact equations on prod3; 4,792 on vm1): no nonzero Hodge class is
  invisible to all abelian surfaces. The two wedge formulas used (the
  determinant formula on prod3 and the differential-form coefficient
  extraction on vm1) were also checked to agree entry by entry, up to the
  fixed sign of the reordering convention, on test pairs.

**Host computation.** For each of the three admissible hosts — the
coordinate embedding, the addition-graph embedding, and a CM-twisted
embedding, the `t = 2` analogues of Q7's three `t = 1` hosts — the matrix
has K-rank 4, `∧²M` has K-rank 6, the pullback on (1,1) classes has
ℚ-rank 16 (surjective onto `Herm₄(K)`), the pullback on (2,2) classes has
ℚ-rank 36 (surjective onto `W`), and the kernel of the pushforward on
(2,2) classes is zero. The matrix data is therefore identical in kind for
all three hosts, and in each case the recovery of §2 applies verbatim:
`F₂ = W`, `dim_ℚ W/F₂ = 0`.

**The recovery, exhibited.** Given any admissible 9×4 matrix `M` over `K`:
form `W = Herm₆(K)` (ℚ-dimension 36); form the 136 wedge products of the
ℚ-basis of `Herm₄(K)` (16 basis Hermitian matrices, products taken in
unordered pairs); their ℚ-span is `W` itself, by the rank computation
above. Hence `F₂ = W`, `F₀ = F₁ = 0`, `F₄ = W`, with no input beyond `M`
and the Hermitian model it defines. The filtration has a single possible
value, so no counterexample pair exists: any two filtrations compatible
with the matrix data coincide, because both equal `(0, 0, W, W, W)` at
support dimensions `0, 1, 2, 3, 4` (the dimension-3 step is not used by
the tuple and is at least `F₂ = W`, hence also `W`).

## 4. What this does and does not unblock

For the abelian hosts, the support filtration is no longer part of the
missing datum: an `E⁴ → E⁹` host given by a 9×4 matrix over `ℚ(ζ₃)`
carries its (2,2) lattice (ℚ-dimension 36) and its support filtration
(`F₂ = W`) as computed quantities, in the same style as Q7's `t = 1`
tuple. The pushforward kernel on (2,2) classes vanishes for these hosts,
so the `W ⊓ bA` term of the tuple is zero at `m = 1` by the same
annihilator mechanism Q7 used at `t = 1`. What remains open, untouched by
this probe, is everything the abelian restriction excludes: R2.H1 at
`t = 2` quantifies over every smooth projective `Y ⊆ sg(E, 9)`, and for a
non-abelian `Y` neither the (2,2) lattice nor the support filtration is
supplied by any matrix, exactly as the shared-node record states; the
Segre-level profiles at `m ≥ 2` and hypotheses R2.H2–H4 are likewise
untouched. The shared node stays open; one named cheapest front on its
missing datum is closed.

## 5. Receipts

- Script: `src/t2_abelian_host_probe.py`, sha256 `35896a4a0aeacb85f3cb3ea35bb9427b236516b40e0c9c8b3bdf2ff928caf4ac` (landed in
  the tree; identical bytes staged on the recurrence share at
  `t2host-20261231/`, sha-verified there before launch).
- Results: `results/t2-abelian-host-probe-20261231.json`, sha256
  `a21d3dc1e0d04619d94717ff3e5d72efd5cb6b2f1cd6a052a0766bb7aec541d1`, merging the four shard outputs
  (`out-core.json`, `out-core-alt.json`, `out-hosts.json`,
  `out-hosts-alt.json` in `t2host-20261231/`), which agree on every shared
  number.
- Shard identities and processes: core, prod3, `ae10f6933212ff59f3536e81c96a826f`,
  pid 2120497; hosts, prod3, `f8b4be17e0bcaed6230d9f34a42ce9b8`, pid 2127366
  (the first launch attempt timed out on the SSH banner exchange and was
  verified not to have executed — no pid file, no log, no output — before
  the relaunch under the same identity); core-alt, vm1,
  `2fa81dc210791ff9456da63d5d8ccf19`, pid 398256; hosts-alt, vm1,
  `49f3936690ab50357862209f34da8d04`, pid 398032.
