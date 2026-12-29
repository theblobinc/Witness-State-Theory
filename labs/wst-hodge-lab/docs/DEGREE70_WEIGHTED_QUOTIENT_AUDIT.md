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

## Status after this audit

For this exact carrier, every hypothesis that is finite and
checkable is now machine-verified, the singular locus that the
normalization must handle is classified, and the remaining
dependencies are named published theorems plus two argument steps
(Bertini curve choice, bend-and-break via the strengthened
resolution choice) that are standard in form but not formalized.
The source remains an unrefereed online report, so `V(B)`
algebraic is classified here as **paper-proof with audited
carrier inputs**, one level below machine-verified geometry.
`gamma35` still additionally needs the degree-35 ledger's
Aoki/Ran–Shioda and cancellation steps and the `A -> gamma35`
lift descent. No new or universal Hodge claim follows.
