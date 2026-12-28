# General actual singular prism for maps of pairs

**Status (2026-12-28 UTC):** classical all-degree extension of the
kernel-qualified [actual interval two-triangle prism](../lean/HodgeIntervalPrism.lean).
It is intended to remove dependence on the uncached singular-homotopy
invariance olean. No all-degree Lean prism or geometric homology
isomorphism is asserted until a source-bound qualification exists.

Let \(H:[0,1]\times X\to Y\) be an actual continuous homotopy, with
endpoint maps \(f(x)=H(0,x)\), \(g(x)=H(1,x)\). A genuine continuous
singular \(n\)-simplex is \(\sigma:\Delta^n\to X\).
For \(0\le k\le n\), define an affine map
\[
a_{n,k}:\Delta^{n+1}\longrightarrow [0,1]\times\Delta^n
\]
on its ordered vertices by the tuple
\[
(0,v_0),\ldots,(0,v_k),(1,v_k),\ldots,(1,v_n).
\]
Here \(v_i\) are the actual standard simplex vertices. Explicitly,
for barycentric weights \(w_0,\ldots,w_{n+1}\), its time coordinate is
\(\sum_{j=k+1}^{n+1}w_j\), and its simplex coordinate has weights
\[
u_i=\begin{cases}
w_i&i<k,\\
w_k+w_{k+1}&i=k,\\
w_{i+1}&i>k.
\end{cases}
\]
All weights are nonnegative with sum one and the time coordinate lies
in \([0,1]\). These explicit finite sums establish continuity and
the actual affine representative without requiring manifold machinery.

Let \(p_{n,k}(\sigma)=H\circ(\mathrm{id},\sigma)\circ a_{n,k}\)
be the genuine singular \((n+1)\)-simplex in \(Y\).
The signed prism on an actual singular generator is
\[
P_n[\sigma]=\sum_{k=0}^n(-1)^k[p_{n,k}(\sigma)].
\]
Extend to actual integral singular chains by the coproduct universal
property. Ordered vertices and signs are part of the definition;
degenerate simplices are retained.

## Exact face cancellation for every degree

In the double sum for \(\partial P_n[\sigma]\), the face deleting
position \(i\) in the \(k\)-th ordered tuple has coefficient
\((-1)^{k+i}\).

* **Top endpoint:** \((k,i)=(0,0)\) leaves all top vertices
  in their original order, with coefficient \(+1\), giving
  \(g_\#[\sigma]\).
* **Bottom endpoint:** \((k,i)=(n,n+1)\) leaves all bottom
  vertices, with coefficient \(-1\), giving \(-f_\#[\sigma]\).
* **Diagonal:** for \(1\le k\le n\), deleting position \(k\)
  (the bottom copy of \(v_k\)) in tuple \(k\) gives the same
  ordered tuple as deleting position \(k\) (the top copy of
  \(v_{k-1}\)) in tuple \(k-1\). Coefficients
  \((-1)^{2k}=+1\) and \((-1)^{2k-1}=-1\) cancel.
  These exhaust the remaining two kinds of diagonal face.
* **Bottom side face:** \(i<k\) is the prism on the \(i\)-th
  face of \(\sigma\), with split index \(k-1\), sign
  \((-1)^{k-1+i}\) in \(P_{n-1}\partial[\sigma]\).
  This is opposite to its sign in \(\partial P_n\).
* **Top side face:** \(i>k+1\) is the prism on the
  \((i-1)\)-st face with split \(k\), sign
  \((-1)^{k+i-1}\) in \(P_{n-1}\partial[\sigma]\),
  again opposite.

The face equality is equality of actual continuous maps: deletion
of a vertex corresponds to setting its barycentric weight to zero,
and the displayed affine formulas give literal agreement.
The side cases partition the side faces and the reindexing is
bijective onto the terms of \(P_{n-1}\partial\). Therefore
\[
\boxed{\partial P_n+P_{n-1}\partial=g_\#-f_\#}
\]
in every degree; \(P_{-1}=0\) and in degree zero the single edge has
exactly the two signed endpoint faces. This is an all-degree
mathematical derivation, not a finite test.

## Relative pair descent and application to actual normal boxes

If \(A\subset X\), \(B\subset Y\), and \(H(t,A)\subset B\)
for all \(t\), then for every simplex supported in \(A\), all the
actual prism simplices are supported in \(B\). The continuous
representatives lift into the subspace by the qualified
[actual support-lift lemma](../lean/HodgeSmallQuotientBottom.lean).
Thus \(P\) preserves the inclusion image, descends to the actual
relative singular chain quotient, and its identical chain-homotopy
equations descend by surjectivity of quotient maps. It yields the
relative homology and dual cohomology homotopy comparison without
an axiomatic orientation or rank premise.

The qualified [actual normal-pair deformation](../lean/drafts/HodgeFermatNormalDeformation.lean)
fixes the common-zero normal slice and preserves its complement,
so applies to the relative pair \((\text{box},\text{box}\setminus
\text{zero slice})\). The tangent contraction to the fixed normal
fibre gives two actual pair maps whose composite is homotopic to
identity preserving the complement. The prism supplies their
relative homology inverse comparison once formalized. Independently,
the punctured normal ball deforms to its norm sphere as an ordinary
space. Its deformation does not extend through the deleted point as
a map into the sphere; use the actual relative connecting
comparison or a pair construction for the ball/sphere.

The formal slices are: explicit actual barycentric prism map,
ordered face equality/reindexing, coproduct linear extension and
chain identity, preservation of subspace image, quotient descent,
then homology-map equality or categorical Homotopy wrapper.
The actual local generator, supported Thom class and Chern and
cycle-class comparisons remain separate.
