# Explicit supplemental divisors on X^2_114

The direct beta-to-carrier and beta-to-three-seeds bridges use only the
standard surface characters S_2(a)=(a,a+57,-2a,57) and
S_3(a)=(a,a+38,a+76,-3a), entries reduced modulo 114.
Here are explicit smooth complete-intersection curves realizing them,
with exact nonzero Fourier projections. These constructions and the
incidence transfer equations do not yet give equations for beta itself.

## Degree-two distribution

Put m=114, n=57, zeta=exp(2*pi*i/m), lambda^57=-2.
Inside the all-plus Fermat surface take C defined in P^3 by

    x2^2=lambda*x0*x1,
    x3^57=i*(x0^57-x1^57).

The identity U^2+V^2-2UV=(U-V)^2 proves inclusion. These two forms
define a smooth complete intersection: when x2,x3 are nonzero the
two gradients are independent via those coordinates; when x2=0
one of x0,x1 is zero and the other and x3 nonzero; when x3=0,
x0,x1,x2 are nonzero and the gradients are again independent.
The two equations have degrees 2 and 57. Hence deg C=m and
adjunction on the Fermat surface gives C^2=m*(2+57-m)=-6270.

Translate by the diagonal group with k1=0. Write j=2k2-k0 mod m,
epsilon=(-1)^(k3-k0), delta=-(-1)^j. The translate C_(j,epsilon)
has x2^2=lambda*zeta^j*x0*x1 and
x3^57=epsilon*i*(x0^57+delta*x1^57). All 228 pairs (j,epsilon)
occur equally often. For j=0 the two epsilon curves sum to the
quadric-section divisor, so the opposite-sign intersection is
2*deg C-C^2=6498.

For j!=0 the two quadric equations imply x0*x1=x2=0.
At x1=0 there are 57 points iff epsilon=1; at x0=0 there are 57
points iff epsilon=(-1)^j. Intersection multiplicity is 2:
on the smooth Fermat chart the two local curve equations force
the vanishing coordinate and x2^2, with the other coordinate a unit.
Thus C.C_(j,epsilon) is 114 for each satisfied endpoint condition.

The inverse character weight is epsilon*zeta^((a-57)j).
For odd j the two intersections cancel in the Fourier sum; for even
nonzero j their difference is 228. Since a is not divisible by 57,
sum over even j!=0 of zeta^((a-57)j) is -1. Thus

    <e_{S_2(a)}[C],[C]> = (-6270-6498-228)/228 = -57.

It follows that all 112 admissible S_2(a) eigenspaces have nonzero
projection. The rational unit-orbit projector is a rational graph
average and gives a genuine rational divisor for each orbit.

## Degree-three distribution

Put n=38, omega=zeta^38, lambda^38=-3. Take the complete intersection

    x3^3=lambda*x0*x1*x2,
    x0^38+x1^38+x2^38=0.

The identity U^3+V^3+W^3=3UVW for U+V+W=0 proves inclusion in X.
The two gradients are independent if x3!=0 (use its derivative in
the cubic equation); if x3=0 exactly one of x0,x1,x2 vanishes,
and the cubic derivative there is nonzero while the other equation
has nonzero derivative in a nonvanishing coordinate. Again deg C=m
and C^2=m*(3+38-m)=-8322.

Set k0=0, j=3k3-k1-k2 mod m, r=-k1 mod3, s=-k2 mod3.
Then r+s=j mod3 and the translate equations are
x3^3=lambda*zeta^j*x0*x1*x2 and x0^38+omega^r*x1^38+omega^s*x2^38=0.
All 342 choices occur equally often. For j=0 the three linear-in-powers
factors are the factorization of U^3+V^3+W^3-3UVW. The two different
ones intersect C each at 3*38^2=4332 points, all nonzero, transversely
(the third factor is a unit). Their sum is also
3*deg C-C^2=8664 by the cubic-section formula.

When j!=0, x3=0 and exactly one of x0,x1,x2 vanishes. At x0=0 there
are 38 intersections iff r=s, at x1=0 iff s=0, and at x2=0 iff r=0.
Near each such point the other factors are units and both curves
are locally given on X by their respective cubic equation. The
difference forces the zero coordinate and x3^3, so each intersection
has length three. The intersection number is therefore 114 times
the number of the three satisfied conditions.

For S_3(a), the inverse character weight is zeta^(aj)*omega^(r+2s).
For j=0 the weighted sum is -8322-4332. For nonzero j=0 mod3 the
sum over r,s is 342; for other j the contributions vanish by
1+omega+omega^2=0. Since a is not divisible by 38, the sum of
zeta^(aj) for j!=0 divisible by 3 is -1. Consequently

    <e_{S_3(a)}[C],[C]> = (-8322-4332-342)/342 = -38.

All 111 admissible S_3(a) eigenspaces thus have actual nonzero divisor
projections. The Python replay independently evaluates both finite
Fourier sums in the cyclotomic ring for every admissible a and checks
all unit Hodge conditions.

## Explicit fields and usage

The displayed d=2 curve and its orbit graph projection are defined over
Q(zeta_228,lambda) with lambda^57=-2; the d=3 version over
Q(zeta_114,lambda) with lambda^38=-3. These are explicit fields for
these supplemental divisors, not minimal fields or fields for beta.
All surface factors in the five direct four-curve bridges are among
these S_2 and S_3 words up to permutation. The explicit incidence
join and deletion correspondences therefore reduce the equation gap
to the initial exceptional beta cycle, not the bridging divisors.
The intersection argument here is classical mathematics and the
Fourier sums are exact computational certificates, not a Lean proof.

Replay: python3 src/fermat_114_explicit_standard_divisors.py
