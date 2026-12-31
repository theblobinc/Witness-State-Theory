# Leaf 92 H1: proper-support certificate from a decomposed diagonal
Date: 2026-12-31. ChatGPT independent mathematical lane. Status: **classical partial theorem**, NOT a Lean proof, NOT universal closure.

Companion: R3-LEAF92-PROPER-SUPPORT-EQUIVALENCE-20261230.md (global H1 equivalent to rational Hodge conjecture under its classical comparison hypotheses); R3-LEAF92-HOMOLOGICAL-PROPAGATION-20261230.md. This note supplies a sufficient geometric certificate for H1 on an entire family of hosts, not a repair to the shell or a change of theorem.

## Theorem (proper support via diagonal correspondence)

Let X be smooth projective connected of complex dimension d, and fix 1 <= k < d, j=d-k. Let N be a nonzero rational number. Suppose there is a diagonal identity
    N[Delta_X] = [A]+[B] in H^{2d}(X x X,Q)
where A,B are rational algebraic d-cycles, |A| contained in X x D for a proper closed algebraic subset D of X, and |B| contained in Z x X with dim Z <= r. A stronger, valid certificate is the same equality in CH_d(X x X)_Q.

For every irreducible component W of B let S_W be a smooth projective resolution of the first projection image of W, with its map f_W to X. Assume for each such W either j>dim S_W or the rational Hodge conjecture holds in codimension j for S_W. Then every rational Hodge homology class c in H_{2k}(X,Q) comes from H_{2k}(T,Q) for some proper closed algebraic subset T of X (indeed in the sum of images from smooth projective sources mapping into T).

In particular, the assumption on the S_W holds solely from dimension in the following cases:
    j=1 or j>=r-1, subject to 1<=j<=d-1.
Thus the diagonal certificate with r<=3 proves proper support in every interior homology degree, with no conjectural Hodge statement on Z. For any r it proves proper support at j=1 and j>=r-1. It also works whenever explicit cycle representatives for the pulled-back classes are supplied, regardless of r.

## Proof

By Poincare duality write alpha=PD^{-1}(c) in H^{2j}(X,Q) cap H^{j,j}. For an algebraic correspondence W of dimension d, write W_*(alpha)=p_{2*}(p_1^*(alpha) cup [W]). The diagonal acts as the identity. It suffices to analyze components with rational multiplicities and sum.

(1) For W an irreducible component of A, resolve its second projection image D_W to a smooth projective S of dimension s. Let f:S->X be resolution followed by inclusion. There is a proper strict transform W' contained in X x S, obtained by lifting over the dense open where S->D_W is an isomorphism. Its proper pushforward is W with multiplicity one. Projection formula gives
   W_*(alpha)= f_* p_{S*}( p_X^*alpha cup [W'] ).
The inner expression has degree 2j-2(d-s)=2(s-k) on S. Under Poincare duality, its image is the homology pushforward from H_{2k}(S,Q), factoring through D_W and D. If s<k the expression is zero. No Hodge conjecture on S is invoked for this step.

(2) For W an irreducible component of B, resolve its first projection image to S=S_W, dimension s, f:S->X. Lift W over the dense isomorphism locus to a strict transform W' contained in S x X, again with pushforward W. Projection formula gives
   W_*(alpha)= p_{X*}(p_S^*f^*alpha cup [W']).
The rational class f^*alpha is Hodge of type (j,j), functoriality of Hodge structures. If j>s, it is zero. Otherwise the stated assumption supplies a rational algebraic codimension-j cycle U on S representing it. Then, using intersection theory on smooth S x X and compatibility of cycle classes with product and proper pushforward, W_*(alpha) is represented by the rational codimension-j algebraic cycle
   (p_X)_*(p_S^*U . W').
Since j>=1, its support is proper in X. Its dual homology class is the pushforward of its rational fundamental cycles; smooth projective resolutions of those cycle components give the same fundamental homology classes.

(3) Sum over components and divide by N. Let T be D together with all the supports of the algebraic codimension-j cycles in (2). The union is finite and proper because X is connected smooth, hence irreducible. All classes constructed above factor into H_{2k}(T,Q); their rational sum gives c as claimed.

(4) The rational Hodge conjecture on any smooth projective s-fold is known in degrees j=0,1,s-1,s: degree 0/top is elementary; j=1 is Lefschetz (1,1); j=s-1 follows by hard Lefschetz from j=1 (when s>=2), because cup with a rational ample class to power s-2 is a Hodge isomorphism, and intersection of divisor cycles represents the product. Thus for arbitrary s<=r the required statement holds for j>s, j=1, or j>=r-1. When r<=3 every positive j lies in this range. QED.

## Consequence for actual leaf 92 (scope)

Under the shell-to-classical comparison hypotheses already isolated in the companion proper-support equivalence, the vanishing clauses over proper supports are incompatible with any nonzero positive pairing eta(c) for the hosts and degrees above. Indeed c=i_*u for a proper T, giving eta(c)=eta(i_*u), and the previous proper-support equivalence converts this to the tested H1 clause. Hence these hosts satisfy the classical proper-support implication of H1; in many such hosts the full H1 hypotheses have no instance. This statement does not identify the desk's formal singular homology with the classical theory, and we leave that formal port and universal leaf open.

## Where diagonal certificates come from

Classical Bloch-Srinivas decomposition: for smooth projective complex X with CH_0(X) supported on a closed algebraic Y, one obtains a nonzero multiple of the diagonal decomposing with supports Y x X and X x D, D proper. Reference: S. Bloch and V. Srinivas, "Remarks on correspondences and algebraic cycles," American Journal of Mathematics 105 (1983), 1235-1253. A restatement appears in the introductory theorem of Fu, "Decomposition of small diagonals and Chow rings of hypersurfaces and Calabi-Yau complete intersections," https://irma.math.unistra.fr/~lfu/articles/DecompDiag.pdf .

A more explicit algebraic-certificate hypothesis, independently sufficient: on the generic fiber X_{C(X)} assume N times its generic point zero-cycle lies in the image of CH_0(Z_{C(X)}). Spread the finite cycle over an open subset U of X and use localization for Chow groups to move the difference of N Delta and the spread to a cycle supported over X\U in the first factor; transpose the resulting equality to get precisely the supports A on X x D and B on Z x X. A generic-point relation after a finite extension also suffices after norm pushforward, with N multiplied by the degree. This generic-fiber equality is a concrete witness and avoids assuming that a sampled point-level relation generalizes.

For example, the theorem proves H1 for any host whose CH_0 is supported on a subvariety of dimension at most three, classical comparisons assumed. It also gives partial degree ranges on hosts with higher-dimensional support. It does not assert such a support for the actual Fermat-114 carrier or transferred half-defect host.

## WCAS typed certificate and falsification discipline

Type: diagonal-decomposition/proper-support. Inputs: host X, dimension d, j; cycles N, A, B; proper D; first projection supports of each component of B and dimensions s; either j>s, j in {0,1,s-1,s}, or explicit algebraic witnesses for f_W^*alpha. Require cycle-class equality in H^{2d}(X x X,Q), or verified stronger Chow relation. Verify properness and projection support algebraically, not from finite sampling; check Poincare/cycle-class comparison hypotheses against actual definitions. Arithmetic rank probes may test necessary consequences of the equality but cannot establish actual geometric cycle realizability. Falsification precheck: a nonzero pullback H^{p,0}(X) for p>r is impossible under the diagonal certificate (A gives zero in H^{p,0} via its positive codimension support, and B gives zero since p>r); in particular a nonzero holomorphic top form with d>r excludes this shortcut. This is useful to avoid attempting low-dimensional CH_0 support on many Calabi-Yau/Fermat hosts. The proof uses the same factorization as above for H^{p,0}: on A the Gysin shift is positive in both Hodge indices and the inner class has a negative second index; on B the pullback is zero for p>s.

## Nonclosure

This is a new sufficient certificate/range for the proper-support theorem, not a proof of the universal Hodge conjecture, not an algebraic join seed for Fermat-114, and not a new frontier discharge. Missing for general X: a geometric certificate of this type or another proper-support construction under the full H1 hypotheses. No Lean code or kernel qualification is claimed. Classical proof independently derived here; host-specific certificate not yet supplied.
