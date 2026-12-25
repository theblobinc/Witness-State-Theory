# Physical cuts, zero modes, worldsheet renormalization and evidence

**Purpose and scope.** This chapter connects the physical spectrum of Chapters 3–4 with the sewing and discontinuity calculations of Chapter 5. It develops the remaining zero-mode complexes, computes curved-background one-loop counterterms, examines a genus-two lattice block and an exclusive microscopic annihilation channel in the circle benchmark, and gives an end-to-end continuum amplitude certificate. Its claims are distinguished from the additional analytic and physical assumptions required to obtain an interacting string theory. Established results from the literature are identified explicitly. The proposed vacuum law of Chapter 8 remains a hypothesis, not a consequence of these constructions.

# 10.1 From BRST cohomology to physical intermediate states

## 10.1.1 Physical projector and the single-pole identity

Fix a regular, complete algebraic level at nonzero real momentum in the critical bosonic relative complex of Chapter 3. Write the retraction as $I,P,H$, with $PI=1$, $QI=PQ=\mathsf Z_{\operatorname{End}(V)}$ and $QH+HQ=1-IP$. The physical pairing is the one with the stationary ghost insertion, not the unconstrained ghost Fock pairing. For the closed doubly relative complex use $J,K,\mathcal H$ of Section 4.8.4 instead. Denote either retraction by $i,p,h$ and let $V$ be the retained transverse state space.

A left amplitude with one on-shell internal leg defines a functional $\ell$ on the carrier at the sewn grade, with $\ell Q=\mathsf Z_{\operatorname{Vec}}$ on admissible primitives. A right amplitude determines a cycle $r$, meaning $Qr=\mathsf Z_{\operatorname{Vec}}$, by using the appropriate nondegenerate sewing pairing to identify the dual carrier. These are Ward identities, not consequences of the existence of $i,p,h$. In a chart where the residue of the propagator reduces to the stationary sewing pairing, normalize it so that the induced pairing on $V$ is the physical one. The projector identity then gives

$$\ell(r)=\ell(ipr)+\ell(Qhr)+\ell(hQr)=\ell(ipr).\tag{10.1}$$

With a physical orthonormal basis $u_A$ and its lift $i u_A$, insert $1_V=\sum_A|u_A\rangle\langle u_A|$. Thus

$$\ell(r)=\sum_{A=1}^{\dim V}\ell(iu_A)\langle u_A,pr\rangle.\tag{10.2}$$

The identity is independent of representative: replacing $r$ by $r+Q\lambda$ changes neither side. The dual statement holds for a left functional differing by a BRST-exact dual functional. There are no negative-norm weights in this sum. In a nonorthonormal basis the inverse physical Gram matrix replaces the Kronecker delta; positivity permits an orthonormal basis. One must not substitute the inverse of the full indefinite Fock Gram matrix for the physical Gram matrix after imposing the Ward identities.

**Proposition 10.1 (regular physical factorization).** Suppose an isolated simple pole of a tree amplitude is represented by the finite-level stationary BRST sewing pairing, the two endpoint Ward identities hold, and the regular relative retraction of Chapter 3 (or doubly relative retraction of Chapter 4) applies. The residue is the sum (10.2) of physical three-point couplings, with the normalization of the propagator residue included in the sewing pairing. At open level $N$ its intermediate carrier has dimension $d_N$; at closed matched level $N$ the dimension is $d_N^2$. This is a statement at every admitted pole, not an extrapolation from the first few levels.

*Proof.* The operator identity above removes the exact component, and the no-ghost pairing of Section 3.4.5.3 supplies the positive inner product on $V$. In the closed case use the graded tensor-product contraction. The finite completeness expansion is then ordinary linear algebra. The physical pole normalization is a hypothesis of the proposition, so a different propagator convention requires the corresponding multiplicative factor. $\square$

As a check at the massless open level, let $k^2=\mathsf Z_{\mathbb R}$, $k\ne\mathsf Z_{\operatorname{Vec}}$, and choose another null vector $q$ with $k\cdot q\ne\mathsf Z_{\mathbb R}$. The transverse tensor is

$$\mathcal P_{\mu\nu}=\eta_{\mu\nu}-\frac{k_\mu q_\nu+q_\mu k_\nu}{k\cdot q}.\tag{10.3}$$

Contraction with $k^\mu$ or $q^\mu$ gives zero; its mixed-index square equals itself and its trace is $d-2$. For conserved currents $k\cdot j=k\cdot j'=\mathsf Z_{\mathbb R}$, $j^\mu\mathcal P_{\mu\nu}j'^\nu=j\cdot j'$. This equality holds even if the currents contain gauge components proportional to $k$. The closed tensor uses two such projectors, giving $(d-2)^2$ intermediate polarizations. This is the explicit massless realization of (10.2). It does not prove that an arbitrary nonconserved current is a legitimate string amplitude.

## 10.1.2 Multi-line cuts and the absorptive part

Suppose the cut propagators of a regulated amplitude are already known to obey the Cutkosky replacement. For a real scalar pole in the convention of Section 5.6.4, the identity $1/(x-i\mathsf Z_{\mathbb R})-1/(x+i\mathsf Z_{\mathbb R})=2\pi i\delta(x)$ follows by testing against a smooth compactly supported function and taking the limit of $2i\epsilon/(x^2+\epsilon^2)$. The energy orientation on a cut selects $\delta^+(k^2+M^2)$ in mostly-plus signature. The discontinuity of a loop is not obtained by independently subtracting all propagators: the contour pinch and allowed cut partitions must first be established.

For a cut with $r$ lines, use the graded tensor complex $D_{\rm cut}=\sum_j Q_j$ with the Koszul signs. If each line has a retraction, a homotopy for the total complex is obtained recursively from $h_{12}=h_1\otimes1+(i_1p_1)\otimes h_2$. Induction gives $1-i_{\rm cut}p_{\rm cut}=D_{\rm cut}h_{\rm cut}+h_{\rm cut}D_{\rm cut}$. The two cut amplitudes need only obey the total Ward identity, not separate closure in each leg. Equation (10.1) then applies to the complete cut. If the analytic cut identity and stationary pairing hold in a regular positive-energy sector, its forward two-particle contribution is

$$2\operatorname{Im}\mathcal M_{\rm fwd}\big|_{2\,\rm cut}=\sum_{N_1,N_2}\sum_{A,B}\frac{1}{S_{12}}\int d\Phi_2(P;M_{N_1},M_{N_2})\,|\mathcal M_{\rm tree}(i\to A_{N_1},B_{N_2})|^2.\tag{10.4}$$

Here each unordered pair of species/levels is included once, the polarization labels are summed on the specified ordered legs, $S_{12}=2!$ for identical particle species in the same level and $1$ otherwise, and the measure uses the on-shell energies with the overall momentum delta function. Equivalently one can sum ordered species with the overall $1/2!$. There is no separate ghost multiplicity in (10.4). At fixed finite center-of-mass energy in a tachyon-free flat finite-radius sector there are finitely many kinematically accessible oscillator and discrete charge levels: masses grow with oscillator level and with the squared compact charges. For the bosonic mass formula restrict the cut to nonnegative mass-squared levels; the tachyonic perturbative vacuum is not a stable scattering vacuum. In a noncompact momentum integral, threshold, soft and collinear singularities still require compatible prescriptions. The complete cut identity includes every allowed cut partition, not just the two-particle partition. For nonforward amplitudes the absolute square is replaced by the product of the two appropriate amplitudes.

**Proposition 10.2 (cohomological cut reduction).** For a cut diagram with a finite product of regular on-shell level complexes, assume that the cut pairing, total Ward identities and Cutkosky representation hold, and that the integrations and sums exist in the declared prescription. The cut reduces to the physical intermediate-state sum. For a forward contribution with the two endpoints adjoint and a positive physical pairing, the resulting measure is nonnegative.

*Proof.* Apply the tensor retraction to the right cycle, annihilate the exact term by the left Ward identity, and insert physical completeness. Positive-energy delta functions and symmetry factors are positive measures. If a limit of regulated cuts is claimed, convergence must be proved in addition to this algebraic identity. $\square$

The scalar model of Section 5.6.4 is a check with a one-dimensional intermediate carrier: the sum reduces to its explicit $\lambda_4^2\Phi_2/2$ coefficient. The connection of the two chapters is therefore structural and precise. It does not supply the analytic string-loop cut representation. Pius and Sen [AR1] prove the contour cut rules for superstring field theory, and Sen [AR2] establishes removal of unphysical cut states including mass and field renormalization effects in the appropriate superstring setting. These are external theorems with their own interaction, gauge and vacuum hypotheses. The present proof isolates the algebraic reduction once those hypotheses are met; the bosonic relative construction cannot by itself be used as the proof of their superstring theorem. In particular a global treatment of moduli boundaries, contact vertices, shifted vacuum, infrared prescriptions and the semirelative sewing pairing is still required for an independent string S-matrix proof.

# 10.2 Ghost zero modes and exceptional momentum

## 10.2.1 Absolute chiral complex

Let $C$ denote the relative complex at $L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathbb R}$ with differential $d=Q_{rel}$. Write $M=\{Q,c_{\mathsf Z_{\mathbb N}}\}$ and $Q=d+b_{\mathsf Z_{\mathbb N}} M$ on the shell. Since $\{b_{\mathsf Z_{\mathbb N}},c_{\mathsf Z_{\mathbb N}}\}=1$, any absolute state decomposes uniquely as $a+c_{\mathsf Z_{\mathbb N}} b$, with $a,b\in C$. Indeed $b=b_{\mathsf Z_{\mathbb N}}\psi$ and $a=\psi-c_{\mathsf Z_{\mathbb N}} b$ are killed by $b_{\mathsf Z_{\mathbb N}}$. The stationary differential is

$$Q(a+c_{\mathsf Z_{\mathbb N}} b)=d a+M b-c_{\mathsf Z_{\mathbb N}} d b.\tag{10.5}$$

Nilpotency gives $d^2=\mathsf Z_{\operatorname{End}(V)}$, $[d,M]=\mathsf Z_{\operatorname{End}(V)}$. Off shell, $\{Q,b_{\mathsf Z_{\mathbb N}}\}=L_{\mathsf Z_{\mathbb N}}^{tot}$ provides the homotopy $b_{\mathsf Z_{\mathbb N}}/L_{\mathsf Z_{\mathbb N}}^{tot}$ on a nonzero eigenvalue, hence no absolute cohomology there. On shell (10.5) identifies the absolute complex with an extension of $C$ by the shifted relative complex. The map extracting $b$ anticommutes with the differential, which is exactly the sign on the shifted complex. The connecting map is $[b]\mapsto[Mb]$. The long exact sequence is

$$\cdots\to H_R^{g-2}\xrightarrow{M}H_R^g\to H_A^g\to H_R^{g-1}\xrightarrow{M}H_R^{g+1}\to\cdots.\tag{10.6}$$

This sequence can be proved directly: for a closed pair $db=\mathsf Z_{\operatorname{Vec}}$, $da=-Mb$ so the image of its $b$ class lies in the kernel of $M$ on cohomology. Conversely a relative cycle $b$ in that kernel has an admissible primitive $a$ solving $da=-Mb$, making the pair closed. If $b=dy$, subtract the boundary with second component $dy$ (use the primitive $-c_{\mathsf Z_{\mathbb N}}y$) to reduce to a relative cycle. A relative cycle becomes an absolute boundary precisely if its class is $[Mb']$ for a relative cycle $b'$. Thus

$$\mathsf Z_{\operatorname{Vec}}\to\operatorname{coker}(M:H_R^{g-2}\to H_R^g)\to H_A^g\to\ker(M:H_R^{g-1}\to H_R^{g+1})\to\mathsf Z_{\operatorname{Vec}}.\tag{10.7}$$

At regular critical momentum the relative cohomology is concentrated in ghost number one. All induced $M$ maps vanish for grading reasons. Consequently $H_A^1\simeq H_R^1$, $H_A^2\simeq H_R^1$ and all other absolute grades vanish. A concrete lift of a relative physical state $b$ to the extra grade is $c_{\mathsf Z_{\mathbb N}} b-hMb$, since $dMb=\mathsf Z_{\operatorname{Vec}}$ and $pMb=\mathsf Z_{\operatorname{Vec}}$ (the closed element $Mb$ has relative ghost number three, whose cohomology vanishes at regular momentum) imply $dhMb=Mb$. It is generally not the bare $c_{\mathsf Z_{\mathbb N}} b$. This derivation uses the finite oscillator-level decomposition and does not require selecting a uniform bounded Hilbert-space inverse.

## 10.2.2 Closed absolute and semirelative complexes

Use left and right independent ghost zero modes. At fixed matched on-shell level the absolute complex is the graded tensor of the two chiral absolute complexes. Over a field its cohomology is the tensor of the respective cohomologies (split each finite complex into representatives, boundaries and a complement mapped isomorphically onto boundaries; tensor the resulting contractions). At nonzero real momentum, the absolute multiplicities at grades two, three, four are $d_N^2,2d_N^2,d_N^2$.

For the semirelative complex define $b_{\mathsf Z_{\mathbb N}}^\pm=b_{\mathsf Z_{\mathbb N}}\pm\bar b_{\mathsf Z_{\mathbb N}}$, $c_{\mathsf Z_{\mathbb N}}^\pm=(c_{\mathsf Z_{\mathbb N}}\pm\bar c_{\mathsf Z_{\mathbb N}})/2$; $\{b_{\mathsf Z_{\mathbb N}}^\pm,c_{\mathsf Z_{\mathbb N}}^\pm\}=1$ and the opposite signs anticommute. Impose $b_{\mathsf Z_{\mathbb N}}^-=\mathsf Z_{\operatorname{End}(V)}$, $L_{\mathsf Z_{\mathbb N}}^-=L_{\mathsf Z_{\mathbb N}}^{tot}-\bar L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathbb R}$. The condition $\{D,b_{\mathsf Z_{\mathbb N}}^+\}=L_{\mathsf Z_{\mathbb N}}^+$ provides a contraction off the total shell within this complex. On the total shell every semirelative state has the form $a+c_{\mathsf Z_{\mathbb N}}^+b$ with $a,b$ doubly relative. The same proof gives (10.5)–(10.7) with $M_+=\{D,c_{\mathsf Z_{\mathbb N}}^+\}=(M_L+M_R)/2$. The relative groups now occur only at grade two on the regular domain, so the semirelative groups are $H_S^2\simeq H_R^2$, $H_S^3\simeq H_R^2$ and zero elsewhere, with explicit lift $c_{\mathsf Z_{\mathbb N}}^+b-\mathcal H M_+b$. The physical ghost-number-two carrier is unchanged, but the complex and its BPZ pairings are not identical to the doubly relative complex. These zero-mode statements do not compute moduli insertions for amplitudes.

## 10.2.3 Zero momentum in the uncompactified flat bosonic theory

For nonzero real momentum one can choose a null direction with nonzero lightcone component, even when a particular chosen $p^+$ vanishes. Indeed null vectors span the real Minkowski carrier; a vector orthogonal to all null vectors is zero. At exactly $p=\mathsf Z_{\operatorname{Vec}}$ the division is invalid in every such chart. The following calculation uses the SL(2)-invariant ghost vacuum of ghost number zero and intercept one, with the matter vacuum of weight zero. At $L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathbb R}$ the chiral relative basis is

$$|\mathsf Z_{\mathbb N}\rangle,\quad c_1\alpha_{-1}^\mu|\mathsf Z_{\mathbb N}\rangle,\quad c_{-1}c_1|\mathsf Z_{\mathbb N}\rangle.\tag{10.8}$$

To see completeness, the only negative-weight creation operator is $c_1$, of weight minus one. Without it, the only relative weight-zero state is the vacuum. With it the remaining oscillator weight must be one; the only allowed creators of that weight are $\alpha_{-1}^\mu$ and $c_{-1}$ (the latter cannot occur twice). The $c_{\mathsf Z_{\mathbb N}}$ creator is excluded by $b_{\mathsf Z_{\mathbb N}}=\mathsf Z_{\operatorname{End}(V)}$, and the SL(2) vacuum is annihilated by $b_{-1},b_{\mathsf Z_{\mathbb N}},b_1,c_2,c_3,\ldots$. The vacuum is BRST-closed because the identity operator is closed. The matter current is primary of weight one, so $Q(c\partial X)=\mathsf Z_{\operatorname{Vec}}$ by the BRST transformation $Qc=c\partial c$ and the primary transformation of $\partial X$. The last state has no possible image at the next relative grade. Hence $d=\mathsf Z_{\operatorname{End}(V)}$ on this carrier. The chiral absolute count below also reproduces the direct oscillator calculation in Section 3.3.5.4; the extension here is the long exact sequence and the closed semirelative calculation. With $M=-2\sum_{n>\mathsf Z_{\mathbb N}}n c_{-n}c_n$ in the usual zero-mode convention, $M|\mathsf Z_{\mathbb N}\rangle=-2c_{-1}c_1|\mathsf Z_{\mathbb N}\rangle$ and $M$ vanishes on the other displayed states. The precise overall sign does not affect the rank. The chiral relative dimensions at grades $\mathsf Z_{\mathbb N}$,1,2 are $1,26,1$; the absolute dimensions from (10.7) at grades $\mathsf Z_{\mathbb N}$,1,2,3 are $1,26,26,1$.

For two chiral factors the zero-momentum doubly relative dimensions are the coefficients of $(1+26z+z^2)^2$, namely $1,52,678,52,1$. The map $M_+$ from grade zero to two has rank one, from grade one to three has rank 52 (it takes the current on one side times the other vacuum to the current times the other ghost pair), and from grade two to four has rank one. On all other grades the map vanishes. Substitution in (10.7) yields the following complete zero-momentum algebraic count for the specified uncompactified vacuum at this shell:

| Total ghost grade | $\mathsf Z_{\mathbb N}$ | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| Doubly relative | 1 | 52 | 678 | 52 | 1 | $\mathsf Z_{\mathbb N}$ | $\mathsf Z_{\mathbb N}$ |
| Semirelative | 1 | 52 | 677 | 677 | 52 | 1 | $\mathsf Z_{\mathbb N}$ |
| Absolute | 1 | 52 | 728 | 1354 | 728 | 52 | 1 |

The absolute row is the polynomial $(1+26z+26z^2+z^3)^2$. At grade two the semirelative quotient removes the sum of the left and right ghost-pair directions, but leaves their difference. The latter is proportional to $D_g=Q(c_{\mathsf Z_{\mathbb N}}-\bar c_{\mathsf Z_{\mathbb N}})|\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}\rangle$ in the absolute complex. Its primitive is not semirelative because $b_{\mathsf Z_{\mathbb N}}^-(c_{\mathsf Z_{\mathbb N}}-\bar c_{\mathsf Z_{\mathbb N}})|\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}\rangle=2|\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}\rangle$. This is the zero-momentum ghost-dilaton class discussed by Bergman and Zwiebach [AR3]. The $26^2$ matter-tensor states are not reduced to the regular 576 polarizations by a lightcone argument at zero momentum. This is not a positive-energy scattering spectrum at zero energy, nor a claim about exceptional cohomology of compact, linear-dilaton, superstring or interacting models. Those carriers can have additional weight-zero states and different zero modes.

# 10.3 Leading sigma-model coefficients and the dilaton consistency identity

## 10.3.1 Covariant fluctuation calculation

Use the bosonic Euclidean worldsheet action with metric $G$, two-form $B$, $H=dB$, and dilaton curvature coupling $(4\pi)^{-1}\int\sqrt\gamma\,\Phi R^{(2)}$. Conventions agree with Section 5.4. To isolate the local two-derivative logarithm, work in a locally orthonormal worldsheet frame and use a covariant target geodesic variation $X_s=\exp_X(s\xi)$, $v_a^i=\partial_aX^i$, $D_s\xi=\mathsf Z_{\operatorname{Vec}}$. Continue the B term with $i\epsilon^{ab}$ in Euclidean signature, $\epsilon^{12}=1$. Boundary terms are dropped only on a closed chart or for compactly supported fluctuations. The metric Hessian follows from $D_s v_a=D_a\xi$ and the curvature commutator. Its quadratic action in units $1/(4\pi\alpha')$ is $(D_a\xi)^2-R_{ikjl}\xi^i\xi^jv_a^kv_a^l$ with positive curvature for a sphere.

The first variation of the pulled-back two-form is the pullback of $\iota_\xi H$ up to an exact form (Cartan's formula). Differentiating once more along the geodesic gives the quadratic B contribution

$$i\epsilon^{ab}\left[H_{ijk}\xi^i D_a\xi^j v_b^k+\tfrac12\nabla_l H_{ijk}\xi^l\xi^i v_a^jv_b^k\right].\tag{10.9}$$

Both terms from differentiating the two pullback tangents coincide after using antisymmetry; the factor $1/2$ of the second variation cancels their factor two. Terms with $D_s\xi$ vanish by the choice of variation. Define the complex skew connection matrix $(A_a)_{ji}=\frac i2\epsilon^{ab}H_{ijk}v_b^k$. Then $(D\xi+A\xi)^T(D\xi+A\xi)$ contains exactly the first term of (10.9); transpose rather than Hermitian conjugation is used in this complexified real Gaussian action. Subtract $\xi^T A_a^T A_a\xi$ to complete the square. The remaining Hessian potential $E$ has trace

$$\operatorname{tr}E=\left(-R_{kl}+\tfrac14 H_{ikm}H_{i l m}\right)v_a^kv_a^l+\tfrac i2\epsilon^{ab}\nabla^iH_{ijk}v_a^jv_b^k.\tag{10.10}$$

In an orthonormal target frame, $\operatorname{tr}(A_a^T A_a)=-\tfrac14 H_{ijk}H_{ij l}v_b^kv_b^l$ since $i^2=-1$ and the two-dimensional epsilon contraction is the identity. This explains the sign of the squared torsion contribution; target Lorentzian tensors are continued back covariantly. The derivative term is obtained by contracting the fluctuation indices $l,i$ in (10.9), not the two pullback indices $j,k$: $\nabla_l H_{ijk}\to G^{li}\nabla_lH_{ijk}=\nabla^iH_{ijk}$. More explicitly, if $B$ is a two-form with components $B_{ij}$, then $\frac{d}{ds}\bigl(\frac12\epsilon^{ab}B(v_a,v_b)\bigr)=\frac12\epsilon^{ab}H(\xi,v_a,v_b)$ modulo a divergence. Its next derivative gives the covariant derivative term and two equal tangent-variation terms. The coefficient of $s^2$ is half the second derivative, and the original component action contains $i\epsilon^{ab}B(v_a,v_b)$, not half that expression. Thus (10.9) has precisely the stated coefficients. Writing the square using the bilinear transpose is justified at finite fluctuation cutoff: the original path integration is over real components with a complex Euclidean action, whose real kinetic part is positive at sufficiently large momentum. This square completion is a polynomial identity, not a deformation of the integration contour or a claim of positivity of the complex connection. For real antisymmetric $K_a$ with $A_a=iK_a$, $A_a^T A_a=-K_a^T K_a$; subtracting this term gives the positive torsion contribution to $\operatorname{tr}E$. The trace of the metric Hessian is $-G^{ij}R_{ikjl}v_a^kv_a^l=-R_{kl}v_a^kv_a^l$. The connection-curvature contribution to the heat-kernel expansion first enters at the next coefficient, not in the trace of the two-dimensional logarithmic coefficient.

For the Laplace-type fluctuation operator $-\mathcal D^2+E$, the leading logarithm in the local Gaussian determinant is obtained from the first potential insertion, $\tfrac12\operatorname{Tr}((-\partial^2)^{-1}E)$. The shell integral is $\int_{\mu<|p|<\Lambda}d^2p/((2\pi)^2p^2)=(2\pi)^{-1}\log(\Lambda/\mu)$. Thus the logarithmic correction to the coarse-grained action is $(4\pi)^{-1}\log(\Lambda/\mu)\int\operatorname{tr}E$. Covariant heat-kernel expansion gives the same local coefficient, with an additional worldsheet-curvature term irrelevant to the displayed metric/two-form counterterm. The connection terms in the covariant derivative do not give an independent gauge-noncovariant $A^2$ counterterm; that would violate tangent-frame covariance. Matching the metric and $i B$ coefficients against $1/(4\pi\alpha')$ and differentiating with respect to the inverse-length renormalization scale gives

$$\beta^G_{ij}=\alpha'(R_{ij}-\tfrac14H_{ikl}H_j{}^{kl}),\qquad\beta^B_{ij}=-\tfrac{\alpha'}2\nabla^k H_{kij},\tag{10.11}$$

up to higher-loop terms and field redefinitions. This is the nonlinear curved-background leading two-derivative calculation; the calculation does not use the target-space equations of motion as input. The $H=\mathsf Z_{\operatorname{Form}}$ and flat weak-$B$ limits reproduce Chapters 5.4 and 5.4.5. The conventional background-field and anomaly analysis is discussed in [AR4].

## 10.3.2 Dilaton improvement and the two-loop boundary

Under $\delta\gamma_{ab}=2\omega\gamma_{ab}$ the two-dimensional curvature density varies by $-2\sqrt\gamma\,\Box\omega$. Hence the dilaton action varies by $-(2\pi)^{-1}\int\sqrt\gamma\,\omega\Box\Phi(X)$ after integration by parts. Expand $\Box\Phi=\nabla_i\nabla_j\Phi\,v_a^iv^{aj}+\partial_i\Phi D_a v^{ai}$. The second term is proportional to the sigma-model Euler operator plus the torsion contribution. Equivalently the improvement is a redundant coupling variation along the target vector $V^i=\alpha'\nabla^i\Phi$; its metric variation is $\mathcal L_V G_{ij}=2\alpha'\nabla_i\nabla_j\Phi$ and its two-form variation is $\mathcal L_V B=\iota_V H+d(\iota_V B)$. The exact two-form is a gauge term in a closed-worldsheet action. In the convention of Chapter 5 this gives the Weyl-anomaly coefficients

$$\bar\beta^G_{ij}=\beta^G_{ij}+2\alpha'\nabla_i\nabla_j\Phi,\qquad \bar\beta^B_{ij}=-\tfrac{\alpha'}2e^{2\Phi}\nabla^k(e^{-2\Phi}H_{kij}).\tag{10.12}$$

The second equality is the product rule and makes the $e^{-2\Phi}$ weight explicit. It originates here from the curvature improvement of the worldsheet, not from assuming a target-space action. It is consistent with the genus weighting $g_s^{2g-2}$ for constant $\Phi$ by Gauss–Bonnet. This is not a derivation of every term of the target effective action. The leading scalar coefficient is reconstructed separately below from a worldsheet consistency relation; no independent curvature-counterterm diagram calculation of its flux term is implied.

For comparison, at $H=\mathsf Z_{\operatorname{Form}}$ and constant dilaton the conventional covariant scheme used in Chapter 5 gives the two-loop term $\tfrac12\alpha'^2 R_{iklm}R_j{}^{klm}$ [AR5]. A local curvature check on an $n$-dimensional constant-curvature target with sectional curvature $K$ follows by substituting $R_{iklm}=K(G_{il}G_{km}-G_{im}G_{kl})$: the two squares contribute $2nK^2G_{ij}$ and the cross term contributes $-2K^2G_{ij}$. The result is $2(n-1)K^2G_{ij}$. Hence the displayed scheme gives $\beta^G_{ij}=(n-1)(\alpha'K+\alpha'^2K^2)G_{ij}$ through two loops, in the chosen curvature convention. This checks the contraction and normalization against the quoted coefficient; it does not compute the two-loop counterterm. At two loops one must include the quartic covariant fluctuation vertex, connected pair of cubic vertices, one-loop counterterm insertions, and the scheme definition. No heat-kernel one-loop argument establishes that coefficient. Its independent worldsheet derivation remains open here.


## 10.3.3 Scalar Weyl anomaly from the worldsheet consistency relation

The curvature coupling has a different power counting from the metric and two-form couplings. In the bosonic convention of Chapter 5, its leading coefficient includes a free-field central-charge term and terms of order $\alpha'$. In particular, the flux-square term in the scalar coefficient generally requires a higher sigma-model loop count than the Gaussian metric counterterm. We use the leading Curci--Paffuti/local Weyl consistency relation as a reference input [AR11, AR12], not the target action. Let $G_1=\bar\beta^G/\alpha'$, $B_1=\bar\beta^B/\alpha'$ at the order of (10.12). In these covariant variables the leading relation is

$$\partial_i\left(\bar\beta^\Phi-\tfrac14G^{jk}\bar\beta^G_{jk}\right)=\alpha'\left(-\tfrac12\nabla^jG_{1ij}+\nabla^j\Phi\,G_{1ij}+\tfrac14H_i{}^{jk}B_{1jk}\right)+O(\alpha'^2).\tag{10.12a}$$

This is the leading local consistency condition from commuting two Weyl variations, in the scheme of (10.12). We reconstruct the scalar coefficient by integrating this differential relation, not by assuming a spacetime Euler equation. The contracted Bianchi identity gives $\nabla^jR_{ij}=\partial_i R/2$, and commuting the derivatives on $\nabla\Phi$ gives $\nabla^j\nabla_i\nabla_j\Phi=\partial_i\nabla^2\Phi+R_{ij}\nabla^j\Phi$. For closed $H$, contraction of $dH=\mathsf Z_{\operatorname{Form}}$ with $H^{jkl}$ gives $3H^{jkl}\nabla_jH_{ikl}=\frac12\partial_i H^2$. Consequently the divergence of $H_{ikl}H_j{}^{kl}$ is $H_i{}^{kl}\nabla^jH_{jkl}+\partial_iH^2/6$. Substitution into (10.12a) cancels the Ricci-gradient terms, cancels the $H_i{}^{kl}\nabla^jH_{jkl}$ terms with coefficients $+1/8,-1/8$, and cancels the $H_i{}^{kl}\nabla^j\Phi H_{jkl}$ terms with coefficients $-1/4,+1/4$. The remaining one-form is the derivative of

$$\alpha'\left[-\tfrac14R-\nabla^2\Phi+(\nabla\Phi)^2+\tfrac1{48}H^2\right].\tag{10.12b}$$

A local universal coupling expansion at this order admits no additional target-dependent scalar with identically zero derivative on arbitrary smooth backgrounds. A field-independent constant is fixed by the flat constant-dilaton matter and ghost central charges: $c_{\rm tot}=D-26$, so the scalar coefficient is $(D-26)/6$. Adding back one quarter of the metric trace in (10.12) yields

$$\bar\beta^\Phi=\frac{D-26}{6}+\alpha'\left[-\tfrac12\nabla^2\Phi+(\nabla\Phi)^2-\tfrac1{24}H^2\right]+O(\alpha'^2).\tag{10.12c}$$

The redundant diffeomorphism in Section 10.3.2 acts on the scalar as $\mathcal L_V\Phi=\alpha'(\nabla\Phi)^2$; removing it gives the corresponding ordinary RG coefficient in this scheme. This checks the sign and normalization of the improvement. The metric trace subtraction gives exactly the scalar equation of Section 5.4.4, but that equation has not been used as an input. For a flat linear dilaton $\Phi=V_iX^i$, (10.12c) becomes $(D-26)/6+\alpha'V^2$, independently verified by the fourth-order pole of the improved free stress tensor in Chapter 5. As a curved flux check take a round three-sphere of radius $L$, $H_{abc}=2\epsilon_{abc}/L$ in an orthonormal frame and constant dilaton. Then $R_{ij}=2G_{ij}/L^2$, $H_{ikl}H_j{}^{kl}=8G_{ij}/L^2$, $H^2=24/L^2$, $\nabla H=\mathsf Z_{\operatorname{Form}}$. Both tensor coefficients vanish at the displayed order, but the scalar coefficient has a deficit $-\alpha'/L^2$ in critical dimension. In the bosonic $SU(2)_k$ WZW model the exact current-algebra central charge is $3k/(k+2)=3-6/k+O(k^{-2})$ with $L^2=k\alpha'$ at leading order. The scalar deficit is thus the correct leading central-charge shift divided by six. This is a consistency reconstruction of the leading dilaton coefficient with independent CFT checks, not a direct evaluation of all scalar curvature-counterterm diagrams. The general two-loop metric coefficient remains a reference input.

# 10.4 A genus-two circle block and its modular tests

Let $\Omega=X+iY$ be a symmetric genus-two period matrix with $Y>\mathsf Z_{\mathbb R}$. For the unshifted circle lattice of Chapter 8, set $r=R/\sqrt{\alpha'}$, $n,w\in\mathbb Z^2$. The harmonic compact contribution in Hamiltonian form is

$$\Theta_2(\Omega;r)=\sum_{n,w}\exp[-\pi(r^{-2}n^TYn+r^2w^TYw)+2\pi i n^TXw].\tag{10.13}$$

This is a compact boson lattice block, not the spin-structure-summed amplitude. The normalized block is $Z_{\rm lat}=\sqrt{\det Y}\,\Theta_2$. A twist $X\mapsto X+B$ with integral symmetric $B$ changes the exponent by an integral multiple of $2\pi i$. A change of integral symplectic basis $\Omega\mapsto A\Omega A^T$ with $A\in GL(2,\mathbb Z)$ relabels the two integer columns by $A^T$; $\det Y$ is unchanged. The radius inversion relabels $n,w$ and leaves the phase fixed.

Poisson summation over $n$ gives an alternative manifestly geometric expression

$$Z_{\rm lat}=r^2\sum_{m,w\in\mathbb Z^2}\exp[-\pi r^2((m-Xw)^TY^{-1}(m-Xw)+w^TYw)].\tag{10.14}$$

For inversion $\Omega'=-\Omega^{-1}$, $Y'=\bar\Omega^{-1}Y\Omega^{-1}$ and the quadratic form equals the original after exchanging $(m,w)$ with $(w,-m)$, up to simultaneous sign. One way to see the identity is to write it as $(m-\Omega w)^\dagger Y^{-1}(m-\Omega w)$; $m'-\Omega'w'=\Omega^{-1}(\Omega m'+w')$, and the inverse imaginary-part transformation cancels these factors using the symmetry of $\Omega$. These transformations generate the integral symplectic modular group, so the normalized block is invariant. The unnormalized theta has the corresponding absolute weight $|\det(C\Omega+D)|$. The derivation uses Poisson summation for a positive Gaussian, justified by absolute convergence on $Y>\mathsf Z_{\mathbb R}$.

At $\Omega=\operatorname{diag}(\tau_1,\tau_2)$ the exponent and normalization split exactly: $Z_{\rm lat}=Z_{\rm lat,1}(\tau_1)Z_{\rm lat,1}(\tau_2)$. This is the separating-limit lattice check independent of the oscillator determinant. For example at $\Omega=iI$, $r=1$, it reduces to $(\sum_{k\in\mathbb Z}e^{-\pi k^2})^4$. A finite cube truncation at $|n_j|,|w_j|\le L$ has an absolute error bound: let $a=\pi\lambda_{\min}(Y)\min(r^{-2},r^2)>\mathsf Z_{\mathbb R}$, then each absolute summand is bounded by $e^{-a\sum_j k_j^2}$ in four integer variables. The union bound and the one-dimensional Gaussian integral estimate give

$$|\Theta_2-\Theta_2^{(L)}|\le 4(1+\sqrt{\pi/a})^3\frac{e^{-aL^2}}{aL}.\tag{10.15}$$

It is uniform over any set with a positive lower bound on $a$. The actual sewing interpretation of the off-diagonal entry of $\Omega$ and the local three-node measure are those of Section 5.5.5; the lattice block supplies one independent modular test of the handle construction, not the chiral measure itself.

## 10.4.1 Supersymmetric vacuum measure: reference formula and independent checks

For the supersymmetric Type II vacuum use the established genus-two chiral measure for even spin structures of D'Hoker and Phong [AR6]. In their phase convention, with $d^3\Omega=d\Omega_{11}\wedge d\Omega_{12}\wedge d\Omega_{22}$, it is proportional to

$$d\mu[\delta]=\frac{\theta[\delta](\mathsf Z_{\mathbb R},\Omega)^4\Xi_6[\delta](\Omega)}{16\pi^6\Psi_A(\Omega)}d^3\Omega.$$

Here $\Psi_A=\prod_{\delta\ {\rm even}}\theta[\delta]^2$ in a common normalization. Define half characteristics by $\delta=(a,b)$, $a,b\in\{\mathsf Z_{\mathbb R},1/2\}^2$ and the theta constant by its absolutely convergent Gaussian series

$$\theta[a,b](\mathsf Z_{\mathbb R},\Omega)=\sum_{m\in\mathbb Z^2}e^{i\pi(m+a)^T\Omega(m+a)+2\pi i(m+a)^Tb}.$$

There are ten even and six odd characteristics, with parity $(-1)^{4a\cdot b}$. Partition the six odd characteristics $\nu_1,\ldots,\nu_6$ into two triples, each summing to $\delta$ modulo integers. For each even $\delta$ the unordered partition is unique; it can be enumerated from the twenty triples. In the reference measure the weight-six numerator factor is

$$\Xi_6[\delta]=\sum_{1\le i<j\le3}\langle\nu_i|\nu_j\rangle\prod_{k=4}^6\theta[\nu_i+\nu_j+\nu_k]^4,\qquad\langle\nu|\nu'\rangle=e^{4\pi i(a\cdot b'-b\cdot a')}.$$

The GSO identity $\sum_{\delta\ {\rm even}}\theta[\delta]^4\Xi_6[\delta]=\mathsf Z_{\mathbb R}$ is a genus-two modular-form theorem of [AR6], not the genus-one abstruse identity. The executable suite computes these theta sums at generic positive period matrices, checks the partition independence and the cancellation numerically. These samples are independent of the genus-one lattice test but are not a proof of the modular-form identity.

For the transformation $\Omega\mapsto(A\Omega+B)(C\Omega+D)^{-1}$, differentiation gives $d\Omega'=(C\Omega+D)^{-T}d\Omega(C\Omega+D)^{-1}$. On the three-dimensional space of symmetric two-by-two matrices the determinant of congruence by a matrix $T$ is $(\det T)^3$: for diagonal $T$ the three eigenvalues are $t_1^2,t_1t_2,t_2^2$, and the polynomial identity extends to all matrices. Thus the differential has weight minus three. With the established transformation phases of the reference measure, its numerator has weight eight, its denominator weight ten, and the three-form has total weight minus five. The squared measure transforms by $|\det(C\Omega+D)|^{-A}$, canceled by the transformation of $(\det Y)^{-5}$. The unshifted circle replaces one noncompact Gaussian factor by the compact lattice; equivalently multiply that expression by the invariant $Z_{\rm lat}$ from (10.14). With the supersymmetric choice of GSO phases the chiral sum vanishes pointwise; this common lattice factor does not alter the cancellation. Subject to the inherited full measure and absence of boundary anomalies/tadpoles in this supersymmetric background, the integrated vacuum contribution is zero. This is an application of the reference measure, with a derived compact-block modular check and explicit density weight computation. Neither an independent global construction of the supermoduli measure nor a nonsupersymmetric genus-two vacuum integral has been performed. A compact-subdomain truncated lattice integral is not a complete string vacuum amplitude.

# 10.5 One microscopic annihilation channel and energy transfer

## 10.5.1 Charged sphere amplitude

The circle benchmark contains states obtained by giving the ten-dimensional massless NS–NS dilaton nonzero compact momentum $n=\pm1,w=\mathsf Z_{\mathbb N}$. Fix the shifted dilaton and radius during the collision, choose the locally constant nine-dimensional Einstein normalization, and denote the one-unit mass by $M$. All ten-dimensional momenta are null, including their compact components. Normalize the zero-mode fields to the nine-dimensional gravitational coupling $\kappa_9$ in that local frame. The ten-dimensional four-dilaton sphere amplitude (conventional Type II reference result [AR7]) at these allowed momenta is the Einstein gravity four-dilaton amplitude times its gamma-function form factor. Compact integration enforces momentum conservation; the plane-wave compact normalization replaces the coupling by the corresponding nine-dimensional coupling. The exclusive process is $\phi_{+1}\phi_{-1}\to\phi_{\mathsf Z_{\mathbb N}}\phi_{\mathsf Z_{\mathbb N}}$, with final ten-dimensional dilaton polarization and zero compact charge. It is not a collision of one pure KK state with one pure winding state into neutral products: that would violate the two separately conserved lattice charges.

Define $s,t,u$ using the full null momenta, all with the Chapter 5 convention, and use local string mass units with $\alpha'_E=M_{s,E}^{-2}$ in this Einstein frame. The four-dilaton amplitude is

$$\mathcal M=\kappa_9^2\left(\frac{tu}{s}+\frac{su}{t}+\frac{st}{u}\right)\prod_{x=s,t,u}\frac{\Gamma(1-\alpha'_E x/4)}{\Gamma(1+\alpha'_E x/4)}.\tag{10.16}$$

The field-theory normalization can also be checked by expanding the scalar kinetic term with $g=\eta+2\kappa h$:

$$-\tfrac12\sqrt{-g}g^{\mu\nu}\partial_\mu\phi\partial_\nu\phi.$$ The two-scalar one-graviton vertex is proportional to

$$\kappa(k_1^\mu k_2^\nu+k_1^\nu k_2^\mu-\eta^{\mu\nu}k_1\cdot k_2).$$

Contract two such tensors with the de Donder numerator

$$P_{\mu\nu,\rho\sigma}=\tfrac12(\eta_{\mu\rho}\eta_{\nu\sigma}+\eta_{\mu\sigma}\eta_{\nu\rho})-\frac{\eta_{\mu\nu}\eta_{\rho\sigma}}{d-2}.$$

For massless momenta with all momenta incoming, the contracted tensors are $V_{12}\cdot P\cdot V_{34}=2[(k_1\cdot k_3)(k_2\cdot k_4)+(k_1\cdot k_4)(k_2\cdot k_3)-(k_1\cdot k_2)(k_3\cdot k_4)]=(t^2+u^2-s^2)/2=-tu$. The propagator denominator and amplitude convention therefore give a pole of magnitude $\kappa^2tu/s$; permutations give the other two. In the convention of [AR7], $\kappa_A^2=8\pi G_A$ follows from the Einstein action $\int\sqrt{-g}R/(16\pi G_A)=\int\sqrt{-g}R/(2\kappa_A^2)$; $g=\eta+2\kappa_Ah$ and a unit kinetic coefficient for the ten-dimensional dilaton fluctuation give this precise scalar coupling. The overall amplitude sign depends on the convention for $i\mathcal M$, irrelevant for the rate. The gamma-function dressing and the precise dilaton polarization are inherited from the standard worldsheet four-point result, not derived anew from RNS vertex contractions here.

In the threshold limit of vanishing incoming noncompact relative speed, the two outgoing neutral massless particles have opposite spatial momenta of magnitude $M$. Then $s=4M^2$, while the nine-dimensional $t_9=u_9=-M^2$ become $t=u=-2M^2$ after including the compact momentum transfer. Thus the amplitude is independent of the final direction at threshold and equals, up to the conventional sign, $9\kappa_9^2 M^2 F(x)$ with

$$x=\alpha'_E M^2,\qquad F(x)=\frac{\Gamma(1-x)}{\Gamma(1+x)}\left[\frac{\Gamma(1+x/2)}{\Gamma(1-x/2)}\right]^2.\tag{10.17}$$

The below-first-pole condition $\mathsf Z_{\mathbb R}<x<1$ excludes the oscillator resonance at $x=1$. The tree approximation additionally needs weak coupling away from a parametrically narrow resonance. By $\Gamma(1)=1$, $F(\mathsf Z_{\mathbb R})=1$. For the dual winding channel use the exact T-duality of Chapter 7, which maps both the external polarization and the coupling; it gives the same functional result with the dual charge mass in the dual weakly coupled region. It does not identify a ten-dimensional dilaton polarization with its dual without the requisite transformation. The two below-first-pole regimes do not overlap at the balanced radius, where both one-unit masses reach the string mass. A tree-level threshold rate at that radius is not obtained by substituting into the divergent gamma function.


## 10.5.1.1 Compact normalization in the nine-dimensional Einstein frame

Write the ten-dimensional string-frame circle metric as $ds_{A,S}^2=ds_{9,S}^2+\ell_s^2e^{2\rho}dy^2$, with $y\sim y+2\pi$. The shifted dilaton is $\phi_9=\Phi-\rho/2$. At a fixed background, $g_{9,S}=e^{4\phi_9/7}g_{9,E}$, and $g_{A,E}=e^{-\Phi/2}g_{A,S}$. Thus in the local ten-dimensional Einstein metric the noncompact line element is $A^2ds_{9,E}^2$ and the proper circle radius is $B$, with

$$A=e^{2\phi_9/7-\Phi/4},\qquad B=\ell_s e^{\rho-\Phi/4},\qquad A^7B=\ell_s.\tag{10.17a}$$

The last identity uses $2\Phi=2\phi_9+\rho$. A canonically normalized ten-dimensional scalar fluctuation has local Fourier expansion $\delta\phi=\sum_n(2\pi B)^{-1/2}\chi_n(x)e^{iny}$, with $\chi_{-n}=\chi_n^*$ for a real field. Compact integration of the Einstein kinetic term gives $\kappa_{9,\mathrm{loc}}^2=\kappa_A^2/(2\pi B)$. At a local cubic vertex the normalized mode product gives $(2\pi B)^{-1/2}$ after integration; an exchange has two such factors. Charge conservation gives the Kronecker constraint with no extra factor for the distinct initial $+1,-1$ states. The final identical-particle factor is included in the rate, not in the amplitude. The nine-dimensional local kinetic coefficient is one, and conversion to $g_{9,E}$ multiplies the kinetic action by $A^7$; the canonical fields in that metric are $A^{7/2}\chi_n$. The coupling in the $g_{9,E}$ normalization is therefore

$$\kappa_{9,E}^2=A^{-7}\kappa_{9,\mathrm{loc}}^2=\frac{\kappa_A^2}{2\pi A^7B}=\frac{\kappa_A^2}{2\pi\ell_s}=\kappa_9^2.\tag{10.17b}$$

Equivalently the four-point invariant amplitude has mass dimension $4-9=-5$, hence scales by $A^{-5}$ when $s_E=A^2s_{\rm loc}$; the gamma arguments remain unchanged if $\alpha'_E=\alpha'_{\rm loc}/A^2$. The local Einstein string slope is $\alpha'_{\rm loc}=e^{-\Phi/2}\alpha'$, so $\alpha'_E=e^{-4\phi_9/7}\alpha'$, consistent with (8.16)--(8.17). The gravitational coupling is fixed by the kinetic term, not by an arbitrary replacement of symbols. This computation matches the reference normalization of (10.16) to the book's constant nine-dimensional Einstein coupling; it still uses the reference string form factor and external dilaton polarization. The tree amplitude and its rate have no extra circle-volume or Weyl multiplier once expressed in these variables.

## 10.5.2 Exclusive rate and stress-energy balance

For two distinct incoming charge signs the Lorentz invariant rate coefficient at threshold is $\sigma v_{\rm rel}=(4E_1E_2)^{-1}\int d\Phi_2|\mathcal M|^2/2!$, with the final identical-particle factor. This convention is precisely the one in the event law of Section 8.8.2. Section 5.6.4's nine-dimensional phase-space calculation for massless outgoing particles gives $\Phi_2(4M^2)=M^5/(2A72\pi^3)$. Therefore

$$k_{\phi\bar\phi\to\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}^{(\mathsf Z_{\mathbb N})}=\frac{81\kappa_9^4 M^7}{24576\pi^3}|F(x)|^2.\tag{10.18}$$

Using the analytic unitarity theorem [AR1–AR2] for the conventional supersymmetric benchmark, the same exclusive channel also fixes a contribution to the absorptive part of its forward elastic amplitude. In the threshold limit its two-body physical cut is

$$2\operatorname{Im}\mathcal M_{1,{\rm fwd}}\big|_{\phi_{\mathsf Z_{\mathbb N}}\phi_{\mathsf Z_{\mathbb N}}}=\frac12\Phi_2(4M^2)|9\kappa_9^2M^2F(x)|^2=\frac{81\kappa_9^4 M^9}{6144\pi^3}|F(x)|^2.$$

This is one specific contribution to a string cut, evaluated from a physical tree amplitude and the positive on-shell phase space. The external Cutkosky theorem is essential: no torus integral or other channels have been computed. It is not a direct worldsheet derivation of the complete absorptive part.

The units of $k^{(\mathsf Z_{\mathbb N})}$ are length to the seventh power since $[\kappa_9^2]=L^7$. This is an exclusive tree-level, zero-velocity-limit contribution, for a specified initial polarization, not a thermal average over all species or a total cross section. The charge-neutrality selection rule and the sphere amplitude provide microscopic input to one channel of the rate equation. Summing over all polarization and final-state species, including production of other massive strings and finite-velocity distributions, requires additional amplitudes. A cosmic long-string reconnection probability [AR8] is a different observable from this particle rate. No microscopic rate for the neutral effective law D has been computed.

For a nonrelativistic species at fixed scalar backgrounds, its gas energy density is $U_i=M_i n_i$. With the event rate $R_i=k_i n_i^2/4$, the removed rest energy per event is $2M_i$. Model the neutral massless products as a freely streaming isotropic gas in eight spatial dimensions, with energy density $u$ and pressure $u/8$. The homogeneous continuity equations are

$$\dot U_i+8HU_i=-2M_iR_i+n_i\dot M_i,\qquad \dot u+9Hu=\sum_i2M_iR_i.\tag{10.19}$$

The annihilation source cancels in the sum, as required by energy conservation. The $n_i\dot M_i$ term is energy exchange with the scalar backgrounds, not energy creation: the scalar equations from the mass-dependent worldline action have forces $-\partial_a U$ in canonical field coordinates, so their energy continuity has the opposite $-\sum_i n_i\dot M_i$ term. For fixed backgrounds the exact radiation solution is $a^{-9}(t)[a^9(t_{\mathsf Z_{\mathbb N}})u(t_{\mathsf Z_{\mathbb N}})+\int_{t_{\mathsf Z_{\mathbb N}}}^t a^9(s)\sum_i2M_i R_i(s)\,ds]$. Inverse reactions, relativistic kinetic energy, scattering, and production of massive daughters would require collision terms satisfying the corresponding energy-weighted sum rule. The radiation-only model is restricted to this exclusive annihilation scenario, and is not a general cosmological string Boltzmann solution.


## 10.5.3 The self-dual resonance and a conditional thermal estimate

The derived threshold rate is valid below the first pole only. For a unit KK mode, $x=e^{-2\rho}$; for its dual winding mode $x=e^{2\rho}$. At equal densities the restoring-force minimum is precisely $\rho=\mathsf Z_{\mathbb R}$, where $x=1$ for both channels. Thus the zero-velocity exclusive rate (10.18) provides no finite microscopic rate at the gas equilibrium point. This is a substantive limitation, not merely a measure-zero exception to the gas evolution.

The bare residue can nevertheless be computed without inventing a width. Put $s_{\mathsf Z_{\mathbb N}}=4/\alpha'_E$ and at the pole write $t=-a s_{\mathsf Z_{\mathbb N}}$, $u=-(1-a)s_{\mathsf Z_{\mathbb N}}$, $\mathsf Z_{\mathbb R}<a<1$. The gamma recurrence gives the product of the two crossed factors $a(1-a)$ at $s=s_{\mathsf Z_{\mathbb N}}$, since $\Gamma(1+a)=a\Gamma(a)$ and $\Gamma(2-a)=(1-a)\Gamma(1-a)$. Also $\Gamma(1-s/s_{\mathsf Z_{\mathbb N}})/\Gamma(1+s/s_{\mathsf Z_{\mathbb N}})\sim s_{\mathsf Z_{\mathbb N}}/(s_{\mathsf Z_{\mathbb N}}-s)$. Multiplying the field-theory pole sum gives the following exact bare residue:

$$\lim_{s\to s_{\mathsf Z_{\mathbb N}}}(s_{\mathsf Z_{\mathbb N}}-s)\mathcal M=\kappa_9^2s_{\mathsf Z_{\mathbb N}}^2(1-a+a^2)^2.\tag{10.19a}$$

The entire polynomial $1-a+a^2$ in (10.19a) is squared. At the self-dual threshold $s_{\mathsf Z_{\mathbb N}}=4M^2$, $a=1/2$, the residue equals $9\kappa_9^2M^4$, consistently with $\lim_{x\to1}(1-x)F(x)=1/4$. For neutral external massless dilatons, $a=(1-z)/2$ with $z=\cos\theta$; the angular polynomial is $(3+z^2)^2/16$. In nine spacetime dimensions the zonal harmonics on the seven-sphere have Gegenbauer parameter $3$. Using $C_2^3(z)=24z^2-3$, $C_4^3(z)=23Az^4-11Az^2+6$, the polynomial has expansion

$$\frac{(3+z^2)^2}{16}=\frac{783}{127A}+\frac{13}{768}C_2^3(z)+\frac{1}{383A}C_4^3(z).\tag{10.19b}$$

The positive coefficients are a finite first-pole partial-wave check for this external channel. They are not a complete count of the degenerate massive multiplet or its decay channels. For fixed nonzero incoming spatial momentum $p$ at the bare self-dual threshold, $s=4(M^2+p^2)$ and $s-s_{\mathsf Z_{\mathbb N}}=4p^2$. The full charged invariants vary smoothly with the outgoing direction near $p=\mathsf Z_{\operatorname{Vec}}$; their limiting value is $t=u=-2M^2$. The leading bare rate kernel is $k(p)\sim K M^4/(16p^4)$ with $K=81\kappa_9^4M^7/(24576\pi^3)$, obtained by keeping the smooth threshold flux and phase space in (10.18). The relative Maxwell distribution for two equal nonrelativistic masses at temperature $T$ (energy units) is proportional to $p^7\exp[-p^2/(MT)]dp$ in eight spatial dimensions. Its normalization cancels in the moment ratio. For $T>\mathsf Z_{\mathbb R}$ the leading bare kernel is locally integrable: the measure gives $p^3dp$ near zero. The ratio of gamma integrals is

$$\left\langle p^{-4}\right\rangle_{\rm MB}=\frac{\Gamma(2)}{\Gamma(4)(MT)^2}=\frac1{6(MT)^2},\qquad \langle k\rangle_{\rm leading\ bare}=\frac{K M^2}{96T^2}.\tag{10.19c}$$

This is a leading threshold asymptotic of a **bare, local-pole approximation**, not the average of the full tree amplitude over an unbounded distribution: higher massive poles at nonzero momentum cannot be squared and integrated without a resonance treatment. One can impose $p<p_c\ll M$, with $\sqrt{MT}\ll p_c$, in which case the error from replacing the truncated leading moment by the full Gaussian moment is exponentially small in $p_c^2/(MT)$. The local expansion is valid for $T\ll M$ and a nonrelativistic dilute gas. It is not a zero-temperature rate. The integral from $\mathsf Z_{\mathbb R}$ to $p_b$ in that leading model is bounded by $p_b^4/4$ before dividing by the moment normalization, hence the relative contribution below $p_b\ll\sqrt{MT}$ is $O((p_b^2/(MT))^2)$.

The interacting first level requires a mass-shift and width matrix on the degenerate intermediate physical states. In a basis of physical states a dressed exchange is schematically $g_f^\dagger[(s-s_{\mathsf Z_{\mathbb N}})I-\Sigma(s)]^{-1}g_i$. Its imaginary self-energy is fixed by sums over open physical channels through the analytic string unitarity theorem, while real parts require a renormalized loop computation [AR13]. A single isolated pole with $\Sigma\simeq\Delta-i m_R\Gamma$ would replace $(s-s_{\mathsf Z_{\mathbb N}})^{-2}$ in the squared amplitude by $[(s-s_{\mathsf Z_{\mathbb N}}-\Delta)^2+m_R^2\Gamma^2]^{-1}$. This illustration is not a derived single-pole approximation to the degenerate string level. If $\Delta$ is positive a pole can enter the integration region; the bare thermal estimate then cannot be promoted to an interacting rate merely because the unshifted integral is finite. A hierarchy $|\Delta|,m_R\Gamma\ll MT\ll M^2$ is necessary for a small resonance region relative to thermal momentum; quantitative control also requires the actual residue and width matrix and all relevant channels. No complete self-energy matrix is determined by the one four-dilaton amplitude. Section 11.3 extracts the partial neutral two-dilaton absorptive operator from the neutral angular residue and proves a nonuniform shifted-pole limit. The inclusive thermal coefficient and the rate at the interacting self-dual equilibrium remain unresolved.

# 10.6 Joint moduli: an explicit restricted obstruction

The two-derivative nine-dimensional Einstein action (8.17) has canonical fields $\varphi=\rho/\kappa_9$ and $\chi=2\phi_9/(\sqrt7\kappa_9)$. The neutral D potential depends only on $\rho$ and has a flat dilaton valley. With fixed populations the positive gas energy has the form $U=e^{2\phi_9/7}F(\rho)$, $F(\rho)>\mathsf Z_{\mathbb R}$ if at least one population is nonzero. More generally include a finite family of nonnegative smooth sources $e^{a_j\phi_9}F_j(\rho)$ with $a_j>\mathsf Z_{\mathbb R}$, $F_j\ge\mathsf Z_{\mathbb R}$. Let $V_{\mathsf Z_{\mathbb N}}(\rho)$ denote any independent dilaton-flat potential (including D). Then

$$\partial_{\phi_9}\left(V_{\mathsf Z_{\mathbb N}}+\sum_j e^{a_j\phi_9}F_j\right)=\sum_j a_j e^{a_j\phi_9}F_j.\tag{10.20}$$

**Proposition 10.3 (same-sign source obstruction).** At any finite field point where at least one admitted positive source is nonzero, the potential above has no joint stationary point. If all sources vanish at a finite point, their dilaton derivative and dilaton curvature vanish there; smooth nonnegative $F_j$ also have zero first radius derivative at a zero. Thus the Hessian retains a dilaton null direction. No nondegenerate two-scalar minimum exists within this class.

*Proof.* Each summand in (10.20) is nonnegative and one is strictly positive in the first case. In the second case direct differentiation gives zero dilaton row and column in the Hessian. The positive kinetic normalization preserves the null direction and the stationarity condition. $\square$

For the actual gas plus D the source is strictly positive at any finite radius if either population is present. Radiation with field-independent energy cannot compensate the dilaton derivative; it gravitates and redshifts, but supplies no negative scalar force. With gas absent, D still leaves $\chi$ massless. In a flat, unmodified supersymmetric circle family even a nonzero constant vacuum energy would curve the background; preserving the family requires both $V=\mathsf Z_{\mathbb R}$ and all first derivatives to vanish everywhere. A nonzero D curvature is incompatible with that requirement. This proves a no-go for the admitted ingredients, not for all string compactifications.

For comparison, a deliberately hypothetical pair of opposite-slope positive exponential sources, $A e^{a\phi_9}+B e^{-b\phi_9}$ with $A,B,a,b>\mathsf Z_{\mathbb R}$, has a dilaton extremum at $\phi_9=\log(bB/(aA))/(a+b)$ and positive second derivative there. The value of that potential is positive, so a Minkowski vacuum would additionally require a compensating energy term and its microscopic consistency. This algebra illustrates precisely what is absent from the same-sign model. It is not a flux or supersymmetry-breaking compactification: no such ingredients have been constructed on the single supersymmetric circle, and no mechanism deriving the shape of D has been demonstrated. The original vacuum-selection stipulation S and D remain independent assumptions.


## 10.6.1 Genus scaling and a necessary competing-source condition

For constant radius and shifted dilaton, a connected closed orientable worldsheet vacuum contribution at genus $g$ has the constant-dilaton weight $e^{(2g-2)\Phi}$. Assume a local nine-dimensional potential density in the string frame, with all radius-dependent determinants and compact volume factors absorbed into a function of $\rho$ independent of the constant dilaton. The nine-dimensional Einstein volume factor is $e^{18\phi_9/7}$. Since $\Phi=\phi_9+\rho/2$, the resulting Einstein-frame potential has the form

$$V_g=e^{a_g\phi_9}F_g(\rho),\qquad a_g=2g+\tfrac47>\mathsf Z_{\mathbb R}\quad(g\ge\mathsf Z_{\mathbb N}).\tag{10.20a}$$

This statement concerns a local vacuum energy term in a fixed genus expansion, not arbitrary derivative terms or spacetime loop corrections with independently specified cutoffs. The unbroken supersymmetric circle benchmark has vanishing vacuum energy, so its coefficients cannot be inserted as positive nonzero stabilization sources. If all nonzero contributions in a finite truncation have the same nonnegative sign, Proposition 10.3 excludes a finite joint minimum. Negative coefficients or other dilaton dependence are therefore necessary to escape that argument; a sign change is not sufficient to produce a stable or controlled vacuum.

**Proposition 10.5 (finite-genus Minkowski obstruction and conditional escape).** At fixed radius a sum of two distinct exponentials $Ae^{a\phi_9}+Be^{b\phi_9}$ with nonzero real $A,B$ and $a\ne b$ cannot simultaneously vanish and have zero dilaton derivative at finite $\phi_9$. For three equally spaced positive exponents $a,a+2,a+4$, a sum $e^{a\phi_9}(A+Bz+Cz^2)$ with $z=e^{2\phi_9}$ and $A,C>\mathsf Z_{\mathbb R}$ has a zero stationary point if and only if $B=-2\sqrt{AC}$, with $z_*=\sqrt{A/C}$. Its dilaton second derivative is strictly positive there.

*Proof.* For two terms set $X=Ae^{a\phi_9}$, $Y=Be^{b\phi_9}$. The equations are $X+Y=\mathsf Z_{\mathbb R}$, $aX+bY=\mathsf Z_{\mathbb R}$. The determinant $b-a$ is nonzero so $X=Y=\mathsf Z_{\mathbb R}$, impossible with the stated assumptions. For three terms, $V=\mathsf Z_{\mathbb R}$ implies $P(z)=\mathsf Z_{\mathbb R}$ for $P=A+Bz+Cz^2$. Differentiating gives $V'=e^{a\phi_9}(aP+2zP')$, so stationarity implies $P'=\mathsf Z_{\mathbb R}$ as $z>\mathsf Z_{\mathbb R}$. The polynomial must be $C(z-z_*)^2$. Comparing coefficients gives the claimed relations, and $V''=8C e^{a\phi_9}z_*^2>\mathsf Z_{\mathbb R}$. $\square$

A conditional duality-even EFT example is $A(\rho)=A_{\mathsf Z_{\mathbb N}}+\lambda(\cosh(b\rho)-1)$, with $A_{\mathsf Z_{\mathbb N}},C,\lambda>\mathsf Z_{\mathbb R}$, $b\ne\mathsf Z_{\mathbb R}$, and $B=-2\sqrt{A_{\mathsf Z_{\mathbb N}}C}$. The potential is nonnegative, with joint zero at $\rho=\mathsf Z_{\mathbb R}$, $z=\sqrt{A_{\mathsf Z_{\mathbb N}}/C}$. The mixed Hessian vanishes there. The canonical fields of Section 8.8 give masses

$$m_\rho^2=\kappa_9^2e^{a\phi_*}\lambda b^2,\qquad m_\chi^2=14\kappa_9^2 C e^{a\phi_*}z_*^2.\tag{10.20b}$$

Here $\chi=2\phi_9/(\sqrt7\kappa_9)$; the second expression follows by multiplying $V''$ by $7\kappa_9^2/4$. At the zero-energy stationary point both scalar directions have positive mass and the flat Einstein background is a solution of this local classical action. The potential is an explicitly stipulated example outside the sign class of Proposition 10.3, not a derived string compactification. For the genus exponents take $a=4/7$; weak coupling would require $z_*\ll1$ (at bounded radius), hence a hierarchy $A_{\mathsf Z_{\mathbb N}}\ll C$ and a tuned negative intermediate coefficient. The individual contributions at the stationary point are comparable, so genus counting alone does not establish perturbative control. Higher genera must be bounded relative to the Hessian and vacuum-energy tuning, and a concrete background with these coefficients must satisfy the worldsheet and quantum consistency gates. No such background is specified by the example. In particular the example does not derive the exact shape or scale of D; it only identifies a necessary sign/scale pattern and a mathematical joint-stability test for candidate potentials.

# 10.7 An end-to-end continuum witness for a string amplitude

In the normalization of Section 1.7, consider one ordered bosonic scalar beta-function factor at the pole-free analytically continued point $a=b=1/2$. The observable is $O=B(1/2,1/2)$, not a cross section or a Lorentzian absorptive part. From the integral definition $B(a,b)=\int_{\mathsf Z_{\mathbb N}}^1 x^{a-1}(1-x)^{b-1}dx$, substitute $x=t^2/(1+t^2)$ to obtain $B(1/2,1/2)=2\int_{\mathsf Z_{\mathbb N}}^\infty dt/(1+t^2)$. The inverse substitution $t\mapsto1/t$ maps the interval $[1,\infty)$ to $[\mathsf Z_{\mathbb R},1]$, hence

$$O=4\int_{\mathsf Z_{\mathbb N}}^1\frac{dt}{1+t^2}.\tag{10.21}$$

This step identifies the analytic string observable with a rational integrand on a compact interval. For a positive integer $N$, finite geometric division gives $1/(1+t^2)=\sum_{j=\mathsf Z_{\mathbb N}}^{N-1}(-1)^j t^{2j}+(-1)^N t^{2N}/(1+t^2)$. Integration yields the exact rational partial sum and one-sided enclosure

$$S_N=4\sum_{j=\mathsf Z_{\mathbb N}}^{N-1}\frac{(-1)^j}{2j+1},\qquad \mathsf Z_{\mathbb R}\le(-1)^N(O-S_N)\le\frac4{2N+1}.\tag{10.22}$$

The remainder sign follows from $1+t^2>\mathsf Z_{\mathbb R}$ and its magnitude from $1/(1+t^2)\le1$ on the entire interval. The width tends to zero as $N\to\infty$. This is a continuum bound proven for every admitted partition size, not an inference from the sampled integrals.

**Proposition 10.4 (scoped amplitude certificate).** For a claim whose scope is exactly the ordered beta factor (10.21) at $a=b=1/2$, the following checker is sound: parse each rational using WST1, independently recompute $S_N$ and the one-sided rational endpoints of (10.22), and require equality of the submitted endpoints and the declared scope. If $N$ is positive and within the checker's resource bound, the accepted interval contains the exact continuum amplitude factor.

*Proof.* Equations (10.21)–(10.22) identify the observable and enclose it for every $N>\mathsf Z_{\mathbb N}$. The parser guarantees exact reduced rational values in the specified decoded carrier. The finite sum and endpoints are recomputed, so an accepted record has exactly the proved endpoints. Failure of the format, scope or bound comparison rejects the supplied certificate, not the mathematical existence of the amplitude. $\square$

The concrete claim and evidence use Section 1.1.5's structures. The full JSON record accompanies the text in `verification/amplitude_witness.json` and is generated by the checker, not by rounding a floating-point beta function. Its fields have the following meanings:

| Field | Content |
|---|---|
| Gamma | Ordered bosonic scalar beta factor, a=b=1/2, Euclidean integral, dimensionless |
| C | O lies between the two exact rational endpoints |
| k, s | Conditional bound; fixed pole-free amplitude point |
| m | Geometric-remainder-beta-v1 |
| d | N, WST1 lower and upper rational records |
| v | `verify_capstone.py`, rule `check_amplitude` |
| Replay | Canonical parse, finite rational sum and exact endpoint comparison |

The production example uses $N=128$ and interval width $4/257$. Increasing $N$ is an explicit precision cost; the finite cap is an engineering policy, not a limitation of the theorem. The rule does not need a numerical value of $\pi$; the test harness independently compares the resulting interval with a high-precision beta-function value as a sanity check. Wrong scope, malformed signed zero, altered endpoints, extra fields, and nonpositive or out-of-policy $N$ do not gain acceptance. The analytical substitution and remainder proof are part of the method's trusted mathematical rule, not themselves mechanically proved by Python. This closes one full continuum witness pipeline for a string amplitude factor. It does not certify the other momentum channels, a pole prescription, an interaction S-matrix, or every continuum judgment.

# 10.8 Additional duality and tachyon coverage

## 10.8.1 AdS/CFT: an independent scale check

The standard Maldacena correspondence [AR9] relates Type IIB on $AdS_5\times S^5$ with $N$ units of five-form flux to four-dimensional $\mathcal N=4$ super-Yang–Mills. It is not the circle T-duality of Chapter 7. For $N$ coincident D3-branes, the conventional supergravity normalization gives $L^4=4\pi g_sN\alpha'^2$, with $g_{YM}^2=4\pi g_s$. The near-horizon scale $L^4/\alpha'^2=\lambda_{\rm tH}$ is thus the 't Hooft coupling. Large $\lambda_{\rm tH}$ suppresses curvature corrections while $g_s=\lambda_{\rm tH}/(4\pi N)$ is small at sufficiently large $N$. For example $N=A^5$, $\lambda_{\rm tH}=9A$ gives $L/\ell_s=\sqrt A$ and $g_s=1/(399A\pi)$. These are regime comparisons, not a proof of the duality.

A free scalar in the Poincare patch of $AdS_{d+1}$ has near-boundary modes $z^\Delta$. With metric $L^2z^{-2}(dz^2+\eta_{ij}dx^idx^j)$, the zero-boundary-momentum part of the wave operator is $L^{-2}(z^2\partial_z^2-(d-1)z\partial_z)$. Substitution in $(\Box-m^2)\phi=\mathsf Z_{\mathbb R}$ gives

$$\Delta(\Delta-d)=m^2L^2,\qquad \Delta_\pm=d/2\pm\sqrt{d^2/4+m^2L^2}.\tag{10.23}$$

At $d=4$, $m^2=\mathsf Z_{\mathbb R}$ the roots are $\mathsf Z_{\mathbb R}$ and 4; at $m^2L^2=-4$ they coincide at 2, the Breitenlohner–Freedman threshold. The relation is a local wave-equation check of the conventional operator-dimension map, subject to boundary conditions and quantization. It does not prove the full interacting holographic dictionary or furnish a nonperturbative completion of D.

## 10.8.2 Open bosonic tachyon condensation

The open bosonic ground state has $M^2=-1/\alpha'$ as in Chapter 3, so its BRST polarization positivity does not establish stability. A quadratic spacetime fluctuation about the unstable background has $\omega^2=\mathbf k^2-1/\alpha'$; for $|\mathbf k|<1/\sqrt{\alpha'}$ its solutions grow or decay exponentially, not as stable oscillators. In conventional open string field theory the action on a fixed closed background includes a cubic star-product interaction and the kinetic BRST operator. With an overall conventional open-string coupling suppressed, its equation is $Q\Psi+\Psi*\Psi=\mathsf Z_{\operatorname{Vec}}$ at ghost number two. Around a classical solution $\Psi_*$ the differential on a homogeneous fluctuation is $Q_*X=QX+\Psi_* *X-(-1)^{g(X)}X*\Psi_*$. Using the graded derivation rule and associativity gives $Q_*^2X=[Q\Psi_*+\Psi_* *\Psi_*,X]_{\rm graded}=\mathsf Z_{\operatorname{Vec}}$. Thus a consistent new background needs an actual solution, not merely a shift of a tachyonic mass.

For a single-mode truncation with potential relative to the unstable point $V(t)=-a t^2/2+b t^3/3$, $a,b>\mathsf Z_{\mathbb R}$, the nonzero stationary point is $t=a/b$, with $V''=a$ and $V=-a^3/(6b^2)$. This simple algebra does not determine $a,b$ or the brane tension. The standard tachyon-vacuum interpretation is that the brane energy is canceled and open-string excitations disappear at the full vacuum; Sen and Zwiebach [ARA] computed the potential with level truncation. The full star-algebra solution, its energy and trivial fluctuation cohomology are not proved by the one-mode example. Section 11.5 computes the conventional analytic solution and its homotopy on the admitted wedge-state domain. Nor does it remove the distinct closed bosonic tachyon. The witness record of this result must bind the actual solution and fluctuation domain before asserting trivial cohomology.

# 10.9 Verification scope and research closure conditions

The two supplementary executable suites check the exact zero-mode ranks and dimensions using finite rational matrices, the transverse projector, tensor/cut identities on sample finite complexes, the constant-curvature contraction, the genus-two lattice block on bounded numerical domains (not its full path integral), the annihilation coefficient and energy-source algebra, the same-sign obstruction algebra, and the amplitude record with negative cases. The second suite checks the Weyl consistency coefficient algebra, circle-frame normalization, first-pole partial waves, thermal moment and competing-source Hessian. The mathematical proofs and their explicit assumptions, rather than the sampled tests, justify the general statements. The reference Lean sources are not claimed as compiled unless the compiler output establishes that fact. In particular the supplied standalone grammar kernel is source only in an environment without Lean. The evidence record in Section 10.7 accepts a conditional amplitude bound, not a physical measurement or a derivation of a new force.

The scalar coefficient reconstruction uses the local Weyl consistency relation, not a direct two-loop scalar diagram evaluation. The compact normalization is fixed by the nine-dimensional Einstein kinetic terms. The first-pole residue and the bare threshold thermal moment are not a dressed or inclusive rate. The signed competing-source example is an EFT consistency test only. The remaining conditions for an independent interacting witness theory are a microscopic origin of D or a justified replacement, compatible string interaction vertices and quantum consistency, and distinct empirical consequences. The analytic contour and global measure proofs of existing string theory remain reference inputs. The general two-loop sigma-model computation, inclusive thermal annihilation rates, joint stabilization outside the class of Proposition 10.3, and machine compilation of the formal kernel remain separate tasks. Chapter 11 develops compositional evidence, a partial absorptive matrix, a control-region obstruction and the algebraic tree-level SFT Ward identity. These do not discharge the remaining independent physical-law or global analytic requirements. The scope is not enlarged by a successful finite test.

# 10.10 References

- [10R1] R. Pius and A. Sen, *Cutkosky rules for superstring field theory*, JHEP 10 (2016) 024, arXiv:1604.01783; erratum JHEP 09 (2018) 122. DOI: 10.1007/JHEP10(2016)024.
- [10R2] A. Sen, *Unitarity of superstring field theory*, JHEP 12 (2016) 115. DOI: 10.1007/JHEP12(2016)115.
- [10R3] O. Bergman and B. Zwiebach, *The dilaton theorem and closed string backgrounds*, Nucl. Phys. B 441 (1995) 76–118, arXiv:hep-th/9411047.
- [10R4] R. Bonezzi, T. Codina and O. Hohm, *Beta functions for the duality-invariant sigma model*, JHEP 10 (2021) 192. DOI: 10.1007/JHEP10(2021)192.
- [10R5] R. R. Metsaev and A. A. Tseytlin, *Two-loop beta-function for the generalized bosonic sigma model*, Phys. Lett. B 191 (1987) 354–362. DOI: 10.1016/0370-2693(87)90622-8.
- [10R6] E. D'Hoker and D. H. Phong, *Two-Loop Superstrings IV, The Cosmological Constant and Modular Forms*, arXiv:hep-th/0111040.
- [10R7] T. Okuda and J. Penedones, *String scattering in flat space and a scaling limit of Yang-Mills correlators*, Eq. (3.1), Phys. Rev. D 83 (2011) 086001. DOI: 10.1103/PhysRevD.83.086001. The field-theory coefficient uses $\kappa^2=8\pi G$.
- [10R8] M. G. Jackson, N. T. Jones and J. Polchinski, *Collisions of cosmic F- and D-strings*, JHEP 10 (2005) 013. DOI: 10.1088/1126-6708/2005/10/013.
- [10R9] J. Maldacena, *The large N limit of superconformal field theories and supergravity*, Adv. Theor. Math. Phys. 2 (1998) 231–252. DOI: 10.4310/ATMP.1998.v2.n2.a1.
- [10R10] A. Sen and B. Zwiebach, *Tachyon condensation in string field theory*, JHEP 03 (2000) 002, arXiv:hep-th/9912249.

- [10R11] G. Curci and G. Paffuti, *Consistency between the string background field equation of motion and the vanishing of the conformal anomaly*, Nucl. Phys. B 286 (1987) 399–408.
- [10R12] H. Osborn, *Weyl consistency conditions and a local renormalization group equation for general renormalizable field theories*, Nucl. Phys. B 363 (1991) 486–526; section on nonlinear sigma models.
- [10R13] A. Sen, *One loop mass renormalization of unstable particles in superstring theory*, JHEP 11 (2016) 050. DOI: 10.1007/JHEP11(2016)050.
