# Actual singular Alexander–Whitney cap and cup construction

**Status (2026-12-28 UTC):** unqualified source and exact finite face
audit; a classical derivation of the cap differential identity. No new
Lean qualification, cohomology product theorem, orientation class,
Thom or Chern class is claimed. This is a separate prerequisite for
[the integral Cartier cap comparison](INTEGRAL_CARTIER_CAP_AND_HYPERPLANE.md).
No peer-owned simplex, cohomology, relative-chain quotient or rank source
has been modified.

## 1. Use actual cached singular-chain APIs, not a new abstract group

The project's Mathlib commit
[56a005855ea17e0b0958f73ec801ae140b0a1679](https://github.com/leanprover-community/mathlib4/tree/56a005855ea17e0b0958f73ec801ae140b0a1679)
has these concrete declarations, verified from the pinned public source:

- [SimplexCategory/Defs.lean](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SimplexCategory/Defs.lean)
  defines morphisms as finite monotone maps.
  [SimplexCategory/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SimplexCategory/Basic.lean)
  gives the constructors mkHom and the actual coface map delta (skip
  one vertex), and decidable equality of these morphisms.
- [SingularSet.lean](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SingularSet.lean)
  gives TopCat.toSSet and TopCat.toSSetObjEquiv, the actual singular
  simplicial set and its identification with continuous real simplices.
- [SimplicialSet/Homology/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SimplicialSet/Homology/Basic.lean)
  gives the actual coproduct chain group, its generator inclusion
  ιChainComplex, the universal property isColimitChainComplexXCofan,
  and the alternating differential identity ιChainComplex_d.
- [SingularHomology/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/AlgebraicTopology/SingularHomology/Basic.lean)
  defines the singular chain functor by composing that simplicial chain
  complex with TopCat.toSSet. These are the actual groups used in
  HodgeFermatSingularBetti.

No terminal cache-read/compile receipt for the new draft is available.
Inspecting this interface is not equivalent to checking Lean source.

## 2. Front and back are actual simplex-category morphisms

For an \(n=p+q\) singular simplex choose the monotone vertex inclusions

\[
F_{p,q}:[p]\to[p+q],\quad i\mapsto i,\qquad
B_{p,q}:[q]\to[p+q],\quad j\mapsto p+j.
\]

Both contain the common vertex \(p\), which must not be omitted.
Each is a concrete SimplexCategory morphism; restriction of a genuine
singular simplex is the presheaf action on its opposite. For monotone
maps \(f,g\) of fitting dimensions, functoriality gives restriction
first by \(g\), then by \(f\), equal to restriction by \(g\circ f\).
Thus morphism equalities on ordered vertex sets imply equalities
of actual singular simplices.

The [HodgeSingularAlexanderWhitney draft](../lean/drafts/HodgeSingularAlexanderWhitney.lean)
uses precisely these maps. It constructs genuine front/back
restrictions in TopCat.toSSet, and then the actual integral cap and
cup homomorphisms via the coproduct universal property.

For an integral \(p\)-cochain \(a:C_p(T)\to\mathbb Z\) and actual
generator \(\sigma\in C_{p+q}(T)\), the cap convention is

\[
a\frown\sigma=a(\sigma|[0,\ldots,p])\,\sigma|[p,\ldots,p+q].
\]

The right hand is an actual element of the degree-\(q\) chain group.
Specifying its value on every simplex summand extends by Sigma.desc to
the linear map from the actual degree-\(p+q\) Mathlib singular chain group.
The draft exposes the coproduct generator equation explicitly.
Likewise, for \(b:C_q(T)\to\mathbb Z\) the actual cup cochain is
defined on each simplex by

\[
(a\smile b)(\sigma)=
 a(\sigma|[0,\ldots,p])\,b(\sigma|[p,\ldots,p+q]).
\]

In particular the generator and linear extension definitions are
compatible with the Kronecker pairing:
\(\langle b,a\frown z\rangle=\langle a\smile b,z\rangle\) at the
ordinary chain/cochain level. This does not yet define a cohomology
ring.

## 3. The exact cap differential sign and overlap

Let \(n=p+q\), \(q\ge1\), and use the ordinary cochain convention
\((\delta a)(c)=a(\partial c)\). The cap differential identity for the
above convention is

\[
\boxed{a\frown\partial\sigma-(\delta a)\frown\sigma
      =(-1)^p\partial(a\frown\sigma).}
\]

Here is a direct face proof, which fixes the signs and the overlap:

- For a boundary deletion \(0\le i\le p\), the new front is the
  ordered front interval \([0,\ldots,p+1]\) with \(i\) removed,
  and the new back is \([p+1,\ldots,n]\). These exactly cancel
  the corresponding terms of \((\delta a)\frown\sigma\),
  with the alternating coefficients \((-1)^i\).
- The final, uncancelled front deletion \(i=p+1\) of \(\delta a\)
  is \(a(\sigma|[0,\ldots,p])\sigma|[p+1,\ldots,n]\).
  Subtracting it has coefficient \(-(-1)^{p+1}=(-1)^p\).
  This is precisely the first back-face boundary term.
- The remaining deletions \(p+1\le i\le n\) of \(\partial\sigma\)
  leave its original front \([0,\ldots,p]\) unchanged and remove
  the local back vertex \(i-p\) from \([p,\ldots,n]\).
  Their sign is \((-1)^i=(-1)^p(-1)^{i-p}\).
  They give exactly the other back-face boundary terms.

Since each assertion is a composition equality of monotone vertex
maps, lifting by the singular presheaf proves the identity on genuine
singular simplices. By additivity the identity holds on ordinary
integral chains. Equivalently, it is the statement that capping by
a degree-\(p\) cocycle is a chain map of degree \(-p\) with the usual
shift sign.

The finite specializations in the draft are actual SimplexCategory
morphism equalities for the dimensions used by our geometry:

| \(p\) | \(n\) | Geometric use | Face composition equations |
|---:|---:|---|---:|
| 2 | 4 | Plane orientation / first Chern restriction | 12 |
| 2 | 6 | Divisor on smooth graph-resolution threefold | 16 |
| 2 | 8 | First Chern class on sextic fourfold | 20 |
| 4 | 8 | Hyperplane-square / middle-class cap | 20 |
| **Total** | | | **68** |

The independent [audit_aw_cap_faces.mjs](../src/audit_aw_cap_faces.mjs)
checks all 68 composites on their ordered vertex sets, totaling 266
individual vertex images. It also accumulates formal signed coefficients
of the distinct pairs (front restriction, back restriction) on both
sides of the boxed identity, with no numerical cochain substituted.
All four symbolic identities pass. Its exact published readback was
executed independently. Reproduction from the lab root:

~~~sh
node src/audit_aw_cap_faces.mjs
~~~

The Lean draft contains 12 finite morphism-equation declarations (early,
late and shared overlap for each size) plus five general definition
and generator-equation audit anchors. It does not yet combine these
with ιChainComplex_d and the coproduct hom-ext principle into a
kernel-checked version of the boxed chain identity.

## 4. Formal passage remaining

Once the chain identity is kernel-qualified, ordinary cap descends:
if \(a\) is a cocycle and \(z\) a cycle, \(a\frown z\) is a cycle;
a boundary input or a coboundary representative changes the output
by a boundary, by the same displayed identity. The cup cochain still
requires its own differential/Leibniz theorem before claiming a cup
product on cohomology.

The Cartier argument uses a **relative** cap pairing, not merely
ordinary evaluation. The separate relative-chain quotient work can
reuse this cap construction as follows: a relative cochain vanishing
on simplices in \(A\) kills a chain summand whose simplex is in \(A\),
and a summand from \(B\) has its back face in \(B\). Thus the same
formula descends first from chains modulo \(C_*(A)+C_*(B)\) to chains
modulo \(C_*(B)\). Passing to the standard relative pair for
\(A\cup B\) also requires the small-chain/excision comparison for
an excisive triad. This is a separate proof obligation, not silently
replaced by a sum of two subgroups. No relative quotient source is
implemented in this module.

Finally, even a fully qualified ordinary and relative cap construction
would not prove the first Chern class, Thom class, complex orientation
fundamental class, supported duality or local winding comparison.
These remain the actual geometric hypotheses in the integral Cartier
and hyperplane note. No new qualification or unconditional Hodge
claim follows from the finite face audit alone.

## 5. Source provenance and scope

- Draft: HodgeSingularAlexanderWhitney.lean, final blob
  259a92e7ba39370501375c9d645280d6c729add6.
- Exact audit: audit_aw_cap_faces.mjs, blob
  c7c73f9459bcefef20d30a807e0e08aad9d91ed0.

Both source text files were read back exactly after publication.
No terminal compiler run was attempted, because an exact available
cache path for the required artifacts was not verified. The
general Hodge conjecture and the full geometric sextic Lean theorem
retain their previous status.
