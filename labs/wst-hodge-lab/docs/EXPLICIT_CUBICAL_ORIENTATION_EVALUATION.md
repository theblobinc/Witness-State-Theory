# Explicit integral cubical orientation cycle and dual evaluation

**Status (2026-12-28 UTC):** classical construction of a split primitive
relative class in an actual face-collar quotient of singular chains.
It gives a concrete route from the newly qualified interval class
toward the local real dimension 2, 4 and 8 orientation and Thom
generators. The actual finite-cover comparison, cochain cup
differential, generator binding and rank-one orientation theorem
still need formalization. No additional Lean qualification is claimed.

## 1. An actual ordered cube chain

Let \(B=[0,1]^d\) with its usual topology, \(d\ge1\). For a
permutation \(\sigma\) of \(\{1,\ldots,d\}\), put
\[
v^\sigma_0=0,\qquad v^\sigma_j=\sum_{r=1}^j e_{\sigma(r)}
\quad(1\le j\le d).
\]
Let \(s_\sigma:\Delta^d\to B\) be the actual continuous affine simplex
with these ordered vertices. Use the integral singular chain
\[
c_d=\sum_{\sigma\in S_d}\operatorname{sgn}(\sigma)[s_\sigma].
\]
For an interior face deleting vertex \(j\), \(1\le j<d\), pair
\(\sigma\) with the permutation obtained by interchanging positions
\(j,j+1\). Their deleted ordered affine tuples are literally equal:
the partial sums before \(j\) and after \(j+1\) agree, and vertex
\(j\) was deleted. The boundary signs \((-1)^j\) are equal, while
permutation signs are opposite. The involution has no fixed point.
All such interior faces cancel exactly in the actual singular chain
group, including any tuple-level equality proved by canonical
affine representation rather than by an asserted triangulation.

The initial face \(j=0\) lies in coordinate face \(x_{\sigma(1)}=1\);
the final face \(j=d\) lies in \(x_{\sigma(d)}=0\). Thus \(dc_d\)
is supported in the sum of the included coordinate-face chain
groups. In particular \(c_d\) is a cycle in the quotient by that
sum. This gives the familiar cube triangulation chain using only its
explicit simplex maps and signed face cancellation.

## 2. Actual integral cochain with ordered evaluation +1

Choose \(0<\epsilon<1/2\), and let
\(A_i^-=\{x\in B:x_i<\epsilon\}\), \(A_i^+=\{x\in B:x_i>1-\epsilon\}\).
These are relatively open coordinate collars. Their union \(A\)
contains the boundary, omits the central region, and the same
boundary computation puts \(dc_d\) in
\[
L=\sum_i(C_*(A_i^-)+C_*(A_i^+))\subset C_*(B).
\]

Define the actual integral zero cochain \(f_i\) on every point of
\(B\) by \(f_i(x)=0\) if \(x_i<1/2\), and \(1\) otherwise.
A singular zero cochain need not be continuous as a function of
points; it is the integral-linear functional on the free singular
zero-chain group. Let \(\alpha_i=\delta f_i\). It is an integral
one-cocycle and vanishes on any actual singular 1-simplex in either
of the two \(i\)-collars, because the endpoint values agree.
It is exact as an **absolute** cochain, which does not make it
exact in the relevant relative complex: its chosen primitive \(f_i\)
does not vanish on both ends.

Use the ordered Alexander–Whitney cup product
\(\omega_d=\alpha_1\smile\cdots\smile\alpha_d\).
The cup differential identity makes it a cocycle. On an actual
singular \(d\)-simplex its evaluation is the literal product
of one-cochain evaluations on consecutive oriented edges
\([v_0,v_1],[v_1,v_2],\ldots,[v_{d-1},v_d]\).
If the simplex lies in any \(i\)-collar, the \(i\)-th factor is zero,
so \(\omega_d\) annihilates \(L_d\). It is therefore an actual
relative cocycle on \(Q=C_*(B)/L\), with its actual chains and
cochain quotient, regardless of whether the full boundary collar
quotient has yet been identified.

On the simplex \(s_\sigma\), the consecutive edge in slot \(i\)
changes coordinate \(\sigma(i)\) from 0 to 1. The \(i\)-th factor
\(\alpha_i\) on that edge is 1 if \(\sigma(i)=i\), and 0 otherwise.
Thus only the identity permutation contributes and its sign is +1:
\[
\boxed{\omega_d(c_d)=1.}
\]
This explicit integral evaluation proves the class of \(c_d\)
is nonzero and split primitive in \(H_d(Q;\mathbb Z)\).
Indeed evaluation by the cocycle defines a linear functional on
homology; its value on this class is 1. It does **not** by
itself prove that the entire group is cyclic.

For \(d=1\) this is the actual interval orientation class whose split
integral evaluation has already been qualified by
[HodgeRelativeIntervalConnecting](../lean/HodgeRelativeIntervalConnecting.lean).
The higher-dimensional argument is an explicit finite cycle and dual
evaluation, rather than an assumption that a fundamental class exists.

## 3. Bridge to the genuine relative collar group

The distinction between \(L\) and \(C_*(A)\) is essential.
A singular simplex lying in the **union** of the collars can visit
several collars; the cocycle need not annihilate every such
simplex merely from the factor argument above. The projection
\(C(B)/L\to C(B)/C(A)\) has kernel \(C(A)/L\).
The finite relatively open cover of \(A\) by the \(2d\) collars
has the same small-chain theorem as the two-open cover, with
the same mesh/subdivision proof and the finite maximum over
singular generators. Its small quotient is contractible by the
pointwise subdivision argument. Using actual degreewise
complementary simplex bases and the deformation-retraction
comparison, its integral dual is contractible as well, so the
projection identifies actual homology and integral cohomology
of these two relative models. Under those explicit prerequisites,
the ordered cube chain class and dual cocycle transfer together
with their pairing value 1.

Finally \((B,A)\) is a genuine neighborhood-support model around
the central interior region. Put \(c=(1/2,\ldots,1/2)\),
\(\rho(x)=2\max_i|x_i-1/2|\) and \(r=1-2\epsilon>0\).
Then \(A=\{\rho>r\}\). The actual radial map
\[
f(c)=c,\qquad
f(x)=c+\frac{\min(\rho(x)/r,1)}{\rho(x)}(x-c)\quad(x\ne c)
\]
is continuous at the center because the scalar equals \(1/r\)
near it. It takes \(A\) to \(\partial B\), fixes \(\partial B\),
and the straight-line radial homotopy from identity to \(f\)
preserves \(A\) (radial parameter never decreases) and fixes
\(\partial B\). Consequently the inclusion \((B,\partial B)\to(B,A)\)
and \(f:(B,A)\to(B,\partial B)\) are explicit pair homotopy inverses.

For the point-support pair \((B,B\setminus\{c\})\), the punctured
subspace independently retracts radially to \(\partial B\).
The inclusion of pairs induces the relative homology comparison
using the corresponding relative exactness/homotopy invariance,
rather than falsely asserting that the puncture deformation
extends continuously across \(c\) as a map into the boundary.
The analogous actual open normal box can use an interior norm
sphere and this relative comparison. These comparisons and the
rank-one homology statement still need formal proof. A split primitive class in a group of unknown
rank cannot be silently upgraded to its generator.

For the two ordered complex normal coordinates of the actual
Fermat common-zero surface, use the ordered real coordinates
\((\mathrm{Re}\,z_0,\mathrm{Im}\,z_0,\mathrm{Re}\,z_1,\mathrm{Im}\,z_1)\)
and \(d=4\); for the ambient complex fourfold use \(d=8\).
The qualified local product-box models and positive complex
orientation comparisons provide the appropriate next geometric
transport subject to the remaining actual homotopy and generator
theorems.

## 4. Independent formal slices

* Actual affine tuple of each permutation, face cancellation under
  the adjacent transposition, and the two boundary face supports;
  the resulting actual relative cycle is separate from the dual proof.
* Actual integral one-cochains on point generators, their exact
  endpoint rule and each collar annihilation, ordered iterated
  cup evaluation and actual Leibniz/cocycle identity.
* Exact same-simplex finite sum, \(\omega_d(c_d)=1\), actual
  primitive evaluation on the face-collar quotient.
* Finite-cover relative comparison, disk or puncture pair transport
  and (separately) rank one; then normalization of actual local
  Thom classes and compatibility under normal-frame transitions.

The finite dimensions \(d=2,4,8\) suffice for the relevant local
orientation classes, but the displayed construction is uniform in
\(d\). No global orientation class, supported duality theorem,
Chern comparison, algebraic cycle-class identification or
unconditional Hodge statement has been established by this note.
