# Nonlinear and explicit cone reference-plane evaluations

2026-12-27. Complementary to NONLINEAR_GEOMETRY_AND_BLOCK_PERIODS.md and
NONLINEAR_PLANE_INTERSECTION_CHECK.md: the latter checks entire seed orbits;
this lane checks exactly the selected source rows including the signed cone.

Let P be the reference plane with matching (01)(23)(45), phase (2,0,0).
For each regular complete-intersection surface Z with equations f1,f2,f3
of degrees d1,d2,d3 in P5 and contained in the smooth sextic X, restrict
these equations to P. The exact coefficient field is Q(mu,c), where
mu = exp(pi i/6) and c^3=2. No residue determinant is used to calculate
the lengths. The previously established regular-embedding and purity
arguments apply to these equations, including the explicit divisor cone.

If W=P intersect Z is zero-dimensional, its intersection multiplicity
is its scheme length (proper intersection of regular embeddings in X).
Compute the length by the Hilbert series of the leading monomial ideal
of a homogeneous Groebner basis, rather than counting geometric points.

If W has a divisorial component, let D be the common polynomial gcd
divisor of the restricted equations, degree d, and J the ideal after
division by that gcd. The projective residual scheme has finite length
ell. The localized intersection class is
c(N_{Z/X}|W) cap s(W,P), in dimension zero. The normal bundle has
first Chern class (d1+d2+d3-6)H. For the residual subscheme, at every
point one complementary factor gi is a unit (smoothness of X, since
F=sum fi gi); the restricted identity sum gi(fi/D)=0 makes J locally
two-generated, hence regular when supported in dimension zero.
On the blowup of J, the pullback of the intersection ideal has divisor
pi*D+E; pushforward of E and the cross term pi*D.E vanish in
codimension one and two respectively, and -pi*(E^2) has degree ell.
Thus the Segre formula gives

    P.Z = ell - d^2 + (d1+d2+d3-6)d.

If P is contained in Z, use the second Chern class of the restricted
normal bundle, namely sum_{i<j} di*dj - 6 sum_i di + 36.
This is the refined Gysin/Segre formula (Fulton, Intersection Theory,
Section 6.2); the residual computation is explained here rather than
assuming properness for the excess cases.

## Exact results

The source descriptors of all 1244 nonlinear seed rows were restricted
and checked against the original reference-plane evaluation column.
1192 proper intersections and 52 excess cases match exactly. In addition,
each of the 45 signed explicit cone orbit rows was expanded in its
38 geometric summands (1710 exact summand evaluations), then combined
with its integral hyperplane correction. All 45 match exactly.

Together with the earlier 1003 linear rows and h^2, this covers the
reference-plane column of the full 2293-row source, not every primitive
Pham evaluation. This is independent of the numerical residue engine
for this column; the independently computed nonlinear primitive Fourier
profiles are a separate check, still reliant on the classical residue
comparison. In particular this is not the formal signed-entry binding
for all columns nor a kernel qualification of geometric comparison.

Replay from the lab root:

    PYTHONPATH=src python src/nonlinear_plane_intersections.py witnesses /tmp/nonlinear-plane-intersections.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_nonlinear_plane_intersections.py

The witness stores the exact leading monomial lists and multiplicities,
row indices, signed cone summands and correction. The full replay is
the regeneration command; the unit tests check local length/excess
examples and the published record counts.
