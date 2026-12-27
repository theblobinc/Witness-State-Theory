# Hodge-type gate via off-type evaluation

27 December 2026. This is a separate proof-interface reduction for the Hodge-type condition of actual algebraic cycle classes. It uses the classical Betti class of a cycle and the usual Hodge decomposition of the **target**. It neither constructs rational equivalence nor qualifies the fundamental-class construction.

## 1. Orthogonality characterization

For the smooth projective complex fourfold $X$, put $V=H^4(X,\mathbb C)$ and let $Q$ denote the complex-bilinear Poincaré pairing. Write

$$V=V^{2,2}\oplus W,\qquad
W=V^{4,0}\oplus V^{3,1}\oplus V^{1,3}\oplus V^{0,4}.$$

The wedge-product type rule gives $Q(V^{p,q},V^{r,s})=0$ unless $p+r=q+s=4$. Poincaré duality is perfect; therefore its restriction between each type and its complementary type is perfect as well. In detail, a vector in a type summand that annihilates its complementary summand annihilates every type by the type rule, and hence is zero. Thus the pairing on $W$ is nondegenerate, $V^{2,2}$ is orthogonal to $W$, and

$$V^{2,2}=W^\perp.$$

This is an elementary final algebraic bridge once the target Hodge decomposition and pairing compatibility are supplied. It does not require identifying any residue periods.

## 2. Each actual surface class annihilates the off-type tests

Let $Z$ be an integral projective surface in $X$, and choose a smooth projective resolution $\pi:\widetilde Z\to Z$ with $\deg(\pi)=1$ at the generic point. Set $f:\widetilde Z\to X$. The characteristic-zero resolution theorem and the degree-one pushforward property give the actual integral fundamental class $[Z]=f_*[\widetilde Z]$. For its Poincaré dual $c_Z$, naturality of evaluation gives, for every $\beta\in V$,

$$Q(c_Z,\beta)=\langle\beta,[Z]\rangle
 =\langle f^*\beta,[\widetilde Z]\rangle.$$

Let $\beta$ be a pure $(p,q)$ class with $p+q=4$ and $(p,q)\ne(2,2)$. Represent it by a closed smooth form of that type on $X$. Holomorphic pullback preserves bidegree. Since $\widetilde Z$ has complex dimension two, one of $p,q$ is greater than two, so the pulled-back differential form vanishes identically. The right-hand pairing is zero. By linearity, $Q(c_Z,W)=0$ and §1 gives $c_Z\in H^{2,2}(X)$.

This is the standard smooth-resolution proof of the Hodge type of the Betti cycle class; compare Claire Voisin's [discussion of integral Betti classes and the type test](https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/jdgvoisin.pdf) and [Weyl lectures, Chapter 1](https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/weyllectures.pdf). The argument needs no Hodge decomposition or mixed Hodge structure on the singular surface $Z$ itself. It uses de Rham integration only after mapping the actual **integral** fundamental class to complex coefficients, so it does not discard integral multiplicities.

For a pure subscheme, take the given fundamental-cycle sum of its reduced irreducible components with their generic local lengths. The same type test holds by linearity for the nonlinear seeds, explicit signed cone, linear planes, their diagonal translates and every integer linear combination. If the formal construction supplies a closed class for each component, membership in the Hodge subgroup follows without separate residue computations per component.

## 3. Define the integral target as a kernel

Let $\Lambda=H^4(X,\mathbb Z)/\mathrm{torsion}$ with the natural embedding into $V$. Define the additive map

$$E_{\mathrm{off}}:\Lambda\longrightarrow\operatorname{Hom}_{\mathbb C}(W,\mathbb C),
\quad x\longmapsto(w\mapsto Q(x,w)).$$

The integral Hodge target is exactly $\ker E_{\mathrm{off}}$. It is saturated: if $m\ne0$ and $E_{\mathrm{off}}(mx)=0$, then $m E_{\mathrm{off}}(x)=0$ in a complex vector space, so $E_{\mathrm{off}}(x)=0$. This kernel formulation can be used for the conditional integral spanning endpoint, rather than adding an opaque predicate stating that each cycle is of Hodge type.

The [separate normal-sequence dimension bound](HODGE_DIMENSION_VIA_NORMAL_SEQUENCE.md) proves $\dim_\mathbb C V^{2,2}\le1752$ classically. Hence a family of 1,752 independent **actual** integral cycle classes in this kernel has rational span all of the rational Hodge subspace; the remaining question is integral saturation, not a separate rational-descent assertion.

## 4. Exact boundaries for formal integration

The small reusable linear-algebra lemma is: if $V=U\oplus W$, a bilinear form annihilates $U\times W$, and its restriction to $W$ has zero left kernel, then a vector with zero evaluations against every element of $W$ lies in $U$. Proof: decompose $v=u+w$ and apply restricted nondegeneracy to $w$.

To instantiate it geometrically still requires:
1. the actual singular integral fundamental class, degree-one resolution pushforward, and Poincaré duality;
2. the natural singular/de Rham comparison and holomorphic bidegree-preserving pullback;
3. the actual target Hodge decomposition and cup-pairing compatibility;
4. rational-equivalence invariance before the map descends to Chow.

These are explicit premises, not newly kernel-qualified declarations. The purpose is to separate the Hodge-type and saturated-target gate from the existing Pham, source qualification, rank assembly and rational-equivalence lanes. No general Hodge result or new integral surjectivity theorem is asserted.
