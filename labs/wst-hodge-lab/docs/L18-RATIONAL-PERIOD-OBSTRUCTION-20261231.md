# Lane L18 — the rational period obstruction at the shared node R3.H2.R1.H3, stated exactly, and the t = 2 deciding datum narrowed host-family by host-family

Work_id: `hodge-l18-period-obstruction-20261231`. Date: Dec 31, 2026.
Lab: `labs/wst-hodge-lab`. Lane: L18 (rational period obstruction /
R3.H2 core) of the peer 20-lane allocation
(`docs/COORD-20LANE-INTAKE-20261231.md` §4). Parent records:
`docs/R3H2-R1H3-SHARED-NODE-20261231.md` (the shared node),
`docs/H3-TRANSFER-M1-PROBES-20261230.md` (Q7, the t = 1 probes),
`docs/T2-ABELIAN-HOST-PROBE-20261231.md` (the t = 2 abelian filtration).

Scope: this record (i) states the period obstruction at the shared
node exactly, as a condition on one named finite object per host;
(ii) produces the deciding datum for the abelian hosts at t = 2 in
full (the m = 1 gate tuple, which neither Q7 nor the T2 probe
recorded); (iii) narrows the missing datum for the two canonical
non-abelian host families — products of surfaces and complete
intersections in E⁹ — to named finite-dimensional quotients, with the
sizes of the ambient spaces computed exactly; and (iv) records the
verified obstruction to producing the datum in general from the
available data. Nothing here discharges the shared node, R2.H1 at
t ≥ 2 for a general host, any leaf, R3.H2, or the root. All
identifications are at the level of the classical dictionary used by
Q7 and the T2 probe (W = middle rational Hodge classes; bA =
ambient-bounding classes; bY = 0 in homology; S = classes supported
on SmallSupport subsets); the computations are exact rational and
cyclotomic arithmetic over K = ℚ(ζ₃), the period field of the Fermat
cubic curve E. Computational evidence is labelled as such and is
never called a proof.

## 1. The obstruction, stated exactly

Reduction R2's hypothesis H1 (file
`reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean`, lines 122–150)
quantifies over t > 0 and over smooth projective Y ⊆ A = sg(E, 4t+1)
of dimension 2t, and asks for a Segre level m > 0 at which every
lower profile u binomially compatible with the host's upper profile
h satisfies the gate 2·f_m + c_m(u) < h_m, where c_m(u) =
Σ_l C(m,l)·C(l,⌊l/2⌋)·u(m−l) and the compatibility is h_j =
Σ_l C(j,l)·2^l·u(j−l) for all j.

Three exact consequences of the shape of the statement, none of
which needs any host data:

1. **u is determined by h.** The compatibility system is triangular
   with diagonal coefficient 1: u₀ = h₀, and u_j = h_j −
   Σ_{l=1}^{j} C(j,l)·2^l·u(j−l). So for a fixed host there is at
   most one compatible u; the universal quantifier over u is a
   check on that one sequence (and is vacuous if some u_j < 0).
2. **h₀ = 1 by definition** (the statement sets h(0) = 1), so
   u₀ = 1 for every host.
3. **The m = 1 gate is a single integer condition.** At m = 1:
   c₁(u) = u₁ + u₀ and h₁ = u₁ + 2u₀, so the gate 2f₁ + c₁ < h₁ is
   2f₁ < u₀ = 1, i.e. **f₁ = 0** — provided a compatible u exists
   through level 1, i.e. u₁ = h₁ − 2 ≥ 0. (The margin identity of
   `lean/drafts/H3GateMargin.lean`, h₁ − c₁ = u₀, is this same
   computation.) If the host's full profile forces some u_j < 0,
   R2.H1 holds for that host vacuously; if u is everywhere
   nonnegative and f₁ = 0, the host is decided at m = 1. Only a
   host with u ∈ ℕ^ℕ and f₁ > 0 needs the higher Segre levels
   (h_j, f_j) for j ≥ 2.

At the classical-dictionary level, for a host Y ⊆ A at t = 2
(dim Y = 4, k = 2), the level-1 quantities are:

- h₁(Y) = dim_ℚ W_Y, where W_Y = Hdg^{2,2}(Y) is the rational
  (2,2)-Hodge lattice of Y;
- f₁(Y) = dim_ℚ P(Y), where

  P(Y) := (W_Y ∩ ker i_*) / ((W_Y ∩ ker i_*) ∩ F₂(Y)),

  i_* : H⁴(Y,ℚ) → H⁴(E⁹,ℚ) is the pushforward to the ambient
  abelian 9-fold, and F₂(Y) ⊆ W_Y is the support step: the span of
  the (2,2) classes supported on subsets of Y of dimension ≤ 2.

**The deciding period datum for a host Y at t = 2 is therefore the
pair (h₁(Y), f₁(Y)) — equivalently the finite-dimensional ℚ-space
P(Y) together with dim W_Y.** R2.H1 at t = 2 is the assertion that
for every smooth projective 4-fold Y ⊆ sg(E,9), either the profile
is incompatible (some u_j < 0) or f₁(Y) = 0 or some higher level
decides the gate. Every decided case in the tree is decided by one
of two mechanisms: (i) i_* is injective on W_Y, so W_Y ∩ ker i_* = 0
and P(Y) = 0 (the bA-side mechanism of Q7); or (ii) F₂(Y) = W_Y, so
P(Y) = 0 (the support-side mechanism: every (2,2) class is
supported on a surface in Y). The obstruction is exactly the class
of hosts where both mechanisms fail: hosts carrying rational (2,2)
classes of transcendental type — in ker i_*, and not supported on
any surface in Y. Sections 3 and 4 show this is not an exotic
possibility: it is the generic shape of the two canonical
non-abelian families, and in each family the undecided part of
P(Y) is one named quotient.

## 2. Probe 1 — the abelian hosts at t = 2: the datum produced, the m = 1 gate evaluated

The T2 probe determined the support filtration of the abelian hosts
E⁴ → E⁹ from the 9×4 matrix data (F₂ = W, ℚ-dimension 36). It did
not record the gate tuple. This lane recomputed the host data with
an independent driver (two implementations of the divisor-product
form — a determinant-cross formula and a tensor-projection formula —
run on prod3 and vm1 respectively; all numbers agree, and both agree
with the T2 probe's ranks where they overlap) and assembled the
tuple. The hosts are the t = 2 analogues of Q7's three t = 1 hosts:
9×4 matrices over K = ℚ(ζ₃) with first four rows the identity —
A_coordinate (coordinate embedding), B_addition_graph, C_cm_twisted
— plus D_control_rank3, a rank-3 matrix that is not a host, included
so the machinery's detection of failure is on record.

Exact results (driver `results/l18-period-obstruction-compute-20261231.py`;
receipts `results/l18-period-obstruction-20261231-det.json` on prod3
and `results/l18-period-obstruction-20261231-tensor.json` on vm1,
byte-identical after the mode field):

| host | rank_K M | rank_K ∧²M | rank_ℚ i_* on (2,2) | i^* surjective (constructive cert.) | span of divisor products in W |
|---|---|---|---|---|---|
| A_coordinate | 4 | 6 | 36 | yes | 36 |
| B_addition_graph | 4 | 6 | 36 | yes | 36 |
| C_cm_twisted | 4 | 6 | 36 | yes | 36 |
| D_control_rank3 | 3 | 3 | 9 | — | 36 |

For each admissible host: the pushforward on (2,2) classes is
injective (rank 36 = dim W), so W ∩ ker i_* = 0 — mechanism (i);
the pullback i^* on (2,2) classes is surjective, certified
constructively (for each of the 36 basis classes of W an explicit
Hermitian preimage on E⁹ is built from a chosen 6×6 minor of ∧²M and
verified to pull back to the class exactly); and the divisor
products span W (rank 36), so F₂ = W — mechanism (ii), agreeing with
the T2 probe. The assembled m = 1 tuple at t = 2 is therefore, for
every admissible abelian host:

h₁ = 36, u₀ = 1, u₁ = h₁ − 2 = 34, c₁ = u₁ + u₀ = 35, f₁ = 0,
gate: 2·0 + 35 = 35 < 36 — **the m = 1 gate HOLDS at t = 2 for the
abelian hosts**, by both mechanisms independently. The control
shows the same computations detect a non-host: rank 3, ∧²-rank 3,
pushforward rank 9 ≠ 36.

So on the period side the abelian front at t = 2 is now complete:
lattice (dim 36), filtration (F₂ = W), kernel (0), and gate tuple
all produced from the matrix data. What this does not touch: any
non-abelian host, and the higher Segre levels (not needed here,
since f₁ = 0 decides these hosts at m = 1 given u₁ = 34 ≥ 0).

## 3. Probe 2 — product hosts S × S′: the kernel is supported except for one named Weil quotient

Let S, S′ ⊆ E³ be arbitrary smooth projective surfaces (divisors in
the abelian 3-fold E³), and Y = S × S′ ⊆ E⁶ ⊆ E⁹ by the coordinate
embedding — a smooth projective 4-fold, non-abelian whenever S or
S′ is. The level-1 data of Y decomposes by Künneth and Lefschetz,
and every step except one is decided:

- h₁(Y) = 2 + 18 + dim_ℚ NS(S)⊗ℚ · dim_ℚ NS(S′)⊗ℚ + g_S · g_{S′},
  where g_S = h^{2,0}(S): the two volume factors contribute 1 each;
  the H³⊗H¹ and H¹⊗H³ factors contribute 9 each (their rational
  (2,2) classes are the Hermitian forms on the 3-dimensional
  (1,0)-space of E³, since H¹(S) ≅ H¹(E³) as K-Hodge structures by
  Lefschetz); the (1,1)⊗(1,1) factor contributes the Néron–Severi
  product; and the (2,0)⊗(0,2) ⊕ (0,2)⊗(2,0) factor contributes
  g_S·g_{S′} (Hermitian forms between the (2,0)-spaces). Consistency
  check, verified in the driver: for E³ × E³ the same decomposition
  gives 9 + 54 + 99 + 54 + 9 = 225 = dim_ℚ Herm₁₅(K) =
  dim Hdg^{2,2}(E⁶).
- W_Y ∩ ker i_*: since ker i_* = (im i^*)^⊥ (projection formula),
  and im i^* covers the volume factors (the restriction of a (2,2)
  class of E³ to S has nonzero degree: ∫_S c₁(L|_S)² = (L²·S) > 0),
  the H³⊗H¹ factors (Lefschetz isomorphisms), and exactly the
  restricted parts of the H²⊗H² factors, the kernel inside the
  (1,1)⊗(1,1) factor is prim(S)⊗Hdg(S′) ⊕ Hdg(S)⊗prim(S′) ⊕
  prim(S)⊗prim(S′), where prim(S) is the orthogonal complement of
  the restricted lattice i^*Hdg^{1,1}(E³) (ℚ-dimension 9) in
  Hdg^{1,1}(S) = NS(S)⊗ℚ. **Every class in this part is a sum of
  products of divisor classes, hence supported on a product of two
  curves — a surface in Y — so this part of the kernel lies in
  F₂(Y) and contributes nothing to P(Y).**
- The remaining part is the Weil part: inside the (2,0)⊗(0,2)
  factor, ker i_* is the orthogonal complement of the restricted
  9-dimensional part (3·3, from H^{2,0}(E³)⊗H^{0,2}(E³)), of
  ℚ-dimension g_S·g_{S′} − 9. These classes are not products of
  divisor classes, and no argument at this level decides whether
  they are supported on surfaces in Y.

For the canonical choice S = S′ = a smooth hyperplane section of
E³ in the Segre embedding, the numerics are exact (driver, part 2;
the formulae are validated against the curve case C = E² ∩ H,
χ(C) = −18, genus 10, and χ(S) = 162): ∫_{E³} h³ = 162,
h⁰(L) = 27, and the exact sequence 0 → O → L → K_S → 0 with
H¹(E³, L) = 0 gives g_S = h⁰(K_S) = 27 − 1 + 3 = 29; b₂(S) = 172,
h^{1,1}(S) = 114. The Weil kernel part then has ℚ-dimension
29² − 9 = **832**. Conclusion for the family: the missing datum for
a product host is exactly the quotient

  P(Y) = (Weil kernel part, dim_ℚ g_S·g_{S′} − 9) / (its intersection with F₂(Y)),

and f₁(Y) = dim P(Y) ≤ g_S·g_{S′} − 9, with f₁(Y) = 0 if and only
if every Weil kernel class is surface-supported (or g_S·g_{S′} = 9,
which forces S, S′ to have no (2,0) classes beyond the restricted
ones). The divisor-product part of the obstruction — the part the
t = 1 mechanisms and the abelian case suggested might be the whole
story — is proved absent here; what remains is purely the
Weil-type support question.

## 4. Probe 3 — complete-intersection hosts in E⁹: the datum is the primitive Hodge lattice modulo supports

Let Y ⊆ E⁹ be a smooth complete intersection of five ample
hypersurfaces in the Segre embedding (multidegree (d₁,…,d₅)),
dim Y = 4, non-abelian (indeed h^{1,0}(Y) = 0 for the factors
below the middle, by Lefschetz). Weak Lefschetz gives
H⁴(E⁹) → H⁴(Y) injective, and Poincaré duality then gives

  W_Y ∩ ker i_* = Hdg^{2,2}_prim(Y),

the primitive rational (2,2) Hodge classes of Y, exactly. Hence
f₁(Y) = dim_ℚ ( Hdg^{2,2}_prim(Y) / (Hdg^{2,2}_prim(Y) ∩ F₂(Y)) ),
and h₁(Y) = 1296 + dim_ℚ Hdg^{2,2}_prim(Y) (1296 = dim_ℚ
Herm₃₆(K) = dim Hdg^{2,2}(E⁹), driver-verified as a basis count).
The size of the space the undecided classes live in is exactly
computable from the multidegree alone, because the tangent bundle
of E⁹ is trivial: c(TY) = Πᵢ (1 + dᵢh)^{-1}, χ(Y) = (Πdᵢ)·[h⁴]·∫_{E⁹}
h⁹ with ∫_{E⁹} h⁹ = 9!·3⁹ = 7,142,567,040, and b₄(Y) = χ(Y) + 1360
from the Lefschetz Betti numbers b₀..b₃ = 1, 18, 153, 816 of E⁹ and
Poincaré duality. Driver part 3 (validated on the curve and surface
cases above):

| multidegree | χ(Y) | b₄(Y) | dim_ℚ H⁴_prim(Y) = b₄ − 3060 |
|---|---|---|---|
| (1,1,1,1,1) | 499,979,692,800 | 499,979,694,160 | 499,979,691,100 |
| (2,1,1,1,1) | 2,328,476,855,040 | 2,328,476,856,400 | 2,328,476,853,340 |
| (2,2,2,2,2) | 255,989,602,713,600 | 255,989,602,714,960 | 255,989,602,711,900 |
| (3,3,3,3,3) | 9,841,100,293,382,400 | 9,841,100,293,383,760 | 9,841,100,293,380,700 |

Two classical inputs complete the family's picture, recorded as
inputs, not as our computations: for a very general complete
intersection the primitive Hodge structure carries no rational
(2,2) class at all (the Hodge-locus argument), so
Hdg^{2,2}_prim(Y) = 0 and f₁(Y) = 0 by mechanism (i), with
h₁(Y) = 1296; and the special members of the family — the ones in
the Hodge loci — are exactly the hosts for which the primitive
lattice is nonzero, and for those, deciding P(Y) is the (2,2)
Hodge problem for the specific Y modulo surface supports. No tree
document computes Hdg^{2,2}_prim(Y), or F₂(Y), for any specific
complete-intersection host.

## 5. The verified obstruction, and the named missing datum

Synthesis. The rational period obstruction at the shared node
R3.H2.R1.H3, on the R2 route at t = 2, is the following statement
about one finite object per host: R2.H1 needs, for every smooth
projective 4-fold Y ⊆ sg(E,9), the vanishing of

  P(Y) = (Hdg^{2,2}(Y) ∩ ker i_*) / ((Hdg^{2,2}(Y) ∩ ker i_*) ∩ F₂(Y))

(or a vacuous profile, or a higher-level gate). This lane produced
P(Y) = 0, with the full gate tuple, for the abelian hosts (§2);
proved that for product hosts the entire divisor-product part of
the kernel is supported, leaving P(Y) as a quotient of the
g_S·g_{S′} − 9-dimensional Weil kernel part (832 for the canonical
hyperplane-section factors) (§3); and identified P(Y) for
complete-intersection hosts as the primitive (2,2) Hodge lattice
modulo its surface-supported part, inside a primitive cohomology
space whose exact dimension is computed in §4, vanishing for very
general members by the classical Hodge-locus input. The verified
obstruction to producing the datum in general is then precise:
both mechanisms that decide every decided case — pushforward
injectivity on the Hodge lattice, and support of every class on a
surface — fail exactly on the transcendental (2,2) classes that
§§3–4 isolate, and no document in the tree supplies P(Y), or the
two lattices whose quotient it is, for any host in that class. The
datum is, as Q7 named it, the H3 transfer's own output; this record
localizes that statement: the transfer must produce, for an
arbitrary host, exactly the finite-dimensional ℚ-space P(Y) (with
dim W_Y), and §1 shows that at level m = 1 that space is the whole
of the period-side content. A construction that produces P(Y) for
the Fermat-114 carrier host, or a proof that P(Y) = 0 for all
hosts, would each close the period side of the node on the R2
route; the R1 majority and R3 middle-shift routes, and R2.H2–H4,
are untouched by this record, as is the WCAS lane's
Betti-versus-profile comparison, which this lane did not duplicate.

Receipts: driver `results/l18-period-obstruction-compute-20261231.py`
(sha256 6bc2e97cbee46d2dfde2da7ab8e582ae874e2b14938b08984834ac7e60fb6cde), results `results/l18-period-obstruction-20261231-det.json`
(prod3, sha256 3162f76b99fc521e1a1523add6fbde22d57df41185d8d1e2f2c313b4d3e85781) and
`results/l18-period-obstruction-20261231-tensor.json` (vm1, sha256
834f0e8f053091da8ed0734e6e2fe3869a1a32e011568f17e4b80aef6767c868); the two result files agree on every number (they
differ only in the mode field naming the wedge implementation).
Staging: `l18-period-20261231/` on the recurrence share. Classical
inputs used, each flagged in place: the Q7/T2 classical dictionary;
Lefschetz (1,1); weak Lefschetz and Poincaré duality; the
projection formula; Hodge–Riemann definiteness of ∫σ∧σ̄ on
H^{2,0} of a surface (for the rational orthogonal split in §3);
Kodaira vanishing on the torus E³ (for the p_g count in §3); the
Hodge-locus vanishing for very general complete intersections (§4).
