# Degree 114: Fine-interior certificates and coniveau transfer

2026-12-28. Independent exact arithmetic reconstruction of the
degree-114 carrier approach reported by Deep Bhattacharjee,
"On the Hodge conjecture for Fermat varieties", Zenodo 23401546
(v1.8.0), https://zenodo.org/records/23401546 . The carrier itself is
also recorded in Appendix A.2 of the online preprint "The Piggy Bank
Theorem" (https://hexagonmath.org/pdf/2612.00291v2). These reports are
not asserted here to be refereed. This note derives the needed
finite inequalities and transfers directly using standard results
and the previously documented resolved Fermat map. No general
Hodge-conjecture theorem for Fermat fourfolds is assumed.

## 1. The carrier and quotient lattice

At m=114 use two length-five characters on the Fermat threefold:

    A=(39,57,63,80,103)
    B=(1,25,43,57,102).

Each sums to zero mod 114; their concatenation C of length 10 is
Hodge for every unit (exact check). Individually these are not
Hodge classes; their weight-three Hodge structures will be treated
by divisor support, not by IsAlgCert independently.

For a nonzero length-five character alpha of sum zero, let K be its
diagonal kernel on X^3_m and use ratios x_i/x_4, i=0..3. The open
quotient torus has character lattice
M_alpha=m Z^4 + Z(alpha_0,alpha_1,alpha_2,alpha_3), and polynomial
1+sum_{i=0}^3 x_i^m in that lattice. Its Newton polytope is simplex
P=conv(0,m e_0,...,m e_3). Its dual lattice consists of k/m
for integer k in four coordinates with alpha dot k divisible by m.
Equivalently take five integers k_i with sum alpha_i k_i=0 mod m,
using the normal (k_0-k_4,...,k_3-k_4)/m and shift k by a common
constant to min k_i=0.

A point of P has barycentric coordinates lambda_i>=0, sum lambda_i=1.
If it is in the Fine interior, then for EVERY nonzero normal of the
dual lattice one has

    sum_i lambda_i k_i >= 1     when min_i k_i=0.

Indeed the minimum of this normal on the simplex is -k_4, hence
the Fine-interior condition gives precisely the inequality above.

For A, use the following integral normals and positive coefficients:

    9 * (0,2,0,0,0)
    6 * (1,0,1,3,0)
    4 * (1,0,3,0,0).

Each dot product with A is divisible by 114. The summed inequality
requires (10,18,18,18,0) dot lambda >= 19. But the left side is at
most 18. Contradiction.

For B, use

    1  * (0,0,0,0,19)
    12 * (0,0,0,2,0)
    2  * (0,1,5,0,1)
    3  * (1,5,0,0,1)
    7  * (3,1,2,0,0).

The summed vector is (24,24,24,24,24), and the total coefficient
is 25. It demands 24>=25. Thus both Fine interiors are empty
with strict margin 1; no floating numerical or integer-point
enumeration assumption is used.

The monomial exponent vectors of each face of the simplex are
affinely independent. The Laurent polynomial is nondegenerate:
for a face, equations f=0 and all logarithmic derivatives zero
would give a nontrivial linear dependence among the augmented
exponent vectors, since every monomial value on the torus is
nonzero. Impossible. Batyrev's Kodaira dimension theorem for
nondegenerate toric hypersurfaces therefore gives kappa=-infinity
for smooth projective compactifications. In dimension three,
Mori's minimal model theorem and threefold abundance give
uniruledness for smooth projective varieties of negative Kodaira
dimension. Thus smooth resolutions of the TWO projective quotients
Q_A,Q_B are uniruled threefolds. This step uses established results,
not the false implication "absence of a holomorphic form always
gives uniruledness".

## 2. Algebraic transfers for weight-three cohomology

For any smooth projective uniruled threefold Y, a dominant rational
map P^1 x S ---> Y exists with S a smooth projective surface,
generically finite. Resolve it by successively blowing up smooth
centers, obtaining f:W->Y. f_* f^*=deg(f) id, so f_* is surjective.
The degree-three blow-up formula expresses H^3(W) as H^3(P^1 x S)
plus H^1 of smooth curve centers with a Tate shift (-1)
(point centers contribute nothing). Kunneth splits
H^3(P^1 x S)=H^3(S) + H^1(S)(-1). Multiplication by an ample
divisor is an algebraic hard-Lefschetz isomorphism
H^1(S)(-1)->H^3(S). All summands are therefore images of
H^1 of surfaces or curves shifted by (-1), via algebraic
correspondences (products, Gysin maps, pullbacks, pushforwards).

For the finite projective quotient pi:X^3_m->Q_alpha, the
invariant part H^3(X)^K identifies rationally with H^3(Q_alpha)
by finite-group averaging, compatibly with Hodge structures.
Resolve Q_alpha by mu:Y->Q_alpha and resolve the rational map
from X to Y by b:Z->X and f:Z->Y with pi b=mu f. For beta on Q_alpha,

    b_* f^* mu^* beta = pi^* beta

by the degree-one trace. Thus H^3(Y) maps by algebraic
correspondence onto a space containing the entire invariant
H^3(X)^K. Apply rational averaging over K on the target;
its image is then exactly the invariant subspace. In particular
all unit translates of the alpha line are included. Combining
with the previous paragraph gives a rational Hodge-surjective
map from a direct sum of H^1 of smooth projective surfaces/curves,
Tate-shifted, to H^3(X)^K, induced by algebraic correspondences.

Apply this independently to A and B. The tensor of the two
surjections supplies a Hodge-surjective algebraic correspondence
from a sum of H^1(S_i) tensor H^1(T_j)(-2) onto the needed tensor
in H^3(X) tensor H^3(X). The carrier unit orbit is of type (3,3)
because the length-ten concatenation is Hodge and the Shioda
zero-gluing correspondence shifts it by (1,1). Equivalently
on each unit t the two threefold weights sum to 5, giving
(4-weightA)+(4-weightB)=3. The orbit projector is rational,
and polarizable rational Hodge structures are semisimple.
Therefore some rational (1,1) class upstairs in H^2(S_i x T_j)
(or their direct sum) maps to a class with nonzero A tensor B
projection. Lefschetz (1,1) represents that rational class
by rational divisors. The algebraic correspondence sends
these divisors to codimension-three cycles on X^3 x X^3.

Now use the resolved zero-gluing correspondence on the blowup of
X^4 x X^4 with center X^3 x X^3. The exceptional map
f_* j_* p^* adds cohomological bidegree (1,1) to the degree-six
class, producing an algebraic codimension-four cycle on X^8.
The nonzero character projection follows exactly from the
b=0 one-dimensional eigenspace and trace argument in
FERMAT_GEOMETRY_CORRESPONDENCE_CLOSURE.md; the two input factors
need not be even-dimensional separately, since their PRODUCT
class is algebraic and we apply the exceptional map to it.
This realizes the length-ten carrier C. We have not claimed any
individual odd-degree input is a Hodge character or algebraic cycle.

## 3. Reduce the three actual frontier records

The exact verifier records a positive union of C and four-entry
Hodge words in each case (negative signed coefficients converted
to coordinatewise complements). Each other factor has an actual
divisor by Lefschetz (1,1). Literal cancellations yield:

| Target | Total entries joined | Complementary pairs cancelled |
|---|---:|---:|
| (1,7,78,79,86,91) | 30 | 12 |
| (1,13,43,72,103,110) | 18 | 6 |
| (1,13,43,80,102,103) | 14 | 4 |

In particular the shortest relation is simply
C + (13,51,89,75) = (1,13,43,80,102,103) plus
(25,89),(39,75),(51,63),(57,57). Verify all unit weights and
literal multiset equality with src/fermat_114_fine_interior.py.
The already established join/cancel geometric operations thus
realize all three seed characters if the classical theorem
applications and transfer proof above are accepted.

## 4. What this closes, and what it does not

Together with FERMAT_FRONTIER_GEOMETRIC_RESCUES.md, this supplies
paper-level geometric realization arguments for ALL eight
records of the existing finite frontier through degree 200.
The eight-record list is from the lab's census, not a fresh
independent proof of its completeness. The geometric statements
are not kernel-formalized and need external review, especially the
toric uniruledness and correspondence applications. No claim of
solving the universal Hodge conjecture, nor of explicit equations
for each final cycle, nor originality of the underlying 114
strategy is made. The finite separation and short literal
arithmetic witnesses are independently reproduced.

Primary standard results used:
- V. Batyrev, Canonical models of toric hypersurfaces,
  Algebraic Geometry 10 (2023), 394--431,
  https://arxiv.org/abs/2008.05814 (Fine interior/Kodaira dimension).
- S. Mori, threefold minimal model theorem, and Y. Miyaoka,
  nonnegative Kodaira dimension of minimal threefolds; see
  https://www.numdam.org/article/CM_1988__68_2_203_0.pdf
  and https://www.numdam.org/article/SB_1988-1989__31__303_0.pdf .
- Shioda--Katsura, On Fermat varieties, Tohoku Math. J. 31 (1979),
  97--115, https://doi.org/10.2748/tmj/1178229881 .
- Lefschetz (1,1), hard Lefschetz, blow-up cohomology,
  finite quotient averaging, and semisimplicity of polarizable
  rational pure Hodge structures.
