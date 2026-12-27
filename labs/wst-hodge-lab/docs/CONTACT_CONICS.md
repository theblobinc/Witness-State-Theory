# Contact-conic constructions: reducing the Fermat sextic integral quotient

## Exact identities

All calculations take place in the existing coefficient field
\(K=\mathbf Q(\mu,C)\), where \(\mu^{4}-\mu^2+1=0\), \(C^3=2\).
Take \(i=\mu^3\) and \(\sqrt 3=2\mu-i\).

For each of three smooth conics \(q=0\) in three variables, write
\[
a^6+b^6+c^6=qG+s^2.
\]
The Aoki type has \(q=a^2-Cbc\), \(s=b^3+c^3\).
The diagonal type has \(q=a^2+b^2+c^2\), \(s=\sqrt3 abc\).
The weighted diagonal type has
\[
q=a^2+C^2b^2+c^2,\qquad
s=i\sqrt3\,b(b^2+Cc^2).
\]
Indeed, putting \(B=C^2b^2+c^2\), one has
\[
a^6+b^6+c^6=(a^2+B)(a^4-a^2B+B^2)-3b^2(b^2+Cc^2)^2.
\]
This follows by expansion, using \(C^3=2\).
For disjoint triples of variables, the two identities combine into
\[
F=q_1G_1+q_2G_2+(s_1+i s_2)(s_1-i s_2).
\]
Thus \(q_1=q_2=s_1+i s_2=0\) defines a codimension-two
cycle on the smooth sextic fourfold. For the degree-six construction,
replace the second conic with a linear Fermat cancellation in two variables
and take the cube of the remaining variable for \(s_2\).

## Exhaustion of smooth diagonal contact conics

This is a bounded classification of this construction mechanism, not a
classification of all contact conics or algebraic surfaces. Normalize a
smooth diagonal conic to \(q=a^2+u b^2+v c^2\), with \(uv\ne0\).
Modulo \(q\), the sextic remainder is
\[
R=(1-u^3)b^6-3u^2v b^4c^2-3uv^2 b^2c^4+(1-v^3)c^6.
\]
A cubic has a unique normal form \(P(b,c)+aQ(b,c)\), so if its square
is \(R\), the coefficient of \(a\) is \(2PQ=0\). Work over the
algebraic closure in characteristic zero. Either \(Q=0\) or \(P=0\).

* If \(Q=0\), the binary cubic \(P\) has a definite parity in \(b\)
  because \(P(-b,c)^2=P(b,c)^2\). Up to exchange of \(b,c\), it is
  \(b(Ab^2+Bc^2)\). Comparing coefficients gives \(v^3=1\),
  \(A^2=1-u^3\), \(2AB=-3u^2v\), \(B^2=-3uv^2\).
  Squaring the middle relation and using the other two yields
  \(u^3=4\). Conversely the displayed weighted identity realizes it,
  up to sixth-root coordinate phases.
* If \(P=0\), the polynomial \(u b^2+v c^2\) divides \(R\).
  Substituting \(b^2=-v c^2/u\) gives \(u^3=v^3\).
  Sixth-root phases allow \(v=u\). Put \(w=u^3\). Then
  \[
  R=(b^2+c^2)((1-w)(b^4+c^4)-(1+2w)b^2c^2).
  \]
  The binary quadratic \(Q\) has definite parity. If it is proportional
  to \(bc\), coefficient comparison gives \(w=1\), the diagonal
  identity. Otherwise \(Q=Ab^2+Bc^2\); comparing the square of that
  quadratic with \(R/[-u(b^2+c^2)]\) forces
  \((1+2w)^2=4(1-w)^2\), hence \(w=1/4\).
  The latter is the weighted type after permuting coordinates and
  normalizing the coefficient of one squared variable to 1.

Thus only the diagonal and weighted types occur among smooth diagonal
contact conics with a cubic square remainder. The Aoki type is
non-diagonal and is not part of that classification. Any further gain
via the disjoint-triple contact-conic mechanism must involve another
non-diagonal conic, a singular conic with separately justified component
cycles, or a different mechanism.

## Purity and intersection

Each conic is nonsingular (its quadratic matrix has nonzero determinant).
Over the algebraic closure its homogeneous coordinate ring is a domain.
The two conic equations involve disjoint variables, so their quotient is
the coordinate ring of a product of irreducible affine cones, hence a
domain. In the linear case the same argument uses an affine linear space.
The cubic is nonzero there: each summand is nonzero in its own
graded factor and lies in distinct multidegrees. The three equations
therefore form a regular sequence in the polynomial ring. The
projective scheme is pure dimension two and Cohen–Macaulay; no
reducedness claim is needed. Its fundamental cycle includes scheme
multiplicities. The normal-bundle Chern computation from CYCLE_PURITY.md
applies with degrees (2,2,3) or (2,1,3), giving degree 12 or 6,
self-intersection 120 or 66 and primitive square 96 or 60.
The six-polynomial Jacobian determinants and their residue norms
independently match these values.

## Exact modular orbit expansion

The previous five-family closure had rank 1227 (including the
hyperplane-square direction), target rank 1752. New seed families:

| Family | Degree | Residue support | Rank gain | Rank after |
|---|---:|---:|---:|---:|
| Aoki–diagonal | 12 | 24 | 45 | 1272 |
| Weighted–linear | 6 | 20 | 300 | 1572 |
| Aoki–weighted | 12 | 16 | 30 | 1602 |
| Diagonal–weighted | 12 | 24 | 45 | 1647 |
| Weighted–weighted | 12 | 16 | 60 | 1707 |

All 480 added rows are direct exact period evaluations of actual translated
cycles. There were 50 separate generator controls and 4800 closure
applications. The matrix hash binds the 2248-row integral pairing matrix.
All calculations use the prior residue-period comparison and integral
generation of the affine vanishing cycles plus a plane; they do not
assume the conjecture.

## Single sufficient target

Replaying the earlier 525 target list against the enlarged closed span
gives one sufficient representative, target 0 (A), with primitive square
82, denominator 3 and 54 numerator terms. Its full symmetry orbit
contributes 45 independent missing directions. An independent rank replay
of all 45 stored orbit words gives rank 1752.

It suffices to construct an integral algebraic cycle with the same
mod-3 quotient direction as A (or an alternative cycle whose symmetry
orbit spans the remaining quotient). Equality of primitive residue
polynomials is stronger than needed. No such construction is yet
certified. Since the enlarged lattice already has full rank away from 3,
full mod-3 rank would then imply integral saturation in the rational
Hodge subspace, conditional on the established ambient comparison.
The general Hodge conjecture remains open.

## Reproduction

Use `contact_conic_search.py` with the original translate-basis certificate,
the earlier closed3 matrix and orbit-closure certificate to generate the
new exact pairing matrix and compact search witness. The previous two
cubic-identity families add zero rank, as independently recorded in
new-family-search.json. Use `contact_target_orbits.py` with the original
ambient matrix, new pairing matrix, canonical 525-target list (ordered
shards), and contact-target-input.json. Replay via
`verify_target_orbits.py`. Binary matrices are scratch-only.

## Exact finite-lattice index

The 2248 x 3126 pairing matrix independently has ranks 1752 mod 2 and
1707 mod 3. A rectangular local Smith elimination modulo (3^5), capped
at the known rational rank 1752, gives 1707 valuations zero and 45
valuations one. No nonzero remainder is present after the final pivot.
Since the starting lattice had no other prime divisors of saturation
and the enlargement contains the earlier 2-saturated lattice, the
finite new lattice has saturation index (3^{45}) and quotient
((\mathbb Z/3)^{45}), conditional on integral period comparison.
The mod-3 closure certificate shows that all ten families together add
no further mod-3 directions. Their full integral orbit lattice has the
same quotient: the finite lattice contains (3\operatorname{Sat}(L)),
and no further orbit element contributes a new quotient direction.
The remaining issue is algebraic realization, not additional local
Smith computation.

## Relation to external research

Braun, Fortin, López García and Villaflor Loyola,
[JHEP 06 (2024) 046](https://doi.org/10.1007/JHEP06(2024)046), provide
the residue and integral period framework and the localized sextic
Hodge theorem. Our computations continue that framework.

Rafael Amichis Luengo, [*The Heavy Sack Theorem*, version 4,
7 December 2026](https://hexagonmath.org/pdf/2612.00772v1), claims
the integral sextic result (and other degrees) via Shioda's map
from products of divisor classes on Fermat surfaces. This is an
unrefereed preprint; it describes no human expert review. Its
Proposition 9 reports original three-family primitive ranks 1751
mod 2 and 1226 mod 3, in exact numerical agreement with our earlier
independent closure. It reports 510 order-3 and 15 order-9 factors
for the full original orbit lattice; our earlier finite enlargement
was not the full integral orbit lattice. This additional Smith
profile has not yet been independently reproduced by this lab.
The preprint's Theorems A and B, including the claimed integral
transfer and exact local rank, require independent validation.
Our new explicit contact-conic construction and exact quotient are
independent of those assertions.

Next: reproduce the saturated lattice of the Fermat sextic surface
(rank 85 primitive), implement and validate the product-push transfer
against known plane/complete-intersection period vectors, and
screen its output against the 45-dimensional quotient. The Lefschetz
(1,1) theorem would supply algebraic divisor classes even without
explicit defining equations, if the integral comparison and transfer
are verified. Continue explicit geometric constructions in parallel.
