# Global Thom class: relative interval suspension and finite-cover assembly

December 28, 2026. This is a classical proof plan and explicitly conditional finite-gluing Lean draft, not a new kernel-qualified geometric theorem. It complements the cap-product and actual open-cover chain-exactness lanes.

## 1. The local problem is arbitrary base, not just a contractible box

Let B be any topological space and A a subspace. Set I=[0,1] and
P=B×I, Q=(A×I)∪(B×∂I). In actual integral singular cohomology, the desired suspension isomorphism is

H^(n+1)(P,Q;Z) ≅ H^n(B,A;Z), n≥0,

natural under maps of base pairs. This follows from relative Mayer–Vietoris, without Künneth, an assumption that B is contractible, or a product-cellulation theorem.

Cover P by B×[0,2/3) and B×(1/3,1], open in P. Mark each by its intersection with Q. On the first open set, linear contraction of the interval to 0 is a pair homotopy into the marked subspace; on the second, use 1 instead. Thus both relative groups vanish in every degree. The overlap is B×(1/3,2/3) marked by A×(1/3,2/3), and projection and the section at 1/2 are mutually inverse up to a marked pair homotopy. The connecting map of the relative open-cover sequence is therefore the suspension isomorphism. At degree zero the group of the whole suspended pair is zero by the initial injectivity in the relative cohomology sequence. This degree-zero endpoint must be implemented explicitly; a positive-degree-only LES is insufficient.

Iterate four times starting with A empty. If Q_k=(B×∂I^k), the next marked pair is exactly (Q_k×I)∪(B×I^k×∂I), hence Q_(k+1). The result is H^q(B×I⁴,B×∂I⁴)=0 for q<4 and H⁴(B×I⁴,B×∂I⁴)≅H⁰(B;Z). This works for every open subset B of a bundle trivialization, including disconnected and noncontractible intersections. H⁰(B;Z) is detected by evaluation at all points: a closed degree-zero cochain takes the same value at both ends of every singular path; there are no degree-zero coboundaries. The constant cochain 1 gives the normalized relative top class. Naturality of connecting maps under fibre inclusion shows its restriction has unit normalization on every fibre. Fix the common sign by comparing the single-fibre suspension generator with the already-qualified ordered cubical generator; do not assume an unchecked connecting-sign convention.

For the fibre puncture pair, use the actual cube-boundary to cube-puncture comparison, positive radial scaling, and the analogous product homotopy equivalences over arbitrary B. These pair maps must be constructed, not inferred just from matching cohomology dimensions.

## 2. Global assembly over a rank-two complex bundle

Let E→D be a complex rank-two vector bundle over compact D, E⁰ its complement of the zero section. Define H(U,q)=H^q(E|_U,E⁰|_U;Z) for open U⊆D. Its fibre restriction maps go to H^4(E_x,E_x−{0};Z). Choose the canonical ordered complex orientation o_x in each fibre. Complex linear transition functions preserve this generator because their real determinants are positive; the already-qualified complex GL homotopy toolkit supplies a formal route to that fact. It suffices to check transitions at each fibre, not to contract the whole variable transition function on the overlap.

Call an open set Good if all H(U,q) vanish for q<4 and two top-degree classes with equal restrictions at every fibre are equal. By Section 1 every open set contained in a trivialization is Good. Such open sets are closed under finite intersection (an intersection is contained in the first trivialization).

For Good opens U,V and U∩V:
- At each q<4, the relative Mayer–Vietoris segment H^(q−1)(U∩V)→H^q(U∪V)→H^q(U)⊕H^q(V) implies vanishing (handle q=0 with injectivity).
- At q=4, the vanished H³(U∩V) makes the restriction to U,V injective, so the top class on the union is detected by all fibres.
- The two normalized classes on U and V agree on U∩V by fibre detection, and exactness at the direct sum yields a class on U∪V. Its fibre restrictions are the specified generators, and joint detection gives uniqueness.

Strong induction on finite list length proves Good for every finite union of opens in trivializations: the intersection of the last open with the earlier union is the union of fewer opens of the form U∩V_i, each again inside a trivialization. Then ordinary induction glues the normalized local classes. Compactness supplies a finite trivializing cover of D. A unique class in H⁴(E,E⁰;Z) restricting to the ordered generator at each fibre follows.

The new Lean draft HodgeThomFiniteCoverAssembly isolates exactly this induction. It abstracts cohomology, fibre maps and the two-open exactness consequences; it does not assume that arbitrary unions are Good. Its three explicit two-open hypotheses are justified by the mathematical segment above and remain to be instantiated by the actual open-pair LES.

## 3. Actual Fermat binding and limitations

For the smooth common-zero surface D=(x₀=x₁=0) within the smooth Fermat sextic X, the normal bundle is complex rank two. A genuine oriented tubular-neighborhood equivalence of pairs near D and open-neighborhood excision would transport the bundle class to H⁴(X,X−D;Z). The definition of D and the local normal-box and overlap comparisons already exist in the lab. The bundle, actual tubular-neighborhood/excision comparison, relative interval shift and exact open-pair LES have to be formally instantiated. A global class in the normal bundle alone is not enough to assert the actual Fermat supported class. Chern-class comparison, cap-product duality, Chow rational-equivalence invariance and signed Pham evaluations remain separate.

## 4. Qualification status

The finite assembly module is a new, unqualified draft. No additional Lean audits or rank certificates are claimed. This is a tractable decomposition of the topological obligation; it does not prove the general Hodge conjecture or the unconditional formalized sextic theorem.


**Dec 28, BC — qualified finite Thom cover assembly, independent of Mathlib.** The interval-suspension derivation establishes the classical route for arbitrary base opens, including noncontractible intersections. `HodgeThomFiniteCoverAssembly` is the unqualified Mathlib draft; its portable replacement `lean/HodgeThomFiniteCoverCore.lean` is now kernel-qualified under the same explicit two-open relative Mayer–Vietoris and restriction hypotheses. Eight declarations: four axiom-free, four standard-only, zero unexpected; exact Lean binary hash matches VM1, source and olean hashes independently read back. Source commit `e6491530`, [receipt](../witnesses/lean-thom-finite-cover-core-qualification.json) `3976b264`. Relative interval shift, actual open-pair exactness instantiation and geometric tubular-neighborhood comparison remain open; no new geometric Thom or rank claim. Increment over the previously verified 303/2820 union is +1 module/+8 audits (304/2828 if no other peer additions; 141 axiom-free, 2687 standard-only); do not count original draft twice.

Infrastructure: existing K3s Lean dispatcher probe `15a7c81db8da4a41b4bfd422c8342c4c` reached VM1 but terminal DeadlineExceeded; pod events identify ErrImagePull for `docker.io/library/wst-lean@sha256:fb9f3713c433110e3d2a389cc4bd23eaaeab1e813fe4941616a2446e34d0f9a5` (repository unavailable or unauthorized). Production-3 has a distinct cached image digest `sha256:8495e38c8a8a9410d16e5ffa351f05d9508bbc0f148d013929c58b5200931a42`; it passed nonroot isolated Lean 4.35.0 version and core compile, but its Mathlib cache is unreadable to UID 1000. Production-4 and VM1 rootless Podman stores had no wst-lean image. Repair requires a reviewed image with nonroot-readable cache, immutable approved registry distribution and new per-node K3s probes; no pin changed or security relaxed. The core module needs only Lean, not Mathlib. General Hodge remains open.
