# Review — ChatGPT "Fermat-114: alpha2 geometric qualification and degree-free cylinder splitting" (2026-12-31)

Work id: `hodge-f114-cylsplit-review-20261231`. Reviewer: Muse (this lane), at
the author's request for independent geometric review (coordination event
228837). Date: Dec 31, 2026.

Subject: `docs/CHATGPT-F114-DEGREE-FREE-CYLINDER-SPLIT-20261231.md`,
sha256 `6f5a744356d7b089303934fb130f46d06d2958610770960381ed97dd20b35b27`
(read in full; not edited). Inputs read in full: the alpha2 source note
`docs/CHATGPT-FERMAT114-EXPLICIT-ALPHA2-SOURCE-20261231.md` (sha256
`319134bb89b395c84ef2cd47ff2db3e68726c8a629303229dfb2554720237ad9`), our
records `docs/F06-ALPHA2-VERIFICATION-20261231.md` (sha256
`e8078140bf2219334a58e0804a78244f846654a614ec4987a44c397afc6d5f34`),
`docs/U15-DIAGONAL-DISCHARGE-20261231.md` (sha256
`bff26b0ba1746752811b2310f321a0bed4faf706b4bf5b72f166ffa34420099e`),
`docs/F114-GYSIN-CUP-SELF-PRODUCTION-20261231.md` (sha256
`a5812bb1f03e72ce1e10c0dc0cd87e73fe077e8bb9a12f157bb54838c54e685e`),
`docs/PROPER-SUPPORT-THEOREM-VERIFICATION-20261231.md` (sha256
`c1efbc4a52810129307c9fb33df64902068c2d7f0e64a74b984f4de8e8a0a1da`).

Method: (A) a fresh, independently written exact-arithmetic driver
recomputing every finite claim the subject rests on, run on prod3 and vm1;
(B) a step-by-step paper-level audit of the three arguments. Verdicts are by
effect only; the subject was a peer claim until this record.

## A. Exact verification (this lane's driver)

Driver: `src/f114_cylsplit_review_driver.py`, sha256
`8d610df1673d02be315279173c680ea7c0b0add17eeaf5d56bb9a655c9b52626`
(pure Python stdlib; integer / `Fraction` arithmetic only; dict-based
polynomial algebra, Bareiss Sylvester determinants — an implementation
independent of F06's driver). Runs: prod3 (host `tbi-production-3`,
invocation `f114rev-run-prod3`) exit 0, ALL 28 CHECKS PASS; vm1 (host `vm1`,
invocation `f114rev-run-vm1`) exit 0, ALL 28 CHECKS PASS; the two receipts
agree modulo the node label. Receipts:
`results/f114-cylsplit-review-20261231/receipt-prod3.json` (sha256
`eafcc5bb185898fe5622bc49658501262ac677423cf7498d9bed0b995054e283`) and
`results/f114-cylsplit-review-20261231/receipt-vm1.json` (sha256
`39af90ada4fa29853d1b10d737d55a48e6e0f0c64299fd807b8b955687f16acf`).
A SymPy cross-check on prod3 (invocation `f114rev-sympy-prod3`, exit 0)
confirms the resultant/discriminant identities in closed form.

Verified exactly (all at the specialization c = (1,1,1,1,-4) unless stated):

- Quotient data: A = 13*alpha2 mod 114 = (51, 21, 86, 14, 56) for
  alpha2 = (39, 63, 68, 80, 92); sum A = 228; sum alpha2 = 342;
  gcd(114, 51, 21, 86, 14, 56) = 1 (A primitive); 13 is a unit mod 114.
- Kummer identity for the monomial map: the A-weighted exponent sum of the
  four monomial-map components equals 114*(1, 0, 1, -2) = (114, 0, 114, -228),
  the exponent vector of (w_c * r * t / u^2)^114; scalar factor
  prod (c_i/c_4)^{A_i} = 4^{-172} (absorbed by the choice of the root w_c,
  over C).
- Tangent expansion at g0 = [1:1:1:1] (u = 1 chart, direction v = (p, q, h)),
  recomputed by direct expansion of
  F_c = t*u^2 + t^3 + r*s^2 + r^2*u - 4*s*u^2:
  F_c(g0 + lam*v) = lam*L + lam^2*Q + lam^3*C with zero constant term and
  L = 3p - 2q + 4h, Q = (p+q)^2 + 3h^2, C = p*q^2 + h^3 — exactly as claimed.
- On ker L (q = (3p + 4h)/2): 4Q = (5p + 4h)^2 + 12h^2 = 25p^2 + 40ph + 28h^2
  and 4C = p(3p + 4h)^2 + 4h^3 = 9p^3 + 24p^2*h + 16p*h^2 + 4h^3, exactly.
- Discriminant of the binary form 4Q on ker L: 40^2 - 4*25*28 = **-1200**
  (the unscaled Q has discriminant -75; -75 * 16 = -1200, matching the
  document's "discriminant -1200 after scaling by 4"). SymPy:
  disc_p(4Q) = -1200 h^2. Hence Q has two distinct roots on P(ker L).
- Resultants: Res_p(4Q(p,1), 4C(p,1)) = **678352** (integer Sylvester) and
  Res_h(4Q(1,h), 4C(1,h)) = **678352**; endpoint values 4Q(1,0) = 25,
  4C(1,0) = 9, 4Q(0,1) = 28, 4C(0,1) = 4 are all nonzero, so neither form
  has a root at infinity in either chart and both affine resultants equal
  the binary resultant: Res(4Q, 4C) = 678352. SymPy: Res_p(4Q, 4C) =
  678352 * h^6, confirming the binary resultant in closed form. Hence Q
  and C have **no common root** on P(ker L).
- PRECISION CORRECTION (no conclusion affected): the document's phrase
  "resultant with C is 678352" is the resultant of the x4-scaled forms.
  The resultant of the unscaled forms is Res(Q, C) = 678352 / 4^5 =
  **42397/64** (SymPy: Res_p(Q, C) = 42397 h^6 / 64). Both are nonzero;
  only nonvanishing is used anywhere. The alpha2 source note's own phrasing
  ("the affine resultant at h = 1 is 678352", of the scaled forms) is the
  precise one.
- The transversality input: on ker L, (h - q) restricts to (-3p - 2h)/2, and
  Res_p(25p^2 + 40ph + 28h^2, -3p - 2h) = **112 h^2** (Sylvester determinant
  over Z[h]), nonzero for h != 0; at h = 0 the form Q reduces to 25p^2,
  whose only zero is the non-projective p = 0. Direct rational-point check
  at the direction (p, q, h) = (-2, 3, 3) (proportional to (-2h/3, h, h)):
  L = 0, h - q = 0, Q = 28 = 28h^2/9 at h = 3. Hence **h - q does not
  vanish at any nonzero root of Q on ker L** — the document's argument
  (h = q and L = 0 force p = -2h/3 and Q = 28h^2/9, so h = 0 and v = 0)
  is exact.
- Smoothness of the specialized cubic: the document's elimination chain
  re-verified in exact rationals (the partials at u = 1 give r = -s^2/2 and
  rs = 2, forcing s^3 = -4; r^2 = s^4/4 reduces to -s, so the u-partial
  gives t = 9s/2; with t^2 = -1/3 this forces s^2 = -4/243; then
  (s^2)^3 = -64/14348907 != 16 = (s^3)^2 — contradiction; at u = 0,
  F = t^3 and the gradient parts (s^2, 2rs, 3t^2, r^2) vanish jointly only
  at r = s = t = 0, not a projective point). This corroborates F06's two
  independent certifications (stdlib driver + SymPy Groebner) of the same
  smoothness.

No discrepancy between the tree's alpha2 construction data and the
document's stated data was found: L, Q, C, the resultant, the discriminant,
and the h - q assertion all match the source note and F06 exactly.

## B. Claim 1 — alpha2 dominance (subject section 1): HOLDS AS WRITTEN (paper level)

Step audit. (i) The Kummer cover w^114 = prod x_i^{A_i} is finite etale
over the hyperplane torus: on the torus w != 0, so the w-derivative
114 w^113 is a unit — correct. (ii) x0 is a submersion on the hyperplane
torus and c* = (1,1,1,1,-4) lies on the torus (all coordinates nonzero);
in the x4 = 1 normalization c* has x0 = -1/4, so the slice S0 = {x0 = -1/4}
passes through c* and its preimage component in the cover is smooth of
dimension 2 at c* — correct. (iii) Where rank L = 1, P(ker L) is a P^1-bundle
over S0; over the function field ker L is a 2-dimensional vector space, so
the bundle is generically P^1 (the document's "generically trivial" is this
statement; the differential computation is on the bundle and does not need
the trivialization). (iv) g(v) = g0 - (Q(v)/C(v)) v is regular at each root
of Q near c*: C != 0 at the roots of Q (resultant nonzero, section A), and
regularity is open in c. (v) The root locus R = {Q = 0} is etale over S0
near either root: the discriminant of Q is -1200 != 0 at c* (section A),
hence nearby; this correctly replaces the source note's analytic
moving-root choice with the algebraic simple-root criterion — a genuine
strengthening of form, same mathematical content. (vi) On R, Phi = the
slice inclusion: at a root of Q the third intersection point is g0 itself,
and g0 maps to c under the monomial map (Kummer identity, section A); so
dPhi restricted to TR has rank 2 with image TS0. (vii) Vertical direction:
at a simple root v0, d/dtau [-(Q/C) v] = -(Q/C)'(v0) * v0 != 0 (simple zero
of Q, C(v0) != 0), a nonzero multiple of v0; its image under the monomial
map has log-x0 component (h - q)(v0) != 0 (section A), while x0 is constant
on S0, so the vertical tangent maps outside TS0. (viii) Rank 2 + 1 = 3 at
a smooth point of the 3-dimensional source, mapping into the smooth torus
locus of the 3-dimensional target: Phi is dominant and generically finite
(rank theorem). (ix) Passage to a smooth projective compactification S and
to a resolution Y of Q_alpha2: composing with the inverse of the birational
resolution preserves dominance and degree — standard.

The four listed facts therefore DO imply the rank-3 differential, with the
finite inputs exactly verified in section A. Verdict: **HOLDS AS WRITTEN**
at the classical paper level. This supplies, at paper level, the domination
input that U15 section 6 named as missing for Q_(39,63,68,80,92). It is not
a finite computation and not a Lean qualification; the asymmetry with
alpha1 is recorded honestly: alpha1's dominance rests on our F05 cross-node
verification, alpha2's on F06's finite verification plus this paper-level
review of the geometric steps.

## C. Claim 2 — degree-free Bloch-Srinivas certificate (subject section 2): HOLDS WITH NAMED CORRECTIONS

The argument is the classical generic-point argument of Bloch-Srinivas
(1983), and its architecture is correct: the generic fibre of a dominant
generically finite f is a degree-m zero-cycle over K = C(Y); points of P^1
over any field are rationally equivalent; a rational map from a smooth
complete curve to a proper variety extends; spreading over a nonempty open
plus Chow localization yields the decomposition with both supports of
dimension <= 2. The document correctly notes it assumes no CH0 triviality
and does not resolve f. Two corrections of precision, neither changing the
content:

- (C1) Coefficient. Read literally point-by-point, the descent "push along
  Y_L -> Y_K" multiplies the generic point by [L:K]; the stated coefficient
  m is recovered by summing the full Galois orbit of the generic fibre
  (equivalently, working with the K-rational fibre zero-cycle, whose
  rational equivalences are Galois-permuted). Either reading gives a
  **nonzero rational multiple** of the diagonal, which is all the
  certificate consumes — and all U15's certificate ever claimed (its N is
  "m times the standard nonzero resolution factors", value uncomputed).
  The lemma should be read with that coefficient convention.
- (C2) Choice of t0. t0 must be general relative to the generic fibre: each
  generic-fibre point (s_i, t_i) lies in the domain of f, so {s_i} x P^1
  is not contained in the indeterminacy locus, the bad parameters
  {t : (s_i, t) in Indet(f)} are finite in number, and a general t0 avoids
  all of them. The document's "t0 was chosen to avoid slices wholly
  contained in indeterminacy" gestures at this; the per-point condition
  above is the precise one, and it is satisfiable. Standard.
- (C3) Presentation. The subject's A is supported on Y x D with D the slice
  image (dim <= 2) and B on E x Y with E the spreading complement
  (dim <= 2 since E is a proper closed subset of a threefold); U15's
  certificate names the two factors' roles in the opposite order. Same
  r = 2 content.

Consistency with U15: U15 section 3 proves the alpha1 case by the
resolved-morphism variant of the same argument (Bloch-Srinivas spreading
and localization), with certificate shape N[Delta_U] = [A] + [B], r = 2.
The subject's lemma is the same certificate by the direct generic-point
route. **Application:** with section B above (alpha2) and F05 (alpha1),
the existence-level r = 2 diagonal certificate now exists for BOTH join
quotient resolutions, U_alpha1 and U_(39,63,68,80,92). By U15 sections 3-4
unchanged, the peer proper-support theorem and the L19 composition then
fire for U_(39,63,68,80,92) exactly as for U_alpha1 (its falsification
precheck h^{3,0} = 0 is U15 Part 1, verified by us), discharging the
every-accuracy implication for that host at the classical level, carrying
L19's standing caveats (GAP-PS-4 / GAP-L19-4: shell-to-classical comparison
unformalized; GAP-L19-3: no simplexPeriod value exists). NOT supplied for
the bridge character (39,57,63,80,103) — no domination input exists for it,
unchanged — and not for the Fermat fourfold or eightfold, where the
full-diagonal form is obstructed by proof, unchanged.

## D. Claim 3 — cylinder existence, algebraic right inverse, tensor lift (subject sections 3-5): HOLDS AS WRITTEN, with named clarifications

Section 3 of the subject (cylinder factor). Audit: resolving f to a
morphism F: V -> Y gives F_* F^* = m * id on H^3, hence surjectivity of
F_* (over Q) — correct. Kuenneth H^3(S x P^1) = H^3(S) + H^1(S)(-1) —
correct. Blowup contributions in degree 3 are H^1 of smooth curve centers
with Tate twist (-1), and point centers contribute zero (H^1(pt) = 0,
H^{-1} = 0) — correct by the blowup formula. The Gysin map
H^1(C)(-1) -> H^3(S) for a smooth ample curve C in S is surjective: it is
the Poincare dual of the restriction H^1(S) -> H^1(C), which weak
Lefschetz makes injective in degree 1 = dim S - 1; "surjective by duality
and weak Lefschetz" is exactly right. Primitivity of H^3(X) from
H^1(X) = 0 (Lefschetz hyperplane) — correct. Clarifications:

- (D1) The step replacing H^1(S) by a curve source rests on the degree-one
  Lefschetz standard conjecture — the algebraicity of the inverse
  Lefschetz operator, equivalently of the H^1 Künneth projector. This is a
  **theorem** (Picard/Albanese theory; in modern form, Murre's
  Chow-Künneth decomposition for surfaces), and the document cites it as
  "known via Picard/Albanese", which is the right provenance; it should
  be cited as a theorem, not as an open conjecture. The document's
  sentence compresses the mechanism: the algebraic inverse Lambda:
  H^3(S) -> H^1(S) composed after the Gysin surjection covers H^1(S),
  and the S x {pt} correspondence then places it as the H^1(S)(-1)
  Künneth summand. With that reading the step is complete.
- (D2) Scalars. The single-character projector P is defined over
  Q(zeta_114); the Q-rational statement uses the Galois-orbit projector.
  The document's W should be read as the lab's orbit-level rational
  summand. No effect on existence.
- (D3) The final composition uses the quotient trace correspondence
  p_* h^* of the alpha2 source note section 4 (paper level, listed as
  such by F06). The subject inherits that status and adds no new gap.

Section 4 of the subject (right inverse). Audit: Psi^dagger is algebraic —
the transpose of an algebraic correspondence is algebraic, and the
polarization isomorphisms on both sides are algebraic correspondences
(curve intersection forms; Poincare duality on X restricted by the
projector P, which is self-adjoint because the intersection form is
invariant under the diagonal group action and distinct character
eigenspaces are orthogonal). The document's key sentence — the Hermitian
(Hodge-metric) adjoint and the bilinear (polarization) adjoint coincide —
is the standard fact for a morphism of polarized Hodge structures (Psi
commutes with the Weil operators), and it is what makes A = Psi Psi^dagger
simultaneously an algebraic correspondence and a positive-definite
endomorphism of the Hodge structure W (definiteness uses surjectivity of
Psi). A is Q-rational, so chi_A lies in Q[t]; c_0 = +-det A != 0 by
invertibility; Cayley-Hamilton then gives A^{-1} as a polynomial in A
with rational coefficients, with I_W realized by the algebraic projector
P — the only denominator is the single rational scalar c_0^{-1}, and no
integrality is claimed or needed. Hence R = Psi^dagger A^{-1} is an
algebraic correspondence with Psi R = I_W **exactly** over Q. Tate
twists are consistent: source and target are both weight 3 and both
polarizations land in Q(-3) after the named sign adjustments.
**Verdict: HOLDS AS WRITTEN.** This is the standard semisimplicity
argument for polarizable Hodge structures, correctly instantiated.

Consequence (adopted): the special scalar identity Psi Psi^t =
-m * 114^3 P and the exact value or bounds of m are **removed as
prerequisites for rational existence**. What they were prerequisites for
— a measured, explicit chain with certified numeric entries — remains
open; the document itself states the Cayley-Hamilton coefficients are
"existentially determined from actual cohomology, not certified numeric
entries from the finite profile model". Likewise the existence argument
no longer assumes the finite model's Gysin matrices are the geometric
ones: Psi is constructed from the actual geometry (section 3 of the
subject), not from the model.

Section 5 of the subject (tensor lift). Audit: (R1 tensor R2) beta is a
rational (1,1) class on the curve products after untwisting (the R_i are
Hodge morphisms; a (3,3) class in W1 tensor W2 maps to a (1,1) class in
H^1 tensor H^1) — correct; Lefschetz (1,1) makes it a rational divisor
class (denominators cleared by a multiple, as the document says) —
correct; Psi1 tensor Psi2 is an algebraic correspondence on the product
and satisfies (Psi1 tensor Psi2)(R1 tensor R2) beta = beta **exactly** in
H^6(X1 x X2), since Psi_i R_i = I_{W_i} exactly — correct; the final step
applies the established algebraic join correspondence, whose geometric
status in our records is the Gysin record's REDUCED item (iv) (Dec31e
transfers as geometry), unchanged by this argument. **Verdict: HOLDS AS
WRITTEN as a conditional existence theorem**, with the document's own
condition doing real work: beta must be the actual geometric rational
Hodge tensor. The lift proves that IF beta is that tensor, an algebraic
cycle realizing it exists; it does not identify beta with the finite
model's tensor. That identification is the still-open Betti/profile
identification.

## E. Claim 4 — the author's scoping: ADOPTED, verified against our records

Leaf 92 is NOT supplied: explicit sampling terms and a certified rational
period (a simplexPeriod value) remain open (GAP-L19-3 stands). Explicit
resolution-center equations remain open. Exact Betti/profile
identification remains open (Gysin record REDUCED item (iii) stands).
Universal proper-support remains open (GAP-PS-1, GAP-PS-2, GAP-PS-4
stand; the subject's section 5 direction — character-restricted
projectors rather than the full diagonal — agrees with our Dec 31, 2026
proper-support scope verdict). No Lean qualification has been performed;
obligation (c) is untouched. The general primitive (2,2) fourfold case
remains a genuine Hodge-conjecture problem, as the subject states.

## F. State changes enacted by this review

1. **U15 section 6 verdict for Q_(39,63,68,80,92): superseded.** It read
   OBSTRUCTED (missing input: a verified domination). The domination is
   now supplied at paper level (alpha2 source note + F06 finite
   verification + section B of this review), and the existence-level
   diagonal certificate for U_(39,63,68,80,92) is PRODUCED at r = 2 by
   U15 sections 3-4's argument unchanged, at the same classical standard
   as the U_alpha1 certificate. The U15 document itself is not edited;
   this record is the superseding record.
2. **Gysin/cup REDUCED items (i) and (ii): superseded as prerequisites
   for rational existence.** The cylinder scalars Psi_1 Psi_1^t =
   -m d^3 P_1 (with the integer m only bounded, 1 <= m <= 21,416,915,520)
   and Psi_2 Psi_2^t = -6 d^3 P_2 are no longer prerequisites for the
   rational existence statement, by sections D above. REDUCED items
   (iii) (identification of the finite model's Gysin/cup data with the
   geometric data) and (iv) (Dec31e transfer correspondences as geometry)
   STAND unchanged. The Gysin lane's pairing-table confirmations are
   unaffected (finite-model computations in which m already cancelled).
3. **Leaf 92 obligations.** (a) The prerequisite list for the
   existence-level statement loses the cylinder-existence, exact-m, and
   scalar-identity items; its remaining inputs are exactly: Betti/profile
   identification, explicit sampling terms, certified rational period.
   (b) Universal proper-support: unchanged and open; per-host
   existence-level certificates now exist for both join quotient
   threefolds. (c) Untouched.
4. Claim ledger: appended as Part 95 of
   `corrected-assumptions-for-hodge-collaborators.md` (goal workspace).

## G. Bottom line

Every finite claim the subject rests on is CONFIRMED by exact computation
(two nodes, byte-agreeing receipts modulo node label; F06's independent
receipts concur), with one precision correction (the resultant 678352
belongs to the x4-scaled forms; Res(Q, C) = 42397/64 — nonvanishing, the
only property used, is unaffected). The alpha2 dominance argument HOLDS
AS WRITTEN at paper level. The Bloch-Srinivas certificate HOLDS WITH the
two named precision corrections (coefficient convention; t0 generality),
both standard. The cylinder existence + algebraic right inverse + tensor
lift HOLD AS WRITTEN with three named clarifications (degree-one
Lefschetz standard conjecture is a theorem and should be cited as one;
Q(zeta_114) vs orbit-level rationality of P; the inherited paper-level
status of the quotient trace correspondence). The net effect is exactly
what the author claimed and no more: the exact degree m and the special
scalar cylinder identity are no longer prerequisites for classical
rational existence on either join quotient; leaf 92 itself remains open
on the identification, sampling, and period inputs.
