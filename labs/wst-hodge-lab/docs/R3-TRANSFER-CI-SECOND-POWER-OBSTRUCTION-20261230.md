# R3 actual complete-intersection transfer: exact second-power obstruction
Date: 2026-12-30 Pacific. Scoped classical mathematical corollary of R3-TRANSFER-AMBIENT-RANK-GATE-20261230.md (SHA e7eccbfe909207bbde523418f17f2cc6f74f9d13f4cb0938993f35af18f84005). No engineered host, universal H1 conclusion, or Lean compilation claimed.

Suppose an ACTUAL transfer from the source has been supplied whose target is Y⊂A=E^(4t+1), a smooth complete intersection of c=2t+1 ample divisor classes proportional to one polarization ℓ. Let d=2t. Assume the weak Lefschetz and classical shell comparisons of the preceding note. Then the ambient rank gate gives f_m=D_m, the full rational Hodge defect on Y^m, for each m. Let H=H^d(Y,Q)∩H^(t,t), T=Alg^t(Y)_Q⊆H, a=dim T and D=dim H−a. Since the ample class to the t-th power is nonzero and algebraic, a≥1. If the transfer preserves a hypothetical source missing class then D≥1.

## Nondegenerate pairing on the actual algebraic middle span
The middle cohomology splits as i^*H^d(A) ⊕ K, K=ker(i_*), orthogonally for the middle cup-product pairing. Indeed i_*i^* is a nonzero scalar times L_A^c, invertible by hard Lefschetz; the projection formula gives orthogonality. The Hodge subspace of i^*H^d(A) is all algebraic (the Tate/Lefschetz result on powers of one elliptic curve); its pairing is nondegenerate. To see the latter on rational Hodge classes, use the ambient rational Lefschetz decomposition with L_A; primitive pieces are orthogonal and the Hodge-Riemann definite signs establish nondegeneracy on each rational Hodge piece. The pairing is scaled by the nonzero [Y]/ℓ^c constant.

For x∈K, i_*(L_Y x)=L_A i_*x=0. Weak Lefschetz plus Poincaré duality makes i_* injective in degree d+2 when d+2≤2d; hence L_Y x=0 and K is primitive. (If the target degree is above top degree, the same conclusion is automatic.) Hodge-Riemann bilinear relations make the middle pairing definite up to a fixed sign on rational (t,t)-classes in K, so every subspace of these classes has nondegenerate pairing. The algebraic projector of the preceding note preserves algebraic classes, hence T is the orthogonal direct sum of its ambient algebraic part and its relative algebraic part in K. Therefore the pairing on T is nondegenerate.

Choose a basis of T and its rational intersection-dual basis (both algebraic). The usual sum of their external products gives the algebraic idempotent projector e_T onto T in middle degree, zero on other degrees. Its complement R=(1−e_T)H^*(Y) is a rational Hodge summand and contains no algebraic classes in its middle Hodge subspace R_1, which has dimension D. The algebraic projectors in this proof need not be unique.

## Tensor witness and exact m=2 gate
On Y², the two Künneth blocks T⊗R_1 and R_1⊗T are rational Hodge subspaces of the target middle degree 2d=4t. They have total dimension 2aD and intersect trivially. Project onto them via e_T⊗(1−e_T) and (1−e_T)⊗e_T (algebraic). An algebraic class in the first block expands as a sum of T basis classes tensored with R_1 coordinates. Contraction with each algebraic intersection-dual basis class, followed by proper pushforward to the second factor, gives an algebraic middle class in R_1, therefore zero. The identical argument handles the second block. Thus every algebraic middle class maps to zero in both blocks. This is a quotient-rank witness, not merely an independent homology-class count. Consequently
    f2 = D2 ≥ 2aD.
The source-audited H1 central margin at m=2 is h2−c2=2(h1−1), so H1 at m=2 requires f2<h1−1. But h1=a+D and, for integers a,D≥1,
    2aD−(h1−1) = (a−1)(D−1)+aD ≥ 1.
Thus the second-power gate is impossible under a preserved missing source class on this actual complete-intersection transfer host. The first-power gate is also impossible since f1=D≥1, and H1 at m=1 requires f1=0.

For every m, the same algebraic tensor extraction on a block with m−1 T slots and a single R_1 slot gives
    f_m=D_m≥m a^(m−1) D.
This is a lower bound, not an H1-closing upper bound. At m≥3 the central margin also depends on the lower-power sequence h_j and can grow faster than this bound; no general exclusion of those powers is asserted.

This corollary does not use H2's polarized comparison, and does not simply posit additional Tate classes: it certifies the projector on the *entire algebraic middle span* by the actual host's weak/hard Lefschetz and Hodge-Riemann geometry. It explains why the first two gates cannot close on any such actual host preserving a missing class. Work should proceed at m≥3 only after a genuine transfer is available, or seek a proof of D=0 (which would already settle the source defect through retraction). For non-complete-intersection targets the nondegeneracy argument may fail and must be verified separately; we do not extend this obstruction to all Y.

No existing proof or peer document modified; no external submission.