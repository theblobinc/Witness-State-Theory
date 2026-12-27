# The endpoint's hyperplane correction from six explicit planes

27 December 2026. This isolates one concrete geometric instantiation premise of the [final coordinate endpoint](GEOMETRIC_FINISH_LINE.md): an integral algebraic cycle with zero primitive evaluation and reference-plane evaluation one. The construction is independent of the tame ranks, new source qualification, UCT, and rational-equivalence proof.

## 1. Explicit integral cycle

Choose the actual reference plane $P_k$ and write its three paired-coordinate equations, after relabeling, as

$$x_0=\alpha x_1,\qquad x_2=\beta x_3,\qquad x_4=\gamma_k x_5,$$

with $\alpha^6=\beta^6=\gamma_k^6=-1$. Let $P_j$ have the same first two equations and let the last phase vary through all six roots $\gamma_j$. Each $P_j\subset X$ is an actual codimension-two projective linear plane. Set

$$C=P_0+P_1+\cdots+P_5.$$

This is an honest integer cycle (all coefficients one), not a divided class. In the linear $\mathbb P^3$ cut out by the first two phase hyperplanes, the sextic equation restricts to $x_4^6+x_5^6$. It splits into six distinct linear factors, so its fundamental cycle is the sum of these planes with multiplicity one. Consequently $C$ also represents the hyperplane-square intersection cycle in Chow whenever the geometric intersection product is instantiated. The endpoint can use the named integer sum itself without making the latter identification a separate premise.

## 2. Two evaluations of this sum

For an oriented primitive Pham label, the established plane formula is a signed product of three one-pair side differences. The sign and the two factors from the fixed pairs are independent of $j$. The varying factor is a cyclic shift, possibly reversed, of the six-component sequence

$$d=(1,0,0,0,0,-1).$$

That sequence sums to zero. Therefore the formula gives $\langle C,\delta_g\rangle=0$ for every actual primitive Pham generator $\delta_g$.

For the actual reference plane, the independently checked complete phase-plane Gram formula gives $P_k\cdot P_k=21$ and $P_j\cdot P_k=-4$ for $j\ne k$ (two common phases, one varying phase). Thus

$$C\cdot P_k=21+5(-4)=1.$$

This gives exactly the primitive-zero, reference-one correction vector. For any integral profile that vanishes on the primitive generators, its reference value $m$ is an integer; subtract $mC$ to kill the entire profile. Under the actual integral Pham-basis/evaluation injectivity premise this forces the corrected cohomology class to vanish.

## 3. Formal interface and limits

The [unqualified Lean draft](../lean/drafts/HodgePlaneFiberCorrection.lean) checks the six phase sums and all six reference sums, proves the cancellation after multiplying by an arbitrary integer from the other two factors, and packages the two evaluations given pointwise actual signed plane and reference formulas. It supplies a small explicit bridge for selecting the correction cycle, once the named plane classes, their linear combination and the actual Pham/reference comparisons are instantiated. No additional large matrix computation is needed.

The geometric premises are the actual cycle and evaluation maps, the two plane comparison formulas, and the injectivity of evaluation on the actual integral Pham-plus-reference basis. Those remain separate obligations. The draft has no verified kernel compilation receipt; it is not a new Lean qualification or a proof of the general Hodge conjecture.
