# Number-field graph obstruction and multisection numerical gate

All nine conductor-indexed Kalmár K3 double covers were screened for
degree-one splitting graphs over number fields of degree at most two.
This includes arbitrary Möbius graphs, not merely affine charts.

Let a graph be given by a projective coefficient pair
[A0:A1:B0:B1], with numerator A and denominator B homogeneous binary
linear forms. The branch restriction is the binary octic
F(X;A(X),B(X)), homogenizing the base and clearing the denominator
by B^4. A split lift requires this octic to be a square up to scalar
over the algebraic closure. The zero octic is also retained in the
sieve. At a prime above the chosen rational good prime, integral
projective coefficients may be reduced without all four vanishing.
The square locus of nonzero binary octics is closed: it is the image
of projective binary quartics under squaring, a projective morphism.
Thus the reduced octic is either zero or square up to scalar. This
argument includes reductions in which A and B become proportional
or have common zeros. For a number field of degree <=2 the residue
field at any prime above p is F_p or F_(p^2). Exclusion over both is
therefore sufficient, regardless of the number field's discriminant
or the coefficient height. In fact any field possessing a place
with residue degree <=2 at the indicated prime is excluded.

The exhaustive sieve enumerates every projective point of P^3(F_q)
by its first nonzero coefficient, normalized to 1; this gives
q^3+q^2+q+1 possibilities including degenerate pairs. Character signs
on P^1(F_q) must be constant on nonzero values of a square up to
scalar. Surviving pairs are tested by forcing the coefficients of
the normalized monic root and comparing its square exactly.
Prime-field results are verified against the earlier C++ sieve.
Extension fields have independently checked irreducible moduli;
the field multiplication/addition implementation is cross-checked
against polynomial arithmetic. A synthetic square form passes
for every projective vector over F_3 and F_9.

| Prime pair | Good prime | Projective vectors F_p | Projective vectors F_(p^2) | Square/zero survivors |
|---|---:|---:|---:|---:|
|2,3|13|2380|4855540|0|
|2,5|11|1464|1786324|0|
|2,7|17|5220|24221380|0|
|2,11|17|5220|24221380|0|
|2,19|11|1464|1786324|0|
|3,7|11|1464|1786324|0|
|3,19|11|1464|1786324|0|
|5,7|11|1464|1786324|0|
|5,11|11|1464|1786324|0|

The total is 64,037,848 projective coefficient pairs. In every quadratic
extension check the character filter itself rejected every pair.
Each selected prime passed the four-chart smoothness check separately.
Distinct surfaces can have identical reductions; these totals count
enumerated pairs per surface and are not asserted to be independent
geometric evidence.

## Split-curve numerical gate

For the double cover pi:S->P1xP1 with involution iota, let a smooth
base curve B of bidegree (a,b), a,b>0, split as D+D', D'=iota(D).
Neither is a branch component. The components are finite birational
over the smooth B, hence isomorphic to B, with genus (a-1)(b-1).
The ruling pullbacks f_x,f_y have square zero and intersection 2.
Adjunction gives D^2=2g-2, and D+D'=a f_x+b f_y. For delta=D-D',

    delta^2=4D^2-(D+D')^2=4ab-8a-8b.

The invariant ample class f_x+f_y is orthogonal to delta. Hodge
index implies delta^2<=0 and equality implies delta=0 in NS_Q.
Consequently smooth splitting base curves with (a-2)(b-2)>4 do not
exist, and equality cannot supply a nonzero anti-invariant class.
For rational graphs of degree d the two components are sections
with delta^2=-8-4d and intersection 2d+2. This is an exact
intersection check for future graph witnesses. For singular curves
use the arithmetic genus of D, not its geometric genus: in general
delta^2=8p_a(D)-8-4ab. These statements do not exclude arbitrary
singular curves or higher-degree multisections.

## Replay

From canonical lab root:

    g++ -O3 -std=c++17 src/kalmar_quadratic_graph_sieve.cpp -o /tmp/kalmar-qgraph
    g++ -O3 -std=c++17 src/kalmar_graph_square_sieve.cpp -o /tmp/kalmar-pgraph
    PYTHONPATH=src python3 src/kalmar_quadratic_graph_sieve.py --exe /tmp/kalmar-qgraph --prime-exe /tmp/kalmar-pgraph --discriminants witnesses/kalmar-bifibration-divisor-obstruction.json --json-out /tmp/kalmar-qgraph.json

Scope: no degree-one splitting graph over a rational or quadratic
number field for these nine surfaces. Higher-degree graphs,
higher-degree number fields, general multisections, Picard ranks,
and actual projected Fermat correspondences remain open.
