# Direct cocycle identity for ordered point differences

**Status (2026-12-28 UTC):** classical exact finite-product identity
for the kernel-qualified [actual ordered point cup endpoint formula
](../lean/HodgeSingularPointCup.lean). It avoids needing a general
Alexander–Whitney cup Leibniz theorem before establishing the
specific integral cubical orientation cocycle. No new Lean qualification
or geometric result is asserted.

Let \(d\ge1\), let \(f_i:X\to\mathbb Z\) be arbitrary point functions
for \(0\le i<d\), and let \(\alpha_i=\delta f_i\) be their actual
singular one-cochains. The actual left-associated positive-degree
ordered cup has already been qualified to evaluate on each genuine
singular \(d\)-simplex with ordered vertices \(x_0,\ldots,x_d\) as
\[
\omega_d(x_0,\ldots,x_d)
=\prod_{i=0}^{d-1}(f_i(x_{i+1})-f_i(x_i)).
\]
The point functions need not be continuous: they are actual linear
zero cochains on the free singular 0-chain group. Actual restriction
of a singular simplex to a face has the corresponding deleted
ordered vertex list by the qualified vertex restriction theorem.

## 1. Exact alternating telescoping in degree d+1

For an arbitrary genuine \((d+1)\)-simplex with ordered vertices
\(x_0,\ldots,x_{d+1}\), write
\[
D_{i,k}=f_i(x_{k+1})-f_i(x_k),
\qquad 0\le i<d,\quad 0\le k\le d .
\]
For \(0\le j\le d\), put
\[
P_j=\left(\prod_{i<j}D_{i,i}\right)
       \left(\prod_{j\le i<d}D_{i,i+1}\right).
\]
This is a finite product over the same \(d\) coordinate indices
with a single shift threshold \(j\).

* The face deleting \(x_0\) evaluates to \(P_0\), since every
  edge is shifted one place.
* The face deleting \(x_{d+1}\) evaluates to \(P_d\), since no
  edge is shifted.
* For an interior deletion \(x_j\), \(1\le j\le d\), the
  factors with \(i<j-1\) are unshifted; those with \(i\ge j\)
  are shifted. The bridging edge factor in slot \(i=j-1\) is
  \[
  f_{j-1}(x_{j+1})-f_{j-1}(x_{j-1})
    =D_{j-1,j-1}+D_{j-1,j}.
  \]
  Distributing this single sum gives exactly \(P_j+P_{j-1}\).

Consequently the actual alternating boundary evaluation is
\[
(\delta\omega_d)(\sigma)
=P_0+\sum_{j=1}^{d}(-1)^j(P_j+P_{j-1})
     +(-1)^{d+1}P_d=0.
\]
Each \(P_j\) occurs twice with opposite sign; the endpoints cancel
in the same expression. This proves the cocycle identity for
the actual ordered point-difference cup, because the actual
integral singular cochain is determined by its values on every
singular generator. No use of an assumed cup Leibniz formula,
commutativity of cohomology or topological rank is necessary.

## 2. Actual collar annihilation and relative descent

For the actual cube choose \(f_i\) to be the coordinate midpoint
step function from [cubical orientation evaluation
](EXPLICIT_CUBICAL_ORIENTATION_EVALUATION.md), and choose \(0<\epsilon<1/2\).
On either coordinate \(i\)-collar the \(i\)-th point function is
constant. Thus for every actual singular \(d\)-simplex in that
collar, the \(i\)-th consecutive-edge difference vanishes and
the full product is zero. This proves annihilation of the included
singular chain image by generator extensionality and then of the
sum of all coordinate collar chain images by the submodule-sup
universal property. Therefore the actual ambient cochain factors
through the actual collar-sum chain quotient in degree \(d\).

Since its ambient coboundary is zero and the actual quotient chain
map is degreewise surjective and commutes with the differential,
the induced quotient cochain is also a cocycle. Its value on the
actual qualified signed cube collar class is the direct signed
sum of the same product evaluations. The only nonzero summand is
the identity permutation, where every factor is 1, giving +1.
This last signed evaluation is a separate finite proof step,
not supplied by the cocycle telescoping alone.

Thus the resulting actual homology functional at class \(c_d\)
evaluates to 1 and shows split primitivity in the actual collar-sum
homology. The actual collar-to-full-union comparison equivalence
must be qualified before transporting the dual cocycle, and an
independent rank-one theorem is still needed before calling the
class the whole local orientation generator.

## 3. Suggested small formal slices

Prove the finite-product deletion formula using a function of the
shift threshold (use products over Finset ranges/ordered Fin
indices and a product split at \(j-1\)); prove the separate
alternating-sum telescope by adjacent cancellation. Then instantiate
that finite identity on the actual vertex restriction theorem and
use singular chain generator extensionality for the cocycle
morphism. A separate module can bind the actual coordinate collar
annihilator and quotient lift with the already qualified chain
projection. These are independent of the actual relative homology
comparison, and do not require a general cup product theory,
support duality or Chern theorem.
