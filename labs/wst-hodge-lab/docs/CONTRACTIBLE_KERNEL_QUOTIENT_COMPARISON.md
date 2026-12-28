# Split quotient comparison with a contractible actual kernel

**Status (2026-12-28 UTC):** classical chain-level reduction for the
actual collar-sum quotient to the full union-relative complex.
It is complementary to the already qualified
[small-relative deformation retract](../lean/HodgeSmallRelativeDeformationRetract.lean),
which treats a **contractible quotient**, not a contractible kernel.
No new Lean declaration is asserted.

Consider the actual degreewise split exact sequence of integral chain
complexes
\[
0\longrightarrow K\xrightarrow{i} C\xrightarrow{q} B\longrightarrow0.
\]
In the collar application, \(C=C_*(X)/L\), \(B=C_*(X)/C_*(A)\),
and \(L=\sum_i C_*(U_i)\) with \(A=\bigcup_i U_i\). The actual chain
map \(q\) is already constructed in
[HodgeCubeCollarComparison](../lean/HodgeCubeCollarComparison.lean).
The needed kernel identification is
\(K\cong C_*(A)/L_A\), with \(L_A\) the actual sum of collar chains
inside the union topology. This requires the actual inclusion/image
proof, not just degreewise surjectivity. The
[arbitrary open-family nilpotence](../lean/HodgeOpenFamilySubdivision.lean)
is applied to the space \(A\) and its pulled-back open collars,
which cover \(A\), not to the whole cube.

Assume \(K\) has an actual contracting homotopy
\(h:K_n\to K_{n+1}\), \(d_Kh+hd_K=1_K\). Choose a degreewise
linear section \(s_n:B_n\to C_n\) and projection \(p_n:C_n\to K_n\)
satisfying
\[
q s=1_B,\quad p i=1_K,\quad i p=1_C-sq.
\]
For actual singular quotient modules these maps come from the
complementary singular-simplex basis; neither \(s\) nor \(p\)
is assumed to be a chain map.

## Explicit correction and actual inverse

Define \(H_n=i_{n+1}h_np_n:C_n\to C_{n+1}\) and
\[
R_n=1_C-d_CH-Hd_C,
\]
with negative-degree terms zero. The identities \(q i=0\) and
chain compatibility give \(qH=0\), hence \(qR=q\).
For \(i\), use \(p i=1_K\) and that \(i\) is a chain map:
\[
Ri=i-i(d_Kh+hd_K)=0.
\]
Independently \(d_CR=Rd_C\) by \(d_C^2=0\). Thus \(R\) vanishes
on the entire actual kernel of \(q\), descends uniquely to a map
\(r:B\to C\) with \(r q=R\), and is a chain map by surjectivity
of \(q\). Equivalently \(r=R s\): since \(R i=0\) and
\(i p=1_C-sq\), we have \(R=R s q\), and \(q r=qR s=q s=1_B\).
Consequently
\[
\boxed{qr=1_B,\qquad 1_C-rq=d_CH+Hd_C.}
\]
This is a genuine chain homotopy equivalence with forward map the
actual quotient comparison \(q\), not merely some group isomorphism.
The homology map of \(q\) is therefore an isomorphism in every degree;
dualizing the explicit homotopy gives the integral cochain comparison
by actual precomposition and thus preserves the chain/cochain pairing.

No categorical long exact sequence or universal coefficient theorem is
needed for this algebra. The finite represented/complement basis
assumption is only the actual graded split sequence; the contractible
kernel must still be constructed from actual local nilpotence and
family quotient S/T homotopy. The earlier open two-cover
[actual comparison](../lean/HodgeOpenCoverSmallRelative.lean)
uses the other direction (contractible quotient), so it cannot
replace this kernel argument without the actual identification.

## Cubical orientation consequence and boundary

If the actual collar-sum cocycle evaluation +1 is qualified separately
and the kernel comparison above is assembled, the actual canonical
quotient map identifies its cubical homology class and transfers a dual
cohomology class evaluating +1 to the full union-relative pair.
This proves a split primitive class in the genuine pair. The full
rank-one orientation theorem still requires a calculation of the
relative homology group, and actual point-support/normal pair transport
requires general relative prism comparison and boundary/normal
identification. The transfer alone does not produce a global
fundamental class, Thom class, Chern identity, Chow/Betti or Hodge
theorem.
