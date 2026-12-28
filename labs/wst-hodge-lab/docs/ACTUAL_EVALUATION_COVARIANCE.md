# Actual singular-evaluation covariance and the diagonal action

27 December 2026. This is a distinct geometric-to-character interface, not a repeat of the qualified generic weighted projection, direct-sum or packed determinant assembly. It leaves the concrete projective automorphisms, actual Pham generator and actual Chow-to-Betti map with their existing owners.

## 1. Fix the sign of the geometric action

Let $G=(\mathbb Z/6)^5$ be the diagonal phase group acting by holomorphic automorphisms $\tau_g$ on the projective sextic. Let $\delta\in H_4(X,\mathbb Z)$ be an actual base singular homology class, and define $\delta_g=(\tau_g)_*\delta$.

For an integral middle cohomology class $\alpha$, write its evaluation profile as

$$v_\alpha(g)=\langle\alpha,\delta_g\rangle.$$

Naturality of evaluation and composition of homology maps give

$$v_{\tau_u^*\alpha}(g)
=\langle\alpha,(\tau_u)_*\delta_g\rangle
=\langle\alpha,\delta_{g+u}\rangle
=v_\alpha(g+u).$$

For an actual codimension-two algebraic cycle $Z$, orientation-preserving functoriality of the Betti class gives

$$\operatorname{cl}((\tau_{-u})_*Z)=\tau_u^*\operatorname{cl}(Z).$$

Therefore the **positive shifted profile** corresponds to the **inverse pushforward of the algebraic cycle**. Choosing the opposite action silently flips the character exponent. Because automorphisms are isomorphisms, pushing forward a principal-divisor relation is the principal divisor of the transported rational function, so the action respects rational equivalence once the actual relation/cycle map is constructed.

This sign convention is consistent with the independent phase-word source tables: physical label translation gives positive character covariance under the negative-exponent DFT.

## 2. Actual integral evaluation dual: small formal adapter

The qualified HodgeFermatSingularBetti module already defines the genuine Mathlib singular homology object with integral coefficients, and its evaluation dual

$$\operatorname{Hom}_{\mathbb Z}(H_4(X,\mathbb Z),\mathbb Z).$$

Rather than assume a new abstract Hodge evaluation space, use the singular homology functor's map of a supplied actual diagonal continuous map. Define the translated evaluation functional by precomposition with that map. Functoriality of composition forces the label shift. The [unqualified draft HodgeActualEvaluationCovariance](../lean/drafts/HodgeActualEvaluationCovariance.lean) provides the intended three lemmas:
1. composition of actual singular $H_4$ maps for a supplied diagonal action;
2. exact evaluation shift on the actual homology dual;
3. positive shift for inverse-translated actual cycles, under the explicit geometric naturality premise.

This does not assert that the actual diagonal action or its inverses have already been kernel-qualified, nor does it identify the evaluation dual with $H^4(X,\mathbb Z)$ before UCT. It also does not define the actual Pham generator or the actual cycle-class map; those are the precise remaining inputs.

## 3. Tame projection compatibility

Take a tame translation $u$ in the coordinate $g=qw+pt$ ($q=6/p$); the underlying phase action is $\tau_{p u}$. For a primitive evaluation profile the positive label shift gives

$$P_a(T_u v)(w)
=\sum_t \omega^{-a\cdot t}v(qw+p(t+u))
=\omega^{a\cdot u}P_a(v)(w).$$

The last step is reindexing the finite tame coordinates. The qualified local DFT translation theorem and canonical CRT bridge supply the arithmetic phase sign. The generic weighted projection theorem then applies once the concrete coefficient encoding and five-axis orthogonality are instantiated.

The separate reference-plane functional need not be invariant under the diagonal action: the reference plane is itself moved. The primitive covariance statement is sufficient for the tame blocks. Use the already identified six-plane correction, whose primitive profile vanishes and whose reference value is one, to add the ambient rank direction. Do not impose a false reference-plane translation-invariance premise.

## 4. Qualification status

The draft is an interface for the actual homology functor, with geometric naturality kept explicit. It has not been compiled or axiom-audited. No new rank block, actual geometric cycle-class proof, or unconditional sextic theorem is claimed. This is a distinct bridge between the existing geometry and the already-qualified algebraic projection machinery.
