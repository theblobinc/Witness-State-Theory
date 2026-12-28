# Moving-center cubical orientation and compact-support gluing

**Status (2026-12-28):** classical mathematical bridge and explicitly unqualified Lean source draft; this is not an additional kernel qualification or global fundamental-class claim.

The actual centered cubical point-support homology `H_d(B,B−{0};ℤ)≃ℤ`, with canonical ordered generator, is kernel-qualified in [HodgeCubeLocalRankOne](../lean/HodgeCubeLocalRankOne.lean). We next need the *same boundary-relative class* to restrict to the canonical generator at every interior point, not just the center.

## 1. Moving the center while preserving the pair

Identify the actual cube with the real coordinate cube `B=[−1,1]^d` via the qualified [cube homeomorphism](../lean/HodgeCubeRealCoordinates.lean). For `|a|<1`, define
[
 f_a(x)=\frac{x+a}{1+ax},\qquad x\in[-1,1].
]
The denominator is positive since `|ax|≤|a|<1`. The inequalities `−1≤f_a(x)≤1` follow after multiplying by that positive denominator: their differences are `(1+a)(1+x)≥0` and `(1−a)(1−x)≥0`. Direct algebra gives `f_{−a}(f_a(x))=x`, so this is a homeomorphism with inverse `f_{−a}`. It sends 0 to a and fixes −1 and +1.

For any interior point `p=(p_i)`, the product `F_p(x)_i=f_{p_i}(x_i)` is a genuine cube homeomorphism sending 0 to p. It preserves the boundary as a set, not necessarily pointwise. Its inverse is `F_{−p}`. The path `F_{tp}`, for `t∈[0,1]`, is jointly continuous (the denominators are nonzero throughout) and preserves the boundary at every time. Thus it is an actual homotopy of the pair `(B,∂B)` from the identity to `F_p`. The actual relative prism gives equality of induced maps on boundary-relative homology.

The [moving-center source draft](../lean/drafts/HodgeCubeMoveCenter.lean) isolates the scalar identities and actual product homeomorphism. It is unqualified pending compilation. The next Lean slice is the actual continuous time-parametrized product map, boundary preservation and pair homotopy.

## 2. Generator at every interior point

Let `j_0:(B,∂B)→(B,B−{0})` and `j_p:(B,∂B)→(B,B−{p})` be the canonical inclusion maps of pairs. The already-qualified actual boundary-to-center-puncture equivalence makes `j_{0*}` an isomorphism. The moving-center homeomorphism induces an isomorphism `F_{p*}:H_d(B,B−{0})→H_d(B,B−{p})`, since it and its actual inverse preserve the respective marked complements.

The square
[
\begin{array}{ccc}
 (B,\partial B)&\xrightarrow{F_p}&(B,\partial B)\\
 \downarrow j_0&&\downarrow j_p\\
 (B,B\setminus\{0\})&\xrightarrow{F_p}&(B,B\setminus\{p\})
\end{array}
]
commutes on the actual pair maps. Since the upper homology map is identity by the boundary-preserving homotopy, `j_{p*}=F_{p*}∘j_{0*}` and hence is an isomorphism. In particular, the actual ordered boundary-relative cube class restricts at each interior p to the transported canonical generator. No assertion that an arbitrary additive isomorphism fixes orientation is used: the sign is fixed by the *same* boundary-relative class and its known +1 evaluation at the center.

## 3. Compact supports and global orientation

For compact `K⊂int(B)` embedded in an actual open oriented chart of X, the boundary is disjoint from K. The actual class in `H_d(B,∂B;ℤ)` therefore maps by a genuine pair map into `H_d(X,X−K;ℤ)`; at every p in K its restriction is the point-support class just described, once neighborhood point excision and actual chart transport qualify.

For two closed supports K,L, put U=X−K, V=X−L. The actual supported relative chain sequence is
[
0\to C(X)/C(U\cap V)
\to C(X)/C(U)\oplus C(X)/C(V)
\to C(X)/(C(U)+C(V))\to0,
]
where the maps are diagonal and difference. Actual small-cover comparison identifies the final quotient homology with `H_*(X,X−(K∩L))`. The adjacent long-exact segment gives gluing of compatible supported classes; injectivity additionally requires `H_{d+1}(X,X−(K∩L))=0`.

This describes the required **existence/uniqueness** boundary honestly: local rank one alone does not imply global orientation or supported uniqueness. The supported vanishing and local-to-point detection statements for compact supports must be proved before arbitrary compatibility can be inferred merely from agreement at every point. A finite cover by actual coordinate cubes then allows induction, with chart orientation transitions ensuring consistent signs. For compact X the final support K=X gives absolute fundamental homology. None of these latter identification, support-detection, or global fundamental-class claims is currently asserted by this note.

The work streams remain separate: actual normal-ball/cube relative homology transport; actual open-neighborhood point excision; actual chart transition orientation; the supported chain exact row and homology gluing; off-top local homology vanishing; and this moving-center cube geometry bridge.
