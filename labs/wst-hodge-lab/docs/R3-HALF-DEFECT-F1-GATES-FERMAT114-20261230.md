# Transfer-specific half-defect — Fermat-114 finite gates analysis

Work_id: `half-defect-f1-gates-20261230`. Date: Dec 30, 2026.
Scope: exact finite analysis and precise statement only. The general
geometric proof of the transfer-specific half-defect bound is the peer
session's priority-2 lane and is NOT attempted here. Nothing in this
record discharges H1, any leaf, R3.H2, or the root.

Background. The finite certificate in
`docs/R3-HALF-DEFECT-FINITE-CERTIFICATE-20261230.md` was withdrawn
(correction appended to that doc, work_id
`r3-h1-index-rank-margin-audit-verify-20261230`) after the peer's
dimensional objection in `docs/R3-H1-INDEX-RANK-MARGIN-AUDIT-20261230.md`
(sha256 `c188816572b988dadd52e6f678224f7b7f0a93e4edcac46a220f5286140589a1`)
proved correct. The verified replacement target, restated in the
correction and used throughout below, is: with h_m, f_m, c_m as in §1,

    2 f_m < h_m − c_m   on the transferred host,

where h_m − c_m = Σ_{l=1}^m C(m,l)·(2^l − C(l,⌊l/2⌋))·u_{m−l} is an
exact identity (re-verified symbolically over ℤ for m = 1..6 in this
run; §3), with finite gates m=1: h_1 − c_1 = 1, m=2: h_2 − c_2 =
2(h_1 − 1), m=3: h_3 − c_3 = 3h_2 − 6h_1 + 5, and f_1 = 0 standing as a
geometric REQUIREMENT (its Lefschetz-(1,1) justification in the
classical case is the audit's claim, recorded as a peer claim in §4).

## 1. Definitions (from the imported reduction, read at source)

Source: `upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean`,
def H1. For a host Y ⊆ A and degree parameters (d, k), p returns the
tuple (W, bY ⊔ S, bA, bY) of ℚ-submodules of the chain group
C = Chain (2k) (HSpace N), where: bZ is the span of boundaries of
chains in Z; S is the span of cycles supported on small-support
subsets Z ⊆ Y (SmallSupport N k Z); W is the span of smooth cycles on
Y annihilated by every off-diagonal period test. With E the Fermat
cubic curve, A = sg(E, 4t+1) its Segre power, Y ⊆ A smooth projective
of dimension 2t, and z(m) = p at the m-th Segre powers with degree
parameters (2mt, mt):

- h_m = finrank_ℚ of (z m).1 = W^m mapped into the quotient by
  (z m).2.2.2 = bY — classically, the middle rational Hodge dimension
  of Y^m (dictionary per `docs/R3-HALF-DEFECT-BOUND-20261230.md` §1).
- f_m = finrank_ℚ of ((z m).1 ⊓ (z m).2.2.1) = W^m ⊓ bA mapped into
  the quotient by (z m).2.1 = bY ⊔ S — the relative defect: the part
  of W^m that bounds in the ambient power, modulo boundaries and
  small-support cycles on Y^m.
- c_m = Σ_{l=0}^m C(m,l)·C(l,⌊l/2⌋)·u_{m−l}, where u : ℕ → ℕ is a
  natural-number sequence satisfying h_j = Σ_{l=0}^j C(j,l)·2^l·u_{j−l}
  for all j (u is uniquely determined by h, triangularly; u_0 = 1
  since h_0 = 1 by definition).

H1 asserts: for every t > 0 and every such Y, some m > 0 has
2 f_m + c_m < h_m for every admissible u.

## 2. Item 1 — h_1 and f_1 for the Fermat-114 host

### 2.1 The transferred host (H1's actual subject): NOT DETERMINED

h_m and f_m are ranks of a specific chain tuple z(m). The Fermat-114
material in this tree — character projectors, the 108-dimensional
selected subspace, the orbit data
(`docs/FERMAT-114-RATIONAL-CHARACTER-PROJECTOR-20261230.md`,
`docs/FERMAT-114-DUO-PROJECTION-CYCLIC-SEED-20261230.md`,
`docs/FERMAT-114-CHARACTER-PROJECTOR-ADJUDICATION-20261230.md`,
`witnesses/fermat114-rank38-37.json`) — describes the SOURCE fourfold
X (the Fermat hypersurface of degree 114 in ℙ^5) and a hypothetical
missing class on it. It does not contain a transferred host.

**Named missing datum.** The H3 transfer applied to the Fermat-114
exceptional class: a specific pair (t, Y ⊆ E^{4t+1}) together with
the m = 1 chain tuple (W, bY ⊔ S, bA, bY) of that host — equivalently
the four finranks and the rank of the image of W ⊓ bA in the quotient
by bY ⊔ S. No document, STATE entry, or result file in this tree
records a transferred host for the Fermat-114 class, nor the value of
t the transfer would use for this source. Until that datum exists,
h_1 and f_1 of the transferred host are undetermined — not zero, not
positive: undetermined. This is the precise input the peer's
priority-2 proof attempt must produce or circumvent.

### 2.2 Source-side instantiation (the only one the tree data supports)

Instantiating the same formal quantities on the source fourfold X
itself, with ambient ℙ^5, under the classical dictionary — flagged
inputs: (i) h_m = middle rational Hodge dimension of X^m;
(ii) at m = 1, the bA-part of W is the primitive part, because
H_4(ℙ^5; ℚ) is one-dimensional and detected by degree, a (2,2) class
bounds in ℙ^5 iff it is primitive, and the hyperplane class h² has
degree 114 ≠ 0; (iii) S is read as the decomposable span in Shioda's
sense (classes supported on coordinate sub-products), the only
non-vacuous reading aligned with the shell's factor-support notion.
All identifications are at the level of homology classes, under the
chain-to-homology dictionary the bound record itself flags as an
input. Exact computation (script and receipts in §5; cross-node
byte-identical):

Character counts for X (ordered characters a ∈ {1,…,113}^6, type
(p, 4−p) iff Σa_i = 114(p+1)):

- N_0 = 140,364,532, N_1 = 3,924,125,688, N_2 = 10,133,754,233, N_3 = 3,924,125,688, N_4 = 140,364,532
  (total-tuple check: Σ over all sums = 113^6, verified).

Exceptional census: a (2,2) character is decomposable iff some proper
nonempty subset of its entries sums to 0 mod 114; given the total
342 = 3·114, subset sizes 1 and 5 are impossible and size 4 is
complementary to size 2, so the census checks pair sums (= 114) and
triple sums (= 114 or 228). Exact result:

- Exceptional (indecomposable) (2,2) characters: **7,902,284,022**;
  decomposable: 2,231,470,211.
- The lab's selected 108 characters (3 Galois orbits of 36 from the
  representatives (1,7,78,79,86,91), (1,13,43,72,103,110),
  (1,13,43,80,102,103)) are verified in this run to be pairwise
  disjoint and all exceptional (verified in this run by the direct subset predicate) — and they are a very small part of the exceptional quotient: the full exceptional count is 7,902,284,022 ordered characters, so the selected 108 are the lab's chosen test classes, not the whole defect.

Source-side host quantities (h_m from the character counts by
Künneth, including the hyperplane-class contributions; u inverted
triangularly from h; c_m from u):

- h_1 = 10,133,754,234 (= N_2 + 1, the +1 being h²), h_2 = 133,529,904,109,243,031,496,
  h_3 = 1,991,115,595,991,254,732,082,948,502,438.
- u_0 = 1, u_1 = 10,133,754,232, u_2 = 133,529,904,068,708,014,564, u_3 = 1,991,115,595,190,075,307,549,095,364,262
  (all of u_1, u_2, u_3 are nonnegative, so the h-sequence is realized by a natural-number sequence u through m = 3 (u is uniquely determined by h at every m, triangularly)).
- c_1 = 10,133,754,233, c_2 = 133,529,904,088,975,523,030, c_3 = 1,991,115,595,590,665,019,816,021,933,349; margins
  h_1 − c_1 = 1, h_2 − c_2 = 20,267,508,466, h_3 − c_3 = 400,589,712,266,926,569,089,
  matching the closed forms 1, 2(h_1 − 1), 3h_2 − 6h_1 + 5 exactly.
- **f_1 (source side) = 7,902,284,022** — the exceptional dimension:
  dim (W ⊓ bA) = N_2 (the primitive part), dim S-part = N_2 − 7,902,284,022
  (decomposable), quotient = 7,902,284,022.

## 3. Item 2 — the m = 1, 2, 3 gates

Symbolic layer (this run, exact polynomial arithmetic over ℤ in
u_0,…,u_6): the margin identity h_m − c_m =
Σ_{l=1}^m C(m,l)(2^l − C(l,⌊l/2⌋)) u_{m−l} holds for m = 1..6, and
the closed forms h_1 − c_1 = 1, h_2 − c_2 = 2(h_1 − 1),
h_3 − c_3 = 3h_2 − 6h_1 + 5 hold as identities after substituting
u_0 = 1. Consequence, host-independent: **the m = 1 gate on any host
is exactly the assertion f_1 = 0**, because the margin at m = 1 is
the constant 1 and f_1 is a nonnegative integer.

Transferred host (H1's subject):

- m = 1: gate ⟺ f_1 = 0. **Undetermined** — f_1 is part of the
  missing datum of §2.1. It is not forced by anything in the tree
  (the recurrence constrains h and c only), and it is not violated by
  anything in the tree (no transferred host is recorded).
- m = 2: gate ⟺ f_2 < h_1 − 1 (equivalently f_2 ≤ h_1 − 2).
  **Undetermined** — both f_2 and the transferred host's h_1 are
  missing data.
- m = 3: gate ⟺ 2 f_3 < 3h_2 − 6h_1 + 5. **Undetermined** — same
  missing data.

Source side (control instantiation of §2.2 — X is not in H1's host
family, so these are comparisons, not H1 test cases):

- m = 1: gate requires 2 f_1 < 1; actual 2 f_1 = 15,804,568,044.
  **Violated.** f_1 = 0 is therefore VIOLATED on the source side:
  the exceptional classes are a nonzero relative defect there.
  Two cautions against misreading this number. First, it is not a
  counterexample to H1, whose quantifier ranges over hosts
  Y ⊆ E^{4t+1} only. Second, it is not an algebraicity statement:
  f_1 counts ambient-bounding classes modulo small-support cycles,
  so even a complete algebraic realization of the exceptional
  classes (the Kang existence claim, a peer claim our verification
  of which is separate) would not by itself make f_1 vanish on the
  source side. The number's content is exact and narrower: it is the
  size of the defect the H3 transfer must absorb, and it proves the
  m = 1 gate can never be discharged on the source side — the
  transfer is load-bearing, not cosmetic.
- m = 2: gate ⟺ f_2 < 10,133,754,233 (= h_1 − 1 = N_2). The threshold is
  now a concrete number; f_2 (source side) is **undetermined** — it
  requires the m = 2 chain tuple on X² (the small-support and
  ambient-boundary data for the product), which no tree document
  supplies.
- m = 3: gate ⟺ 2 f_3 < 400,589,712,266,926,569,089. Threshold concrete; f_3
  **undetermined**, same missing datum at m = 3.

Summary for f_1 = 0: forced in the classical t = 1 elliptic case
(audit's claim, §4); violated on the Fermat-114 source side
(f_1 = 7,902,284,022, computed here); undetermined for the transferred
host (missing datum, §2.1).

## 4. Item 3 — specification: what would force f_1 = 0 in general

The following conditions are NAMED, not proved. A proof of f_1 = 0
for a transferred host that establishes (C1) and (C2), with the
transfer satisfying (C3)–(C5), is checkable against this list; a
proof omitting one of them has a named gap at exactly that point.

- **(C1) Divisor-slot condition.** The host's m = 1 middle classes
  are divisor classes: every class in W¹ is of (1,1) type in the
  host's middle degree (as in the classical t = 1 case, where
  dim Y = 2 and the degree-2 classes are divisors). Then Lefschetz
  (1,1) makes every W¹ class algebraic. This is the first half of
  the audit's justification of f_1 = 0 in the classical case.
- **(C2) Cycle-support comparison.** W¹ ⊓ bA ⊆ bY ⊔ S as spans:
  every period-annihilated class on Y that bounds in the ambient is,
  modulo boundaries on Y, represented by cycles supported on
  small-support subsets. (C1) + (C2) give f_1 = 0 immediately, by
  the definition of f_1 as the finrank of (W¹ ⊓ bA) in the quotient
  by bY ⊔ S. This is the second half of the audit's classical-case
  justification, and the half with no general theorem behind it.
- **(C3) Transfer preservation (H3's single-power clauses).** The
  transfer maps satisfy the lift clause Ix ∈ W_Y ⊓ bA and
  P(Ix) − x ∈ bX for the missing class x ∈ W_X, and the push clause
  P(bY ⊔ S_Y) ⊆ bX ⊔ S_X — so the defect measured on the host is
  the source's obstruction, neither created nor hidden by the
  transfer (per `docs/R3-HALF-DEFECT-BOUND-20261230.md` §3).
- **(C4) Rank disjointness in the quotient.** The ambient and
  relative contributions to (z 1)'s quotient are disjoint: the
  finrank of the image of W¹ ⊓ bA equals the difference of the
  ambient and relative ranks used in the margin count (the audit's
  "proof that ambient and relative ranks are disjoint"), so no
  class is counted on both sides of the defect ledger.
- **(C5) First-power ambient realization.** W¹ ⊆ bA ⊔ (W¹ ⊓
  (bY ⊔ S)): every period class at m = 1 is an ambient boundary
  plus a relatively trivial class — the m = 1 case of H3's
  all-powers clause (z m).1 ≤ (z m).2.2.1 ⊔ ((z m).1 ⊓ (z m).2.1),
  i.e. full defect equals relative defect at the first power.

What does NOT suffice, recorded so the proof attempt is not checked
against a weaker bar: formal polarized data (polarization, Poincaré
duality, Künneth formalism, exponential growth) cannot certify the
margin at all — the bound record's §5 exhibits a formal polarized
model satisfying all of it in which the inequality never holds; and
algebraicity of the source classes alone does not force f_1 = 0 on
either side, because f_1 is a support/ambient-boundary quotient,
not an algebraicity count (§3, source-side m = 1 caution).

## 5. Receipts

- Script: `results/half-defect-f1-gates-compute-20261230.py`
  (share copy `half-defect-f1-20261230/hd_compute_r4.py`),
  sha256 `92d0d4d98402790ea05ab5504956ebdb47aba2f7ebb8aeb44d8091248d254eb4`.
  Version history, all runs on prod3 and vm1 via the recurrence
  share: v1 (`hd_compute.py`, sha256
  `ea7e594098cbe865eb9d6d51e037e0a80d6796d282dada3f6d11ef005d52c635`)
  failed identically on both nodes with an IndexError in the
  symbolic section (variable window u_0..u_5 too small for m = 6);
  no result rests on it. v2 (`hd_compute_r2.py`, set-based census)
  completed on both nodes with byte-identical output (1,618 B,
  sha256 `3068237741ddee827bc0877951490aa384e726f115fc0a85e38fdea5bbb59add`).
  v3 was a bitmask rewrite of the census, built to add an in-script
  brute-force validation at small degrees; the rewrite initially
  contained two defects of its own (cross-sum orientations folded
  to one instead of two, and the exclusion of halves whose own
  total is 0 mod 114 dropped), both caught by that validation at
  degrees 12 and 14 before any degree-114 result from v3 was used,
  and a first v3 run also crashed at the census-bookkeeping line
  (an output-key typo, `N_p` for `N_p_counts`). v4 is the corrected
  rewrite: validated in-script against brute force at degrees 12
  and 14 (exact agreement: 1,962 and 10,662 exceptional tuples),
  and its degree-114 outputs agree with v2's on every shared field
  — two independent census implementations (set-based and bitmask
  meet-in-the-middle) giving the same exceptional count
  7,902,284,022 and the same decomposable count 2,231,470,211.
- Runs of record: v4 on prod3 and vm1, detached carrier runs on
  the recurrence share; outputs byte-identical, sha256 `f95c8f98af2b1fb8ab974379913fc5fb2d14f1bb37f35839acbd6f4083f044cf`
  (`results/half-defect-f1-gates-20261230.json`).
- Standing state unchanged: H1, R3.H2, and the root remain OPEN.


## Addendum - Q2 z(2)/z(3) feasibility scope and verdict (Dec 30, 2026, ~11:31 PM America/Whitehorse)

Queue item Q2 of docs/BACKEND-WORK-QUEUE-20261230.md, claimed and executed by work_id hodge-tameblock-qualify-wave1-20261230. Feasibility scope first, then the feasible exact computations, cross-node byte-identical (prod3 and vm1, output sha256 0c83f384f737cb01ea4078b69c697fd3e8e81a7459eb1d9ad08e9908d19c850f; script q2.py sha256 6d2de5a386507bfd4006ba938fe5d12daa2c2b0ccc3fb93002eaace67eaf856b; full results in results/half-defect-z2z3-scope-20261230.json).

Machinery revalidation: the m=1 census machinery re-run at degree 114 reproduces the published values exactly - N_exceptional_ordered = 7,902,284,022, pair_volume = 136,766,945, all five N_p counts, and the 113^6 total check. The MITM triple-group table at degree 114 has 238,298 distinct groups.

Feasibility scope. The m=1 census enumerated a target space of 18,262,771,673 ordered (2,2) characters via 238,298 MITM groups and 136,766,945 group-pair checks. The m=2 target space (ordered pairs of (2,2) characters) is N_2^2 = 102,692,974,854,845,418,289 - about 5.6 x 10^9 times larger; the m=3 space is N_2^3 = 1,040,665,368,634,652,318,146,809,367,337 - about 5.7 x 10^19 times larger. No MITM grouping at those levels is feasible on prod3/vm1. Decisively, size is not the only obstruction: f_2 and f_3 are dimensions of quotients by the product-side small-support span S and the ambient-boundary part bA on X^2 and X^3, and no tree document defines those readings on products - the m=1 flagged inputs (section 2.2 (i)-(iii)) have no recorded product analogue, and small support on a product includes diagonals and graphs, not only factor products. So no enumeration of any size evaluates f_2 or f_3 as defined quantities; the missing datum is definitional, exactly the chain-tuple data this document already names as not supplied.

Feasible exact computations (all run, cross-node identical). Pair counts by exceptionality: both exceptional 62,446,092,764,356,496,484; exactly one exceptional 35,267,422,787,908,537,284; neither 4,979,459,302,580,384,521; all-type pair sum T2 = 133,529,904,088,975,523,025 (agrees with section 2.2). Triple counts: all-exceptional 493,466,761,088,104,153,277,412,378,648; all-type triple sum T3 = 1,991,115,595,590,665,019,816,021,933,349 (agrees).

Verdict per gate. m=2: f_2 UNDETERMINED - obstruction as stated above. Conditional observation, recorded as such and not as a verdict on f_2: the both-exceptional pair count exceeds the gate threshold 10,133,754,233 by a factor of about 6.2 x 10^9, so under any product reading in which both-exceptional pairs contribute to the defect without being absorbed by product-side small support, the m=2 source-side gate would fail; its fate rests entirely on the undefined product-side small-support datum. m=3: f_3 UNDETERMINED - same obstruction; the all-exceptional triple count similarly exceeds the m=3 bound (2 f_3 < 400,589,712,266,926,569,089) by a factor of about 2.5 x 10^9 under the same conditional reading. Nothing here discharges or refutes H1, any leaf, R3.H2, or the root; the transferred-host gates remain undetermined for the reason section 2.1 already records.

## Addendum (Dec 30, 2026) — queue Q2 feasibility scope for z(2), z(3)

Added by work_id `hodge-fu43-effect-verify-20261230` under
`docs/BACKEND-WORK-QUEUE-20261230.md` item Q2 (feasibility-scope first,
as the item prescribes). This addendum does not change any statement
above; it scopes the two undetermined source-side gates of section 3.

- Gates: m = 2 is f_2 < 10,133,754,233 (= h_1 - 1 = N_2); m = 3 is
  2 f_3 < 400,589,712,266,926,569,089 (= h_3 - c_3). Both thresholds
  are concrete and their inputs are verified (section 2.2 values from
  the cross-node byte-identical run, sha256 f95c8f98...).
- Verdict per gate: **UNDETERMINED - out of reach**, for two
  independent reasons, either of which suffices.
  (1) Definitional. f_2 and f_3 are finranks of the chain-tuple
  quotients (W^m cap bA)/(bY join S) on X^2 and X^3. The source-side
  dictionary identifying f_1 with the indecomposable (2,2) character
  count rests on the m = 1-specific flagged inputs of section 2.2
  (primitivity via the one-dimensionality of H_4(P^5); S read as the
  Shioda decomposable span). No tree document extends that dictionary
  to m = 2 or m = 3: on the product, neither the small-support part
  nor the ambient-boundary part is identified with any per-pair or
  per-triple character predicate. The chain tuples z(2) and z(3) are
  therefore not computable objects in the tree's current formalism;
  the missing datum is a product dictionary lemma, not a larger
  census.
  (2) Computational, even granting the natural extension
  (f_m = indecomposable middle characters of X^m). By the verified
  type counts N_0..N_4, the middle-character sets have
  133,529,904,088,975,523,025 pairs at m = 2 and
  1,991,115,595,590,665,019,664,015,619,849 triples at m = 3; the
  both-indecomposable (2,2)x(2,2) sector alone has
  62,446,092,764,356,496,484 pairs. Pair decomposability depends on
  the joint subset-sum profile of 12 entries, factoring through
  per-character subset-sum profiles whose distinct count over the
  10,133,754,233 middle characters is uncomputed and unbounded in
  the tree. Direct enumeration is roughly 10^10 times the m = 1
  census at m = 2 (that census processed 113^6 =
  2,081,352,675,409 tuples by meet-in-the-middle) and roughly
  10^20 times at m = 3: out of reach on prod3/vm1 under any current
  budget.
- Range actually covered: the h-side of both gates is fully verified
  (h, u, c, margins, thresholds, f_1 source-side); only f_2 and f_3
  are missing, for the reasons above. Scope record:
  `results/half-defect-f2-f3-scope-20261230.json` (sha256
  a3851f6f0fa4430770623c689ec98c635890e7d4376ad93840c60d2985531dee).
- Standing state unchanged: H1, R3.H2, and the root remain OPEN.
