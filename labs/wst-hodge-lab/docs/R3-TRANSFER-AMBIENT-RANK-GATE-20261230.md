# R3 Transfer-specific ambient rank gate and quotient retraction
Date: 2026-12-30 Pacific. Work: transfer lane, independent scoped paper-level reduction. No frontier closure and no Lean compilation claimed. No new engineered host.

## 1. Source audit: the exact transfer can be weakened
Read the actual imported source `upstream/open-math-agents/reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.lean`, H1 lines 122–148, H3 lines 182–212, main lines 580–612. H1 uses degree 2mt on the m-th host power, not degree 2t. Write W_X for diagonal smooth-cycle span, B_X for X-boundaries, S_X for small-support cycles. H3 requests an actual Y⊂A=E^(4t+1) of dimension 2t; I(W_X)⊂W_Y∩B_A, P(B_Y+S_Y)⊂B_X+S_X, and PI(x)−x∈B_X for x∈W_X, plus all-power ambient realization
    W(Y^m) ⊂ B(A^m) + ( W(Y^m) ∩ (B(Y^m)+S(Y^m)) ).
The proof of main uses PI−id∈B_X only at line 611, to infer PI(x)−x∈B_X+S_X. Consequently replace that stronger requirement in H3 with
    PI(x)−x∈B_X+S_X   (x∈W_X).
The remainder of main's proof is unchanged except line 611 can use `back` directly instead of `Submodule.mem_sup_left back`. This is a source-inspected formal proof edit proposal, not a compiled theorem. It permits subtracting algebraic corrections during the transfer rather than demanding equality on all cycle classes.

Source audit of R3-H1-INDEX-RANK-MARGIN-AUDIT-20261230.md confirms: for an admissible u, h1−c1=1 so m=1 iff f1=0. The next exact gates are f2<h1−1 and 2f3<3h2−6h1+5. We preserve the original H1 inequality and do not substitute a Betti upper bound or count matrix-unit classes.

## 2. A finite geometric rank gate giving all-power ambient realization
Classical setting, rational cohomology, smooth closed embedding i:Y→A=E^(4t+1). Set d=dim_C Y=2t, n=dim_C A=4t+1, c=n−d=2t+1. For every degree q=0,…,2d define the Gysin map
    g_q=i_*:H^q(Y)→H^(q+2c)(A),
    M_q=g_q i^*:H^q(A)→H^(q+2c)(A),  M_q(v)=[Y]∪v.
The second identity is the projection formula. Thus im M_q⊆im g_q. Impose the finite rank gate
    rank M_q = rank g_q = rank(i^*:H^(2d−q)(A)→H^(2d−q)(Y)).
The last equality follows by Poincaré duality. Equivalently im M_q=im g_q for every degree. This is a sufficient full-cohomology criterion, not asserted necessary for only the algebraic Hodge image.

Claim: under this condition every rational middle Hodge class x of every power Y^m has the same ambient pushforward as a rational algebraic middle class a of Y^m. Proof: Künneth gives equality of the graded images of (i^m)_* and (M)^(⊗m) acting on A^m. Cup by ∏_j pr_j^*[Y] is the latter map. Twisting the target by mc makes it a morphism of polarizable rational Hodge structures. Its image is a rational sub-Hodge structure; semisimplicity gives a Hodge preimage β∈H^(md)(A^m,Q) of the pushforward of x, necessarily of type (mt,mt). Every rational Hodge class on a power of a single elliptic curve is algebraic (Tate; divisor generation plus Lefschetz (1,1); see Milne, Shimura varieties and moduli, Step 1 of the proof of Theorem 9.17, https://www.jmilne.org/math/xnotes/svhIP.pdf). Therefore a=(i^m)^*β is algebraic, and (i^m)_*(x−a)=0. This uses algebraic pullback between smooth projective varieties; no transversality of a representative is assumed. After the classical chain/period and small-support comparisons, x−a is represented by an ambient boundary and a by W∩(B+S). Thus the all-power ambient-realization clause of H3 follows from these finitely many rank gates on the ACTUAL host.

A useful sufficient instance: if the actual Y is a smooth complete intersection of c ample divisor classes proportional to one polarization ℓ (positive multiples; assume the weak Lefschetz comparison holds, e.g. a smooth successive flag), [Y] is a nonzero multiple of ℓ^c. For q<d, weak Lefschetz makes i^* an isomorphism and g_q i^*=M_q, so the image equality is immediate. At q=d hard Lefschetz makes M_d an isomorphism H^d(A)→H^(2n−d)(A), so g_d is surjective. For q>d, low-degree weak Lefschetz and Poincaré duality make g_q an isomorphism onto the target, and hard Lefschetz makes ℓ^c surjective in these degrees (duality to its injectivity below d). Thus all gates hold. This is a geometry-specific reduction for a host independently supplied by transport, NOT the assertion that one can select a complete intersection transferring arbitrary X.

For this instance the rank vector is C(2n,min(q,2d−q)), q=0,…,2d. For t=1 it is (1,10,45,10,1); for t=2 it is (1,18,153,816,3060,816,153,18,1). These are ranks of the ambient cohomological channels only; they are not lower bounds on a relative algebraic span. No engineered grid used.

## 3. Algebraic projector and corrected transfer
Under the gate, for each q choose a rational Hodge section s_q of M_q on its image (with the corresponding Tate twist), extended by zero on a rational Hodge complement of im M_q. The required Künneth class on A×A has degree 2(n−c)=2d and Hodge type (d,d), hence is algebraic by the elliptic-power result. This realizes s_q by a rational algebraic correspondence of degree shift −2c; using a Künneth class in the chosen degree makes it zero on the other grades. Define e_q=i^* s_q g_q on Y. Then g_q e_q=g_q and e_q²=e_q; ker g_q=ker e_q=im(1−e_q). On rational Hodge classes e_q is algebraic-valued even if the class originally is not known to be algebraic. In particular e_d gives a genuine algebraic ambient subtraction. The choice of s_q need not be canonical; it is part of the certificate.

Given actual algebraic correspondence maps F from the source degree on X to the middle degree of Y and G back, with adjustments to the Tate twists and both preserving algebraic classes, suppose
    GF(x)−r x ∈ Alg(X) for every source rational Hodge class x, r∈Q nonzero.
Then I=(1−e_d)F and P=G/r satisfy g_d I=0, P preserves algebraicity, and PI(x)−x∈Alg(X), since G e_d F(x) is algebraic. This gives the weakened quotient retraction, not the original stronger equality modulo boundaries. At the chain level, once classical comparisons identify W modulo B with rational Hodge classes and (B+S)/B with their algebraic subspace, one may choose linear representatives of the homology maps on cycle subspaces and extend linearly to the full chain spaces. This then gives precisely the weakened conditions (I maps W into W∩B_A; P maps B_Y+S_Y into B_X+S_X; PI−id in B_X+S_X). Without these comparisons, no shell port claimed.

Special case: if X and Y have equal complex dimension and F=f^*, G=f_* for an actual generically finite surjective morphism f:Y→X, projection formula gives GF=(deg f)id. This supplies the quotient retraction *if* the ACTUAL transferred host Y passes the rank gate. We have not constructed such a host/f for arbitrary X. For degree-shifting transfers, algebraic correspondences with the stated signed left inverse are still owed.

## 4. What this does to the half-defect problem
In the classical comparison let D(X) be the source rational Hodge defect modulo algebraic classes, and D_m(Y) the analogous full defect on Y^m. The ambient-subtracted quotient retraction injects the source defect into the host's ambient-null relative defect:
    D(X) ≤ f1(Y).
Indeed P sends algebraic classes to algebraic classes, so a source class whose I-image is algebraic must itself be algebraic. Moreover all-power ambient realization makes f_m(Y)=D_m(Y) for every m, since each Hodge class is congruent to an ambient-null one modulo algebraic classes.
Therefore a hypothetical nonzero source defect forces f1(Y)≥1, and NOT the m=1 gate. The first gate f1=0 would contradict the existence of the source defect, not follow merely from finding a transfer host. Under the all-power realization, the exact H1 target is 2D_m(Y)<h_m(Y)−c_m(Y). No h_m, f_m or margin inequality at m≥2 is proved here.

This separates the obligations:
- actual algebraic degree-adjusted F,G with nonzero quotient left inverse;
- actual Y and finite degreewise rank (or a geometric proof thereof);
- classical chain/period/support comparison to port the weakened H3;
- genuine defect inequality for that transferred host, not a numerical surrogate;
- full H1 and universal Hodge proof remain open.
The t=1 classical host already has D1=0 by Lefschetz (1,1), so it is not a valid general missing-class target unless the transfer has already proved source algebraicity. The present work does not construct a universal transfer, and the H1 finite-certificate withdrawal remains in force.

Source provenance: imported Lean lines above; R3-HALF-DEFECT-BOUND-20261230.md; R3-H1-INDEX-RANK-MARGIN-AUDIT-20261230.md; R3-TATE-PADDING-HALF-DEFECT-NO-GO-20261230.md. No other document, claimed file or proof changed. No external submission.
