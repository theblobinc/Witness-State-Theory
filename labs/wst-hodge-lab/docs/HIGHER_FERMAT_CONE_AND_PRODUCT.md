# Fermat octic/nonic research extension

**2026-12-27. Scope.** Independent finite arithmetic and explicit
complete-intersection constructions for degrees 8 and 9. The general
Hodge conjecture is open. The recent preprint
[The Heavy Sack Theorem](https://hexagonmath.org/pdf/2612.00772v1)
reports both integral cases; we claim neither priority nor independent
qualification of that full paper. In this lab the cone route is
derived from classical residue formulas and explicit surface curves.
The general product-transfer formula was initially used as an external
comparison premise. Section 6 now gives a narrower residual-character
comparison sufficient for the octic, independent of the general theorem.
Full Lean geometry and external mathematical review remain outstanding.

## 1. Exact rational frontier

Let H(m,n) be the primitive characters a in {1,...,m-1}^(n+2)
such that sum of the representative residues of k*a equals
(n/2+1)*m for every unit k mod m. A pair with sum m
can be removed, leaving H(m,n-2). A triple split I,J
in dimension four can be glued through an additional coordinate iff
each unit-transformed triple sum lies strictly between m and 2m.
The two additional glue entries are complementary nonzero residues.

| Degree | Surface Hodge rank | Fourfold primitive | Linear support | Cone support | Product support | Unreached |
|---|---:|---:|---:|---:|---:|---:|
| 8 | 175 | 5881 | 3301 | 5701 | 5881 | 0 |
| 9 | 216 | 8000 | 5120 | 8000 | 8000 | 0 |

The degree-eight cone deficit is exactly two multisets:
(1,1,5,5,6,6) and (2,2,3,3,7,7), each with 90 permutations.
Their respective splits come from surface characters
(1,5,6,4) and (2,3,7,4) twice. Degree nine has no cone deficit.
The census compares exact sets, not just their cardinalities.

## 2. Integral surface period functions

For G=(Z/m)^3, construct integer functions by taking each rational
character orbit of order d, forming the coefficient functions of
zeta_d^(g dot a/gcd(m,a)), using the integral power basis
1,zeta_d,... modulo Phi_d. There are phi(d) functions per orbit,
and they are independent by Fourier inversion. Over Z[1/m] the
cyclotomic factors separate: the character projectors and inverse
Fourier matrix have denominators dividing powers of m, and the
power-basis coefficient transforms become invertible after a
faithfully flat cyclotomic extension. Thus the only possible
saturation primes of this initial function lattice divide m.

At a bad prime p, find row dependencies modulo p. Replace each
dependent row by an integer linear combination of it and preceding
pivot rows divided by p. Each step is triangular, with diagonal
1/p at replaced rows; it strictly enlarges the lattice while
remaining in the same rational subspace. Repeat until full rank
mod p. Independent packed rank verifies the result. Every generated
function annihilates the four homogeneous Pham coordinate orbit sums.

| Degree | Rank | Bad prime | Numbers of replacements by round |
|---|---:|---:|---|
| 8 | 175 | 2 | 158, 104, 48, 6 |
| 9 | 216 | 3 | 171, 64, 3 |

This is the entire integral Fourier-function lattice of the surface
Hodge subspace; it does **not** assume a rational character basis
is already an integral Betti basis.

By the integral primitive Pham presentation (Looijenga,
[arXiv:1005.1733](https://arxiv.org/abs/1005.1733),
Prop. 2.1 and Cor. 2.2), an integral function annihilating these
relations is an integral functional on primitive surface homology.
A degree-one line splits the degree map on full H_2(S,Z).
Extend the functional to this extra line by assigning it any integer.
Unimodular Poincare duality identifies it with an integral class;
the primitive complex class has Hodge type (1,1) by Fourier support,
and the hyperplane term also has that type. Lefschetz (1,1) therefore
supplies an integral divisor. The divisor may have nonzero degree
or be a signed sum. We need no assumption that a primitive rational
projection is integral. Its cone is an actual integral cycle;
the degree part contributes a hyperplane square, hence zero
primitive periods.

## 3. Explicit surface curves cover the rational surface spaces

### Octic

Let r^4=2 and i^2=-1. Put

    q=a²-rbc,
    g=sum_{j=0}^3 (a²)^(3-j)(rbc)^j,
    s=b⁴+c⁴.

Then a^8+b^8+c^8=qg+s². The curve with equations
q=0 and s+i*d⁴=0 is a (2,4) complete intersection in P^3
contained in the Fermat octic surface. The first factor is
a rank-three irreducible quadric and the second is monic up
to a unit in d, so the regular sequence is immediate.
The determinant of (q,g,s+i*d⁴,s-i*d⁴) has support on
6 primitive surface characters; its permutations, together
with lines, cover all 175 Hodge characters.

### Nonic

Let r^3=3, and A=a³, B=b³, C=c³. Define

    q=A+B+C,
    g=A²+B²+C²-AB-AC-BC,
    u=rabc,
    v=d³.

The cubic identity gives

    a^9+b^9+c^9+d^9 = qg+(u+v)(u²-uv+v²).

The explicit curve q=0, u+v=0 is a (3,3) complete intersection
of degree 9 on the Fermat nonic surface. The first equation is
the smooth irreducible Fermat plane cubic with a free variable;
the second is monic in d. The reduced Jacobian determinant
has 12 nonzero terms, of character types (1,4,7,6) and
(2,5,8,3) and permutations within the first three slots.
Their full coordinate-permutation orbits add precisely the
48 missing surface characters to the 168 line-supported ones,
covering all 216. This is a constructive rational spanning
statement, not a claim that these curves alone generate the
integral divisor lattice.

### Independent normalized exact controls

The octic Gamma products divided by pi² for the three
character multisets (1,4,5,6), (2,4,4,6), (2,3,4,7)
are r^5,r²,r³, respectively, from duplication and reflection.
For the nonic the triplication and reflection identities give
4/r and 4/r² on types (1,4,6,7) and (2,3,5,8).
The corresponding determinant coefficients cancel all
noncyclotomic factors. The exact evaluator computes the
surface periods in the power basis of Q(zeta_m), with no
transcendental numerical approximation. A second explicit
cone spectrum evaluation gives 8^5+9^5=91817 exact
comparisons against the direct tensor formula.

## 4. Classical cone-period derivation, independently of general product transfer

Use Villaflor Loyola's cycle class formula
([arXiv:1812.03964v5](https://arxiv.org/abs/1812.03964),
Eq. (12), Cor. 8.1), and the classical Fermat affine residue period
formula (Movasati, Modular Forms and Beyond, Prop. 15.1 of the cited 2019 book; see also the sextic instance in Braun et al.,
[JHEP 06 (2024) 046](https://doi.org/10.1007/JHEP06(2024)046),
Eq. (2.27)). The general degree-m formula follows from the same
simplex Beta integral and root differences.

For a surface complete intersection with determinant polynomial
D, use affine chart last coordinate one. Embed its four base
coordinates as (x0,x1,x2,zeta^-1*x5) and append the linear
factor x3-mu*x4, mu^m=-1, zeta=mu². This defines an actual
complete-intersection cone: after the linear equation,
the remaining two equations lie in a polynomial extension of
the base coordinate ring. The cone of the hyperplane class
is the intersection of X with two hyperplanes, i.e. h_X².

On a base residue character b and cone pair (u,m-u),
the determinant substitution supplies zeta^(b0+b1+b2)
and the linear Jacobian block supplies m*mu^(m-u).
The ratio of the residue class and analytic period normalizations
from surface to fourfold is -1/(m²*2*pi*i).
Reflection gives, writing theta=pi*u/m,

    Gamma(u/m) Gamma(1-u/m) (zeta^u-1)(zeta^-u-1)
        = 4*pi*sin(theta),
    mu^(m-u) * 4*pi*sin(theta) = 2*pi*i*(1-zeta^-u).

Thus the ratio on the cone character is, up to the common
orientation of generators,

    -zeta^(b0+b1+b2)*(1-zeta^-u)/m.

Sum over u from 1 to m-1, using character orthogonality. The
resulting cone function at g is, up to sign,

    C(v)(g) = v(g0-g5+1,g1-g5+1,g2-g5+1)
                * (delta_(g3-g4,0)-delta_(g3-g4,1)).

All labels here are mod m; g5=0 in the chosen chart.
The determinant formula also derives the coordinate permutation
sign, and diagonal shifts are translations. On the surface
the explicit complete-intersection curve orbits and linear
curves span the entire rational Hodge space by section 3.
The equality for arbitrary divisor classes follows by
rational linearity of the two period maps, because the
geometric cone correspondence is defined integrally before
the comparison. No cycle is divided to construct the cone.
The hyperplane contribution has zero primitive periods.

This supplies an independent classical cone comparison for
degrees eight and nine under the published Pham, residue,
cycle-class and functoriality theorems. It is not the full
scheme-level theorem in Lean.

## 5. Degree-eight explicit nonlinear surface in the fourfold

Using two copies of the octic block (q,g,s) above, define
a surface in P^5 by

    q(a,b,c)=q(d,e,f)=0,
    s(a,b,c)+i*s(d,e,f)=0.

The Fermat octic polynomial equals the sum of the two
q*g factors and the product of the displayed quartic-block
sum and its conjugate.
The two quadrics have disjoint variables and are geometrically
irreducible. The quartic is nonzero modulo their ideal
(e.g. by monic division), so this is a pure (2,2,4)
complete intersection of degree 16. The normal bundle
self-intersection coefficient is 20, giving square 320
and primitive square 288. The independent reduced
Jacobian pairing reproduces 288.

The block determinant has six terms of types
(6,5,1), (4,6,2), (2,7,3) and the indicated swaps.
The fourfold residue determinant is -2i times the product
of the block determinants. All 36 character coefficient
terms are evaluated exactly using the Gamma powers in
section 3 and the cyclotomic ring Q(zeta_8).
The period vector is integral, with maximal absolute entry 1,
and annihilates all six coordinate orbit-sum relations.
It reaches both missing rational character types after
permutations. Its mod-2 row, however, lies in the cone span:
**its entire symmetry orbit contributes zero new directions
modulo 2**. The cone span is invariant and has full rank
in its own rational support, so the single row dependence
suffices. This is a useful exact negative result: rational
support completion is not integral saturation.

At every odd prime the Fourier coefficient of this explicit
surface on its support is a unit after adjoining zeta_8:
its only nonunit candidates are powers of 2, and each nonzero
root difference is a unit away from 2. Together with the
cone supports this gives full rank away from 2 independently
of the general product transfer.

## 6. Degree-eight product completion and residual comparison

The supplied general product verifier was initially run conditional on the
external Shioda transfer comparison in The Heavy Sack Theorem,
Theorem B. We need not assume the global formula for the octic: the
residual-character comparison below validates the part actually needed. The classical geometric Shioda-Katsura
rational map from two surfaces to the fourfold is algebraic;
resolve its base locus, pull back the integral product
cycle and push it forward. This uses the classical [Shioda-Katsura construction](https://projecteuclid.org/journals/tohoku-mathematical-journal/volume-31/issue-1/On-Fermat-varieties/10.2748/tmj/1178229881.full), not a geometric division of cycles.

In full affine-label coordinates, form the pushed convolution

    a(g)=sum_k v(g0+k,g1+k,g2+k) w(g3+k,g4+k,k).

Solve b(g)-b(g-h)=a(g) with h=(1,1,1,0,0),
and with zero sum along each h-orbit, by

    b(g)= (1/m) sum_(k=0)^(m-1) (m-1-k) a(g-kh).

Every division is checked exactly integral; this is division
of a finite polynomial coefficient sum in the period formula,
not division of an algebraic cycle. The difference and
zero-mean identities are checked entrywise. When w is a
line, the convolution telescopes to -C(v). This equality
is independently checked for all 175 octic surface basis vectors.

The initial unfocused bounded search found no gain. We focused
on 64 basis elements having nonzero Fourier support on one of the
two missing triple types. Of 3576 pairs tested, 13 seed pairs
and 180 independent orbit words complete the bad-prime span.
The selected rows are replayed from descriptors with opposite
pivot order. The resulting rank is 5881 mod 2, up from 5701
for the complete cone family and 3301 for planes. No divided
push is used. The new conditional certificate is substantially
smaller than recording all products.

### 6.1 Replace the full transfer hypothesis by a residual comparison

Use the Shioda map
(x,y) -> (x0*y3,x1*y3,x2*y3,mu*x3*y0,mu*x3*y1,mu*x3*y2).
For the two octic (2,4) contact curves of section 3, the image
lies on the explicit (2,2,4) surface of section 5: q is homogeneous,
s(left)=-i*x3^4*y3^4 and s(right)=x3^4*y3^4 because mu^4=i.
On the open set where the glue and a coordinate in each triple
are nonzero, x3^4 and y3^4 are determined by the corresponding
curve equation; the output block ratio fixes their ratio.
There are exactly four choices of the common phase. Conversely
every generic point of the complete intersection has these four
preimages. These equations are separable in that common phase
on the open set, including on each generic component. The two curves
meet their respective glue hyperplanes only at finite sets; the
product meets the blow-up center in finitely many points, above
which the exceptional fibers have dimension one. Thus no additional
two-dimensional component occurs in the pullback of the two Cartier
divisors, and its fundamental cycle push is four times the explicit
image cycle. This is a degree calculation for actual schemes,
not division of an arbitrary algebraic class.

The octic_product_comparison.py independently computes the
normalized curve period and explicit image period, and verifies
push(v,v)=-4*image in all 32768 entries (global orientation sign).
It does the same for all 36 independent permutations of the first
three slots of each surface: 1179648 entrywise exact comparisons.

To see why this suffices, let a be one of the 180 residual
characters in section 1. Pullback of the output character along
the diagonal-phase homomorphism of the Shioda map gives the
input pair chi1=(a0,a1,a2,t), chi2=(a3,a4,a5,-t) with
t=sum(a3,a4,a5) mod 8. Primitive character spaces have multiplicity
one. Thus the actual geometric operation on this component is
a single bilinear scalar on those two source character lines
and is zero unless both are Hodge characters. Neither source
character is trivial. The finite convolution and inverse
difference have exactly the same equivariance: Fourier transform
of the convolution is the product on the glued characters and
the inverse-difference multiplier is (1-zeta^t)^(-1), with
zero component at t=0. Therefore the arithmetic candidate is
also a scalar bilinear map on the same pair of lines.

For the fixed coordinate split, a direct check shows exactly
72 of the 180 residual characters have both input characters
Hodge. In each case t=4 and both triples have the same multiset,
either (1,5,6) or (2,3,7). The other 108 have no source Hodge
pair and hence both operations give zero there. Every one of
the 72 reachable characters occurs with nonzero coefficient
in the explicitly compared product after the allowed separate
block permutations; this is verified as an exact set equality.
The 36 controls therefore identify the scalar on **every
residual character**, by multiplicity one. Orientation is
globally calibrated by the actual image control. No assertion
about the scalar on other characters is needed.

For arbitrary integral surface divisor classes D,E, it follows
that the actual Shioda push and the negative of the computed
integral period vector differ only in the rational cone-support
subspace. Both period evaluations are integral: the actual one
by geometry and integral homology, and the predicted one by the
explicit integer inverse-difference check. The cone rows have
rank 5701 modulo 2, equal to the rational dimension of that
subspace. Hence their lattice C is saturated at 2 in its ambient
integer saturation (the Smith invariants are units at 2).
Every integral evaluation vector in the rational cone-support
subspace reduces into C modulo 2. The difference between
predicted and actual push is therefore invisible in the quotient
by the cone row span modulo 2. The same is true after arbitrary
coordinate automorphisms since the cone span is invariant.

Consequently the 180 computed independent additional rows certify
the span of **actual** Shioda pushforward classes modulo 2,
without assuming the unverified general transfer formula.
This residual argument is specific to degree eight; it does
not prove the general Shioda formula, does not require any
half-push, and does not assert that the predicted row equals
the true product on the cone-support directions.

Combining the full rank modulo 2 with the odd-prime argument
in section 5 gives a classical integral Hodge spanning proof
candidate for the octic, of full rank 5882 including h².
The remaining geometric inputs are the classical integral
Pham presentation, published residue and cycle-class
comparison, Lefschetz (1,1), the classical Shioda-Katsura
resolution and cohomological functoriality, and the explicitly
checked residual comparison. Independent external review of
these applicability arguments and Lean geometry remain required.

## 7. Modular evaluation method

At a bad prime the affine evaluation columns are the (m-1)^5
Pham translates; to obtain full rank add the independent pairing
with a fixed degree-one plane. The hyperplane square has zero
primitive evaluations and pairs 1 with it. The integral Hodge
lattice is free and saturated in full integral cohomology.
Full rank of images of actual classes modulo each prime implies
their integral span by the argument in EXPLICIT_INTEGRAL_SPANNING.md.

At a good prime, the entire surface Fourier-function lattice
has full rank on its support after adjoining roots of unity;
the additional cone first differences have nonzero coefficients
(1-zeta^u) and the Fourier transform is invertible. This proves
the rank for all supported directions at p not dividing m.
Restriction to the affine labels loses no rank, since omitted
last labels are recovered from coordinate orbit-sum relations.
For the nonic, every Hodge character has a complementary pair,
so this accounts for every direction at primes other than 3.

At p=3 the streamed rank search verifies 5120 primitive plane
directions and then 8000 primitive directions using cone generators
alone. It tests 7408 plane descriptors and 22662 cone descriptors,
stopping upon reaching the support bound. Its selected 8000 rows
are replayed independently by the opposite-pivot packed ternary
eliminator. The 32768 affine Pham columns need not be an integral
basis: they generate primitive homology, and the rank argument
uses the reduction of the actual evaluation map. Adding h² gives
full rank 8001. Together with the good-prime argument, this is a
classical integral spanning proof candidate for the nonic using
only integral divisor cones (no general product-transfer theorem).
It depends on the classical and explicit cone comparison of
sections 2-4, including the integral Pham and Lefschetz (1,1)
inputs. The proof candidate and certificate await external review.

## Reproduce

    PYTHONPATH=src python src/fermat_cone_frontier.py 8 2 /tmp/cone8.json
    PYTHONPATH=src python src/fermat_cone_frontier.py 9 3 /tmp/cone9.json
    PYTHONPATH=src python src/higher_cone_comparison.py /tmp/comparison.json
    PYTHONPATH=src python src/octic_contact_completion.py witnesses/fermat-cone-8.json /tmp/contact.json
    PYTHONPATH=src python src/fermat_product_frontier.py witnesses/fermat-cone-8.json /tmp/products.json 4096 --focused
    PYTHONPATH=src python src/octic_product_comparison.py /tmp/product-comparison.json
    PYTHONPATH=src python -m unittest discover -s tests -p test_higher_fermat.py -v

The full nonic ternary search can take several minutes. Only
compact descriptor and basis receipts are stored. The new
HodgeHigherConeSupport.lean draft checks the two multisets
and the nonic empty residual via sorted lists; no compilation
receipt has been obtained in this run. Full matrix kernel
verification and the higher-dimensional Betti comparison
formalization remain separate tasks.
