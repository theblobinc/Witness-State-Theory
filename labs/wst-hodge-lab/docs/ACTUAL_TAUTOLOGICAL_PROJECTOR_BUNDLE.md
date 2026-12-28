# Actual tautological and hyperplane bundles from the Fermat orbit projector

**Status (2026-12-28 UTC):** explicit classical topological bundle
construction on the *actual* Fermat quotient, using the matrix
projector whose continuity, scalar invariance and injectivity are
kernel-qualified in
[HodgeFermatHausdorff](../lean/drafts/HodgeFermatHausdorff.lean),
and the actual normalized coordinate charts in
[HodgeFermatCoordinateChart](../lean/drafts/HodgeFermatCoordinateChart.lean).
The total-space bundle, Euler/Thom/Chern and analytic Proj comparisons
are not yet kernel-qualified. This supplies concrete maps for
[the integral ambient hyperplane correction](INTEGRAL_CARTIER_CAP_AND_HYPERPLANE.md)
rather than assuming an abstract line-bundle class.

## 1. Actual continuous rank-one linear projection

For \(p=[x]\in X\), let \(P_p\) be the qualified continuous matrix
with entries \(x_i\overline{x_j}/N(x)\), where \(N(x)=\sum |x_j|^2\).
Regard it as acting complex-linearly on column vectors in
\(V=\mathbb C^6\):
\[
(P_p v)_i
=x_i\frac{\sum_j\overline{x_j}v_j}{N(x)}.
\]
Since \(N(x)>0\), this formula has image in \(\mathbb Cx\) and
sends \(x\) to \(x\); thus its image and fixed subspace are
exactly \(\mathbb Cx\), and \(P_p^2=P_p\).
These assertions concern the literal projector in the actual
quotient theorem, not a new chosen representative on each
projective point. Matrix multiplication is continuous, so
\((p,v)\mapsto P_pv\) is continuous on the genuine product
topology. The algebraic rank-one/idempotence and joint application
identities still need to be added to the existing Lean module.

## 2. Tautological complex line as an actual total subspace

Define the total space
\[
L=\{(p,v)\in X\times V:P_pv=v\}
\]
with the subspace topology, projection to the first factor,
and the obvious fibrewise vector-space operations. This is a
closed subspace because equality of two continuous maps
into the Hausdorff vector space is closed. The fibre over
\(p=[x]\) is literally \(\mathbb Cx\).

On the qualified actual coordinate open \(X_j\), let
\(q_j(p)=x/x_j\in V\) be the normalized representative,
which is continuous, with \(j\)-th coordinate \(1\).
It belongs to the fixed fibre of \(P_p\). Define
\[
\Phi_j:X_j\times\mathbb C\longrightarrow L|_{X_j},
\quad(p,t)\longmapsto(p,tq_j(p)).
\]
For an actual point \((p,v)\in L|_{X_j}\), there is a unique
scalar \(t=v_j\) with \(v=tq_j(p)\), since the fibre is the
line \(\mathbb Cq_j(p)\). The inverse
\((p,v)\mapsto(p,v_j)\) is continuous by projection and
coordinate evaluation. Thus \(\Phi_j\) is an actual fibrewise
complex-linear homeomorphism, not just a set bijection.
On the overlap \(X_j\cap X_k\),
\[
q_k=\frac{x_j}{x_k}q_j,\qquad
t_k=\frac{x_k}{x_j}\,t_j.
\]
The transition scalars are continuous nonzero complex functions
and satisfy the cocycle law by ordinary ratios. This gives
the genuine topological complex tautological line model
\(\mathcal O_X(-1)\) on the actual space. Its real oriented
rank-two structure comes from the complex orientation of
each fibre; the transition multiplications have positive
real determinant.

## 3. The dual line and actual hyperplane sections

Identify \(V^*\cong\mathbb C^6\) as row **complex-linear**
functionals (no conjugation in the evaluation of a row on a
column). Define a second actual total subspace
\[
L^\vee_{\rm mod}=
\{(p,\lambda)\in X\times V^*:\lambda P_p=\lambda\}.
\]
This subspace is closed for the same continuity reason.
Restriction to the image of \(P_p\) gives a linear functional
on \(L_p\). In the other direction a functional on \(L_p\)
extends uniquely by composition with \(P_p:V\to L_p\);
the displayed defining equation expresses precisely that
extension. If it vanishes on the image it vanishes on all \(V\).
Thus the model is canonically the complex dual line of \(L\),
not a real or conjugate-linear dual.

Write \(e_j^*(v)=v_j\). On \(X_j\) put
\[
\eta_j(p)=e_j^*P_p\in V^* .
\]
It is a nonzero continuous row, because
\(\eta_j(p)(q_j(p))=1\). It belongs to the dual model by
idempotence. For every dual row \(\lambda\) over \(p\), the
unique scalar \(u=\lambda(q_j(p))\) satisfies
\(\lambda=u\eta_j(p)\): using \(\lambda P_p=\lambda\) and
\(P_p v=q_j(p)(P_pv)_j\) gives this on every \(v\).
The maps \((p,u)\mapsto(p,u\eta_j(p))\) and this inverse
scalar evaluation are continuous complex-linear trivializations.
On overlaps,
\(\eta_k=(x_k/x_j)\eta_j\), the inverse of the
tautological frame change. Hence this model is the actual
topological hyperplane bundle \(\mathcal O_X(1)\).

For any constant complex-linear row \(\ell:V\to\mathbb C\),
the formula
\[
s_\ell(p)=(p,\ell P_p)
\]
is a continuous section of this model. In the actual
\(j\)-chart its scalar coordinate is exactly
\(\ell(q_j(p))\). Moreover its zero locus is precisely
the actual projective hyperplane \(\ell(x)=0\):
if the extended row is zero it vanishes on \(x\), and if
\(\ell(x)=0\) it vanishes on the entire image of \(P_p\).
This is the literal section needed for the hyperplane
class; it is neither an approximate numerical vector nor an
assumed abstract Chern-class representative.
In local holomorphic charts the frame changes and section
coordinates are the holomorphic ratio formulas. Although
the Hermitian projector itself is not holomorphic as an
ambient matrix-valued function, the **local dual frame
coordinates** define the usual holomorphic dual bundle and
these sections. That holomorphic chart/analytic Proj
comparison remains a separate formal gate.

Taking \(\ell=e_0^*,e_1^*\) gives the actual two hyperplane
sections. Their joint zero locus is the explicit coordinate
Fermat surface in the fourfold. The local normal derivative
transversality from the prior Cartier note gives the
rank-four normal oriented zero model. Taking any of the
actual linear planes and pulling back these normalized-line
charts via its homogeneous linear embedding similarly
identifies the tautological pullback with the standard
projective-plane tautological bundle. Two independent linear
sections on that plane meet at one positively oriented point.

## 4. Remaining characteristic-class gates

The qualified chart/projector frameworks make the bundle maps
explicit but do not yet prove an actual Mathlib topological
vector-bundle instance on either total space. The concrete
formal slices are: matrix idempotence and line-image formula,
joint continuous application, fixed-subspace total-space chart
homeomorphism with actual inverse, dual row chart and the
sections/zero sets. Then construct the oriented bundle Thom
class via the [finite-cover localization route](LOCALIZED_THOM_FINITE_COVER.md),
identify its Euler class with the integral first Chern class
and pull back along the actual section. For the direct sum
the [supported product identity](SUPPORTED_CUP_CAP_INTERSECTION.md)
gives the top Euler class \(h^2\) once the actual relative
Thom product and orientation/fundamental class comparisons
are proved.

None of this counts a new qualified declaration, rank block,
actual Pham evaluation, or unconditional Chow-to-Betti
surjectivity. In particular the classical line bundle
interpretation is not yet a kernel-qualified algebraic
scheme identification.
