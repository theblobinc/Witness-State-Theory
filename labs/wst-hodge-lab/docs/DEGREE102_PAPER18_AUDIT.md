# Degree-102 carrier — audit of rStation paper 18, Section 9

Source: "Complementary quotient support and Hodge classes on powers of
sextic bidouble covers", rStation paper 18 (downloaded markdown
sha256 `522261f37d1e2645...`).  Unrefereed research report.  It
proposes a geometric construction for exactly this lab's stabilized
degree-51 carrier

    alpha102 = (7, 19, 25, 51, 60, 68, 87, 91)  at degree 102,

split as b = (7,19,60,68,50), c = (25,51,87,91,52) with 50+52 = 102,
plus the curve character gamma = (26,87,91).

## What this lab independently replayed exactly

(`src/degree102_paper18_audit.py`, 7 tests)

- Ages (102c) for all 32 units mod 102; Hodge numbers of both
  threefold summands (0,16,16,0); alpha is the stabilized degree-51
  carrier; complementary cancellation recovers alpha.
- Field identities: R^34 = x^19/T^60 modulo Z^102 =
  x^19 y^60 z^68 h^50 (monomial exponent-vector proof), W^3 = R^2 h z,
  the Weierstrass transformation eta^2 = D - H X^3, the base
  parametrization (102g), deck exponents t -> zeta^27 t, X -> zeta^2 X,
  and the invariant coordinates (102h) giving exactly
  F(s,a) = 16 a s^3 (s^4+a^17)^2 (s^5-4s^4-4a^17) in (102i).
- F has bidegree (16,52); F(1/b,1/c)/F_infinity = 1/(b^18 c^54),
  matching the section-of-O(18,54) homogenization.
- The three weighted charts: equation multiplicities 60/246/264,
  F-orders 61/246/265, canonical residue orders -6/-21/-23, and the
  chart-2 exceptional initial form 16 z^2 (z^4+1)^2.  The regularity
  inequalities (102n) follow from these orders and are inconsistent:
  17(4i+j) = 3(17i+4j) + (17i+5j) forces 102m <= 101m.
- The Shioda-Katsura pullback (102s) sends beta (102q) to
  (c, -gamma) at the character level; beta's non-pair part is the
  2-standard tuple s_{2,25}.
- The explicit Aoki surface (102r) lies on the Fermat fourfold by the
  factor-times-complement identity using A^51 = -2, zeta^102 = -1;
  the four-variable Jacobian determinant coefficient of
  x^24 z^50 y^75 T^51 is exactly 530604 i A^25 (sparse
  Gaussian-integer determinant, this lab's own computation).
- Aoki's order-17 parity detector nu (report Section 10) vanishes on
  all degree-102 standard tuples (39 odd-prime + 50 p=2 words) and
  all linear pairs, while nu(alpha102) = 1 (only entry 60).

## What remains paper-level (not independently verified here)

- Normality, adjunction and the projection formula identifying
  H^0(W, omega^m) with H^0(P^1xP^1, O(m,7m)) (Sec. 9.2); extension
  across the codimension-two singular locus; threefold MMP/abundance
  giving uniruledness (Hoering-Peternell, cited).
- Lemma 5 (quotient trace with retained N^1 divisor-supported error),
  Lemma 7 (curve generation from complementary quotients), and the
  Section 8.3 equivariant regularization producing model T.
- Shioda-Katsura 1979 Theorem 1.7 / Proposition 2.4
  generic-product-term identification in both transfers; Aoki 1987
  Remark 2-2 standard cycles as the published nonzero-component input.
- Rational projector and field-action assembly from one character
  line to the full rational orbit summand (standard, cited).

## Status

The arithmetic/finite layer of Section 9 is fully reproduced; no
discrepancy was found.  The geometric conclusion (alpha102 orbit
algebraic) remains conditional on the paper-level items above.  This
is currently the most direct proposed route to Gate 3 for the
degree-51/102 carrier and supersedes blind cycle search for it.
It is known-case territory if completed (cf. Aoki gap theorem route),
not a proof of the universal Hodge conjecture.

Follow-up 14 update: the paper-level items were audited in
`docs/DEGREE102_GEOMETRIC_LEMMA_AUDIT.md`.  Lemma 5 (with the
Arapura coniveau formula checked verbatim), Lemma 7, Section 9.2
normality/adjunction, and the MMP uniruledness step are accepted at
paper-proof level with hypotheses checked; both Shioda–Katsura
transfers now have the direct trace proof
`WST-SHIODA-KATSURA-TRACE-1` (scalar `+102`, exceptional-component
exclusion by nonzero omitted characters).  Lemma 7 and the
supported-error transfer are formalized abstractly in the staged
Lean file.  Machine-verified geometry remains open.

SPDX-License-Identifier: MIT OR Apache-2.0
