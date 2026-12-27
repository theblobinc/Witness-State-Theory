# Hodge-dimension bound via the hypersurface normal sequence

27 December 2026. This separate classical proof route addresses the dimension premise in the final integral spanning theorem. It is deliberately independent of the Pham presentation, the Griffiths-residue character count, the tame projection rank certificates and the actual cycle-class construction. It does not qualify any new Lean theorem.

## 1. Topological middle Betti number

Let $X\subset\mathbb P^5_{\mathbb C}$ be a smooth sextic hypersurface, and let $h=c_1(\mathcal O_X(1))$. The tangent-normal exact sequence and projective Euler sequence give

$$c(T_X)=\frac{(1+h)^6}{1+6h}
 =1+15h^2-70h^3+435h^4$$

up to dimension four. Since $\int_X h^4=6$, Chern–Gauss–Bonnet yields $\chi(X)=6\cdot435=2610$. Weak Lefschetz and Poincaré duality identify the Betti numbers outside the middle: even degrees 0,2,6,8 each contribute one and odd degrees vanish. Therefore

$$b_4(X)=2610-4=2606.$$

This agrees with the invariants reported by Braun, Fortin, López García and Villaflor Loyola, [JHEP 06 (2024) 046, §2](https://doi.org/10.1007/JHEP06%282024%29046).

## 2. The needed Hodge upper bound requires only a deformation lower bound

Adjunction gives $K_X=\mathcal O_X(6-6)=\mathcal O_X$. The variety is connected, so $h^{4,0}=1$, and contraction with a nowhere-zero top form identifies $T_X$ with $\Omega_X^3$. Consequently $h^{3,1}=h^1(X,T_X)$.

The exact restriction sequence

$$0\longrightarrow\mathcal O_{\mathbb P^5}(t-6)
\longrightarrow\mathcal O_{\mathbb P^5}(t)
\longrightarrow\mathcal O_X(t)\longrightarrow0$$

and projective-space line-bundle cohomology (see [Stacks 30.8, Lemma 30.8.1](https://stacks.math.columbia.edu/tag/01XS)) give

$$h^0(\mathcal O_X)=1,\qquad h^0(\mathcal O_X(1))=6,\qquad
h^0(\mathcal O_X(6))=\binom{11}{5}-1=461.$$

They also give $H^1(X,\mathcal O_X)=H^2(X,\mathcal O_X)=H^1(X,\mathcal O_X(1))=0$. The restricted Euler sequence

$$0\longrightarrow \mathcal O_X\longrightarrow
\mathcal O_X(1)^{\oplus6}\longrightarrow T_{\mathbb P^5}|_X\longrightarrow0$$

then gives $h^0(T_{\mathbb P^5}|_X)=36-1=35$ and $H^1(T_{\mathbb P^5}|_X)=0$. The smooth hypersurface normal sequence

$$0\longrightarrow T_X\longrightarrow T_{\mathbb P^5}|_X
\longrightarrow\mathcal O_X(6)\longrightarrow0$$

therefore has connecting map $\delta:H^0(\mathcal O_X(6))\to H^1(T_X)$ whose kernel has dimension at most 35. In particular,

$$h^{3,1}\ge461-35=426.$$

Only this inequality is required for the spanning endpoint. Hodge symmetry and the weight-four Hodge decomposition imply

$$h^{2,2}=2606-2h^{4,0}-2h^{3,1}\le2606-2-852=1752.$$

Thus the upper bound does **not** require identifying the eigenspaces of the primitive Betti lattice, applying the Jacobian-residue Hodge filtration isomorphism, or assuming that every complex $(2,2)$ class is rational.

## 3. Exactness at the Fermat point (optional)

At the actual Fermat equation $F=\sum_{i=0}^5 x_i^6$, the map from ambient infinitesimal projective transformations can additionally be shown injective. Represent a global ambient vector field by a matrix $(m_{ij})$ modulo scalar matrices. Its image in $H^0(\mathcal O_X(6))$ is represented by

$$6\sum_{i,j}m_{ij}x_i^5x_j \pmod{F}.$$

If the image vanishes, this homogeneous polynomial is a scalar multiple of $F$. Comparing the off-diagonal monomials $x_i^5x_j$ forces every $m_{ij}=0$ for $i\ne j$; comparing the six diagonal monomials forces all diagonal values equal. Thus the matrix was scalar. Since the restricted Euler sequence also gives $H^1(T_{\mathbb P^5}|_X)=0$, the normal sequence now identifies the deformation dimension exactly: $h^{3,1}=426$, so $h^{2,2}=1752$.

The Fermat-specific comparison is an elementary coefficient argument, not a use of the Pham basis. It also independently recovers the count of degree-six monomials with exponents at most four: among all 462 monomials, 36 are divisible by some fifth power (six choices of that variable, six residual degree-one monomials, disjoint cases). Hence $462-36=426$.

## 4. Rational Hodge lattice: use the upper bound, not an extra descent premise

Write $H_{\mathbb Q}=H^4(X,\mathbb Q)\cap H^{2,2}(X)$ inside complex cohomology. Extension of scalars from $\mathbb Q$ to $\mathbb C$ is faithful and preserves linear independence for a rational basis of $H^4$. Consequently $\dim_{\mathbb Q}H_{\mathbb Q}\le1752$.

If the independent algebraic-cycle evaluations establish rank at least 1,752 for actual algebraic classes, their rational span lies in $H_{\mathbb Q}$ because the class of a codimension-two algebraic cycle has Hodge type $(2,2)$. It follows by dimensions that the span is all of $H_{\mathbb Q}$, and indeed its complexification is the full $(2,2)$ summand. This implication eliminates a *separate* rational Hodge-descent prerequisite for the dimension closure; it does not eliminate the actual geometric cycle-class type theorem or integral bad-prime saturation.

## 5. Formalization boundary

The distinct formal target is a rank upper-bound lemma supplied by:
- the smooth hypersurface normal and projective Euler sequences;
- the above projective-space line-bundle cohomology, adjunction and contraction with the top form;
- weak Lefschetz, Poincaré duality, Chern–Gauss–Bonnet, and the Hodge decomposition;
- preservation of independence under rational-to-complex scalar extension.

The integer arithmetic can be checked separately: Chern coefficients $(1,0,15,-70,435)$; Euler 2610; middle Betti 2606; section dimensions 461 and 35; deformation lower bound 426; middle Hodge upper bound 1752. The classical geometric statements are not kernel-qualified merely by these evaluations. Formalizing them remains a separate task. This route is an alternative to, not a duplication of, the active character projection, rank-certificate and actual cycle-class lanes. The Hodge conjecture in general remains open.
