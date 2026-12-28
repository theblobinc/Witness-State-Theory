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
