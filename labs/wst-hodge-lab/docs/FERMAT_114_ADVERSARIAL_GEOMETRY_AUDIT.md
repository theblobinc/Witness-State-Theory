# Degree 114: adversarial audit of both geometric carrier routes

This is an independent internal mathematical audit, **not external peer
review**, formal verification of classical algebraic geometry, or a
general Hodge-conjecture proof. I checked the two separate covering/quotient
routes and the shared geometric transfers for dimension, character,
trace, support and field-of-definition mistakes. I found no fatal gap in
the stated classical theorem applications for these degree-114
characters, subject to the hypotheses and scope below. The audit did
find several important guards against generalizations or stronger claims.

## 1. Independent finite replay, including actual pole orders

The companion script fermat_114_independent_geometry_audit.py uses only
Python integer arithmetic, no SymPy and no imports from the prior
certificates. It reconstructs the B polynomials over F_1000003 by dense
polynomial multiplication and Euclidean division, and independently
reconstructs the four-curve polynomials by Lagrange interpolation of the
remainder -g^2/h at the sixteen distinct roots of f. The characteristic
zero constructions reduce to these computations: Lagrange denominators
are products of nonzero differences of distinct small integer roots,
and values of h at those roots are products of nonzero differences;
the chosen B scalar denominator is likewise a product of nonzero root
evaluations modulo the prime. Remaining exact divisions use monic f or n.
Thus reduction is legitimate, not an arbitrary finite-field instance
in lieu of a rational family.

Checks include primality, 45 and 36 pairwise polynomial gcd tests,
squarefreeness, degree balances, each zero/pole/one factorization up
to nonzero scalar, absence of a special point at infinity, dependency
order, and the actual integer pullback valuations (pole order is
minus the sum of zero/one weights, not the positive pole residue).
The degree-weighted actual valuations sum to zero. The gcds agree
with the previous residue-only computation. Both scalar Jacobian
determinants are reproduced exactly. Independent results:

| Model | Degree sum | Special points | GCD reward | Genus | Canonical bound | Jacobian mod p |
|---|---:|---:|---:|---:|---:|---:|
| B | 52 | 85 | 5932 | 1766 | -4 | 372753 |
| Four-curve | 208 | 287 | 23826 | 4333 | -114 | 223663 |

Both actual Kummer valuation lists have gcd 1 with 114. The script
also independently verifies all five direct multiset bridges using
nonnegative counts, all unit Hodge tests and parity of self-opposite
entries. A/B Fine-interior witness margins are both 1.

**Nonprimitive-factor guard:** the third B splitting triple
(69,102,57) has gcd 3 with 114. It is NOT an individual connected
degree-114 cyclic curve! This does not damage the B construction: it
uses a direct birational presentation by one *total* Kummer equation,
whose connectedness is established by its weight 1 and its valuation
gcd test. Do not import the four-curve argument's individual primitive
degree-114 quotient claim into this model. A separate factorization
using individual curves would need the conductor 38 for that triple
and the appropriate residual group. For the four-curve model every
individual triple is primitive.

## 2. Covering-family geometry: challenge and resolution

The relevant numerical criterion requires a movable curve class, not
just one negative canonical intersection. Treat the free coefficients
and scalars as a parameter variety, label the simple roots on a finite
etale cover of its squarefree locus, and choose an irreducible component
through the exhibited good point. The root factorization at that point
is just a witness to a nonempty open set; e.g. n=0 in B is not fixed
while varying c. Later blocks depend on earlier scalars but never
conversely. The evaluation derivative in its own scalar is value
divided by scalar. Therefore the exact diagonal nonvanishing certifies
dominance. Since the entire connected degree-114 pullback above a
nonspecial parameter point includes all sheets, the lifted evaluation
is also dominant. One may choose a smooth projective model of the
generic normalized curve over the parameter function field and spread
the curve and its map to the fixed smooth resolution over a nonempty
open parameter set. Properness extends the map on each curve over its
missing finite points. After shrinking, generic flatness and
smoothness give a family of smooth complete curves with constant
numerical pushforward class; hence it is a movable class. This argument
avoids a false assumption that simultaneous normalization automatically
exists over every parameter, including bad specializations.

Local proof of the log-canonical equality: at an snc point the normalized
Kummer cover is etale-locally a monomial cover, after extracting roots of
units. The corresponding map of torus character lattices is finite
index. A smooth toroidal subdivision retains the reduced full
boundary, including each exceptional divisor. Pullback on top
logarithmic differential forms is the determinant of an integral
full-rank lattice map, an invertible constant in characteristic zero
in monomial charts. Equivalently a finite toroidal cover and toroidal
resolution are log-crepant with the full reduced inverse boundary.
Consequently K_Z+E=pi^*(K_S+D) as log canonical bundles, with
K_S+D=O(1,...,1). Each normalized branch above a special point
meets E with multiplicity at least 1, even if several base boundaries
meet there or the original cover is singular at its image. There
are gcd(114,W) such branches. This yields the asserted bound on
the pulled-back K_Z, without incorrectly assuming transverse
intersection with each exceptional component. The finite-field
replay checks branch multiplicity counts, not a resolution algorithm.

A negative intersection with a movable class excludes
pseudoeffectivity, and BDPP implies uniruledness of the smooth
projective complex resolution. The theorem applied is the duality
with movable curves, not the conjectural converse to Kodaira
nonvanishing in all dimensions. See Boucksom, Demailly, Paun,
Peternell, J. Algebraic Geom. 22 (2013), 201-248,
https://arxiv.org/abs/math/0405285. Neither family supplies equations
for rational curves: the reported genera are 1766 and 4333.

## 3. A/B toric route and weight-one support

The character of each quotient is primitive (integer gcd with m is
1), and the character lattice m Z^4+Z alpha in ratio coordinates
has dual lattice k/m with alpha dot k divisible by m. The normals
shift to five coordinates of minimum zero, since the sum of alpha
is divisible by m. For a Fine-interior point lambda they impose
lambda dot k at least 1. The weighted inequalities give 19<=18
and 25<=24, respectively, so the Fine interiors are empty. Each
face of the simplex has affinely independent exponent vectors,
hence its logarithmic critical-point system has no torus solution.
The toric theorem applies to the actual nondegenerate quotient
hypersurface; irreducibility also follows from its quotient
construction. For the empty Fine interior equivalence use the
statement in Batyrev, *Projecting lattice polytopes according to the
Minimal Model Program* (https://arxiv.org/abs/2307.16306), or
Batyrev--Kasprzyk--Schaller, *On the Fine Interior of Three-dimensional
Lattice Polytopes*, rather than citing a theorem stated only for
nonempty Fine interior. In dimension three the established MMP
and abundance yield uniruledness for kappa=-infinity. This step
is not a blanket implication from empty canonical forms to
uniruledness in arbitrary dimension.

Uniruled smooth projective Y^3 admits a dominant generically finite
rational map S^2 x P^1 --> Y. Resolve by smooth-center blowups. The
only additional H^3 from nontrivial blowup centers is H^1 of curve
centers with Tate shift (-1); point centers contribute nothing.
Kunneth gives H^3(S) and H^1(S)(-1). Forward hard Lefschetz from
H^1(S)(-1) onto H^3(S) uses an algebraic ample class. No conjectural
degree-three inverse Lefschetz operator is needed. Pushforward is
surjective by the nonzero-degree push-pull formula. For the
singular finite quotient, H^*(X/K,Q) identifies with invariants
because the finite quotient map has vanishing higher fiber
cohomology, taking invariants is exact over Q, and invariant direct
image of the constant sheaf is the constant sheaf. The rational
identification respects mixed Hodge structures; since invariants
are pure, the quotient cohomology is pure as well.

Resolve X --> Y by b:Z->X birational and h:Z->Y. Then h^*mu^*
gamma=b^*pi^*gamma, and b_*b^*=id, giving invariant classes by
algebraic maps on smooth varieties. This avoids using an
unjustified flat pullback of cycles along a singular quotient.
Projecting by actual rational sums of graphs leaves the desired
rank-one cyclotomic orbit. At the weight-one level the category
is semisimple; a Hodge lift of a matched (3,3) target class is
rational (1,1) on a sum of surface/curve pair products, after
untwisting, and is algebraic by Lefschetz (1,1). There is no
assertion of algebraicity of an individual odd-weight class.

For the optional explicit abstract CM models the stronger
support map construction is also sound: use the degree-one
polarization form on H^1 of each CM variety, identify a rational
weight-one Hodge map with a rational (1,1) tensor via that form,
represent by a divisor, multiply by the (g-1)-st power of the
polarization, and compose with the support correspondence. The
result is codimension g+1 from a g-dimensional variety to X^3,
hence degree +2, as needed. On the selected target eigenspace,
Poincare pairing is perfect because the orbit contains inverse
characters. The suggested left inverse uses the transpose
correspondence and an inverse **degree-one** Lefschetz operator
whose correspondence is a divisor. It does not require the
general Lefschetz standard conjecture.

The normalization scalar 226063 is a denominator for a
cyclotomic endomorphism, not a degree of a number field or a
geometric cover. The trace 36 is the algebraic-number trace of
the separability tensor, not an intersection number. The
resulting product correspondence sends the normalized cross
divisor to a codimension-three algebraic class on X^3 x X^3;
its retraction is the identity on the selected tensor.

## 4. Four-curve route: fourfold Hodge classes, not all larger dimensions

For each primitive triple (a,c,b) in zero/pole/one order,
t=-x^114, w=(eta*x)^a*y^b, eta^114=-1, gives
w^114=t^a(t-1)^b. Thus the cyclic curve is an actual finite quotient
of the Fermat curve. Here and only here all four factors have
degree-114 character quotients. Their total diagonal kernel on the
four Fermat curves has order 114^7. The invariant rational orbit
W_beta is entirely (2,2) by the exact ages, so it descends to an
ordinary rational Hodge class on the singular quotient. Pulling to
a smooth projective resolution preserves its type.

Uniruled fourfold U has a dominant generically finite rational
map P^1 x T^3 --> U. The degree-four cohomology of P^1 x T is
H^4(T) + H^2(T)(-1). On a smooth threefold T, forward hard
Lefschetz from H^2(T) to H^4(T) and Lefschetz (1,1) make all
Hodge classes in these summands algebraic. In the resolution of
the rational map, nontrivial smooth blowup centers have
dimension at most two. Their contributions to H^4 are only
Tate shifts of H^2 and H^0, whose rational Hodge classes are
algebraic. Thus the pullback of the degree-four class is
algebraic, and pushforward divided by the positive map degree
recovers the class on U. This is the Conte--Murre argument (see
also https://www.gdasilvajr.com/static/hodge.pdf, discussion of
uniruled fourfolds). Pullback through the resolved graph and
degree-one pushforward recovers the rational orbit class on
the original product of Fermat curves, by the same argument
as in section 3. There is no use of the unproven Hodge
conjecture on an arbitrary fourfold.

**Dimension guard:** in higher dimension uniruledness alone is
not enough to repeat the Conte--Murre argument. For arbitrary
smooth projective T^4, P^1 x T is uniruled and restriction to a
point of P^1 recovers every pullback Hodge class from T.
Algebraicity of all Hodge classes on all such uniruled fivefolds
would already imply the Hodge conjecture on arbitrary fourfolds.
The dimension-three support reduction and dimension-four
Conte--Murre step must not be treated as unlimited-dimensional
black boxes.

## 5. Exact zero-gluing and cancellation, including trace

The shared transfer is valid by the explicit resolved
Shioda--Katsura morphism (Shioda--Katsura, Tohoku Math. J. 31
(1979), 97--115, Theorem 1.7,
https://doi.org/10.2748/tmj/1178229881).

For words beta,gamma of lengths r+1,s+1 respectively put
b=-sum(beta) mod m. The smooth source is the blowup W of
X^r x X^s along B=X^(r-1) x X^(s-1), the last coordinates
being zero. Write q:W->X^r x X^s, j:E->W, p:E->B.
Choose eta^m=-1. The rational map on the original product is

    [x_0*y_last:...:x_r*y_last:
       eta*x_last*y_0:...:eta*x_last*y_s].

Its base ideal is locally exactly (x_last,y_last), hence
the blowup resolves it to a morphism f:W->X^(r+s).
The degree is m: on the open target chart where both block
power sums are nonzero, normalize the last coordinates of
both inputs to one and solve the single mth-root equation.
Thus f_*f^*=m id, with no purity or period assumptions.
The diagonal group of the product surjects onto the target
diagonal group, via concatenation of the representatives
having last coordinate one. Pullback of the target
character is (beta,b;gamma,-b). The product and exceptional
summands of the blowup formula for H^(r+s)(W) respect this
action.

For b=0 and nonzero entries of both blocks, the ordinary
product summand has no such character: every nontrivial
primitive middle character has all entries nonzero. The
exceptional summand is exactly the tensor of the two
one-dimensional middle lines on B, with Tate shift (-1).
Its equivariant maps are j_*p^* and inverse -p_*j^*:
j^*j_* multiplies by c1(O_E(-1)) and the integral of
c1(O_E(1)) on the P^1 fiber is 1. The inverse kills q^*
because p_*1=0. Hence on the selected eigenline

    J = f_*j_*p^*,   I = -(1/m) p_*j^* f^*

are mutual inverses. Indeed f^* is injective by the trace
and both lines have dimension one. The 1/m normalization
can be omitted when proving nonvanishing, but not when
claiming a literal identity. The push and pull maps here
are algebraic on the smooth varieties. If cycles live on
a product involving untouched factors, tensor these
operators with the identity; the *whole* algebraic class
is transferred. No isolated odd-degree curve class is
claimed to be algebraic.

Cancellation of a complementary pair (x,m-x) is the
specialization s=1, gamma=(x,m-x). B is then
X^(r-1) x X^0, and X^0 is a reduced set of m geometric
points. The inverse produces a class with nonzero selected
tensor. At least one restriction to a point of X^0 has
nonzero beta component. If desired, apply the rational
orbit projector on the smaller variety afterward to
remove unrelated eigenspaces. This is an algebraic
restriction to a connected component, no integration over
a nontrivial character which would instead annihilate it.
In particular an unweighted sum of restrictions is NOT a
valid replacement. Surjectivity of the diagonal group
map ensures rational averaging commutes with the transfer.
For the empty residual word use a formal tensor unit,
not a nonexistent negative-dimensional Fermat variety.

To justify a nonzero projection in every one of the
36 matched unit lines, Galois here means coefficient-field
Galois acting on the character decomposition of a rational
vector space. It acts transitively on the orbit, and a
nonzero rational vector in that orbit cannot vanish on
one line without vanishing on all. This is distinct from
arithmetic Galois on algebraic cycles over number fields.

The four-curve join applies consecutively in dimensions
1+1 -> 4, 4+1 -> 7, 7+1 -> 10, tensoring with the untouched
factors. Then add surface word s and cancel three pairs:
beta+s=C+(5,109)+(6,108)+(32,82). The direct frontier bridges
need only the same operations and rational divisors on
Fermat surfaces. The notation 31*beta or 35*beta in the
prior note means **multiplication of residues modulo
114**, not 31 or 35 copies of the word. The independent
script checks this convention.

## 6. Field of definition and an effective search test

The actual Shioda map and its graph are explicitly over
Q(eta)=Q(zeta_228); diagonal projector graphs are over
Q(zeta_114); the blowup and exceptional maps are defined
over the corresponding fields. But this does NOT bound
the field of a divisor or cycle selected using Lefschetz
(1,1), or the field of a general uniruled parametrization.
The covering curves and their rational function data do
not themselves have the required codimension on the
target. Abstract CM tori can descend to some number
field by CM theory, but their explicit lattice data
are not homogeneous algebraic equations.

For non-effective algebraic existence on a fixed
projective variety over Qbar, spread a finite tuple of
cycle components over a finite-type Qbar parameter
space, shrink to a connected smooth locus over which
it is flat, and specialize to a Qbar point. The
complex Betti cycle classes in the fixed target remain
constant (algebraic equivalence); the finitely many
algebraic coefficients then generate a number field.
This gives number-field existence, not a specific
field, degree bound or useful complexity estimate.
Do not infer descent to Q or to a cyclotomic field by
averaging arithmetic Galois: arithmetic conjugates
need not preserve the desired rational Betti component.

An effective-in-principle search is available once
existence is accepted. Enumerate homogeneous ideals over
finite number fields and their complex embeddings, test
dimension and containment in X, and compute the
projected rational homology class. An exact certificate
test can use semialgebraic triangulation over real
algebraic numbers, compatible with the complex cycle and
its finitely many diagonal transforms, and canonical
complex orientation of the smooth top-dimensional
strata. Rational simplicial homology then tests the
rational orbit projection for nonzero class. Alternatively
the rational orbit projector P is a sum of algebraic
graphs, and on primitive degree-2p rational Hodge
classes the signed self-intersection (-1)^p deg(PZ.PZ)
is positive for a nonzero class by Hodge--Riemann.
Exact algebraic intersection arithmetic is thus a
second certificate test. Since a rational combination
cannot project nonzero if every integral component
projects zero, the enumeration must eventually find
a component by the existing geometric existence
argument. This is not an implemented practical search,
nor an a priori bound or explicit number field.

## 7. Findings and decision

- No fatal flaw identified in A/B Fine-interior/uniruledness,
  four-curve uniruledness and Conte--Murre, weight-one support,
  or shared zero-gluing/cancellation under the stated classical
  theorem hypotheses.
- Important correction for any generalization: nonprimitive B
  factor, dimension bounds, true pole valuations, and distinction
  between arithmetic and coefficient-field Galois.
- Explicit auxiliary curve equations and transfer graphs are
  available. They are not equations for a final carrier cycle.
- All numerical and multiset checks above have independently
  reproduced using a different implementation. The algebraic
  geometry is a paper-level audit, not kernel-verified Lean or
  independent external referee approval.
- The finite degree-114 target orbit classes have two existence-level
  arguments. Their shared Shioda--Katsura trace is justified above;
  the second route avoids the CM support construction entirely.
  General Hodge-conjecture claims or completeness at unverified
  degrees/dimensions remain unsupported.
