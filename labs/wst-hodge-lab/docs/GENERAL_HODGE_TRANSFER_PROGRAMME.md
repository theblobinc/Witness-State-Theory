# General Hodge transfer programme — 2026-12-28

This note opens a separate generalization lane alongside the sextic formal geometry.
Nothing below claims a proof of the general Hodge conjecture. The primitive
middle reduction and Delsarte construction are classical mechanisms, not
priority claims. We give explicit derivations and executable integer cover
certificates. All geometric steps below are classical, not Lean-qualified.

## 1. Universal reduction to primitive middle classes

Let X be smooth complex projective of dimension n, and h the class of an ample
line bundle. Rational hard Lefschetz decomposition expresses each rational
(p,p) class as a sum of h^j beta, where beta is a rational primitive
(r,r) class, r=p-j, 2r<=n. This decomposition respects Hodge type because h
has type (1,1), and its rational direct sum decomposition becomes a direct
sum of Hodge structures after the degree shifts.

Set k=n-2r and Y=X x P^k. Write u for the pullback of the projective
hyperplane class and suppress pullbacks of h and beta. The product polarization
H=h+u is ample. Define

$$
T(\beta)=\sum_{j=0}^{k}(-1)^j h^j\beta u^{k-j}.
$$

Every term is of type (r+k,r+k), and dim Y=n+k=2(r+k).
Multiplying by H telescopes: the intermediate terms cancel and the two
endpoints are beta u^{k+1} and (-1)^k h^{k+1} beta, both zero.
Thus T(beta) is primitive middle-dimensional and rational. Projection
pi:Y -> X satisfies pi_* T(beta)=beta since integration over P^k
extracts precisely the coefficient of u^k. No inverse Lefschetz
correspondence is assumed. If T(beta) is algebraic, proper pushforward
makes beta algebraic, and multiplication by algebraic h^j recovers the
original class. The k=0 case is the identity.

Consequently it suffices to prove rational algebraicity of primitive
middle Hodge classes on ALL smooth even-dimensional projective varieties.
This does not reduce all varieties to hypersurfaces or to Fermat varieties.
It does give a precise universal target for the existing primitive witness
and spanning machinery. The product increases dimension in general, so it
is not a complexity bound.

## 2. A non-diagonal transfer for smooth Delsarte fourfolds

Let A be a nonsingular (n+2)-square integer exponent matrix with nonnegative
entries and common row sum d. Let X be the projective hypersurface defined
by the sum of the monomials with rows A (coefficients 1; this is the
normalized case). Assume X is smooth, integral and meets the dense torus.
Choose m as the least common multiple of denominators of A^{-1}, and
B=m A^{-1}. Then AB=mI and B has constant row sum m/d. On projective tori,
the Laurent monomial map

$$x_i=\prod_j y_j^{B_{ij}}$$

pulls the equation of X back to sum y_j^m. Equal row sums ensure that it
descends to the projective torus. In coordinates y_j/y_last its exponent
matrix is Q_{ij}=B_{ij}-B_{last,j}, with i,j<last. It is nonsingular:
B is invertible and maps the diagonal line to itself invertibly, hence
the induced quotient map is invertible over Q. The torus map is a finite
etale isogeny in characteristic zero, of degree |det Q|.
Its inverse image of U=X intersect the torus is precisely V=F_m intersect
the torus, so V -> U is finite etale of the same degree N. This is an
actual scheme-theoretic inverse-image identity on tori. Clearing negative
exponents by a common monomial gives a projective rational map but does
NOT make it a global finite morphism.

### Boundary-safe rational transfer in complex dimension four

Let F=F_m be the smooth Fermat fourfold, and Gamma the closure of the
graph V -> U in F x X. Over U this closure is exactly the original graph:
the graph is closed in F x U because V -> U is proper and F is separated,
and this graph is dense in Gamma. Over V it is the graph of the regular
map to X. The cycle Gamma defines pull and push correspondences of
Hodge type (0,0), via cup product with its class and projection pushforward.

For a rational (2,2) class alpha on X, beta=Gamma^*alpha is a rational
(2,2) class on F. Assume rational HC for F in degree 4.
Choose a rational algebraic cycle representing beta. Then gamma=Gamma_*beta
is algebraic on X by Chow intersection/pushforward compatibility.
Restriction of the correspondences to the graph over U and V gives

$$
\gamma|_U=f_* f^*(\alpha|_U)=N\alpha|_U.
$$

We use proper base change/restriction for the graph correspondence and
the degree identity for the finite etale map. Thus delta=N alpha-gamma
is a rational Hodge class in ker(H^4(X,Q)->H^4(U,Q)). It is supported on
the boundary divisor D=X minus U, which is pure codimension one
(it is cut by the product of the homogeneous coordinates).

Let Dtilde be the disjoint union of smooth projective resolutions of
the irreducible threefold boundary components. The mixed-Hodge support
lemma identifies this kernel with the image of Gysin
H^2(Dtilde,Q)(-1)->H^4(X,Q). The source is polarizable pure of weight
four, so semisimplicity gives a rational Hodge lift of delta, of original
type (1,1) on Dtilde. The Lefschetz (1,1) theorem makes the lift a rational
divisor class. Its proper pushforward to X is algebraic. Hence delta and
alpha=(gamma+delta)/N are algebraic.

This proves a **classical conditional transfer**: rational Hodge in
degree four for the covering Fermat fourfold implies rational Hodge
for the smooth Delsarte fourfold. The remaining degrees on a fourfold
follow from the divisor theorem, hard Lefschetz and degree/top classes.
We do not assume integral saturation, nor divide an integral cycle
when claiming integral algebraicity. The boundary-support step and
the graph comparison are essential: generic rational domination alone
is not being used as an unconditional theorem for arbitrary dimensions.
For higher-dimensional targets and codimension p, the boundary lift
lies in degree 2p-2; its algebraicity is an additional inductive premise.

### Concrete non-diagonal test family

For d>=3, the smooth fourfold
X_d: x0^(d-1)x1 + x1^d + x2^d + ... + x5^d = 0
has the triangular exponent matrix in the accompanying checker.
Smoothness: all derivatives in x2,...,x5 vanish only when those
coordinates vanish; the x0 derivative forces x0=0 or x1=0, and the
x1 derivative then forces the other coordinate to vanish.
There is no projective common derivative zero.

The chosen m=d(d-1), and the projective torus degree is d(d-1)^4.
Exact results:
| target degree | Fermat degree | covering degree |
|---:|---:|---:|
|3|6|48|
|4|12|324|
|5|20|1280|
|6|30|3750|

The first row is a validation using the known rational sextic case;
we make no novelty claim for rational cubic fourfolds. The next rows
identify concrete conditional targets for the degree 12, 20 and 30
Fermat programme, not new solved cases. We have not checked whether
these examples are projectively equivalent to another diagonal model.
The integer checker verifies AB=mI, common row sums, nonnegative
exponent clearing and the exact torus index (not smoothness or Hodge
theory). The parameter m is minimal for the specified matrix inverse
construction, not necessarily for all covers.

Reproduction from the lab root:
```
PYTHONPATH=src python3 -m unittest discover -s tests -p test_delsarte_cover.py
python3 src/delsarte_cover.py
```
Use PYTHONPATH=src if the test runner does not add src itself.

## 3. Collaborator's shell/spiral proposal: a precise research lead

The supplied Discord text (S€GF4ULT, 28 Dec 2026) describes an exterior
invariant under rotation but an internally changing, inward spiral.
The images mentioned there were not supplied as part of the text.
One precise interpretation, not an identification of the intended
geometry, is a mapping torus

$$M_g=(F\times[0,1])/((x,1)\sim(g(x),0)).$$

For a homeomorphism g of a fiber F, M_g fibers over the circle. Locally
the fibers can look identical, while a complete loop transports them
by g. A screw symmetry on cylindrical coordinates
(theta,z)->(theta+t,z+a t) is another model; z-a theta is invariant
on the unwrapped cylinder, and when theta is periodic its value is
defined modulo 2 pi a. This does not by itself define a non-Euclidean
metric or a complex projective algebraic variety. A derivative does
not automatically turn a three-dimensional object into a plane.

For the Hodge problem the useful analogy is monodromy in the rational
cohomology local system of a smooth projective family. A class on a
fiber invariant under every loop is a global flat section of that
local system. Invariance alone need not imply (p,p) type, and even a
flat Hodge class is not automatically the class of an algebraic cycle.
A local section, quotient, or visible projection must not be conflated
with the global geometric cycle map.

A concrete finite-monodromy subproblem: if a finite group G acts by
algebraic automorphisms, the operator |G|^{-1} sum g^* is a rational
projector onto invariants. It preserves algebraic classes and transports
any given algebraic witness to an invariant rational witness. It
does not make a nonalgebraic class algebraic. For a family with
nonfinite monodromy, this finite averaging argument is unavailable.
The operational target is to verify a genuine algebraic correspondence
whose action gives a split surjection onto a desired Hodge subspace,
or construct a relative algebraic cycle over the relevant Hodge locus.
The latter is a substantive variational Hodge problem, not a consequence
of the spiral model.

## 4. Next work and qualification boundaries

- sextic: retain the genuine Pham, Thom, cap duality, Chow and concrete
  rank gates on the existing worker lanes.
- Fermat: prioritize degree 12 as a bridge to the non-diagonal quartic
  example; use degree 20 and 30 as subsequent cover targets only.
- non-diagonal: add an explicit graph correspondence and actual
  support/Gysin theorem to the formalization dependency map.
- universal: use T(beta) to focus on primitive middle classes; seek
  algebraic correspondences or a criterion guaranteeing spanning,
  with monodromy and residual supported classes tracked separately.
- do not add any new Lean-qualified declarations from this note.

## References

- Deligne, official Hodge problem description:
  https://www.claymath.org/wp-content/uploads/2022/06/hodge.pdf
- El Zein et al., Hodge theory notes, §3.1.4 (hard Lefschetz and decomposition):
  https://webusers.imj-prg.fr/~fouad.elzein/Hodge.pdf
- Voisin, Hodge theory and the Hodge conjecture, §3.1.1 and p. 16,
  equation (14) and preceding support-kernel argument:
  https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/voisinhodge.pdf
- Delsarte exponent matrix construction, Schütt et al. exposition:
  https://msp.org/pjm/2009/239-2/pjm-v239-n2-p05-p.pdf (p. 349).
- Voisin, Hodge loci, §1.2:
  https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/hodgeloci.pdf
