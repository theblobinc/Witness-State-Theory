# Explicit equation family for the R3 elliptic fourfold grid

Let E be X^3+Y^3+Z^3=0 in P², choose flex [1:-1:0] as origin, and A=E^9.
The hyperplane Z=0 meets E in three reduced points over Q(zeta_3), so
take the grid Z_3=...=Z_9=0 in the complementary seven factors.
It consists of 3^7=2187 disjoint copies of E², not 3^9 points:
the first two factors are unrestricted.

For the product hyperplane bundle (3 theta), a basis of sections is
the 3^9 multilinear coordinate monomials: choose X_i,Y_i,Z_i once
in each factor. Those with at least one Z_i for i=3,...,9 form the
exact subspace of sections vanishing on the grid. Indeed restriction
in each of the last seven factors has kernel span(Z_i) and image
dimension two; tensoring gives codimension 3²*2^7=1152, hence
dimension 18531.

Choose five sections from that linear system with generic rational
coefficients. The normal-jet and off-grid Bertini arguments in the
companion note establish that a nonempty Zariski-open set of such
tuples cuts a smooth connected fourfold Y0. Rational tuples exist
as a nonempty open in affine coefficient space over Q (Q is infinite).
This is an explicit equation FAMILY; no individual coefficient tuple
or Groebner smoothness receipt has been selected in this note.

Pull back by multiplication-by-two on all nine elliptic factors.
Upstairs ample divisors have class 12 theta and the grid lifts to
12^7=35,831,808 disjoint E² translates. Their differences give
35,831,807 independent ambient-null classes, with positive common
self-intersection 4320. The normal-bundle proof is classical and
valid for any tuple in the identified smooth open set.
This example is not the Fermat degree-114 variety, and no map from
its classes to the degree-114 exceptional profile is inferred.

For the arbitrary-V H3 transfer host the analogous imposed base
locus is {v0} times this grid, in V x A; one uses sufficiently
positive exterior divisors and r cuts, not the five cuts here.
Its geometry and self-intersection formula are in the companion note.
