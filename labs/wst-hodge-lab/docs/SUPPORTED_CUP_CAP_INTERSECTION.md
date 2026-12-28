# Supported cup and cap identities; transverse integral intersection

**Status (2026-12-28 UTC):** classical chain-level calculation and
finite exact symbolic sign controls; no new Lean qualifier or
geometric cycle-class endpoint. This connects
[actual ordinary Alexander–Whitney maps](SINGULAR_ALEXANDER_WHITNEY_CAP.md),
[the relative small-chain comparison](SMALL_CHAIN_SUBDIVISION_EXCISION.md)
and [low-degree localized Thom classes](LOCALIZED_THOM_FINITE_COVER.md).
The actual singular/cellular comparisons and geometric inputs remain
formal obligations.

## 1. Ordinary chain identities with fixed signs

Let \(a\) be an integral \(p\)-cochain, \(b\) an integral \(q\)-cochain.
For a singular simplex \(\sigma\) with ordered vertices, our
Alexander–Whitney conventions are
\[
(a\smile b)(\sigma)=a(\sigma[0,\ldots,p])
 b(\sigma[p,\ldots,p+q]),\qquad
a\frown\sigma=a(\sigma[0,\ldots,p])\,\sigma[p,\ldots,n].
\]
The common vertex is retained. Cochain differential is
\((\delta a)(c)=a(\partial c)\), and the chain boundary has the
alternating deletion signs.

On a \((p+q+1)\)-simplex, deletions \(i=0,\ldots,p\) change the
front \(p\)-face while the back starts at \(p+1\); these coincide
with those summands of \((\delta a)\smile b\).
Deletions \(i=p+1,\ldots,p+q+1\) leave the original front
unchanged and delete the local back vertex \(i-p\); they coincide
with all but the initial summand of
\((-1)^p a\smile(\delta b)\). The remaining shared term,
\(a(\sigma[0,\ldots,p])b(\sigma[p+1,\ldots,p+q+1])\),
appears with coefficients \((-1)^{p+1}\) and \((-1)^p\)
and cancels. Thus the exact identity is
\[
\boxed{\delta(a\smile b)=\delta a\smile b+(-1)^p a\smile\delta b.}
\]
Together with the previously derived cap formula
\(a\frown\partial\sigma-(\delta a)\frown\sigma=(-1)^p\partial(a\frown\sigma)\)
this allows descent on cocycles and cycles and independence
of coboundaries/boundaries.

The iterated cap formula has no further sign under this convention:
\[
b\frown(a\frown\sigma)=(a\smile b)\frown\sigma.
\]
Indeed each side consists of exactly the two cochain factors on
\([0,\ldots,p]\), \([p,\ldots,p+q]\) and the remaining simplex
\([p+q,\ldots,n]\). The equality is literally composition of the
monotone simplex-category morphisms, lifted through the singular
presheaf; it extends by ordinary chain additivity.
The same argument gives naturality under continuous maps because
postcomposition commutes with every front/back restriction.

The [independent sign audit](../src/audit_supported_cup_signs.mjs)
compares symbolic pairs of ordered faces in the cup Leibniz
formula and symbolic triple restrictions for cap reassociation.
All six tested \((p,q,r)\) configurations pass, with 44 boundary
terms counted (some degree choices recur for different cap
remainders). The controls cover degrees two and four and
remainder dimensions used in the current geometry. They verify
the symbolic face signs, not an actual cohomological product
or the geometric hypotheses.

## 2. Actual support pairs need the small-chain comparison

Let \(U,V\subset X\) be open. An element of the genuine relative
cochain group \(C^p(X,U;\mathbb Z)\) is exactly an ambient
cochain vanishing on the image of \(C_p(U)\), via the actual
quotient/annihilator comparison; similarly for \(V\).

If \(a\) vanishes on \(C(U)\) and \(b\) on \(C(V)\), the ordinary
cup cochain \(a\smile b\) vanishes on \(C(U)+C(V)\): on a
simplex entirely in \(U\) its front is in \(U\), and on a
simplex entirely in \(V\) its back is in \(V\). One must **not**
assert it automatically vanishes on every singular simplex in
\(U\cup V\), since that simplex need not lie in one member.
Consequently the chain-level map first takes values in the
cochain dual of the quotient
\[
C(X)/(C(U)+C(V)).
\]

Apply the image-preserving subdivision comparison to the open
cover of \(U\cup V\) by \(U,V\). The quotient
\(C(U\cup V)/(C(U)+C(V))\) is acyclic and degreewise free on
its actual nonsmall simplex basis, hence contractible by the
bounded-below projective splitting argument. The exact comparison
of the two ambient quotients is degreewise split for the same
simplex-basis reason; thus it induces an isomorphism on integral
cohomology after dualizing. This produces the ordinary relative
cup pairing
\[
H^p(X,U;\mathbb Z)\otimes H^q(X,V;\mathbb Z)
\longrightarrow H^{p+q}(X,U\cup V;\mathbb Z).
\]
It is necessary to transport through this comparison; using
the wrong raw cochain target would bypass excision.

For cap, on the same small quotient a cochain \(a\) vanishing
on \(C(U)\) maps \(C(X)/(C(U)+C(V))\) to \(C(X)/C(V)\).
A generator in \(U\) has coefficient zero; one in \(V\)
has back simplex in \(V\) and hence maps to zero in the target.
The cap boundary identity proves descent to the ordinary
relative cap pairing
\[
H^p(X,U;\mathbb Z)\otimes H_n(X,U\cup V;\mathbb Z)
\longrightarrow H_{n-p}(X,V;\mathbb Z),
\]
using the same small-to-full comparison. On a three-member
open cover use its image-sum quotient before comparison.
The iterated cap formula from §1 then remains valid under the
natural support identifications. The finite-cover version of
the small-chain proof follows from the same Lebesgue number,
image preservation and free quotient argument, without any
new scalar division.

For closed supports \(A,B\), take \(U=X\setminus A\),
\(V=X\setminus B\). The relative cup class has support
\(A\cap B\), not \(A\cup B\). Forgetting either support is the
actual map induced by the inclusion of pairs, so forgetting
the resulting support agrees with the ordinary cup class.
This is the cup support semantics needed for comparing Thom
classes of two sections.

## 3. Transverse geometric classes and integral intersection

Let \(M\) be a smooth compact complex manifold, and let
\(A,B\subset M\) be smooth closed complex submanifolds meeting
transversely along \(Z=A\cap B\). Their real oriented normal
bundles have ranks \(p,q\) (even). At an actual point \(z\) of
\(Z\), the normal bundle of the intersection identifies via
the normal derivative with the ordered direct sum
\[
N_{Z/M,z}\ \simeq\ N_{A/M,z}\oplus N_{B/M,z}.
\]
This is the normal-rank consequence of transversality, and
the complex orientation makes its underlying real determinant
positive. In suitable local transverse coordinates the two
Thom classes restrict to the positive generators on the two
normal disks. Their supported cup product restricts to the
product orientation generator of the full normal disk. The
integral product generator normalization is the relative
disk/sphere product theorem, not simply a sign in an arithmetic
matrix.

Under the actual tubular-neighborhood/excision comparison,
a supported degree-\((p+q)\) class is uniquely determined by
these local integral normal fibre values, using the low-degree
Thom theorem. The product just computed has fibre value \(+1\)
at all points of \(Z\); hence it equals the supported Thom
class of \(Z\):
\[
u_A\smile u_B=u_Z
\quad\text{in }H^{p+q}(M,M\setminus Z;\mathbb Z).
\]
This includes disconnected intersections by checking every
fibre. When \(Z\) is empty the support group is zero. Forgetting
supports, then capping with the actual orientation fundamental
class and using supported cap/Thom compatibility, gives the
classical integral cycle identity
\[
\mathrm{PD}[A]\smile\mathrm{PD}[B]=\mathrm{PD}[Z].
\]
For smooth transverse algebraic subvarieties the scheme
intersection is reduced of the expected codimension with
multiplicity one at each generic point, because the combined
local defining equations have independent differentials.
The topological and algebraic transverse intersection
multiplicity therefore agree without a denominator.

For the intersection of two coordinate hyperplanes on the Fermat
sextic, the smooth transverse section of the actual
\(\mathcal O(1)^{\oplus2}\) meets this hypothesis. The same
rank-four product yields the top Euler class \(h^2\) by the
Euler/Chern and relative product comparisons. On a reference
plane the two coordinate lines meet in one positive point.
For a singular or nonreduced Cartier divisor the prior
[local winding comparison](INTEGRAL_CARTIER_CAP_AND_HYPERPLANE.md)
is needed to retain the actual multiplicities.
Nontransverse self/intersections or excess intersections of
cycle families require the actual excess-normal-bundle/Gysin
formula (and proper-pushforward compatibility). They do **not**
follow merely from the transverse statement, and are not
claimed here.

## 4. Formal dependency boundary

This proof gives the missing product/restriction chain
identities and exact support semantics at classical premises.
The actual ordinary AW definitions remain unqualified; one
needs kernel proofs of the boxed identities on actual singular
cochain maps, actual relative quotient and subdivision/excision
qualification, normal Thom product generator and tubular
neighborhood comparison, actual integral orientation fundamental
classes and supported cap equality, and the algebraic excess
and Chern identities. The finite signed-source arithmetic
certificates do not by themselves prove these comparisons.
No audited declaration or rank block is added by this note.
