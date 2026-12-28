# Direct locally nilpotent subdivision contraction

**Status (2026-12-28 UTC):** classical algebraic reduction for the
actual qualified small quotient and its actual degreewise subdivision
homotopy equations. It does not assert that open-cover local nilpotence
has already been kernel-proved. It supplies a direct constructive
alternative to first proving exactness and applying the qualified
projective contraction.

Let \(Q=C_*(X;\mathbb Z)/(C_*(A)+C_*(U)+C_*(V))\) be the actual
small-chain quotient. Its actual maps \(S_n:Q_n\to Q_n\) and
\(T_n:Q_n\to Q_{n+1}\) are constructed and their equations checked in
[HodgeSmallQuotientSubdivision](../lean/HodgeSmallQuotientSubdivision.lean):
\[
dS=Sd,\qquad dT+Td=S-1
\]
with the \(Td\) term absent in degree zero. The independently qualified
[actual projective contraction](../lean/HodgeActualSmallQuotientContraction.lean)
already proves a categorical chain contraction under actual exactness.
The following argument removes even that intermediate exactness
premise, replacing it by the precise geometric smallness premise.

## 1. The only new premise

Assume **pointwise** nilpotence of the actual subdivision on the
quotient:
\[
\forall n,\ x\in Q_n,\quad \exists N\ge0,\quad S_n^N x=0.
\tag{LN}
\]
This is not uniform nilpotence of \(S_n\), and no uniform subdivision
count is needed. The [recursive mesh estimate](BARYCENTRIC_MESH_RECURSIVE_PIECES.md)
explains the geometric route to (LN) by pulling an open cover back to
each compact standard simplex and taking the maximum over the actual
finite integral chain. The metric/Lebesgue and literal iteration
proofs are still required in Lean.

If \(S_n^N x=0\), then \(S_n^m x=0\) for every \(m\ge N\):
write \(m=N+k\), use the power law and linearity at zero.
Define finite sums at arbitrary natural bounds
\[
H_{n,M}(x)=-\sum_{j=0}^{M-1}T_n(S_n^j x).
\]
If \(M\ge N\), each new summand from \(N\) onward vanishes.
Consequently \(H_{n,M}(x)=H_{n,N}(x)\). Two killing bounds
give equal values by passing to their maximum.

Use the least killing bound \(N(x)\) from (LN), or any choice,
to define \(H_n(x)=H_{n,N(x)}(x)\).
This is a well-defined finite sum for every input, not a
topological convergence or infinite-series construction.
In Lean one can use Nat.find and an ordinary Finset.range sum.

## 2. The pointwise finite sum is an actual linear map

For \(x,y\) choose a common bound
\(M\ge\max(N(x),N(y),N(x+y))\). Stability of the finite sums
allows all three values to be computed using \(M\). Since
\(S_n^j\) and \(T_n\) are linear, so is every fixed-bound sum:
\[
H_n(x+y)=H_{n,M}(x+y)=H_{n,M}(x)+H_{n,M}(y)
=H_n(x)+H_n(y).
\]
Likewise for \(k\in\mathbb Z\), use a common bound for \(x\) and
\(kx\) to get \(H_n(kx)=kH_n(x)\), and \(H_n(0)=0\).
Thus \(H_n\) is a genuine integral-linear morphism on the
actual quotient module, despite the varying killing bounds.
Equivalently one can prove additivity first and package the
explicit canonical integer action using the already qualified
module-action bridge. No projectivity or arbitrary subgroup splitting
is needed for this construction.

## 3. Exact telescoping, including the bottom

For fixed \(M\), using \(dS^j=S^jd\),
\[
\begin{aligned}
dH_{n,M}(x)+H_{n-1,M}(dx)
&=-\sum_{j=0}^{M-1}(dT+Td)S_n^j x\\
&=-\sum_{j=0}^{M-1}(S_n^{j+1}x-S_n^j x)\\
&=x-S_n^M x .
\end{aligned}
\]
At degree zero the \(H_{-1,M}d\) term is interpreted as zero
and the already qualified bottom equation supplies the same result.
Choose \(M\) to kill \(x\) and \(dx\) (in fact a killing bound of
\(x\) kills \(dx\) by commutation). Replacing the finite sums
by their stable values gives
\[
\boxed{dH_n(x)+H_{n-1}(dx)=x .}
\]
This is an actual contraction of \(Q\), hence its homology vanishes,
and applying any additive functional gives the dual contraction.
The proof constructs the preimage of each cycle explicitly,
without first appealing to exactness or projective lifting.

Formalization can split into the power-stability and tail-vanishing
lemmas, common-bound additivity and scalar rule, finite telescope and
categorical two-index Homotopy wrapper using the actual complex.
The exact categorical wrapper in the qualified projective-contraction
module is a model for the last step. Independently, the subdivision
homotopy's degreewise morphism equations are sufficient for the
finite-sum calculation without waiting for its wrapper.

## 4. What this does not remove

The finite subdivision mesh and actual singular-generator support proof
of (LN) remain load-bearing. The actual small-relative versus full
relative comparison still needs the short exact sequence and,
for integral cochains, its degreewise splitting or the qualified
complementary free basis with explicit extension. The relative
Mayer–Vietoris comparison must then be instantiated on the real
open covers that construct the local integral generators and
supported Thom classes. None of these follows from a mere rank
calculation or the conditional algebra alone.

No new Lean qualification, rank certificate, geometric fundamental
class, Chow-to-Betti comparison or Hodge theorem is asserted here.
