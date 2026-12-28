# Degree 114: exact complete-intersection equation search

## Scope and result

The exceptional four-curve character is
`beta=(39,80,109,5,108,1,43,103,82,25,32,57)`. The literal bridges
from beta to the four degree-114 seeds remain valid, but the prior
uniruledness/Conte–Murre argument is an existence proof and does not exhibit
the final cycle's equations. In particular the covering curves used to
prove uniruledness are not the desired codimension-two cycle in the
four-curve product.

This pass implements an independent exact certificate checker for
complete-intersection cycles on any even-dimensional Fermat hypersurface,
and a bounded search over all coordinate-block concatenations of the
linear, quadratic-distribution and cubic-distribution templates. All five
exceptional characters pass the all-unit Hodge test; none has a supported
coordinate-block partition. This is a rigorous negative result for the
specified family, not a disproof of existence or a proof that all complete
intersections fail. It narrows the equation search toward genuinely mixed
non-toric equations and non-complete-intersection cycles.

## Certificate theorem

Write `N=2k`, `X: F=sum_i x_i^m=0` in P^(N-1), so dim X=N-2.
For an input list of k equation pairs let

    F = sum_j f_j*g_j,
    Z = V(f_1,...,f_k) in P^(N-1),
    H = (f_1,g_1,...,f_k,g_k),
    D = det(Jac(H)).

The first identity is checked in characteristic zero. The f_j are a
regular sequence of homogeneous forms of positive degree, and
deg(f_j)+deg(g_j)=m. Thus Z is a genuine middle-dimensional
complete-intersection cycle in X. Reducedness and smoothness of Z are
not prerequisites for using its fundamental cycle; multiplicities are
included.

The classical complete-intersection residue theorem identifies its
primitive Poincare dual with the residue polynomial D up to a nonzero
normalizing scalar. See R. Villaflor Loyola, *Periods of algebraic cycles
(2018)*, theorem on complete intersection algebraic cycles, slides 44–47:
https://www.mat.uc.cl/~roberto.villaflor/pdf2/res/Presentacion.pdf
and the later exposition of the complete-intersection formula in
https://www.mat.uc.cl/~roberto.villaflor/pdf2/res/33CBM17.pdf
(Theorem 8.2). This theorem is invoked mathematically, not proven by Lean.

The Fermat Jacobian ring is C[x]/(x_i^(m-1)). For the character a, the
monomial x^(a-1) lies in the central graded piece when sum a_i=k*m.
The diagonal action, including the volume form, has character a.
The complementary character bar(a)=m-a pairs with a through the socle
x_1^(m-2)...x_N^(m-2). Therefore nonzero coefficients c_a and c_bar(a)
of D give a nonzero residue pairing: the product c_a*c_bar(a) is its
socle coefficient, up to a nonzero Hessian and residue scalar. This is
a nonzero-intersection certificate, not a numerical value of the
intersection number. In particular the rational unit-orbit projector
of Z is nonzero; its signed self-intersection is strictly positive by
the Hodge–Riemann bilinear relations. Projector graphs are algebraic.
The character is checked at *all* units modulo m before certifying this.

### Exact finite-prime certificate

Coefficient parameters u_j satisfy monic integer univariate
polynomials h_j. The polynomials in the input have rational
coefficients with denominators prime to a specified p>m. We check
F=sum f_j g_j modulo the h_j symbolically over Q. Each proposed residue
root r_j has h_j(r_j)=0 and h'_j(r_j)!=0 mod p. Hensel lifting gives
algebraic p-adic roots u_j lifting these residues. They generate a
finite algebraic number field which can be embedded in C. The identity
holds in this field. This is an explicit field construction by
polynomial relations and a compatible prime, not a minimal-field claim.

An exact Groebner computation over F_p checks the ideal of the f_j
has height k, using the minimum support-hitting set of its initial
monomial ideal. Projective upper semicontinuity bounds the characteristic
zero fiber dimension above by the special fiber dimension. Krull's height
bound gives the reverse inequality; the f_j are therefore a regular
sequence in the polynomial ring over the characteristic-zero field.
This argument applies even if a specialization degenerates (such a
specialization simply fails the checker if its height drops).

Sparse determinant coefficient extraction uses subset dynamic programming
over F_p with target-exponent truncation only, no floating point.
If each complementary coefficient is nonzero at this prime, its
characteristic-zero value in the selected number field is nonzero.
A zero result modulo p is INCONCLUSIVE in characteristic zero.
This distinction is particularly important for a future search using the
effective Jacobi field of beta.

## Replayed controls

The checker uses the following exact factorizations (geometric sums
supply g_j), with m=114:

- Pair: f=x0-t*x1 with t^114=-1, g=sum x0^(113-j)(t*x1)^j.
- Quadratic distribution: f1=x2^2-t*x0*x1, t^57=-2;
  f2=x3^57-i*(x0^57-x1^57), i^2=-1.
- Cubic distribution: f1=x3^3-t*x0*x1*x2, t^38=-3;
  f2=x0^38+x1^38+x2^38. The complementary factor of f2 is
  U^2+V^2+W^2-UV-UW-VW for U=x0^38,V=x1^38,W=x2^38.
- Degree-114 fourfold control: join disjoint quadratic-distribution
  and paired blocks by using their equations simultaneously in
  six variables, with separate parameters. This is an actual
  complete intersection surface in P^5, not just a word reduction.

The script records exact prime, roots, characteristic-zero identity,
initial ideal, determinant coefficients, and nonzero product.
The two divisor controls give complementary products 64 mod 137 and
58 mod 127 respectively, independently of the prior Fourier
intersection calculations giving -57 and -38.
It also computes the *entire characteristic-zero* determinant support
of each standard template, modulo the monic relations and the Fermat
Jacobian ideal. These are exactly the 113 paired, 112 ordered d2 and
222 ordered d3 words (the latter includes the swapped middle entries).
No reliance on a modular vanishing test enters the negative block
search. Under disjoint coordinate blocks the Jacobian determinant
factorizes, so the exact support test exhausts that family.

## Additional obstruction: monomial parametrizations

Suppose an irreducible middle-dimensional cycle in X is the closure
of a torus translate parametrized by Laurent monomials
x_i=c_i t^(v_i) (allow identically zero coordinates as well).
Group nonzero coordinates by the equality of exponent vectors v_i.
Distinct Laurent monomials are linearly independent, and multiplication
by m preserves distinctness of lattice vectors. The Fermat equation
therefore forces the sum of c_i^m in every group to vanish. Every
group contains at least two coordinates. If there are b groups,
their exponent differences span a lattice of rank at most b-1,
so the projective image has dimension at most b-1.
The required dimension k-1 implies b>=k. But 2k total coordinates
imply b<=k. Equality forces all coordinates nonzero and exactly two
per group, with c_i^m+c_j^m=0. Hence each group gives an actual linear
equation x_i=(c_i/c_j)x_j and the irreducible cycle is that paired
linear P^(k-1).

Consequently no new exceptional projection can come from a pure
middle-dimensional torus coset or monomial parametrization in the
original Fermat coordinates. This statement does not exclude non-toric
maps, toric ambient varieties with nonmonomial equations, or sums and
correspondences of different kinds. It provides a precise reason to
concentrate on mixed equations in the non-toric covering lane.

## Additional obstruction: smooth section equations

A second inexpensive rejection criterion follows from weak Lefschetz.
Let X be a smooth hypersurface of dimension 2r, r>=1, and let H be
a smooth ample hypersurface section on X (e.g. a smooth intersection
with any projective hypersurface). If a dimension-r cycle Z lies
in H, then its class on H has degree 2r-2, strictly below
dim H=2r-1. Weak Lefschetz identifies that group with H^(2r-2)(X);
for a hypersurface X in projective space it is generated by the
appropriate hyperplane power. Gysin pushforward to X therefore
gives an ambient hyperplane class and **zero primitive projection**.
Every individual defining equation of a sought nonzero-primitive
CI must cut a singular section of X. This is a search constraint,
not a guarantee: a singular section does not by itself supply a cycle.

For the Fermat equation and a proposed hyperplane sum c_i*x_i=0,
the tangency test is exact: it is singular precisely if the critical
system x_i^(m-1)=lambda*c_i admits a nonzero projective solution
on F=0 and the proposed hyperplane. (Euler's identity makes one
of the last equations redundant when lambda is nonzero.) The
same test generalizes to a higher degree defining equation by
testing the nonzero projective solutions of Jacobian minors.

## Usage

    python3 src/fermat_exact_ci_search.py --json-out fermat-114-exact-ci-search.json
    python3 src/fermat_exact_ci_search.py --candidate candidate.json

A candidate JSON supplies degree, character, prime, optional parameters,
and k pairs f,g. Each parameter specifies its monic integer polynomial
coefficients in ascending order and its residue root. Each equation
is a list of [rational coefficient, exponent tuple] terms in the
variables x0,...,x_(N-1),u0,...,u_(s-1), in that order.
No expression evaluation or floating point is used.

Examples can be generated with the built-in template functions. A
standalone degree-4 Fermat surface candidate is included in the test
suite. The CLI validates the hypotheses listed above or fails closed;
it is not a generic cycle-class algorithm for arbitrary ideals or a
universal proof of the Hodge conjecture.

Remains open: explicit equations for beta (or one actual frontier
seed, transported back via the dual bridge), an effective field and
equation degree for such a cycle, and formalization of the residue
and geometric realization theorems.
