# Kalmár Jacobian height-four section exclusion

2026-12-28. Exact finite-field enumeration, distinct from geometric Picard-rank determination.

For each of the nine (4,4) double covers, the two elliptic Jacobians have
Weierstrass equation V^2 = U^3 - 27 I U - 27 J with coefficients of degrees
at most 8 and 12 respectively (see KALMAR_BASE_FIELD_DESCENT_CORRESPONDENCE.md).
For a prime p > 3 where 4 I^3 - J^2 has degree 24 and is squarefree modulo p,
the global Weierstrass K3 is smooth over Z_(p): the simple discriminant zeros
give I1 fibers, and the leading coefficient condition guarantees a smooth
fiber at infinity. The arithmetic model is the standard Weierstrass
construction over P1 with line bundle O(2). These conditions are checked
separately for every reduction used.

## Section specialization and height

Let P be a section over Q with P distinct from the zero section O and
P.O=0. More generally take a number field with a prime of residue degree
one over p. The closure of P on the smooth proper K3 model is an effective
Cartier divisor. Its special cycle has intersection 1 with the fiber F,
so it is a section P' plus vertical components. All special fibers are
irreducible; thus its numerical class is P'+kF, k>=0. The section curves
are rational, so adjunction gives P^2=(P')^2=-2. Constancy of intersection
numbers in a smooth proper family gives -2=-2+2k, hence k=0.
Also 0=P.O=P'.O. In particular P' cannot be O, whose self-intersection is -2.
Thus if there is no section disjoint from O over F_p, there is no such
section over Q (or over a number field with a degree-one prime over p).

With no reducible fibers the orthogonal Mordell-Weil height divisor of
a section is P-O-(2+P.O)F; its negative square is 4+2P.O. This gives the
Shioda height convention, not the height divided by two. Every nonzero
section is non-torsion and has height at least 4; excluding disjoint
sections raises the lower bound to 6. This does not exclude sections
that meet O, and does not exclude sections over arbitrary number fields
or over Qbar.

## Exact exhaustive computation

A section disjoint from O lives entirely in the affine Weierstrass charts.
Its U,V coordinates are global sections of O(4), O(6), equivalently
polynomials of degrees at most 4 and 6 in the base coordinate.
Conversely a polynomial solution gives a section disjoint from O,
including at infinity after scaling U by x^-4 and V by x^-6.

Evaluate U at five distinct points 0,...,4 of F_p; these values determine
U uniquely by Lagrange interpolation. At each point keep precisely the
values for which U^3-27IU-27J is a square (including zero). Screen at
all other finite points and infinity using the same condition, then
construct the polynomial RHS and test exact squareness by descending
coefficient recovery. A nonzero square has exactly two signed roots;
the identically zero RHS has one. This is exhaustive, not a search over
a small coefficient box. For p=7 the alternative enumeration of every
coefficient tuple crosschecks the interpolation enumeration.

| Model | x-base exclusion prime | y-base exclusion prime |
|---|---:|---:|
| 2,3 | 7 | 13 |
| 2,5 | 11 | 11 |
| 2,7 | 7 | 17 |
| 2,11 | 17 | 11 |
| 2,19 | 11 | 11 |
| 3,7 | 11 | 17 |
| 3,19 | 11 | 11 |
| 5,7 | 7 | 11 |
| 5,11 | 11 | 11 |

The 21 reduction runs include three nonempty controls: y-base (2,5)
at 7 has 4 signed sections, y-base (2,19) at 7 has 4, and y-base (3,7)
at 11 has 2. None is asserted to lift. Every pencil has at least one
zero-section reduction, so all 18 rational height-four possibilities
are excluded. A degree-one prime over the listed exclusion prime
suffices for the same conclusion over a number field.

The next useful test is higher intersection P.O, which requires
rational functions with controlled poles, not this polynomial ansatz;
for geometric sections one must consider extension fields, where the
finite-field enumeration may have additional solutions. Neither this
obstruction nor the degree-four torsor map produces a new divisor
or a Fermat correspondence. No change to the four unresolved seed
obligations or to Lean qualification.

Replay:
```
python3 src/kalmar_height_four_sections.py --json-out /tmp/kalmar-height-four.json
PYTHONPATH=src python3 -m unittest -v src/test_kalmar_height_four_sections.py
cmp /tmp/kalmar-height-four.json witnesses/kalmar-height-four-sections.json
```

Portability regression: SymPy 1.12 can promote products with integer scalars from GF(p) to ZZ. The verifier constructs I,J over ZZ and explicitly converts the final discriminant to GF(p) before its degree and gcd checks. Bad reductions (2,5) at 5 and y-base (2,3) at 7 are regression-tested.
