# Concrete local Thom fibre pair (real ranks 2 and 4)

**Scope:** actual continuous disk, puncture and sphere maps; classical local pair
reduction; no kernel qualification or global Thom theorem. Independent of the
finite-cover patching, relative singular-chain quotient, and supported dual-cell
lanes.

## 1. The actual pair, and what can be simplified

For a normed real vector space E, define

- D = {x in E : ||x|| <= 1};
- P = {x in E : 0 < ||x|| <= 1};
- S = {x in E : ||x|| = 1}.

All carry their actual subtype topologies, not discrete witness topologies.
The inclusions S -> P -> D compose to S -> D. For the intended finite-dimensional
models use E = R^2 or R^4 with Euclidean norm, i.e. the oriented real vector
spaces underlying C or C^2. The Lean source uses
`EuclideanSpace ℝ (Fin 2)` and `EuclideanSpace ℝ (Fin 4)`.

The map of pairs j:(D,S) -> (D,P) is the identity on D and the inclusion on S.
It is **not** necessary to find a deformation of the whole pair (D,P) onto
(D,S). In fact the following radial formula cannot extend continuously across
the origin at any positive time: approaching 0 on distinct rays has distinct
limits. The absolute disk contraction also fails to preserve P at its endpoint.
The proper argument uses the pair map j and the natural long exact sequences.

## 2. Radial deformation on the puncture

For 0 <= t <= 1, x in P and r = ||x|| > 0, put

    R(t,x) = (1-t) r + t,
    H(t,x) = (R(t,x)/r) x.

The radius R is positive: for t=0 it is r, and for t>0 its second
summand is positive while its first is nonnegative. Also
(1-t)r <= 1-t, hence R<=1. Homogeneity of the norm and positivity of
the factor give exactly ||H(t,x)|| = R(t,x). Thus H has codomain P
throughout the homotopy and is jointly continuous because the denominator
is nowhere zero on [0,1] x P. Its endpoint at t=0 is the identity, its
endpoint at t=1 is x/||x||, and it fixes S pointwise for all t.

Set q:P -> S, q(x)=x/||x|| and i:S -> P the inclusion. The above
gives q i = id and a strong deformation H from id to i q, relative to
S. No choice of orientation or dimension enters this step.

On the whole D, independently, K(t,x)=(1-t)x is jointly continuous,
has norm <=1, and contracts the disk to 0. This is an absolute contraction only.

An arbitrary positive radius epsilon is reduced to radius 1 by the
homeomorphism x -> x/epsilon. In finite-dimensional complex normal
coordinates, take the real orientation of (Re z_1, Im z_1, ..., Re z_c, Im z_c)
in that order. Positive scalar changes of radius preserve this orientation;
choose the local fibre sphere boundary orientation with the outward normal
first.

## 3. Precise classical relative consequence and sign

Assume the actual integral singular pair long exact sequence, its naturality
for j, and homotopy invariance. Since i:S -> P is a homotopy equivalence,
H_k(S;Z) -> H_k(P;Z) is an isomorphism in all k, while j acts as the
identity on H_k(D;Z). Applying exactness and the five lemma to the relative
terms gives

    j_* : H_k(D,S;Z) -> H_k(D,P;Z) is an isomorphism.

The dual diagram gives

    j^* : H^k(D,P;Z) -> H^k(D,S;Z) is an isomorphism.

This reasoning does not identify the relative groups by just contracting
D through P: doing that would destroy the pair. For n=2 or 4, sphere
homology and the disk contraction give the boundary isomorphism

    ∂ : H_n(D^n,S^{n-1};Z) -> H_{n-1}(S^{n-1};Z)

and the cohomological connecting isomorphism in the opposite direction.
They identify the fibre orientation generator u in relative cohomology
with the unique class evaluating +1 on the relative disk fundamental
class, whose boundary is the outward-first oriented sphere fundamental
class. Thus, after the above pair isomorphism, the puncture version of
this generator uses the same sign. The sphere computation and the
fundamental classes in this paragraph are **classical inputs**, not
proved by the current Lean draft.

A different complex frame changes the underlying real orientation by
the real determinant |det_C A|^2 > 0 of its complex-linear change of
coordinates A. Indeed after complexifying the underlying real map its
two blocks are A and conjugate(A), so their product determinant is
det_C(A) conjugate(det_C(A)). This rules out an arbitrary sign from
complex-linear transition frames. It does not construct the global
normal bundle, Thom class, or geometric orientation compatibility of
a non-linear coordinate change; a differentiable chart comparison
requires its actual normal derivative.

## 4. Source and exact qualification boundary

Draft:
[`HodgeLocalThomFiber.lean`](../lean/drafts/HodgeLocalThomFiber.lean),
initial commit 0cf487eef04e75aeadce7c12eb281400340614a0, blob
2539690a18852650001583e88b149a49c11088a9. Exact readback, 6,465 characters;
no kernel run. Eleven explicit axiom-audit commands are included.

The proposed Lean declarations are actual subtype inclusions,
`radius_pos`, `radius_le_one`, `norm_radialValue`,
`continuous_radialValue`, `radialMap`, `radial_zero`,
`radial_one_norm`, `radial_fixed`, `retract`,
`retract_inclusion`, `deformation` (a `ContinuousMap.HomotopyRel`),
`diskContraction` (a `ContinuousMap.Homotopy`),
`disk_contractible`, and rank-two/rank-four specializations.

Pinned Mathlib v4.35 source interfaces inspected at
56a005855ea17e0b0958f73ec801ae140b0a1679:

- [Normed module Basic](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/Normed/Module/Basic.lean)
  (norm_smul and continuous scalar action).
- [Topology Constructions](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Topology/Constructions.lean)
  (Continuous.subtype_mk).
- [Homotopy Basic](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Topology/Homotopy/Basic.lean)
  (actual continuous Homotopy and HomotopyRel structures).
- [Contractible](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Topology/Homotopy/Contractible.lean)
  (contractible_iff_id_nullhomotopic).
- [Euclidean space](https://github.com/leanprover-community/mathlib4/blob/56a005855ea17e0b0958f73ec801ae140b0a1679/Mathlib/Analysis/InnerProductSpace/PiL2.lean)
  (EuclideanSpace ℝ (Fin n)).

The next formal interfaces are exactly: (a) actual chain-homotopy
invariance applied to H and K, (b) naturality of the integral pair
long exact sequence for j, (c) sphere group calculation and
outward-first orientation normalization, (d) orientation-compatible
normal chart data and the corresponding Thom class gluing. They do
not follow from mere continuity of the local retraction. Neither the
global geometric Chow-to-Betti map nor the unconditional sextic
spanning theorem is established here.
