# Exact Jones polynomials and cyclotomic evaluation

Module: `wsqit/jones_polynomial.py` — profiles
`wsqit-jones-polynomial/v1`, `wsqit-cyclotomic-evaluation/v1`, and
`wsqit-jones-level-evaluation/v1`. Suite:
`verification/verify_jones_polynomial.py`. Kernel:
`formal/JonesPolynomial.lean` (concrete arithmetic certificates only).

## Construction

The input is an explicit diagram record, not a picture: crossings with
signs (+1 or −1) and, per component, the strand sequence of passages
through the crossings in order, each passage marked over or under.
Every crossing must be visited exactly twice, once over and once under;
anything else is rejected. Ports at a crossing are numbered cyclically
0, 1, 2, 3 with the over passage joining 0–2 and the under passage
1–3; consecutive passages in a strand sequence are joined exit-to-entry,
so the record fixes the full arc pairing of the diagram.

The Kauffman bracket is computed as an exact state sum over all 2^n
smoothings in Z[A, A⁻¹]. At each crossing the two smoothings join ports
(3, 0)(1, 2) or (0, 1)(2, 3); which of them carries the A exponent is
selected by the crossing sign (they exchange for a negative crossing).
A state's loop count is half the number of cycles of the composed
smoothing/arc permutation, and the state contributes
A^(a−b) (−A² − A⁻²)^(loops−1). The Jones polynomial is the
writhe-normalized bracket X = (−A)^(−3w)⟨D⟩ with A = t^(−1/4): the
record carries the bracket, the normalized bracket, and the Jones
polynomial as separate typed term lists — diagram quantity, normalized
diagram quantity, and invariant, never collapsed into one another.

Cyclotomic evaluation is exact in Q(ζ_m). The normalized bracket is
evaluated at A = ζ_m^r by reducing exponents mod m and the resulting
polynomial mod Φ_m, where Φ_m is computed exactly by the divisor
recursion; the value is returned as coefficients in the power basis
1, ζ, …, ζ^(φ(m)−1). The level evaluation follows the SU(2) convention
of the queue: q = exp(2πi/(k + h)) with h = 2, i.e. t ↦ exp(2πi/(k+2)),
computed as the normalized bracket at A = ζ_{4(k+2)}⁻¹ in
Q(ζ_{4(k+2)}).

## Relation to the tree's existing cyclotomic arithmetic

Checked on prod4 on 2026-12-14 before upload: the tree's existing
cyclotomic modules are `weighted_cyclotomic_geometry.py` (exact
equal-edge planar realization; Φ computed internally via sympy inside
`realize()`, no exported Q(ζ_m) evaluator), plus cyclotomic mentions
in `weighted_assembly_spectrum.py`, `weighted_geometric_synthesis.py`,
and `weighted_spatial_audit.py`. None exposes an evaluation of a
Laurent polynomial at a root of unity in the power basis of Q(ζ_m),
so this module's exact Φ_m divisor recursion is not a duplicate of an
available API; it is consistent with the tree's exact-arithmetic
discipline and keeps the Jones layer free of a sympy dependency.

## What is verified, and what is not

Gates (targeted suite, plus the preceding polygonal-linking and
twisted-homology regressions when run on prod4): unknot (bracket and
Jones 1); two-component unlink (bracket −A² − A⁻²); R1 kinks of both
signs (brackets −A³ and −A⁻³, Jones 1 — the writhe correction doing
exactly its job); trefoil V = t + t³ − t⁴ and mirror
V = t⁻¹ + t⁻³ − t⁻⁴; Hopf link V = −t^{1/2} − t^{5/2} and its mirror;
the mirror law V_mirror(t) = V(t⁻¹) checked as a record identity on
both. Cyclotomic gates: trefoil normalized value 1 at m = 3, 4, 12 and
−3 at m = 8; Hopf 2 at m = 4, 2ζ² at m = 8, −1 at m = 12; the
conjugation identity (mirror at ζ equals the value at ζ⁻¹) at m = 5;
level values: unknot 1, trefoil 1 at level 1 and −1 at level 2.
Rejections: a crossing visited twice over, an unvisited crossing, a
sign other than ±1, a passage to an undeclared crossing, passages with
no crossings declared.

Limitations: the state sum is exponential, so diagrams are capped at
14 crossings. The diagram record is explicit and abstract: there is no
adapter yet from the polygonal geometry of queue item 2 — its records
carry crossings with edge indices and exact parameters, but not the arc
pairing a state sum needs, so building that adapter (and with it,
Jones values for polygonal knots as drawn in the assembly geometry) is
future work, as is the bigraded categorification of queue item 4, for
which this module's bracket state sum is the decategorified shadow.
The cyclotomic values are values of the polynomial, not a TQFT
partition-function claim. This is not full harness qualification.
