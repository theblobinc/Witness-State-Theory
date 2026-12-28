# Finite oriented face realization into actual singular chains

**Status (2026-12-28 UTC):** an independent, unqualified Lean draft and
reproducible finite signed-incidence audit, with a classical reduction to
the orientation fundamental class. No actual Fermat or projective
triangulation is constructed or assumed to be verified. No new Lean
qualification, Chern/cap or orientation fundamental-class theorem is claimed.

This work is the top-chain realization lane. It complements
[the supported dual-cell comparison](SUPPORTED_DUAL_CELL_COMPARISON.md)
and the [Alexander–Whitney cap construction](SINGULAR_ALEXANDER_WHITNEY_CAP.md)
without duplicating either, and addresses the finite orientation
prerequisite of [the integral Cartier cap comparison](INTEGRAL_CARTIER_CAP_AND_HYPERPLANE.md).

## 1. Input: a supplied ordered face realization

Let \(T\) be an actual topological space, with its Mathlib singular
simplicial set. For adjacent degrees \(m+1,m\) use finite sets \(A,F\)
of top and lower ordered simplices, respectively, together with:

- an incidence map \(d:A\times\{0,\ldots,m+1\}\to F\);
- actual singular representatives \(\sigma_a:\Delta^{m+1}\to T\) and
  \(\rho_f:\Delta^m\to T\);
- compatibility \(\sigma_a\circ\delta_j=\rho_{d(a,j)}\) as genuine
  continuous simplices, for each occurrence of every face.

A finite geometric triangulation with one total vertex order and a
homeomorphism from its realization to \(T\) gives precisely such data
in every degree: use the affine barycentric chart on the ordered
simplex followed by the realization map. The common vertex order
makes both representatives of a shared face the very same map,
not merely homotopic maps. This is classical; construction of such
a triangulation for the actual complex varieties is a separate
obligation.

The new [HodgeFiniteTriangulatedOrientation draft](../lean/drafts/HodgeFiniteTriangulatedOrientation.lean)
defines this adjacent-degree interface directly on the actual
Mathlib singular simplicial set (TopCat.toSSet) and its actual
integral chain complex. The representatives are actual singular
simplices, identified with continuous real simplices by
TopCat.toSSetObjEquiv. It does not import a peer-owned simplex,
cohomology, relative-chain or projective-scheme draft.

## 2. Actual realization formula and differential comparison

For a finite integer coefficient vector \(c:A\to\mathbb Z\), define
its realization as the actual singular chain
\[
\Phi_{m+1}(c)=\sum_a c(a)\,\sigma_a.
\]
In the draft a simplex is represented by the actual Mathlib coproduct
summand \( \iota_{\sigma_a}:\mathbb Z\to C_{m+1}(T;\mathbb Z)\);
the realized chain is the value at 1 of their signed sum of
homomorphisms. This stays in the same chain complex as
HodgeFermatSingularBetti, not a separately supplied free abelian group.

The finite boundary coefficient at \(f\in F\) is

\[
(\partial_{\rm fin}c)(f)
 =\sum_{(a,j):\,d(a,j)=f}c(a)(-1)^j.
\]

Compatibility of actual representatives and the ordinary alternating
singular differential give the chain-map square in this degree:

\[
\begin{aligned}
\partial_{\rm sing}\Phi_{m+1}(c)
 &=\sum_a\sum_j c(a)(-1)^j\rho_{d(a,j)}\\
 &=\sum_f(\partial_{\rm fin}c)(f)\rho_f
 =\Phi_m(\partial_{\rm fin}c).
\end{aligned}
\]

The last step is just finite regrouping by the incidence map; no geometric
comparison injectivity is required. The draft has a general integer
finite regrouping lemma and a statement of this exact square as a
morphism equality using the pinned Mathlib ιChainComplex_d formula.

Applying this in every adjacent degree of an actual finite simplicial
complex gives the usual additive simplicial-to-singular chain map.
The finite boundary squares to zero because two deletions of
distinct ordered vertices occur twice, once in each order, with
opposite signs. Specifically deleting the higher index \(j\) then
\(i<j\) has sign \((-1)^{i+j}\); deleting \(i\) then the shifted
index \(j-1\) has sign \((-1)^{i+j-1}\).
This degreewise argument needs the usual simplicial face identities
of the supplied data. The adjacent-degree draft does not assert
a global finite chain complex or a quasi-isomorphism.

The exact relevant Mathlib sources were checked at pinned commit
[56a005855ea17e0b0958f73ec801ae140b0a1679](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679):
[singular homology](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SingularHomology/Basic.lean),
[singular simplices](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SingularSet.lean),
and [simplicial chain complex](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SimplicialSet/Homology/Basic.lean).
The latter defines the actual generator inclusion ιChainComplex and
its alternating boundary equation. Inspecting these source APIs is
not a terminal compile receipt for the new module.

## 3. Signed incidence and the orientation candidate

Suppose the top simplices carry signs \(\varepsilon(a)\in\{-1,+1\}\).
For a closed oriented triangulated manifold every codimension-one face
has two incident top-simplex occurrences. The two outward-normal induced
face orientations are opposite, so under the common face ordering the
weights \(\varepsilon(a)(-1)^j\) are opposite.

Abstractly this data is an involution \(\tau\) of the finite face
occurrence set, with no fixed point, such that

\[
 d(\tau(a,j))=d(a,j),\qquad
 \varepsilon(\tau(a,j)_1)(-1)^{\tau(a,j)_2}
       =-\varepsilon(a)(-1)^j.
\]

For each fixed lower face \(f\), its signed boundary coefficient is
unchanged by reindexing by the permutation \(\tau\), and at the
same time it changes sign. Since that coefficient is an integer,
it vanishes; no division by two is required. The draft's
paired_incidence_zero lemma isolates this step. Together with
the realization differential square, it constructs the actual singular
cycle candidate

\[
 z=\sum_{a\in A}\varepsilon(a)\sigma_a,\qquad
 \partial_{\rm sing}z=0 .
\]

A sign-reversing incidence pairing alone does not prove that an
arbitrary finite realization triangulates \(T\), nor that \(z\) is
nonzero or its class primitive. Both geometric conditions are
important. In particular, a realization that maps every simplex
to the same point may satisfy face compatibility but is not the
fundamental class of a positive-dimensional manifold.

## 4. Identifying the cycle with the actual orientation class

Here is the remaining local comparison needed to turn the candidate
into the integral orientation fundamental class. Let \(T\) be an
oriented compact closed \(d\)-manifold and assume the supplied finite
data is the top-dimensional slice of a genuine finite triangulation
whose realization map \(|K|\to T\) is a homeomorphism, with local
orientation signs chosen correctly on top-simplex interiors.

Choose a point \(x\) in the interior of one top simplex. On a
small neighborhood contained in that interior, the local image of
the cycle in
\(H_d(T,T\setminus\{x\};\mathbb Z)\) receives a contribution only
from that one simplex. The affine simplex chart followed by the
realization homeomorphism has local degree \(+1\) or \(-1\);
the chosen coefficient is precisely its orientation sign, making
the local contribution the positive orientation generator.

For a connected oriented closed manifold, the local orientation
multiplicity of a top homology class is constant and the integral
fundamental class is the unique class having local multiplicity
one. This is the ordinary top orientation/fundamental-class theorem
([Hatcher, *Algebraic Topology*, §3.3](https://pi.math.cornell.edu/~hatcher/AT/ATpage.html)).
In the disconnected case choose a top-simplex interior in each
component and make the same comparison componentwise. Therefore
the realized \(z\), at these explicit geometric hypotheses, is the
actual integral fundamental class.

This gives a smaller implementation route for the orientation class:
one can identify the top cycle by local degree and uniqueness
without first establishing an all-degrees simplicial-to-singular
quasi-isomorphism. A full finite triangulation comparison is still
useful and requires the ordinary subdivision/approximation theorem.
Neither theorem is hidden in the signed incidence arithmetic.

For the smooth Fermat fourfold, its smooth graph-resolution
threefolds and actual projective planes, the real dimensions of
interest are 8, 6 and 4. Singular algebraic cycles in the Chow route
still use pushforward from smooth oriented resolutions, not a
fabricated top orientation for arbitrary singular support.
The acute remaining gate is to construct or cite a genuinely
formal compatible triangulation of those actual spaces, determine
the local oriented degree of its realization, and instantiate the
top local homology/fundamental-class uniqueness theorem over \(\mathbb Z\).

## 5. Reproducible finite orientation control

The independent [audit_oriented_top_chain.mjs](../src/audit_oriented_top_chain.mjs)
tests the boundary of the standard \((d+1)\)-simplex for
\(d=2,4,6,8\). These are sphere controls, **not** triangulations of
the actual projective varieties. Each face key is the ordered
list of remaining vertices. The script explicitly checks that
each lower face has two occurrences, builds the involution,
checks every sign reversal, and sums integer boundary coefficients.

| Sphere dimension | Top simplices | Codimension-one faces | Signed incidences | Nonzero boundary coefficients |
|---:|---:|---:|---:|---:|
| 2 | 4 | 6 | 12 | 0 |
| 4 | 6 | 15 | 30 | 0 |
| 6 | 8 | 28 | 56 | 0 |
| 8 | 10 | 45 | 90 | 0 |
| **Total** | **28** | **94** | **188** | **0** |

All 188 sign reversals pass. Flipping exactly one top-simplex sign
is a negative control: it produces exactly \(d+1\) nonzero boundary
faces in each of these spheres (3, 5, 7, 9). Thus the test does not
merely accept incidence counts while ignoring orientation.
Reproduction from the lab root:

~~~sh
node src/audit_oriented_top_chain.mjs
~~~

The published source was read back and the full computation
independently executed.

## 6. Formal release boundary

The draft contains five audit anchors: finite regrouping, paired
incidence cancellation, actual adjacent-degree differential
comparison, zero boundary morphism and zero boundary of the actual
candidate chain element. Source blob
4c573c40d9f60165e5cfdd62f0d6c302de2cc2d9 was read back exactly.
The exact finite audit blob is
30b97d483dbdad155a7ae4b9b1c1f0bdf4d2740b.
No exact cache path or terminal compile receipt for the new draft
was verified; its qualification contribution is zero.

Formal next steps:

1. Kernel-qualify this actual realization and orientation-cycle
   slice against the pinned Mathlib artifacts.
2. Build the finite ordered simplicial data and the actual geometric
   realization homeomorphisms (including compatibility with the
   chosen closed supports for relative comparison).
3. Prove the local orientation generator/degree statement, top
   fundamental-class uniqueness and the actual surviving integral
   homology class. Complete simplicial/singular comparison and
   relative compatibility as needed for supported dual-cell duality.
4. Bind the fundamental class to the separate actual cap product,
   supported duality, line-bundle Thom class and Chern comparison.

No existing geometry or rank draft was modified. The general Hodge
conjecture and unconditional sextic theorem remain open.
