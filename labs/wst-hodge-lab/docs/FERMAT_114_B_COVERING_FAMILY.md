# Degree 114 B quotient: explicit non-toric covering family

## Result and scope

The B character is (1,25,43,57,102), at level 114. Its quotient threefold
admits the following explicit dominant family of **connected, genus 1766
curves** with canonical degree at most -4 on a smooth projective toroidal
resolution. This independently gives uniruledness by the moving-curve
criterion of BDPP in characteristic zero. The three maps to the product
base are rational; the lifted curves themselves are not rational. No
rational parameterization of the threefold, rational-curve equations, or
Lean geometric proof is asserted. No assumption on toric projection
rationality is used.

## 1. Function-field identification

Reorder the B coordinates to weights (1,43,25,102,57), and work on the
projective Fermat chart with last coordinate one. Write z_i for the
114th powers of coordinates, with z_5=1 and sum z_i=0. The invariant
function field for the kernel of B over C is

    C(z1,z2,z3,z4,t),  z1+z2+z3+z4+1=0,
    t^114=z1*z2^43*z3^25*z4^102.

Indeed the invariant Laurent lattice is 114 Z^4+Z(1,43,25,102); the
monomial of weight B generates the character quotient (first weight one).
The normalized extension has degree 114, e.g. by the simple order at
z1=0. This is the function field of the quotient of the Fermat threefold of degree 114.

Set

    x=-z1/z2,
    y=-z3/(z1+z2),
    w=-(z1+z2+z3)/z4.

These coordinates give an invertible rational transformation on the base:
z4=1/(w-1), p2=-w/(w-1), p1=p2/(1-y),
z3=-y*p1, z2=p1/(1-x), z1=-x*z2. Consequently

    t^114=-x*y^25*w^69/( (1-x)^44*(1-y)^69*(w-1)^171 ).

Absorbing factors of exponent 114 gives the normalized cyclic cover of
(P^1)^3,

    T^114 = -x*(1-x)^70 * y^25*(1-y)^45 * w^69*(w-1)^57,

where T=t*(1-x)*(1-y)*(w-1)^2. The replay checks every monomial exponent
and sign exactly. The constant -1 is retained over Q and may be absorbed
by a 114th root of -1 over C; it introduces no additional branch locus.
The triple weights at zero, pole, one are (1,43,70), (25,44,45), (69,102,57).
Hence this is a direct birational presentation of B, not a separate
three-curve tensor assumed to transfer to B.

## 2. Explicit covering configuration

Write s for the parameter of P^1. Take squarefree monic polynomials
a,b,f,r,l,m with respective degrees 3,7,2,19,1,1 and disjoint roots.
Let c,d,e be independent nonzero scalars. For the first rational map,

    F1=c*a*b*l/(f^5*m).

Its numerator-minus-denominator has degree 11. Split its simple roots
into a distinguished linear monic factor n and a degree-ten factor g
(including its leading coefficient), so c*a*b*l-f^5*m=n*g. Set

    F2=d*a^5*f/(b*g),    h=d*a^5*f-b*g,
    F3=e*b*h/(a*f*r),    q=e*b*h-a*f*r.

The following finite specialization is over Q: choose roots 1..3 for a,
5..11 for b, 13,14 for f, 21..39 for r, 41 for l, 43 for m, and 0 for n.
Set c=f(0)^5*m(0)/(a(0)*b(0)*l(0)); take d=3, e=5. All ten blocks
a,b,f,g,h,r,q,l,m,n remain degree-preserving, squarefree and
pairwise coprime modulo 1000003. The replay verifies these conditions
as well as all three exact zero/pole/one factorizations over Q; it follows
that these properties hold in characteristic zero and on a nonempty open
parameter locus.

| Block | Degree | F1 condition | F2 condition | F3 condition | Weight W | gcd(W,114) |
|---|---:|---|---|---|---:|---:|
| a | 3 | zero | zero^5 | pole | 228 | 114 |
| b | 7 | zero | pole | zero | 114 | 114 |
| f | 2 | pole^5 | zero | pole | 342 | 114 |
| g | 10 | one | pole | — | 114 | 114 |
| h | 17 | — | one | zero | 114 | 114 |
| r | 19 | — | — | pole | 102 | 6 |
| q | 24 | — | — | one | 57 | 57 |
| l | 1 | zero | — | — | 1 | 1 |
| m | 1 | pole | — | — | 43 | 1 |
| n | 1 | one | — | — | 70 | 2 |

The maps have respective degrees 11,17,24, all three special fibers of
each map have precisely those degrees, and infinity is nonspecial.
The total degree is 52 with 85 distinct special points. The weights are
the positive branch residues; true pole weights differ from them by
multiples of 114, irrelevant for gcd and connectedness.

The scalars c,d,e give a dominant evaluation family. On the finite
étale choice of a simple root n, F1 depends only on c, F2 depends on c,d,
and F3 depends on c,d,e. Fix a nonspecial evaluation point s_*. The
Jacobian with respect to the scalars is triangular; the three diagonal
entries are respectively F1(s_*)/c, F2(s_*)/d, and F3(s_*)/e, nonzero.
At s_*=-1 the script verifies that every block is nonzero modulo 1000003,
with Jacobian diagonal (434329,585590,592445) and determinant 372753 modulo
that prime. The finite labelled-root cover is étale over squarefree
polynomial data, so this certifies the rank in characteristic zero.
The explicit specialization is in the required open locus, so this
proves generic dominance onto (P^1)^3. Fixing c via n=0 was only a single
witness for nonemptiness; in the covering family c is free.

## 3. Connected lift and numerical canonical bound

Let Y be the normalization of the above cyclic cover of S=(P^1)^3,
let Z→Y be a smooth projective toroidal resolution, and write pi:Z→S
for the composite. Let E be the reduced full inverse image of the nine
coordinate branch divisors D. Since the normalization is a toroidal
Kummer cover along D, the log pair satisfies

    K_Z + E = pi^*(K_S + D).

This is the log ramification formula in local monomial charts, followed by
a toroidal log-crepant resolution. K_S+D=O(1,1,1). For a general member
of the family, its connected cyclic pullback C is a smooth projective
curve after normalization. Connectedness holds because gcd of 114
and all ten weights is 1 (already the l block gives weight 1).
The map of C to Z extends by properness at the finitely many missing
points. Its degree onto P^1 is 114, and the number of distinct points
over a special point of weight W is gcd(W,114). Each such point meets
the support of E, so the degree of the pullback of E is at least

    39*114 + 19*6 + 24*57 + 1+1+2 = 5932.

Thus the degree of the pullback of K_Z is at most

    114*(11+17+24)-5932 = -4.

Riemann--Hurwitz yields genus 1-114+(85*114-5932)/2=1766. This high
genus is intentional: the negative canonical degree, rather than rationality
of the individual curves, is what certifies uniruledness.

Since base evaluation is dominant and the full connected cyclic pullback
contains every sheet above nonspecial base points, the lifted family covers
a dense open of Z. The canonical intersection on the image curve is also
negative, even if the normalization map to its image has degree greater
than one. For a covering family, a sufficiently general curve intersects
any fixed effective divisor nonnegatively; by continuity the same holds
for every pseudoeffective divisor (equivalently use the movable numerical
curve class). K_Z is therefore not pseudoeffective. By BDPP
(The pseudo-effective cone of a compact Kähler manifold and varieties of
negative Kodaira dimension, J. Algebraic Geom. 22 (2013), 201–248),
a smooth projective complex variety with non-pseudoeffective canonical
class is uniruled.

The logarithmic covering argument is the same geometric method as the
online [rStation report 117](https://rstation.ai/problems/hodge_conjecture/papers/117),
now with an independently constructed three-factor B-specific configuration.
The degree-114 B proof above does not assume the four-curve report's
certificate or the toric Fano compactification.

## 4. Reproduction

    python3 src/fermat_114_b_covering_family.py

The machine-readable witness is fermat-114-b-covering-family.json. The
replay verifies exact finite algebra and arithmetic; the log-canonical
and uniruledness implications use standard characteristic-zero geometry.
The construction does not identify the weight-one support maps or the
transferred carrier divisor; these are separate obligations.
