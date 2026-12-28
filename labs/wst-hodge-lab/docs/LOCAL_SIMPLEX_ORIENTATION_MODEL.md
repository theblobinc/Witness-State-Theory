# A concrete integral local orientation model from the standard simplex

**Status (2026-12-28 UTC):** classical explicit radial homeomorphism,
relative integral fundamental-cycle model and local orientation
normalization. No new Lean qualification. This connects the
[qualified continuous affine simplex and actual cone chain laws](RESEARCH_STATUS.md),
[local disk/puncture model](LOCAL_THOM_FIBER.md) and
[finite triangulated orientation](FINITE_TRIANGULATED_ORIENTATION.md)
to the actual geometric fundamental-class obligation.

## 1. A simplex is an explicit radial disk, not an assumed sphere

In ordered real coordinates \(\mathbb R^r\), use the affine standard
simplex
\[
\Delta_r=\{y_i\ge0,\ \sum_{i=1}^r y_i\le1\}
\]
with ordered vertices \(v_0=0,v_i=e_i\). This is homeomorphic
to the usual barycentric standard simplex by omitting the
zeroth weight (whose value is \(1-\sum y_i\)).
Its ordered top simplex has the positive real orientation
since the edge columns \(v_i-v_0\) are the ordered standard
basis.

The center \(c=(1/(r+1),\ldots,1/(r+1))\) lies in its interior.
For \(v\in\mathbb R^r\), put
\[
\gamma(v)=(r+1)\max(0,-v_1,\ldots,-v_r,\sum_i v_i).
\]
The constraints \(c+v\in\Delta_r\) are equivalent to
\(\gamma(v)\le1\), and the boundary is exactly
\(\gamma(v)=1\). The continuous piecewise-linear gauge
\(\gamma\) is positively homogeneous. It is strictly positive
when \(v\ne0\): if its maximum were zero, every \(v_i\ge0\)
and \(\sum v_i\le0\), forcing all coordinates zero.
This also proves that the directional radius \(1/\gamma(u)\)
is finite and positive for every unit vector \(u\).

With any norm on this finite-dimensional real vector space,
define a map from the closed unit ball \(D\) to \(\Delta_r\)
by \(\Phi(0)=c\) and
\[
\Phi(x)=c+\frac{\|x\|}{\gamma(x)}\,x,\qquad x\ne0.
\]
By positive homogeneity, \(\gamma(\Phi(x)-c)=\|x\|\).
In particular it carries the unit sphere exactly to
\(\partial\Delta_r\), puncture to the simplex minus its center,
and the open ball to the relative interior.
Its inverse sends \(c\) to zero and
\[
\Phi^{-1}(c+v)=\frac{\gamma(v)}{\|v\|}\,v,\qquad v\ne0 .
\]
Both composites are direct scalar identities using positivity
and homogeneity. Continuity away from the centers follows from
the formulas. At the centers, the norm and gauge are
equivalent: on the unit sphere the continuous positive
\(\gamma\) has a finite positive minimum and maximum by
compactness. Accordingly \(\|\Phi(x)-c\|\le
\|x\|/\min_{\|u\|=1}\gamma(u)\), and
\(\|\Phi^{-1}(c+v)\|=\gamma(v)\to0\).
This gives an actual homeomorphism of pairs
\[
(D,S)\cong(\Delta_r,\partial\Delta_r)
\]
and of their puncture pairs. No global choice of topology on
a symbolic set of vertices is involved.

The local orientation is positive at the center: in coordinates
translated by \(-c\), the map is a positive radial multiple
of the vector. It is homotopic in the local puncture pair to
the identity by linearly interpolating the positive radial
multiplier with \(1\); the origin stays zero, and every
nonzero vector remains nonzero throughout. One may restrict
to a sufficiently small disk and regard the homotopy as mapping
into the full ambient coordinate space, so no fixed-radius
boundary preservation is required for this local degree
comparison. Thus the local degree is \(+1\) for the ordered
real orientation.

## 2. The actual relative singular cycle and its orientation generator

Let \(\iota_r:\Delta^r\to\Delta_r\) denote the standard affine
coordinate identification as an actual continuous singular
simplex. Its integral chain generator has alternating boundary
\[
\partial\iota_r=\sum_{j=0}^{r}(-1)^j\iota_{r-1,j},
\]
where \(\iota_{r-1,j}\) is the actual affine inclusion of the
face obtained by deleting vertex \(j\). Every such face factors
through \(\partial\Delta_r\). Therefore the image of \(\iota_r\)
in the genuine relative singular quotient
\(C_r(\Delta_r)/C_r(\partial\Delta_r)\) is a cycle.
This is an explicit actual chain, not a supplied middle-lattice
coordinate.

The relative simplicial (or cellular) chain complex of the
standard simplex and its full boundary has exactly one
remaining generator in degree \(r\) and zero groups otherwise:
all proper faces belong to the boundary. Its top generator
has coefficient \(1\) on the ordered vertices. The ordinary
simplicial/cellular-to-singular comparison for this pair sends
that generator precisely to the relative singular cycle
\(\iota_r\). Consequently its class generates the actual
\(H_r(\Delta_r,\partial\Delta_r;\mathbb Z)\cong\mathbb Z\)
with the positive orientation. This comparison is a genuine
topological theorem and still needs a formal proof in the
project; the mere zero boundary in the quotient does not prove
nonzero or primitivity.

The pair homeomorphism in §1 transports this generator to
the positive integral relative ball class. Equivalently,
by the contractible disk and its boundary long exact sequence
for positive \(r\), its boundary is the outward-first
orientation generator of \(H_{r-1}(S^{r-1};\mathbb Z)\) for
\(r>1\) (the reduced group for the two-point sphere when
\(r=1\)). The relative cohomology fibre class is the integral
class that evaluates \(+1\) on the relative orientation
generator. The actual relative cohomology construction,
sphere/pair comparison and the evaluation identification must
still be linked; choosing a coefficient class by abstract rank
is not a substitute.

## 3. Local-to-global geometric application

For an oriented manifold given an actual finite compatible
triangulation, each top simplex has a homeomorphic interior
coordinate model. Its ordered orientation sign in the
global charts is \(+1\) or \(-1\), and the preceding local
degree calculation identifies the resulting normalized top
cycle with the same local generator. The paired-incidence
cancellation makes that finite integral chain a cycle in the
actual singular complex; local orientation-class uniqueness
identifies its global fundamental class. This is the already
described finite orientation route, now with an explicit local
disk/simplex pair model.

For a smooth compact complex manifold use the real orientation
\((\Re z_1,\Im z_1,\ldots,\Re z_d,\Im z_d)\).
The transition determinant is positive, so the local positive
generators transport consistently. The standard compact oriented
manifold fundamental class theorem provides the unique class
with those local coefficients, including componentwise.
At \(d=4\) the model is \(r=8\) for the actual Fermat quotient
charts; \(r=4\) for a reference projective plane and \(r=6\)
for a smooth divisor graph-resolution threefold. For normal
Thom fibre orientations the actual dimensions are \(r=2,4\).
A choice of radius or norm in the above local pair construction
does not alter the positive class, since the comparison uses
positive radial factors.

## 4. Formal implementation boundaries

The explicit gauge inequalities, positivity, homogeneous
formula, inverse and continuity provide a direct implementation
target without a global implicit projective triangulation.
Given the qualified actual affine simplex/face maps, the
relative cycle statement needs only the subspace-inclusion
annihilation and actual boundary laws of the relative chain
construction. The nonzero/primitive orientation class still
needs actual simplicial/cellular singular comparison and
local relative homology/orientation uniqueness. The Thom
fibre cohomology class additionally needs the integral
evaluation generator and relative pair comparison, not just the
already qualified generic continuous radial maps.
No new kernel-rank or geometry gate is claimed as discharged
by this classical note.
