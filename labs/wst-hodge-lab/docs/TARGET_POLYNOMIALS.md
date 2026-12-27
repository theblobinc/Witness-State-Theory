# Exact residue target polynomials and synthesis constraints

2026-12-27. In response to S€GF4ULT's suggested Taylor coefficient
extraction, use the exact coefficients from our certificates instead
of attempting to infer them from a numerical Taylor approximation.

For each target use the particular sparse integer combination of the
1752 selected actual cycles and h^2, divided by the recorded divisor.
The primitive residue of h^2 is zero. Sum the corresponding translated
and permuted Jacobian determinants exactly in Q(mu,c), with
mu^4-mu^2+1=0 and c^3=2. This yields homogeneous degree-12 classes
in the Jacobian ring Q(mu,c)[x_0,...,x_5]/(x_i^5), in the earlier
normalization of the determinant residue. The vectors represent
Hodge classes by the published comparison, not defining equations
for surfaces.

| Target | Square | Numerator cycle divisor | Residue denominator | Monomials |
| --- | ---: | ---: | ---: | ---: |
| A | 82 | 3 | 1 | 133 |
| B | 630 | 3 | 1 | 452 |
| C | 9610 | 27 | 1 | 1219 |

Each coefficient belongs to the integral ring Z[mu,c]. This does
NOT imply the target divides integrally in the cycle group or has
an integral algebraic representative. All 3125 affine periods per
target were independently regenerated from the polynomial and matched
exactly, as did the primitive self-intersection; the plane pairing
is preserved from the original certificate. No Taylor approximation
or unproved algebraic independence of Gamma values is used.

For a regular complete intersection contained in the Fermat equation
F=sum x_i^6, seek three homogeneous factor pairs (f_i,g_i) satisfying
F=sum f_i*g_i, deg f_i+deg g_i=6. The corresponding Jacobian determinant
must reproduce the proposed target residue class, possibly after
taking an integral combination or changing by tested cycle classes.
A candidate need only generate the desired mod-3 quotient direction,
rather than equal the precise representative.

An exact necessary norm screen enumerates all 35 unordered degree
triples with 1<=d_i<=5. With D=d_1*d_2*d_3 the primitive square is
D*(36-6*sum d_i+sum_{i<j}d_i*d_j)-D^2/6. None of these primitive
squares equals 82, 630 or 9610. Thus a single complete intersection
with these degrees cannot have primitive projection exactly equal to
any of our three representatives. This does not rule out a complete
intersection with a different norm in the needed quotient direction,
combinations of cycles, non-complete-intersection surfaces, or
other degrees outside the stated factor-pair search.

The ordinary logistic sigmoid has Taylor series at zero
1/2+x/4-x^3/48+x^5/480-17*x^7/80640+... .
Its rational Taylor polynomials may be used as a search ansatz or
surrogate, but a finite analytic match cannot certify equality in the
Jacobian ring, ideal containment, or algebraicity. Any two proposed
Gamma-based sigmoid functions need exact definitions and a separate
argument for algebraic independence if it is used. The prior Gamma
period factors already reduce to exact algebraic coefficients for
these Hodge characters; independence is not required for the present
construction search.

Next: use the sparse degree-12 target polynomial and mod-3 quotient
test in an exact polynomial-factor synthesis engine, starting with
Target A. Use the norm screen to avoid searching for an impossible
single-CI exact representative. Geometric realization remains open.
