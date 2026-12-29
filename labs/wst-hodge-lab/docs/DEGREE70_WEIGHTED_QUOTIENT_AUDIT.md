# Degree-70 weighted quotient audit: adjunction, uniruledness, class transfer

2026-12-29 (follow-up 8). Scope: the carrier-specific geometric
route that replaced the disputed Kang step for the degree-35
carrier `B=(10,12,13,53,56,66)`, namely its Galois conjugate
`alpha=(1,20,24,42,61,62)` (`B x 37 mod 70`, sorted) and the
weighted Delsarte decic in `P(1,2,2,1,2,3)` from rStation paper
167, Theorems A/B and Example 3.3
(https://rstation.ai/problems/hodge_conjecture/papers/167;
markdown fetched 2026-12-29, SHA-256
`163bbba6022a708bb3627d48bd06e7a358bd2adf4342dbef02937899ceda06cf`).
Machine layer: `src/degree70_weighted_quotient_audit.py`
(5 tests in `src/test_degree70_weighted_quotient_audit.py`).

## Verified exactly for this carrier

Theorem B's hypotheses hold with no slack left ambiguous:
`det A = 1400`, `q = A^{-1} 1 = (1,2,2,1,2,3)/10 > 0`,
`sum q = 11/10 > 1`, `B = 70 A^{-1}` integral with `AB = BA = 70 I`
(so `F_A(x^B) = sum x_i^70` is an exponent identity), and
`alpha A = (490,210,210,140,210,70) = 0 (mod 70)`.

The toric class computation is exact, not an inequality with
unknown terms: every column minimum `mu_j` is 0, every
primitive-generator factor `k_j = gcd(w_i : i != j)` is 1
(well-formed weights), every monomial has weighted degree 10, and
the source's formula gives `deg(K_P + Z) = 10 - 11 = -1`.

`F_A` is reduced and irreducible: its only `y2`-monomial is
`y2^5`, so `F_A = y2^5 + G` with `G` free of `y2`, giving
`gcd(F_A, dF_A/dy2) = 1`; and `deg_{y3} G = 7` is not divisible
by 5, so `-G` is not a fifth power and Capelli's criterion for
prime exponent 5 gives irreducibility over `C(y0,y1,y3,y4,y5)`.
With `mu_j = 0`, no toric boundary divisor lies in `{F_A = 0}`, so
`Z` (closure of the smooth irreducible torus part, Lemma 3.1 of
the source) is exactly this hypersurface — there is no hidden
extra component for adjunction to stumble over.

Character inputs for Theorem A all check: `alpha in B^4_70`
(entries nonzero mod 70, sum 0 in `Z/70`, all 24 unit residue sums
equal 210), `alpha` is trivial on the isogeny kernel (generated
mod 70 by the columns of `A`, since `AB = 70 I`; the pairings are
the entries of `alpha A`), and no entry is zero, which is the
character-level content of the boundary Lemma 1.1 exclusion.

## New finding: Z is not quasismooth, and exactly where it is singular

The exact stratification of the affine cone over all 63 nonempty
coordinate supports (rank criterion on monomial values, plus
transversal monomial derivatives where `F_A` vanishes identically
on a stratum; cross-checked by symbolic gradients at sample
points) gives: 56 strata where the cone is smooth, no unresolved
strata, and singular strata

- throughout: `{0}`, `{1}`, `{4}`, `{5}`, `{0,5}`, `{1,4}`
  (`F_A` and every first derivative vanish identically there);
- on `{0,1,5}`: exactly where `y5^2 + y0^2 y1^2 = 0`
  (the only possibly-nonzero derivative is
  `dF/dy4 = y1 (y5^2 + y0^2 y1^2)`).

So no quasismooth-Fano shortcut exists for this carrier: the
source's normalization + effective different + bend-and-break
route is doing real work, and any future simplification must
respect these singular strata (in `Z` they include the weighted
lines over `{0,5}` and `{1,4}` and a curve in the `{0,1,5}`
stratum). This is a constraint the earlier lab replay had not
computed; the source's Theorem B proof is written to allow it.

## Step-by-step audit of the remaining geometric chain

1. **Adjunction.** `K_P + Z` is Q-Cartier (P simplicial toric)
   and anti-ample of degree -1 (above). The normalization
   adjunction `(K_P+Z)|_{Z^nu} ~_Q K_{Z^nu} + Diff`, `Diff >= 0`,
   is Kollár, *Singularities of the MMP*, Prop. 4.5 — cited,
   hypotheses checked, not reproved.
2. **Covering curve.** A general complete-intersection curve in
   the smooth locus of `Z^nu` with `K.C < 0`: the singular locus
   of a normal variety has codimension >= 2, so three general
   very ample members through a general point miss it by the
   dimension count and miss `Supp Diff` containment; on the
   smooth locus the intersection numbers are ordinary. This is
   the source's Bertini step, standard in form; it is the least
   machine-checkable step and stays a cited argument.
3. **Bend-and-break.** Miyaoka–Mori, cited. Audit strengthening:
   choose the resolution of `Z^nu` to be an isomorphism over the
   whole smooth locus (the source's step 6 only says over the
   torus part `U_A`), so the curve and its `K.C < 0` pass to the
   smooth uniruled model unchanged. With that standard choice
   the step is complete as an argument; without it the wording
   has a small gap.
4. **Class transfer (Theorem A).** Finite-étale invariants
   `H^4(U_A) = H^4(U_m)^K`, Deligne's surjectivity
   `H^4(Y~) -> W_4 H^4(U_A)` with semisimple splitting,
   Conte–Murre algebraicity on uniruled fourfolds, Shioda's
   `dim V(alpha) = 1`, and the boundary Lemma 1.1 (whose
   character shadow — no zero entry — is machine-verified, and
   whose geometric proof in the source is self-contained modulo
   Deligne's weight formalism). The projector step then gives a
   nonzero algebraic class in `V(alpha)` itself, not just in its
   Galois orbit sum. Sorting and the unit 37 are coordinate
   permutations and a cyclotomic automorphism, so the conclusion
   transfers to `B`.

## Eighth-checkpoint strengthening: Y is normal, no normalization needed

ChatGPT's eighth review proposed deriving normality and an exact
negative canonical intersection for this carrier. Verified here
with the codimension-one care that step requires
(`normality_certificate`, `coarse_projective_analysis`, and
`canonical_intersection_certificate` in the audit script):

- The affine cone has dimension 5 and singular locus of
  dimension exactly 2 (the `{0,5}` and `{1,4}` strata and the
  `{0,1,5}` quadric sublocus, whose equation
  `y5^2 + y0^2 y1^2 = 0` is now symbolically verified from
  `dF/dy4 = y1 (y5^2 + y0^2 y1^2)`), so the cone singular
  codimension is >= 3. An irreducible hypersurface in `A^6` is
  Cohen–Macaulay, so Serre's criterion (R1 + S2, both cited
  theorems with machine-verified inputs) gives cone normality,
  and `Y = Proj` of the normal graded cone ring is normal.
  `normalization_required = False` for this carrier.
- Cone smoothness is not conflated with coarse smoothness: with
  stabilizers `gcd(w_j : j in S)` counted as potentially
  coarse-singular, `dim Sing(Y) <= 1` and
  `dim (Sing(P) cap Y) <= 1`, so no prime divisor of Y lies in
  either singular locus. Hence the different vanishes: on the
  normal Y, `K_Y = O_Y(10 - 11) = O_Y(-1)` as a Q-Weil class,
  checked at codimension-one points where the ambient chart is
  smooth. This replaces the general effective-different step
  for this carrier (Kollár's adjunction remains the fallback).
- Intersection numbers are exact: `H^4 = d/(prod w) = 10/24
  = 5/12` for `H = O_Y(1)`, and for a general complete
  intersection curve from three members of `|O_Y(6k)|`,
  `K_Y . C = -(6k)^3 * 5/12 = -90 k^3`. Such curves move in a
  covering family (movable class), can be chosen disjoint from
  `Sing(Y)` (dimension <= 1), and pass to a resolution that is
  an isomorphism over the smooth locus; the resolution's
  canonical class is then not pseudoeffective, so BDPP (or
  Miyaoka–Mori bend-and-break) gives uniruledness, and
  Conte–Murre gives algebraicity of its Hodge classes.
- Rationality of the transfer is through the full Galois orbit
  (24 sorted words, freely permuted by `(Z/70)^x`; `B` is the
  53-multiple of `alpha`, 53 being the inverse of 37 mod 70) —
  never through an individual cyclotomic projector treated as
  rational.

## Status after this audit

For this exact carrier, every hypothesis that is finite and
checkable is now machine-verified, Y is normal with an exact
negative canonical intersection `-90 k^3`, and the remaining
dependencies are named published theorems (Serre normality,
BDPP or Miyaoka–Mori, Conte–Murre, Deligne, Shioda) plus the
Bertini curve choice. The source for the quotient criterion
remains an unrefereed online report, so `V(B)` algebraic is
classified here as **paper-proof with audited carrier inputs**,
one level below machine-verified geometry. At the eighth
checkpoint the degree-35 side also closed its finite-map
descent at paper-proof level and audited each standard word
(see DEGREE35_LENGTH_REDUCTION.md); the remaining degree-35
obligations are the cited Aoki cycle-class computations and
the join/deletion realization rule. No new or universal Hodge
claim follows; the Millennium-scale obligation (a detecting
algebraic correspondence for every nonzero primitive rational
Hodge class on an arbitrary smooth projective variety) is a
separate theorem that none of these carrier arguments touches.
