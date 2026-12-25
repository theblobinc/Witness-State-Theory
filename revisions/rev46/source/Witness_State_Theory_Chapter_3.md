---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 3: The free relativistic string"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Worldsheet foundations.** Classical embeddings, auxiliary geometry, oscillator reconstruction, covariant and lightcone quantization, boundary sectors, ghost algebras, BRST cohomology, string fields, spectral certification and recurrence.

**Scope.** Chapters 1 and 2 supply the mathematical profiles. The physical baseline is the flat free bosonic string; neither its tachyon nor its critical dimension is removed by changing the numeral representation. Physical hypotheses are distinguished from transport theorems and established string results. We use $\hbar=c_{\rm light}=1$, mostly-plus target signature, and $T=1/(2\pi\alpha\prime)$ with $\alpha\prime>\mathsf Z_{\mathbb R}$. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

**Notation and scope.** Chapter 1, §1.1.3 supplies the normative carrier-indexed neutral vocabulary. $\mathsf Z_X$ is the additive identity in declared carrier $X$; $\mathsf Z_{\mathrm{Op}}$ is the zero map on the declared source, target and grade, $\mathsf Z_V$ the zero vector in the declared state or component space, and $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$ and $\mathsf Z_{\mathrm{Dist}}$ identify their respective field, tensor, form and distribution spaces. Decoded constants and external equation identifiers are not serialized witness tokens. The compatibility theorems and physical hypotheses have distinct evidential status.

# 3.1 Classical string

## 3.1.1 Worldsheet objects and the witness contract

A particle history is a map from an oriented interval. A string history is a map $X:\Sigma\to M$ from an oriented two-dimensional worldsheet to a target spacetime with metric $G$. Locally write $\xi=(\tau,\sigma)$, where the temporal parameter precedes the spatial parameter. This ordering specifies a chart, not a change to the rank of either metric. Target coordinates are $X^{\rm t},X^{\rm s_1},\ldots$; when conventional tensor indices are used, the first temporal component may equivalently be written $X^{\mathsf Z_{\mathbb N}}$. The superscript is an external index convention. Worldsheet time, target time, a physical clock and the ordinal of a witness replay are different objects.

For a closed string the spatial slice is $S^1$, with $\sigma\sim\sigma+2\pi$. An open string has ordered ends $A,B$ on an interval of length $\pi$ in our reference chart. Its endpoints have coordinate values $\sigma_A=\mathsf Z_{\mathbb R}$ and $\sigma_B=\pi$. The seam of a periodic chart is not an actual boundary. The time evolution of the open interval yields a strip, while the time evolution of the circle yields a cylinder. Neither construction identifies the initial and final time slices. The orientation of the strip induces opposite orientations on its two spatial edges.

| Geometric carrier | Data required for replay | Not to be identified with |
|---|---|---|
| Open interval | Ordered endpoints, boundary conditions and embedding | A closed loop with one erased point |
| Circle | Period, orientation and chart transition | A physical cut at the chart origin |
| Strip | Two spatial edges and time-slice data | A periodic time direction |
| Cylinder | Periodic space, separate initial and final slices | A torus |
| Target brane | Tangent and normal conditions, endpoint sector | A missing target dimension |

The six-component witness of Chapter 1 is supplemented by the canonical, recurrent and evidential layers. For a worldsheet let

$$\begin{aligned}
W_\Sigma&=(\mathcal D, x,A,\sim,O,\Pi),\\
x&=(X,h,\mathcal B,\mathcal S),\qquad \mathfrak W_\Sigma=(W_\Sigma,\widetilde W_\Sigma,\mathcal E_\Sigma).
\end{aligned}\tag{3.1}$$

Here $h$ is an independent worldsheet metric when the Polyakov formulation is used, $\mathcal B$ contains boundary and gluing data, and $\mathcal S$ specifies the classical or quantum carrier, including normal ordering, mode lattice and pairing when applicable. The domain includes topology, orientation, target background, coordinate charts, regularity, tension and branch. Admissibility is contextual: an off-shell embedding in an action integral is not invalid merely because it fails a classical Euler equation. A purported on-shell solution must satisfy that equation. The equivalence relation may be a chart transformation, a gauge orbit, a null-state quotient or a chain equivalence; the type is part of the witness. Evidence includes proofs, explicit preimages, regulator bounds or computations with declared scope. The recurrence record is neither the physical embedding nor a proof of its truth.

| Pillar of [C1,C3] | Requirement on the string calculation |
|---|---|
| Syntax of Evidence | Distinguish maps, fields, mode grades, tensors, distributions, chain maps and relations. |
| Pragmatics of Authority | Declare the gauge, causal branch, sector, regularization and assumptions of the claimed result. |
| Semiotics of Replay | Retain chart maps, mode extraction, inverse or preimage, boundary flux, pairing, and normalization. |
| Metaphysics of Non-Collapse | Distinguish neutral constraint, null norm, missing mode, empty sector, invalid gauge chart and unknown evidence. |

The non-collapse axiom does not prohibit gauge reduction. Rather, it forbids an unrecorded change of equivalence type or loss of data necessary for the chosen observable. The evidence-gap axiom prevents repeated observation of a numerical identity from establishing a universal operator identity. Layered verification requires all four checks; no single digest or matching spectrum establishes physical equivalence. These are mathematical adaptations of the contract, not assertions that its software authority mechanism governs nature.

### 3.1.1.1 Arithmetic profiles and mode addresses

We use the zero-free digit alphabet of Chapter 1 and [C4,C5] with $B$ digits of values $1,\ldots,B$ and valuation $\operatorname{val}_B$. For an integer mode $n$, use the tagged representation

$$\mathcal I(n)=\begin{cases}\mathrm{REF}_{\mathbb Z},&n=\mathsf Z_{\mathbb Z},\\ (+,\operatorname{word}_B(n)),&n>\mathsf Z_{\mathbb Z},\\ (-,\operatorname{word}_B(-n)),&n<\mathsf Z_{\mathbb Z}.\end{cases}\tag{3.2}$$

This is a bijection from the signed integer lattice to its canonical tagged words. `REF` is an occupied label, not the empty word, a missing measurement or a vacuum ket. For a one-dimensional array of modes, an optional positive address map is $a(\mathrm{REF})=1$, $a(+n)=2n$, $a(-n)=2n+1$ for strictly positive magnitudes. These addresses are not the mode grades. In base ten with terminal digit A of value ten, the magnitude ten is represented by A, eleven by 11 and one hundred by 9A. A grade $-A$ is `(-,A)`; the reference mode is `REF`. In a shifted lattice $\mathbb Z+1/2$ record the coset and use a signed odd numerator with denominator two. A reference grade is not an element of that coset. Its absence there is a structural fact, not the deletion of a stationary integer mode from a different sector.

For a coefficient ring $K$ the Chapter 1 signed, rational, real and complex profiles give an encoding $E_K:K\to\widehat K$ and decoding $D_K=E_K^{-1}$ onto the image. The physical additive identity is denoted $\mathsf Z_K$ and encoded as $\widehat{\mathsf Z}_K$; on a nonnegative scalar baseline $\beta=1$ its numerical encoding is one. For a signed scalar the canonical sign/magnitude profile is required: a fixed finite translation is not positive for all negative values. Use

$$\widehat u\oplus\widehat v=E_K(D_K\widehat u+D_K\widehat v),\quad \widehat u\otimes\widehat v=E_K(D_K\widehat u\,D_K\widehat v),\quad \widehat u^{\ominus}=E_K(-D_K\widehat u).\tag{3.3}$$

The inverse, conjugation, differentiation and integration maps are transported in the same way, only on their declared domains. For example $\widehat{\partial_a X}=E(\partial_a D\widehat X)$ and $\widehat{\int f}=E(\int D\widehat f)$. This definition does not permit differentiating a discrete numeral word. Continuous coordinates and field values live in their analytic carriers; exact symbolic expressions, approximating enclosures and computable reals have different representations. No finite-word representation of all arbitrary real numbers is claimed. In operator equations the reference-mode labels appear in typed form, as $L_{\mathsf Z_{\mathbb N}}$ and $b_{\mathsf Z_{\mathbb N}}$, so their relation to the reference theory is exact. A typed equation $F=\mathsf Z_V$ asserts equality in the vector carrier; it does not identify that vector with an absent field. In an operator algebra $\mathsf Z_{\mathrm{Op}}$ is the neutral operator and $\mathsf I$ the identity map.

**Proposition 3.1 (transport of worldsheet identities).** If an expression is formed from defined operations on decoded domains, its transported expression has the encoding of the decoded value. This holds also for identities of operators on a common invariant domain and for continuous maps when the topology is transported.

*Proof.* Proceed by induction over the expression tree. At a leaf the inverse laws hold. At an operation $f$ with subexpressions $e_i$, its definition $\widehat f=E_{\rm out}\circ f\circ(D_1,\ldots,D_k)$ cancels the encodings of the children. For a composition of operators the same argument applies to $E Q D$, and for a limit the transported topology makes $E$ a homeomorphism. The latter is not a claim that discrete numeral syntax carries the ordinary real topology without this construction. For an integral or a distribution, the integral or test-function identity must exist in the decoded carrier. This establishes representation preservation, not a new Euler equation. $\square$

## 3.1.2 Nambu–Goto and Polyakov functionals

Write $\gamma_{ab}=G_{\mu\nu}(X)\partial_aX^\mu\partial_bX^\nu$ for the induced metric. The invariant oriented timelike area gives

$$S_{\rm NG}=-T\int_\Sigma d^2\xi\sqrt{-\det\gamma},\qquad S_{\rm P}=-\frac T2\int_\Sigma d^2\xi\sqrt{-h}\,h^{ab}\gamma_{ab} .\tag{3.4}$$

The independent $h_{ab}$ is a nondegenerate Lorentzian metric. Its inverse is not an independent witness unless the inverse condition has been verified. Under a chart change $\gamma$ transforms with two inverse Jacobians, so its determinant transforms with the square of the Jacobian. The measure transforms with the positive magnitude for an orientation-preserving change. Thus the induced area is invariant. For flat target the determinant is

$$-\det\gamma=(\dot X\cdot X')^2-\dot X^2X'^2.\tag{3.5}$$

A straight static open embedding $X^{\rm t}=\tau$, $X^{\rm s_1}=\ell\sigma/\pi$ with fixed other components has induced area density $\ell/\pi$ and rest energy $T\ell$. This checks the dimension of $T$ and identifies the invariant length. Such a static embedding requires compatible boundary forces or endpoint conditions; it is not a free all-Neumann solution with nontrivial static extension.

Variation of $h^{ab}$ gives $\delta\sqrt{-h}=-\frac12\sqrt{-h}h_{ab}\delta h^{ab}$, by the matrix determinant derivative. Set $B=h^{ab}\gamma_{ab}$. Then

$$\delta_hS_{\rm P}=-\frac T2\int_\Sigma\sqrt{-h}\left(\gamma_{ab}-\tfrac12h_{ab}B\right)\delta h^{ab}d^2\xi.\tag{3.6}$$

The stress convention is $T_{ab}=T(\gamma_{ab}-h_{ab}B/2)$. The trace is neutral identically in two dimensions; it provides no independent equation. The traceless auxiliary equation demands $\gamma_{ab}=\lambda h_{ab}$ where $\lambda=B/2$. Writing $h=\det(h_{ab})$ and $\gamma=\det(\gamma_{ab})$ for determinant notation, $\det(\gamma_{ab})=\lambda^2\det(h_{ab})$, so the square root is $|\lambda|\sqrt{-\det(h_{ab})}$, and the Polyakov integrand is $-T\lambda\sqrt{-h}$. The positive branch $\lambda>\mathsf Z_{\mathbb R}$ gives the area action exactly. The negative branch has the opposite sign and at $\lambda=\mathsf Z_{\mathbb R}$ the induced metric cannot be inverted. Equivalence here is between embeddings and admissible auxiliary-metric solutions modulo Weyl scale, not a bijection of all unconstrained pairs $(X,h)$. This also explains why the same auxiliary equation cannot simply be asserted for higher-dimensional branes.

**Encoded variation.** Introduce $\widehat h=E(h)$, $\widehat\gamma=E(\gamma)$, with transported contraction and determinant. The computed witness is $\widehat T_{ab}=E(T(\gamma_{ab}-h_{ab}B/2))$. Its vanishing criterion is $\widehat T_{ab}=\widehat{\mathsf Z}_{\mathrm{Ten}}$. Taking the trace uses a separate contraction operation and always gives the encoded neutral scalar, even off shell. For instance, with $h=\operatorname{diag}(-1,1)$ and $\gamma=\operatorname{diag}(-4,1)$, $B=5$ and the traceless auxiliary tensor is $\operatorname{diag}(-3/2,-3/2)$, before the tension factor. Its trace vanishes but its components do not. The scalar identity and tensor constraint must not be merged.

## 3.1.3 Equations of motion and boundary flux

In flat target vary $X$ at fixed $h$. Integration by parts gives

$$\delta_XS_{\rm P}=T\int_\Sigma d^2\xi\,\partial_a(\sqrt{-h}h^{ab}\partial_bX_\mu)\delta X^\mu-T\int_{\partial\Sigma}d\Sigma_a\,h^{ab}\partial_bX_\mu\delta X^\mu .\tag{3.7}$$

The notation $d\Sigma_a$ absorbs the metric density; on a non-null boundary it is the unit conormal times the invariant boundary measure with the orientation sign. A general curved target replaces the bulk expression divided by $\sqrt{-h}$ by $h^{ab}(\nabla_a\partial_bX^\mu+\Gamma^\mu_{\rho\lambda}\partial_aX^\rho\partial_bX^\lambda)$. This is the harmonic-map equation. No separate claim of a new background equation follows from encoding it. The flux is an oriented covector-density pairing, not the product of a coordinate derivative and an arbitrary unit vector. On the reference strip with $h=\operatorname{diag}(-1,1)$ the spatial flux is $-T\int d\tau[X'\cdot\delta X]_A^B$. Fixed time-slice variations remove the two temporal boundary terms. Closed periodic fields cancel the seam contributions. At a Neumann edge the allowed variations are free and the normal derivative is neutral. At a Dirichlet edge the allowed variation of the fixed target coordinate is neutral. For a brane, the variation is tangent and the normal position is prescribed; the allowed tangential projection of the flux vanishes. A value of a coordinate at a fixed origin is not a missing Dirichlet condition.

For a boundary tangent $t^a$ and conormal $n_a$, $n_at^a=\mathsf Z_{\mathbb R}$. The raised normal is $h^{ab}n_b$ and depends on the metric, not solely on the coordinate equation for the edge. The boundary condition is precisely the nullity of the pairing of $n_a h^{ab}\partial_bX$ with all allowed variations. Thus a boundary witness must record both the variation subspace and the flux; testing the norm of the flux alone would not suffice in an indefinite target. At null boundaries the normalized conormal prescription needs replacement by a density formula, which remains meaningful where the unit normal fails.

## 3.1.4 Internal symmetries and conformal gauge

For an active diffeomorphism generated by $v^a$, $\delta X=\mathcal L_vX=v^a\partial_aX$ and $\delta h=\mathcal L_vh$. Passive chart shifts have the opposite fixed-coordinate sign. Weyl scaling $h_{ab}\mapsto e^{2\omega}h_{ab}$ leaves $\sqrt{-h}h^{ab}$ invariant in rank two. It is an internal symmetry of the classical Polyakov action. On a local Lorentzian conformal chart put $h_{ab}=e^{2\phi}\eta_{ab}$ and fix $\phi$ by Weyl symmetry. Global moduli or singular coordinate domains cannot be discarded by this local argument.

Set $\sigma^\pm=\tau\pm\sigma$, $\partial_\pm=(\partial_\tau\pm\partial_\sigma)/2$. In these coordinates $ds^2=-d\sigma^+d\sigma^-$, $h_{+-}=-1/2$, $h^{+-}=-2$, and $\left|\det\partial(\tau,\sigma)/\partial(\sigma^+,\sigma^-)\right|=1/2$. Thus the unsigned area is $d\tau\,d\sigma=(1/2)d\sigma^+d\sigma^-$. The oriented wedge in the indicated order has a minus sign. The conformal-gauge action and constraints are

$$\begin{aligned}S&=\frac T2\int d\tau d\sigma(\dot X^2-X'^2)=T\int d\sigma^+d\sigma^-\,\partial_+X\cdot\partial_-X,\\
\partial_+\partial_-X&=\mathsf Z_V,\quad T_{++}=T(\partial_+X)^2,\quad T_{--}=T(\partial_-X)^2,\quad T_{+-}=\mathsf Z_{\mathbb R}.
\end{aligned}\tag{3.8}$$

The metric equation requires both chiral stresses to vanish, independently of their conservation. The conservation equations $\partial_-T_{++}=\partial_+T_{--}=\mathsf Z_{\mathbb R}$ follow from the wave equation. Residual transformations $\sigma^\pm\mapsto f_\pm(\sigma^\pm)$ have reciprocal derivative factors canceled by the measure. Closed maps must preserve the periods; open maps must preserve the boundary gluing. Positivity of the derivatives is part of the chosen oriented chart.

The canonical density is $\mathcal P^\mu=T\dot X^\mu$, total momentum is $p^\mu=\int\mathcal P^\mu d\sigma$ and angular momentum is $J^{\mu\nu}=\int(X^\mu\mathcal P^\nu-X^\nu\mathcal P^\mu)d\sigma$. Their time derivatives are boundary fluxes by the wave equation. Periodicity cancels them on a closed spatial slice. A fixed brane preserves only the target translations and rotations that preserve its boundary geometry; a Dirichlet normal momentum need not be a conserved generator of the fixed-brane sector. A gauge change on $\Sigma$ is not a target Lorentz transformation.

### 3.1.4.1 Canonical evolution versus chart replay

For a solution represented on two Cauchy slices the data $Y=(X,\mathcal P)$ evolve by the wave equation. The Hamiltonian in this gauge is $H=\int(\mathcal P^2/(2T)+TX'^2/2)d\sigma$. The physical state also satisfies the residual constraints $\mathcal H_\perp=\mathcal P^2/(2T)+TX'^2/2=\mathsf Z_{\mathbb R}$ and $\mathcal H_\parallel=\mathcal P\cdot X'=\mathsf Z_{\mathbb R}$. A gauge-fixed Hamiltonian generates the coordinate evolution, not automatically an observable target-time energy. Its physical interpretation requires a clock (Section 3.4). The symplectic current is $\omega^a=-T\sqrt{-h}h^{ab}\delta(\partial_bX_\mu)\wedge\delta X^\mu$ at fixed metric. Its divergence is neutral for linearized solutions. The symplectic integral on two slices agrees if boundary flux of $\omega$ vanishes. For fixed Dirichlet or homogeneous Neumann variations this follows directly. Thus the wave evolution gives a symplectic bridge under declared boundary conditions; it is not an isomorphism between arbitrary off-shell slices.

# 3.2 Old covariant quantization

## 3.2.1 Closed string

### 3.2.1.1 Classical modes and exact extraction

In flat uncompactified directions periodicity on a spatial circle of circumference $2\pi$ makes the slopes of the two chiral branches equal. Write

$$\begin{aligned}X^\mu(\tau,\sigma)&=x^\mu+\alpha'p^\mu\tau\\
&\quad+i\sqrt{\alpha'/2}\sum_{n\in\mathbb Z\setminus\{\mathsf Z_{\mathbb Z}\}}\frac1n\left(\alpha_n^\mu e^{-in(\tau+\sigma)}+\widetilde\alpha_n^\mu e^{-in(\tau-\sigma)}\right),\\
\alpha_{\mathsf Z_{\mathbb N}}^\mu&=\widetilde\alpha_{\mathsf Z_{\mathbb N}}^\mu=\sqrt{\alpha'/2}\,p^\mu.
\end{aligned}\tag{3.9}$$

Reality demands $\alpha_{-n}=\alpha_n^*$ and likewise for the tilde sector. The summation domain excludes `REF` only from the inverse-grade factor. The reference oscillator itself remains occupied in the state. Compactification permits unequal chiral slopes, as developed in Chapter 7. The additive constant belongs to $x$; the split of that constant between left and right chiral functions is conventional.

At a chosen time $\tau_*$ the averages give $p=T\int_{\mathsf Z_{\mathbb R}}^{2\pi}\dot X d\sigma$ and $x=(2\pi)^{-1}\int X d\sigma-\alpha'p\tau_*$. The derivatives $\partial_\pm X=\sqrt{\alpha'/2}\sum_n\alpha_n e^{-in\sigma^+}$ or its reflected counterpart yield the coefficient by integrating the corresponding derivative against $e^{in(\tau_*\pm\sigma)}$ and dividing by $2\pi\sqrt{\alpha'/2}$. This includes $n=\mathsf Z_{\mathbb Z}$. The two sequences, reference data and reality relations reconstruct the history. A finite trigonometric polynomial replays exactly. For a general smooth history the Fourier series and its differentiated series converge in the relevant smooth or Sobolev topology; for distributions the equality is tested against smooth periodic functions.

**Proposition 3.2 (mode reconstruction witness).** On the space of smooth periodic initial data with specified reality and common slopes, the mode map with $x,p$ is injective and has an inverse onto the rapidly decreasing nonstationary mode sequences with these relations. Fourier orthogonality extracts each coefficient uniquely, and completeness gives the inverse. Omitting $x$ or the reference momentum fails injectivity: changing a constant position or adding $\alpha'\Delta p\,\tau$ leaves all nonstationary data unchanged. For an $H^s$ field with coefficients $f_n$, truncation at $|n|\le K$ has $H^{s'}$ error squared bounded by $(1+K^2)^{s'-s}\|f\|_{H^s}^2$ for $s'<s$, using the weight ratio on the discarded terms. A bound on the omitted tail is not an assertion that the omitted coefficients are absent. A nonlinear constraint generally requires a stronger closure check than this linear reconstruction bound.

### 3.2.1.2 Canonical brackets and reference-mode completeness

At equal $\tau$ impose $\{X^\mu(\sigma),\mathcal P^\nu(\sigma')\}=\eta^{\mu\nu}\delta_{2\pi}(\sigma-\sigma')$ and neutral same-type brackets. The two waves $W_\pm=\dot X\pm X'=\mathcal P/T\pm X'$ obey

$$\{W_\pm^\mu(\sigma),W_\pm^\nu(\sigma')\}=\pm\frac2T\eta^{\mu\nu}\partial_\sigma\delta_{2\pi}(\sigma-\sigma'),\qquad \{W_+,W_-\}=\mathsf Z_{\mathrm{Dist}}.\tag{3.10}$$

Both cross terms contribute to the same sign because $\partial_{\sigma'}\delta=-\partial_\sigma\delta$. Projecting against the Fourier waves gives $\{\alpha_m^\mu,\alpha_n^\nu\}=-im\eta^{\mu\nu}\delta_{m+n,\mathsf Z_{\mathbb Z}}$ and the same tilde result; the reversed spatial exponent compensates the minus sign for the right wave. Integration of the center and momentum gives $\{x^\mu,p^\nu\}=\eta^{\mu\nu}$, while nonstationary modes commute with the reference canonical variables. The equal-time bracket reconstructed from these relations includes the stationary term $1/(2\pi)$ in $\delta_{2\pi}(u)=(2\pi)^{-1}\sum_{n\in\mathbb Z}e^{inu}$. Leaving it out would return a projected delta and would fail the bracket of the integrated center and momentum.

Quantization gives

$$\begin{aligned}[x^\mu,p^\nu]&=i\eta^{\mu\nu}\mathsf I,\\ [\alpha_m^\mu,\alpha_n^\nu]&=m\eta^{\mu\nu}\delta_{m+n,\mathsf Z_{\mathbb Z}}\mathsf I,\\ [\widetilde\alpha_m^\mu,\widetilde\alpha_n^\nu]&=m\eta^{\mu\nu}\delta_{m+n,\mathsf Z_{\mathbb Z}}\mathsf I,\qquad [\alpha_m,\widetilde\alpha_n]=\mathsf Z_{\mathrm{Op}}.
\end{aligned}\tag{3.11}$$

The oscillator vacuum $|v;p\rangle$ is annihilated by all positive modes; $\alpha_{-n}$ and $\widetilde\alpha_{-n}$ for $n>\mathsf Z_{\mathbb Z}$ create states. Adjointness is $\alpha_n^\dagger=\alpha_{-n}$, and momentum is a continuous spectral label. The matter Fock pairing is indefinite before the constraints. A timelike creator has negative norm on a positive reference pairing. It is an occupied state, not absent data. The distributional momentum eigenket is not a normalized Hilbert-space vector; an integral over the carrier or a fiber pairing must be specified. The operator $e^{ik\cdot x}$ shifts the momentum of a reference ket by $k$, because commuting $p$ through it yields $k e^{ik\cdot x}$.

**Encoded oscillator relation.** Let $\widehat\alpha_{\mathcal I(n)}=E\alpha_nD$. The grade selector in the encoded commutator is `REF` on $\mathcal I(m)\boxplus\mathcal I(n)$, where $\boxplus$ is transported integer addition. If the test holds, the coefficient is $E_K(m\eta^{\mu\nu})$, multiplied in the transported operator algebra by its identity; if it fails, the coefficient is the encoded neutral scalar. The grade predicate is not a Dirac distribution and the scalar neutral is not the label `REF` itself. The bracket is computed as the transported difference of two products; reindexing alone would not establish it.

### 3.2.1.3 Virasoro constraints, normal ordering and central charge

The Fourier coefficient of the square of a chiral derivative is the convolution indexed by $k,n-k$. With the normalization in (3.9), divide the square by $\alpha'$ to obtain

$$L_n=\frac12\sum_{k\in\mathbb Z}:\alpha_{n-k}\cdot\alpha_k:,
\qquad L_{\mathsf Z_{\mathbb N}}=\tfrac12\alpha_{\mathsf Z_{\mathbb N}}^2+N,\qquad N=\sum_{k> \mathsf Z_{\mathbb Z}}\alpha_{-k}\cdot\alpha_k.\tag{3.12}$$

The tilde copy has its own $\widetilde N$. The normal ordering prescription places annihilators on the right and fixes the invariant plane vacuum weight; the un-normal-ordered stationary expression contains an ordering constant. The level operator is a grade sum, not the number of oscillator factors: a grade-minus-two creator and two grade-minus-one creators both contribute two. In the encoded witness the grade sum is computed using the transported signed lattice and the oscillator coefficient using the appropriate field. A finite level $N$ contains finitely many oscillator partitions in finite target dimension, but the complete algebra is infinite. The symbol $N$ also denotes its eigenvalue when specified.

For $[L_m,\alpha_n^\mu]$ use the product rule and the two possible oscillator contractions. The first fixes $k=-n$, the second fixes $m-k=-n$; each gives $-n\alpha_{m+n}^\mu/2$. Hence

$$[L_m,\alpha_n^\mu]=-n\alpha_{m+n}^\mu,\qquad [L_m,L_n]=(m-n)L_{m+n}+\frac d{12}(m^3-m)\delta_{m+n,\mathsf Z_{\mathbb Z}}\mathsf I.\tag{3.13}$$

To derive the central term, use Jacobi with each oscillator to establish that the difference between the second bracket and $(m-n)L_{m+n}$ commutes with all nonstationary modes. On the algebraic Fock module at fixed momentum it is scalar. Grading forces support at $m+n=\mathsf Z_{\mathbb Z}$. For $m> \mathsf Z_{\mathbb Z}$ the vacuum contraction of $L_mL_{-m}$ includes the linear stationary contribution $m\alpha_{\mathsf Z_{\mathbb N}}^2=2m\langle L_{\mathsf Z_{\mathbb N}}\rangle$, canceled by the Witt term. The remaining contraction is the sum of the two possible pairings of two creators with two annihilators:

$$\frac d2\sum_{r=1}^{m-1}r(m-r)=\frac d{12}(m^3-m).\tag{3.14}$$

The identity uses $\sum r=m(m-1)/2$ and $\sum r^2=m(m-1)(2m-1)/6$. The contraction trace $\eta_{\mu\nu}\eta^{\mu\nu}=d$ counts the timelike component as one field, not minus one. No infinite difference of divergent sums was used. Antisymmetry fixes the negative grades. Jacobi also fixes the central polynomial from its values at grades one and two. The central term vanishes at grades $-1,\mathsf Z_{\mathbb Z},1$; the corresponding vector fields $-z^{n+1}\partial_z$ generate the infinitesimal Möbius transformations. At neutral momentum $L_{-1}|v;p\rangle=\alpha_{-1}\cdot\alpha_{\mathsf Z_{\mathbb N}}|v;p\rangle$ vanishes, and the matter vacuum is invariant under these three generators. At nonneutral momentum it is a genuine longitudinal descendant.

Imposing all modes strongly on a nonneutral state would force $L_{\mathsf Z_{\mathbb N}}\psi=\mathsf Z_{V}$ through $[L_1,L_{-1}]$ and then force the central multiple $d\psi/2$ to vanish through the grade-two bracket. Instead impose positive modes and the shifted stationary condition

$$L_{n> \mathsf Z_{\mathbb Z}}\psi=\mathsf Z_V,\qquad (L_{\mathsf Z_{\mathbb N}}-a\mathsf I)\psi=\mathsf Z_V,\tag{3.15}$$

and the same independently for the tilde modes. Negative-mode constraints follow weakly between physical states by adjointness, and their physical descendants produce gauge directions. Since $[L_1,L_n]=(1-n)L_{n+1}$ for $n\ge2$, the first two positive constraints imply all the rest by induction; the coefficient $1-n$ is invertible for these grades. It is not valid to replace the quantum algebra by the classical Witt algebra without tracking the central extension.

### 3.2.1.4 Physical quotient and the first levels

Let $V_N$ be a complete level-$N$ space at fixed momentum with its nondegenerate oscillator form. Define $D_N=(L_1,L_2)$ into the corresponding lower levels (empty lower levels are the zero-dimensional carrier). The physical subspace $K_N=\ker D_N$ is restricted also by the stationary weight. By nondegeneracy and finite rank, $K_N^\perp=\operatorname{im}D_N^\dagger$. Hence

$$\mathcal P_N=K_N/(K_N\cap\operatorname{im}D_N^\dagger).\tag{3.16}$$

The radical is the set of physical vectors orthogonal to all physical vectors, not all self-null vectors. A nonzero null vector can have nonzero pairing with another vector in an indefinite space. A spurious state that is physical lies in the radical because $L_n^\dagger=L_{-n}$. The proof of the equality of orthogonal complement and image is the inclusion from adjointness plus rank-nullity; the dimensions of both spaces are $\operatorname{rank}D_N$. Higher negative descendants belong to the same annihilator by the positive-mode induction. The physical Gram form descends to the quotient. It is positive only after the appropriate no-ghost hypotheses have been established; a numerical similarity score is not that theorem.

For the closed string the conditions yield

$$\frac{\alpha'p^2}4+N=a,\qquad \frac{\alpha'p^2}4+\widetilde N=a,\qquad N=\widetilde N,\qquad M^2=\frac4{\alpha'}(N-a).\tag{3.17}$$

At critical intercept $a=1$ the level-reference ground state is the scalar tachyon $M^2=-4/\alpha'$, while at first excited matched level the mass is neutral. For arbitrary intercept the first excited polarization is $G_{\mu\nu}\alpha_{-1}^\mu\widetilde\alpha_{-1}^\nu|v;p\rangle$. Commuting $L_1$ and $\widetilde L_1$ gives $p^\mu G_{\mu\nu}=G_{\mu\nu}p^\nu=\mathsf Z_V$. Higher positive modes annihilate by level. The three branches are distinct:

- $a>1$: $p$ is spacelike, and its perpendicular space contains a timelike and a spatial vector (for the ordinary $d\ge3$ target). A tensor product with one timelike and one spacelike factor has negative norm and satisfies the constraints. It is not removed by the radical.
- $a=1$, $p\ne\mathsf Z_V$: $p$ is null. The descendant shifts are $G\mapsto G+p\otimes u+v\otimes p$ with $p\cdot u=p\cdot v=\mathsf Z_{\mathbb C}$. The overlap is the $p\otimes p$ direction. Each factor is $p^\perp/\mathbb Cp$, of rank $r=d-2$.
- $a<1$: $p$ is timelike and its perpendicular space is positive definite of rank $d-1$. The first-level massive tensor decomposes under the massive little group. This does not prove positivity at all higher levels.

For the null branch the transverse tensor has a symmetric traceless part, antisymmetric part and normalized trace:

$$G_{ij}=h_{ij}+B_{ij}+\frac{\delta_{ij}}{\sqrt r}\Phi,\qquad \dim=(r(r+1)/2-1)+(r(r-1)/2)+1=r^2.\tag{3.18}$$

The three parts are the graviton, antisymmetric two-form and dilaton. At $d=26$ their multiplicities are $299,276,1$ and sum to $576$. The linearized target metric gauge shift is a symmetrized derivative of a vector; the two-form shift is the antisymmetrized derivative. The normalized transverse trace is the scalar. A covariant trace can mix with longitudinal representatives before quotienting, so equality of traces in arbitrary representatives is not the physical identity.

The linearized Ricci tensor and three-form field strength are

$$\begin{aligned}R^{(1)}_{\mu\nu}&=\tfrac12(\partial^\rho\partial_\mu h_{\rho\nu}+\partial^\rho\partial_\nu h_{\rho\mu}-\Box h_{\mu\nu}-\partial_\mu\partial_\nu h^\rho{}_{\rho}),\\ H_{\mu\nu\rho}&=\partial_\mu B_{\nu\rho}+\partial_\nu B_{\rho\mu}+\partial_\rho B_{\mu\nu}.
\end{aligned}\tag{3.19}$$

On transverse traceless null plane waves $R^{(1)}$ vanishes; the free two-form equation $d{*H}=\mathsf Z_{\mathrm{Form}}$ follows from the quadratic $H\wedge *H$ action and becomes a wave equation in Lorenz gauge; $\Box\Phi=\mathsf Z_{\mathrm{Fld}}$. These are free on-shell statements. The nonlinear interactions need the amplitudes or beta functions of later chapters. A massless scalar and a massless tensor are not the same physical state merely because the mass witness agrees.

### 3.2.1.5 Fundamental string charge and boundary current

For a point particle the coupling to a one-form is $q\int X^*A$. For an oriented string the two-form coupling is $S_B=T\int_\Sigma X^*B$. Its target distribution current is

$$J^{\mu\nu}(x)=T\int_\Sigma d^2\xi\,\varepsilon^{ab}\partial_aX^\mu\partial_bX^\nu\delta^{(d)}(x-X(\xi)).\tag{3.20}$$

The factor $1/2$ in the pairing $\int d^dx\,B_{\mu\nu}J^{\mu\nu}/2$ gives precisely the two-form pullback with $B=B_{\mu\nu}dx^\mu\wedge dx^\nu/2$. To verify the divergence use a compactly supported test one-form $\Lambda$: the gauge change of this pairing under $B\mapsto B+d\Lambda$ is $T\int_\Sigma dX^*\Lambda=T\int_{\partial\Sigma}X^*\Lambda$. Equivalently $\langle\partial_\mu J^{\mu\nu},\Lambda_\nu\rangle=-T\int_{\partial\Sigma}X^*\Lambda$ in these distribution conventions. Closed strings give a conserved current (ignoring time-slice flux or using compact support); open strings need a compatible endpoint one-form with transformation $A\mapsto A-\Lambda$ when its coupling is normalized by $T$. The invariant $H=dB$ has an electric flux of $*H$ on a sphere linking the string, normalized by the target kinetic term. For a straight string in $d$ dimensions the transverse linking sphere is $S^{d-3}$. Reversing orientation reverses this charge without changing the quadratic stress tensor. A physical charge witness therefore includes orientation and boundary, not solely the norm or energy of the state.

## 3.2.2 Open string

### 3.2.2.1 Neumann, Dirichlet and mixed mode solutions

For an open strip $\mathsf Z_{\mathbb R}\le\sigma\le\pi$, the solutions with Neumann at both ends (NN) or fixed Dirichlet values at both ends (DD) are

$$\begin{aligned}
X^\mu_{NN}&=x^\mu+2\alpha'p^\mu\tau+i\sqrt{2\alpha'}\sum_{n\ne \mathsf Z_{\mathbb Z}}\frac{\alpha_n^\mu}{n}e^{-in\tau}\cos n\sigma,\\
X^i_{DD}&=y_A^i+\frac{y_B^i-y_A^i}{\pi}\sigma+\sqrt{2\alpha'}\sum_{n\ne \mathsf Z_{\mathbb Z}}\frac{\alpha_n^i}{n}e^{-in\tau}\sin n\sigma .
\end{aligned}\tag{3.21}$$

The DD coefficient has no prefactor $i$: subtracting the two chiral exponentials produces $-2i\sin(n\sigma)$ and cancels the $i$ of the chiral expansion. The chosen DD phase makes the same $\alpha_{-n}=\alpha_n^*$ reality relation works, since $\sin(-n\sigma)=-\sin(n\sigma)$ compensates the denominator sign. Neumann boundary derivatives vanish because $\sin n\sigma$ vanishes at both ends. Dirichlet fluctuations vanish by the same sine factor, but the stationary linear profile need not vanish. Its slope is fixed by the ordered endpoint positions, and is not a dynamical momentum along the Dirichlet normal. The NN stationary mode is $\alpha_{\mathsf Z_{\mathbb N}}=\sqrt{2\alpha'}p$. In DD directions the effective stationary chiral oscillator is $\Delta y/(\pi\sqrt{2\alpha'})$ in the left derivative and its negative in the right derivative. The two derivatives use $\tau+\sigma$ and $\tau-\sigma$ respectively. Their squares glue even when the derivatives differ by sign.

For mixed Neumann–Dirichlet (ND) take $X=y_B+f(\tau+\sigma)+f(\tau-\sigma)$ with $f(u+2\pi)=-f(u)$. The derivative vanishes at $A$ and the fluctuation value vanishes at $B$ because of antiperiodicity. For DN take $X=y_A+f(\tau+\sigma)-f(\tau-\sigma)$. The frequency lattice is $r\in\mathbb Z+1/2$, and a standing-wave expansion uses cosine (ND) or sine (DN), with $e^{-ir\tau}/r$ and the phase of (3.21). This is a coset of the integer lattice, not an additional spacetime dimension. Reflection at each end produces the expected signs: ND has $\partial_+X=\partial_-X$ at $A$ and $\partial_+X=-\partial_-X$ at $B$; DN interchanges them. In either case the stress gluing follows by squaring. A reference mode in the NN sector is an occupied grade; the mixed sector has no element with grade zero and must not be fabricated by an array offset.

### 3.2.2.2 Doubling, symplectic normalization and mixed Virasoro shift

Reflect the strip to a circle of length $2\pi$. The even NN fields extend periodically; DD fluctuations extend oddly about the two edges; after two unlike reflections the ND or DN fluctuation is antiperiodic and has period $4\pi$. The derivative wave has one independent chiral set. Direct projection of the canonical symplectic form $T\int_{\mathsf Z_{\mathbb R}}^\pi\delta\dot X\wedge\delta X$ gives $[\alpha_m,\alpha_n]=m\delta_{m+n,\mathsf Z_{\mathbb Z}}$ for integer modes and $[\alpha_r,\alpha_s]=r\delta_{r+s,\mathsf Z_{\mathbb Z}}$ for mixed ones, with the target metric multiplying both. The cosine and sine orthogonality integral is $\pi/2$ for nonstationary positive magnitudes; the constant NN mode has integral $\pi$, yielding $[x,p]=i\mathsf I$ separately. The reflected delta kernels can be written $\delta(\sigma-\sigma')\pm\delta(\sigma+\sigma')$ on the doubled circle with the appropriate half-range normalization, including the reference constant for NN. A DD endpoint variation is zero, so distributional identities are evaluated on that allowed test space. Doubling does not double the number of independent open oscillator modes.

For a single mixed real boson the stress modes have integer labels because two half-integral grades sum to an integer. With $L^{\rm raw}_{\mathsf Z_{\mathbb N}}$ assigned vacuum weight neutral, the finite grade-$m$ vacuum central term for $m> \mathsf Z_{\mathbb Z}$ is

$$A_{ND}^{\rm raw}(m)=\frac12\sum_{r=1/2,3/2,\ldots,m-1/2}r(m-r)=\frac{m(2m^2+1)}{24}.\tag{3.22}$$

For instance the first grade gives $1/8$ rather than the untwisted plane polynomial at one. To convert to the standard Virasoro algebra shift $L_{\mathsf Z_{\mathbb N}}=L^{\rm raw}_{\mathsf Z_{\mathbb N}}+h_{ND}\mathsf I$, with $h_{ND}=1/16$. In the bracket the Witt term shifts by $2m h_{ND}$; the remainder is $(m^3-m)/12$. This confirms the boundary-changing vacuum weight by finite contraction. The raw half-integer oscillator ground energy is independently $\frac12\zeta(-1,1/2)=1/48$, compared with the untwisted $-1/24$; the difference $1/16$ agrees. The Hurwitz value follows from $\sum_{j\ge \mathsf Z_{\mathbb N}}(j+1/2)e^{-\epsilon(j+1/2)}=1/\epsilon^2+1/24+O(\epsilon^2)$. With $\nu$ mixed transverse real coordinates the normal-ordering intercept in the lightcone bosonic sector is $(d-2)/24-\nu/16$ if all other coordinates are integer moded. This is a sector-specific value; it is not a separate matter central charge. The conformal weight shift, central extension and intercept must be recorded together to avoid counting the shift twice.

### 3.2.2.3 D-brane geometry and one-brane spectrum

A flat D$p$-brane has a $p$-dimensional spatial slice and $(p+1)$-dimensional timelike worldvolume. Use Neumann indices $a$ along time and the $p$ spatial tangents, Dirichlet indices $i$ along the $d-p-1$ spatial normals. The brane worldvolume is not the string worldsheet. A string can leave the brane between its endpoints. Boundary witnesses for a fixed brane contain the tangential subspace and fixed normal coordinates. In flat background the surviving local target symmetry is $SO(1,p)\times SO(d-p-1)$ (with connected components and translations specified separately). At first open level with no separation, $p_\parallel^2=\mathsf Z_{\mathbb R}$ for $a=1$. A tangent polarization $A_a$ satisfies $p_\parallel\cdot A=\mathsf Z_{\mathbb R}$ and $A\sim A+\lambda p_\parallel$, while each Dirichlet oscillator gives a worldvolume scalar. These obey the Fourier Maxwell and free scalar equations. The bosonic ground state is tachyonic with $M^2=-1/\alpha'$. Brane stability cannot be inferred from these free massless fields.

### 3.2.2.4 Multiple branes and separated endpoints

For parallel branes at $y_A,y_B$ with identical NN/DD reflection types, the stationary gradient contributes to the left chiral stress. Write $\Delta y=y_B-y_A$, $k_\parallel=\sqrt{2\alpha'}p_\parallel$ and $k_\perp=\Delta y/(\pi\sqrt{2\alpha'})$. The left stationary effective vector is $k=(k_\parallel,k_\perp)$, with the right DD gradient reflected. Thus

$$L_{\mathsf Z_{\mathbb N}}=\alpha'p_\parallel^2+\frac{|\Delta y|^2}{4\pi^2\alpha'}+N,\qquad M^2=\frac{N-a}{\alpha'}+\left(\frac{|\Delta y|}{2\pi\alpha'}\right)^2.\tag{3.23}$$

The latter agrees with the energy $T|\Delta y|$ of the classical stretched ground configuration apart from the quantum intercept. At coincidence the separation contribution vanishes, but the brane identities and ordered endpoint labels are still present. An open sector has a Chan–Paton matrix unit $E_{AB}$. Multiplication $E_{AB}E_{CD}=\delta_{BC}E_{AD}$ respects endpoint composition; incompatible endpoints give the neutral matrix rather than an invalid assertion of composability. Hermitian adjunction exchanges endpoints. For diagonal position matrices $Y^i=\operatorname{diag}(y_A^i)$,

$$[Y^i,E_{AB}]=(y_A^i-y_B^i)E_{AB},\qquad \sum_i[Y^i,[Y^i,E_{AB}]]=|\Delta y|^2 E_{AB}.\tag{3.24}$$

For two branes, the diagonal vectors are massless and the off-diagonal first-level vectors are massive at nonzero separation. At coincidence the matrix algebra retains the off-diagonal states and the gauge representation enhances from $U(1)\times U(1)$ to $U(2)$; for $k$ coincident branes it is $U(k)$. The low-energy nonabelian coupling requires the string interactions and cannot be derived merely from the mass count. Coincidence is a mathematical relation between positions; it is not equality of endpoint witnesses.

At first level the state is $\epsilon\cdot\alpha_{-1}|k\rangle$, where the fixed Dirichlet gradient is included in $k$. For critical intercept $k^2=\mathsf Z_{\mathbb R}$ and $L_1$ gives $k\cdot\epsilon=\mathsf Z_{\mathbb R}$. The null descendant shifts $\epsilon\mapsto\epsilon+\lambda k$. Writing $\epsilon=(A,\phi)$, the constraints are

$$k_\parallel\cdot A+k_\perp\cdot\phi=\mathsf Z_{\mathbb R},\qquad (A,\phi)\sim(A+\lambda k_\parallel,\phi+\lambda k_\perp).\tag{3.25}$$

For $k_\perp\ne\mathsf Z_{V}$ choose $\lambda=-k_\perp\cdot\phi/|k_\perp|^2$; this produces $k_\perp\cdot\phi'=\mathsf Z_{\mathbb C}$ and $k_\parallel\cdot A'=\mathsf Z_{\mathbb C}$. The vector has the massive Proca polarizations in the $(p+1)$-dimensional worldvolume, with $p$ polarizations; the remaining scalars have rank $d-p-2$. Together the generic first-level count remains $d-2$. At coincidence and nonzero null worldvolume momentum the vector has $p-1$ polarizations and the normal scalars $d-p-1$, with the same count. A $D_{\mathsf Z_{\mathbb N}}$-brane has no propagating spatial Maxwell polarization in its one-dimensional worldvolume; coincident neutral momentum is exceptional and the generic count must not be applied there. Exchanging endpoints changes the sign of the stationary slope and the corresponding scalar shift, not the mass. The denominator in the Proca gauge is defined only for nonzero separation. At coincidence the relevant quotient changes, and replay must select the new carrier rather than dividing by the neutral scalar.

**Worked encoded mass witness.** Set $\alpha'=1$ and $|\Delta y|=2\pi$, $a=1$, $N=1$. The decoded two terms in $M^2$ are the neutral scalar and unity, so the encoded nonnegative-baseline terms are one and two. Under $\oplus_1$ their sum is two, the encoding of unit mass-squared. A missing separation record cannot be substituted by the first term's encoding; it gives unknown mass rather than a massless sector. The unit result also follows from $(T|\Delta y|)^2=1$. This is a direct arithmetic transport of the physical spectrum, not a shift of it.

### 3.2.2.5 Massive level two and explicit quotient

Let $k=\alpha_{\mathsf Z_{\mathbb N}}$ in a chiral sector. The most general matter state at level two is

$$|\psi\rangle=(E_{\mu\nu}\alpha_{-1}^\mu\alpha_{-1}^\nu+v_\mu\alpha_{-2}^\mu)|k\rangle,\qquad E_{\mu\nu}=E_{\nu\mu}.\tag{3.26}$$

Using (3.13), $L_1$ acts as $2(Ek+v)_\mu\alpha_{-1}^\mu$ and $L_2$ as $\operatorname{tr}E+2k\cdot v$. The second equation includes the contraction of one annihilator against the other grade-minus-one creator. Hence

$$Ek+v=\mathsf Z_V,\qquad \operatorname{tr}E+2k\cdot v=\mathsf Z_K,\qquad k^2/2=a-2.\tag{3.27}$$

The Gram form is $2E'^{*\mu\nu}E_{\mu\nu}+2v'^{*\mu}v_\mu$, because of the two contractions of the symmetric pair and the grade-two oscillator norm. The partitions are orthogonal.

For a primary $|h\rangle$ with $h=-1$ and unit positive ground pairing, let $\chi=(2L_{-2}+3L_{-1}^2)|h\rangle$. The Virasoro algebra gives

$$\begin{aligned}L_{\mathsf Z_{\mathbb N}}\chi&=(h+2)\chi,\\L_1\chi&=[6+3(4h+2)]L_{-1}|h\rangle,\\L_2\chi&=(8h+d+18h)|h\rangle=(d-26)|h\rangle.
\end{aligned}\tag{3.28}$$

Here $[L_1,L_{-2}]=3L_{-1}$, $L_1L_{-1}^2|h\rangle=[L_1,L_{-1}^2]|h\rangle=(4h+2)L_{-1}|h\rangle$ and $[L_2,L_{-1}^2]|h\rangle=L_2L_{-1}^2|h\rangle=6h|h\rangle$. Thus at $h=-1$ its norm is $2(d-26)$ with this positive seed pairing. At $d=26$ it is a physical spurious vector. Away from the critical rank the norm alone does not prove a negative-norm *physical* state, since the second positive constraint need not hold.

For the scalar trial $E=\eta+2c_3kk$, $v=c_2 k$, put $x=k^2=2(a-2)$. On nonneutral $k$ the independent equations are $1+2c_3x+c_2=\mathsf Z_{\mathbb R}$ and $d+2c_3x+2c_2x=\mathsf Z_{\mathbb R}$. Solving on $x(1-2x)\ne\mathsf Z_{\mathbb R}$ yields

$$c_2=\frac{d-1}{1-2x},\quad c_3=\frac{2x-d}{2x(1-2x)},\quad \|\psi\|^2=\frac{2(d-1)[d(x+1)+4x^2-5x]}{(1-2x)^2}.\tag{3.29}$$

The norm follows by substituting into $2[d+4c_3x+4c_3^2x^2+c_2^2x]$. For $d>1$, its sign is that of $d(2a-3)+2(a-2)(8a-21)$. For $a<3/2$, nonnegativity of this trial requires $d\le 2(2-a)(21-8a)/(3-2a)$; for $a>3/2$ the inequality reverses. At $a=3/2$ the bracket is nine and gives no bound. At $x=\mathsf Z_{\mathbb R}$ the trace condition rules out this ansatz at positive dimension, including the direct $k=\mathsf Z_V$ case. At $x=1/2$ the equations are compatible only if $d=1$; use the original equations rather than their divided solution. These are tests of a particular trial family, not a general no-ghost bound.

For $a=1$, $k^2=-2$, choose the rest frame with $k^\mu=(\sqrt2,\mathsf Z_{\mathbb R},\ldots)$. The level-one primary seed $(t\cdot\alpha_{-1})|k\rangle$ with $t\cdot k=\mathsf Z_{\mathbb C}$ has weight neutral. Its $L_{-1}$ descendant has $E=k_{(\mu}t_{\nu)}$, $v=t$. It is physical and spurious: $L_1L_{-1}$ gives twice the seed weight and $L_2L_{-1}$ gives a positive-mode action on the seed. These shifts eliminate all spatial components of $v$. The scalar shift of (3.28) at $d=26$ has $v=5k$ and eliminates the temporal component. Explicitly $L_{-2}|k\rangle=(k\cdot\alpha_{-2}+\alpha_{-1}^2/2)|k\rangle$ and $L_{-1}^2|k\rangle=(k\cdot\alpha_{-2}+(k\cdot\alpha_{-1})^2)|k\rangle$, giving the coefficient five. With $v=\mathsf Z_V$ the first constraint enforces $E_{\mathrm{t}\mu}=\mathsf Z_K$, and the second makes the spatial trace neutral. Thus the survivor is a symmetric traceless spatial tensor of rank $d(d-1)/2-1$, equal to 324 at $d=26$. Its oscillator Gram form is positive. No arbitrary deletion of $v$ was made: the explicit null preimages witness equivalence. Closed matched level two has the tensor product of the two chiral quotients with the common momentum and the closed mass normalization.

# 3.3 BRST quantization of the string

## 3.3.1 Gauge fixing, ghost measure and the reduced differential

The metric orbit generated by an infinitesimal diffeomorphism $\xi^a$ and Weyl parameter $\omega$ has derivative

$$\delta h_{ab}=(2\omega+\nabla\cdot\xi)h_{ab}+(P\xi)_{ab},\qquad (P\xi)_{ab}=\nabla_a\xi_b+\nabla_b\xi_a-h_{ab}\nabla\cdot\xi.\tag{3.30}$$

The two terms are respectively trace and traceless. In a finite gauge-fixing regulator the local Faddeev–Popov construction of Chapter 2 uses a determinant of this derivative and a delta supported on the metric slice. It requires a transverse local intersection, invariant integration measure and orientation convention. The triangular variable change $(\omega,\xi)\mapsto(2\omega+\nabla\cdot\xi,\xi)$ separates the Weyl direction from the traceless diffeomorphism map. Integrating the Weyl ghost against the odd trace of the metric antighost supplies the trace insertion; integrating that trace variable then restricts the remaining antighost to $h^{ab}b_{ab}=\mathsf Z_{\mathbb R}$. The symmetric traceless antighost contracts with $P c$ as $2b^{ab}\nabla_a c_b$. Factors of two and the Lorentzian phase may be absorbed in the antighost normalization. The functional determinant is a formal continuum expression until its regulator and measure have been specified.

Kernels of $P$ are conformal Killing directions, not absent ghost variables. Metric directions not in its image are handled as moduli; their dual antighost insertions must be recorded. The residual volume, orientation of the determinant and moduli are distinct parts of the witness. A determinant calculated on an invertible complement is not the determinant of the original operator on its full carrier. An exact reduction needs the complement and the inclusion, not merely the product of retained eigenvalues.

### 3.3.1.1 Metric variation and the Weyl identity

Consider the classical ghost functional, with a conventional overall factor and phase suppressed,

$$I[b,c;h]=\int_\Sigma d^2\xi\sqrt{-h}\,h^{ab}b_{ad}\nabla_b c^d .\tag{3.31}$$

Under $h\to e^{2\omega}h$ hold the covariant components of $b$ and contravariant components of $c$ fixed. The metric density is invariant in dimension two. The connection change is $\delta\Gamma^d_{bu}=\delta_b^d\partial_u\omega+\delta_u^d\partial_b\omega-h_{bu}\partial^d\omega$. The first term in $\delta I$ contracts to the trace of $b$ and vanishes; the other two cancel by the symmetry of $b$. This proves classical Weyl invariance in this field convention, not invariance of a quantum measure.

For an inverse-metric variation $j^{ab}=\delta h^{ab}$ temporarily hold the covariant antighost fixed. The three contributions are the density variation, inverse variation and connection variation:

$$\begin{aligned}\delta I=\int\sqrt{-h}\big[&-\tfrac12 h_{ab}j^{ab}h^{uv}b_{ud}\nabla_vc^d+j^{ab}b_{ad}\nabla_bc^d\\&+h^{ab}b_{ad}(\delta\Gamma^d_{bu})c^u\big]d^2\xi.\end{aligned}\tag{3.32}$$

The connection derivative is $\delta\Gamma^d_{bu}=\frac12h^{df}(\nabla_b\delta h_{fu}+\nabla_u\delta h_{fb}-\nabla_f\delta h_{bu})$, with $\delta h_{ab}=-h_{ar}h_{bs}j^{rs}$. The first and third terms cancel in the contraction by symmetry; the second gives $-b_{ab}c^u\nabla_u j^{ab}/2$. Integrate by parts, preserving the order of the odd factors. Thus

$$\delta I=\frac12\int\sqrt{-h}\,j^{ab}\big[\nabla_u(b_{ab}c^u)+b_{ad}\nabla_bc^d+b_{bd}\nabla_ac^d-h_{ab}b^v{}_d\nabla_vc^d\big]d^2\xi.\tag{3.33}$$

Boundary terms vanish for the chosen variation domain; otherwise they are additional terms. The trace of the bracket vanishes at a traceless background. But maintaining tracelessness under variation requires $h^{ab}\delta b_{ab}=-j^{ab}b_{ab}$, not setting the two contributions independently neutral. A pure-trace lift $\delta b_{ab}=-h_{ab}j^{rs}b_{rs}/2$ contributes $-j^{rs}b_{rs}\nabla\cdot c/2$ to the integrand; it cancels the divergence-of-ghost part of the first term of (3.33). The unrestricted metric calculation instead retains the independent trace constraint and its multiplier until gauge fixing. This is the source of the chiral improved ghost stress. At the gauge slice the multiplier equation identifies the auxiliary metric multiplier with the total stress, with the phase and sign set by the ghost convention. Eliminating it changes the off-shell transformation on the antighost; invariance of the reduced action is not a proof of off-shell nilpotency of the eliminated classical fields.

### 3.3.1.2 Chiral equations and local BRST transformations

In null conformal coordinates $b_{+-}=\mathsf Z_\Lambda$. The first-order chiral kinetic terms are proportional to $b_{++}\partial_-c^++b_{--}\partial_+c^-$. Independent odd variations yield $\partial_-c^+=\partial_+c^-=\partial_-b_{++}=\partial_+b_{--}=\mathsf Z_{\mathrm{Fld}}$. The matter wave equation is unchanged. At the full classical level use $sX=c^a\partial_aX$, $sc^a=c^b\partial_bc^a$, $sh=\mathcal L_ch+2\omega h$, $s\omega=c^a\partial_a\omega$ and an auxiliary doublet $sb=B,sB=\mathsf Z_{\Lambda}$, with a left odd differential and the corresponding tensor conventions. For example $s^2X=(sc^a)\partial_aX-c^a\partial_a(c^b\partial_bX)$ is neutral by antisymmetry of two ghosts against the symmetric derivative. The corresponding calculation on $h$ uses the Lie derivative algebra and the Weyl scalar ghost; the auxiliary doublet closes algebraically. Restricting to chiral residual transformations gives $sX=c^+\partial_+X+c^-\partial_-X$, $sc^\pm=c^\pm\partial_\pm c^\pm$. The reduced antighost transformation is governed by the total stress after eliminating the multiplier. The quantum charge below requires an independent anomaly test; classical closure alone is insufficient.

## 3.3.2 Canonical ghost quantization

On the plane write $b(z)=\sum_n b_n z^{-n-2}$, $c(z)=\sum_n c_n z^{-n+1}$. These conformal weights are two and minus one. The equal-time first-order ghost pairing is the periodic distribution $2\pi\delta_{2\pi}(\sigma-\sigma')$ in cylinder normalization. Fourier project with the two opposite exponentials: the delta identifies the arguments and the remaining integral yields the selector $m+n=\mathsf Z_{\mathbb Z}$. The resulting algebra is

$$\{b_m,c_n\}=\delta_{m+n,\mathsf Z_{\mathbb Z}}\mathsf I,\qquad \{b_m,b_n\}=\{c_m,c_n\}=\mathsf Z_{\mathrm{Op}}.\tag{3.34}$$

Conversely the sum of the anticommutators reproduces the periodic delta including the stationary grade. The right sector has the reflected spatial exponent and the same selector. Independent closed sectors use the graded tensor product, so odd operators from different sectors anticommute. An open string has one ghost system after compatible endpoint gluing. Matter operators are even relative to this parity.

The stationary module has a state $|\downarrow\rangle$ annihilated by $b_{\mathsf Z_{\mathbb N}}$ and positive $b_n,c_n$, and $|\uparrow\rangle=c_{\mathsf Z_{\mathbb N}}|\downarrow\rangle$ with $b_{\mathsf Z_{\mathbb N}}|\uparrow\rangle=|\downarrow\rangle$. In ordered basis $(\downarrow,\uparrow)$ the matrices are $b_{\mathsf Z_{\mathbb N}}=\left(\begin{smallmatrix}\mathsf Z_{\mathbb R}&1\\\mathsf Z_{\mathbb R}&\mathsf Z_{\mathbb R}\end{smallmatrix}\right)$, $c_{\mathsf Z_{\mathbb N}}=\left(\begin{smallmatrix}\mathsf Z_{\mathbb R}&\mathsf Z_{\mathbb R}\\1&\mathsf Z_{\mathbb R}\end{smallmatrix}\right)$. Their anticommutator is the identity, their squares neutral. Their cross pairing can be normalized to unity while each self-pairing vanishes. This is an odd module with an indefinite or graded pairing, not a two-state probability distribution. In encoded matrix operations each displayed zero is $\widehat{\mathsf Z}_K$ and matrix multiplication uses transported addition and multiplication, not the positive-baseline entries as ordinary matrix entries. The stationary matrices therefore remain nonneutral even though their individual squares are neutral.

## 3.3.3 Invariant vacuum, ghost number and central charge

The globally invariant plane vacuum $v$ is annihilated by $b_n$ for $n\ge-1$ and $c_n$ for $n\ge2$. The three distinguished creators $c_1,c_{\mathsf Z_{\mathbb N}},c_{-1}$ have respective weights $-1,\mathsf Z_{\mathbb Z},1$. The reference states

$$v,\qquad d=c_1v,\qquad u=c_{\mathsf Z_{\mathbb N}}c_1v,\qquad \bar v=c_{-1}c_{\mathsf Z_{\mathbb N}}c_1v\tag{3.35}$$

have ghost grades $\mathsf Z_{\mathbb Z},1,2,3$ relative to the invariant vacuum. Here $d$ as a ket label is distinct from target rank $d$; the down and up stationary module is realized by $d,u$. A shifted ghost-number convention must be declared with its shift. Ghost number counts ghost minus antighost creation with its chosen reference; an equal count is not an empty Fock state. With $\langle v|c_{-1}c_{\mathsf Z_{\mathbb N}}c_1|v\rangle=1$, the physical pairing includes ghost saturation rather than treating every ghost state as having positive norm. The Hermitian oscillator convention pairs equal momenta; bilinear BPZ convention with all momenta incoming pairs opposite momenta. The momentum delta is a distribution in either convention, not a Boolean match.

The chiral ghost stress is $T^{gh}=-2:b\partial c:-:(\partial b)c:$. The coefficient of $b_jc_k z^{-j-k-2}$ is $j+2k$; setting $j+k=m$ and $k=-n$ gives

$$L_m^{gh}=\sum_n(m-n):b_{m+n}c_{-n}: .\tag{3.36}$$

For the $b_n$ commutator the only surviving contraction selects the $c$ index, whereas for $c_n$ the other contraction acquires a minus sign from the odd product. Consequently $[L_m^{gh},b_n]=(m-n)b_{m+n}$ and $[L_m^{gh},c_n]=(-2m-n)c_{m+n}$. These are the weight-two and weight-minus-one relations. Jacobi and the irreducible algebraic ghost module make the central remainder scalar and supported on opposing grades. The invariant vacuum is killed by $L_{-1,\mathsf Z_{\mathbb Z},1}^{gh}$: for $m=-1$ the only possible two-creator term has vanishing coefficient and for $m=\mathsf Z_{\mathbb Z},1$ no two-creator term exists. At grade two,

$$L_{-2}^{gh}v=-(b_{-3}c_1+2b_{-2}c_{\mathsf Z_{\mathbb N}})v,\qquad L_2^{gh}L_{-2}^{gh}v=(-5-8)v=-13v.\tag{3.37}$$

In detail $L_2 b_{-3}c_1v=5b_{-1}c_1v-5b_{-3}c_3v=5v$ and $L_2 b_{-2}c_{\mathsf Z_{\mathbb N}}v=4b_{\mathsf Z_{\mathbb N}}c_{\mathsf Z_{\mathbb N}}v-4b_{-2}c_2v=4v$. The unique central polynomial fixed by Jacobi, its grade-one vanishing and its grade-two value is $-26(m^3-m)/12$. This finite computation avoids ambiguous divergent ghost sums. It also distinguishes a negative central charge from a negative field multiplicity: the weights and Grassmann signs are part of the definition of the system.

## 3.3.4 BRST charge, exact anomaly and critical dimension

For the invariant-vacuum convention the BRST charge is

$$\begin{aligned}Q&=\sum_n c_{-n}L_n^{mat}-\frac12\sum_{m,n}(m-n):c_{-m}c_{-n}b_{m+n}:\\&=\sum_n:c_{-n}(L_n^{mat}+\tfrac12 L_n^{gh}):,\qquad \{Q,b_n\}=L_n^{tot}=L_n^{mat}+L_n^{gh} .\end{aligned}\tag{3.38}$$

The structure coefficients in the cubic term are those of the noncentral Witt algebra. The antighost relation follows from contracting the matter term once and the two ghost factors of the cubic term; the latter reconstruct the two parts of the ghost stress. The ghost anticommutator is $\{Q,c_n\}=-\sum_m(m+2n)c_{-m}c_{m+n}$. It is the Chevalley–Eilenberg differential of the Witt algebra in mode coordinates; Jacobi gives its square neutral on the ghosts. The plane-vacuum normal ordering and the cylinder oscillator ordering differ in the stationary term; do not add an intercept again to (3.38). In particular $L_{\mathsf Z_{\mathbb N}}^{gh}c_1v=-c_1v$, so the physical intercept emerges from the reference ghost weight.

The total stress satisfies

$$[L_m^{tot},L_n^{tot}]=(m-n)L_{m+n}^{tot}+A(m)\delta_{m+n,\mathsf Z_{\mathbb Z}}\mathsf I,\qquad A(m)=\frac{d-26}{12}(m^3-m).\tag{3.39}$$

To derive the full square, first use the graded Jacobi identity $[Q^2,b_m]=[Q,\{Q,b_m\}]=[Q,L_m^{tot}]$. A second antighost contraction yields

$$\{[Q^2,b_m],b_n\}=\{Q,[L_m^{tot},b_n]\}-[L_m^{tot},\{Q,b_n\}]=-A(m)\delta_{m+n,\mathsf Z_{\mathbb Z}}\mathsf I.\tag{3.40}$$

Consider $D_2=\frac12\sum_m A(m)c_{-m}c_m$. Its bracket with $b_m$ is $-A(m)c_m$ (with the repeated summation index renamed in this evaluation) and hence its second bracket agrees with (3.40). $Q^2$ commutes with each $c_n$ by Jacobi of the Witt algebra. Its double matter action reduces to the representation commutator, with central terms acting trivially on matter modes, so the difference from $D_2$ also commutes with them. The difference commutes with the ghost generators: first its commutator with each $b_m$ supercommutes with all ghost generators by the two-anticommutator calculation and the ghost identity; it is an odd graded-central operator and is neutral on the algebraic module. The remaining even operator is scalar on each fixed momentum fiber, but has ghost grade two and therefore must be neutral. Thus on the invariant finite-grade algebraic domain,

$$Q^2=\frac{d-26}{12}\sum_{m> \mathsf Z_{\mathbb Z}}(m^3-m)c_{-m}c_m.\tag{3.41}$$

The algebraic sums act locally on finite-grade states because annihilation operators of sufficiently high grades kill them. Necessity follows already from (3.40) with $(m,n)=(2,-2)$, which yields $-(d-26)/2$; sufficiency follows from the full bilinear. The result is $d=26$ in the flat free bosonic critical theory. Both closed chiral anomalies must vanish independently, since on the graded product the cross anticommutator of the two charges is neutral. A shift of normal ordering that alters the intercept contributes an additional linear central obstruction; it must be tested with the same vacuum convention.

### 3.3.4.1 Anomaly witness in zeroless arithmetic

For $m=2$ the matter and ghost central scalars are $d/2$ and $-13$. Use signed rational encoding for both; on a nonnegative payload baseline the number thirteen may also be represented with its translated positive code, but the sign must remain present in the coefficient field. The transported sum is

$$\widehat A_2=E_{\mathbb Q}(d/2)\oplus E_{\mathbb Q}(-13)=E_{\mathbb Q}((d-26)/2).\tag{3.42}$$

At $d=26$ the result is the encoded additive identity, while the two inputs are nonneutral. This is an anomaly cancellation witness, not evidence that matter or ghosts are absent. Equation (3.41) is transported to $\widehat Q\circ\widehat Q=E Q^2 D$. At the critical rank its value is the neutral operator on the encoded carrier. If the rank changes without changing the system, that operator is nonneutral. Positive indexing of the temporal coordinate does not change the contraction trace, nor does the digit alphabet change the central charge. A different critical count requires a different matter/ghost system or an altered quantum constraint algebra with a fresh nilpotency proof.

## 3.3.5 Spectrum from the BRST charge

### 3.3.5.1 Chain carriers, stationary weight and relative conditions

The combined chain space at fixed momentum is $\mathcal H^g=\mathcal H^{mat}\otimes\mathcal H^{gh,g}$, with $g$ ghost degree. The invariant ghost vacuum and its momentum-shifted versions $v_p=e^{ip\cdot x}v$ generate the Fock module. Use $N^{tot}=L_{\mathsf Z_{\mathbb N}}^{tot}-\alpha_{\mathsf Z_{\mathbb N}}^2/2$. Momentum and total level commute with $Q$ since $[Q,L_{\mathsf Z_{\mathbb N}}^{tot}]=[Q^2,b_{\mathsf Z_{\mathbb N}}]=\mathsf Z_{\mathrm{Op}}$ in the critical theory. The only negative-weight creator on $v_p$ is $c_1$ of weight minus one, and the only independent stationary creator is $c_{\mathsf Z_{\mathbb N}}$; both square to the neutral operator. All other creators have positive weight. Consequently each finite total level has a finite complete algebraic basis; the bound on creation grades is fixed by the level and the possible single negative-weight creator. The oscillator vacuum is a genuine state, not an empty vector. Total level can be negative relative to the plane reference and must use a signed representation. A truncation by the number of factors alone does not preserve a total level.

Define

$$Z^g=\ker(Q:\mathcal H^g\to\mathcal H^{g+1}),\quad B^g=\operatorname{im}(Q:\mathcal H^{g-1}\to\mathcal H^g),\quad H^g(Q)=Z^g/B^g.\tag{3.43}$$

Nilpotency ensures $B^g\subseteq Z^g$. A closed witness contains the computation of $Q\psi=\mathsf Z_V$; an exact witness supplies an admissible preimage $\lambda$ with $Q\lambda=\psi$; a nontrivial class additionally needs evidence that no such preimage exists. The absolute carrier includes the stationary ghost module; the relative carrier requires $b_{\mathsf Z_{\mathbb N}}\psi=\mathsf Z_V$ and $L_{\mathsf Z_{\mathbb N}}^{tot}\psi=\mathsf Z_V$. It is invariant because $\{Q,b_{\mathsf Z_{\mathbb N}}\}=L_{\mathsf Z_{\mathbb N}}^{tot}$, and the second condition follows from closure on the first. Fixing $b_{\mathsf Z_{\mathbb N}}\psi=\mathsf Z_{V}$ is not proof of complete gauge uniqueness. In the closed semirelative carrier the conditions instead include $b_{\mathsf Z_{\mathbb N}}^-\psi=\mathsf Z_{V}$ and $L_{\mathsf Z_{\mathbb N}}^-\psi=\mathsf Z_{V}$, where $b_{\mathsf Z_{\mathbb N}}^-=b_{\mathsf Z_{\mathbb N}}-\widetilde b_{\mathsf Z_{\mathbb N}}$, $L_{\mathsf Z_{\mathbb N}}^-=L_{\mathsf Z_{\mathbb N}}^{tot}-\widetilde L_{\mathsf Z_{\mathbb N}}^{tot}$. Use $Q_c=Q+\widetilde Q$ with graded tensor signs. The complete closed physical degree and pairing must be declared separately.

**Off-shell homotopy.** For a $Q$-closed eigenvector of total weight $\ell\ne\mathsf Z_{\mathbb R}$ the antighost identity gives

$$\psi=Q\left(\frac{b_{\mathsf Z_{\mathbb N}}\psi}{\ell}\right).\tag{3.44}$$

This is an explicit absolute-complex preimage. It requires an inverse of the weight and the preimage to belong to the declared carrier. It is not valid on the shell $\ell=\mathsf Z_{\mathbb R}$, nor on a relative carrier that excludes the needed primitive. On a continuous momentum region with $|\ell|\ge\delta> \mathsf Z_{\mathbb R}$, multiplication by $1/\ell$ is bounded by $1/\delta$ in the spectral multiplier norm. At the shell a distributional calculation has a different domain from smooth functions: a smooth function supported only on a regular codimension-one mass shell vanishes, whereas the corresponding delta distribution need not. The distinction from Chapter 2 is inherited. An approximate value within a rounding tolerance of the scalar neutral is not an exact proof that a homotopy denominator is undefined.

### 3.3.5.2 Ghost degree one and the old-covariant representatives

Let $\phi$ be a matter state tensored with $v$ and consider $\psi=c_1\phi$. It is relative with respect to $b_{\mathsf Z_{\mathbb N}}$. In the ghost anticommutator of (3.38) at $n=1$, only the terms $m=-1,\mathsf Z_{\mathbb Z}$ act on the invariant vacuum; their sum is $c_1c_{\mathsf Z_{\mathbb N}}$. The graded Leibniz sign gives $Q(c_1\phi)=\{Q,c_1\}\phi-c_1Q\phi$. The matter pieces survive with the independent ghost monomials $c_{\mathsf Z_{\mathbb N}}c_1,c_{-n}c_1$ for $n> \mathsf Z_{\mathbb Z}$. Thus

$$Q(c_1\phi)=c_{\mathsf Z_{\mathbb N}}c_1(L_{\mathsf Z_{\mathbb N}}^{mat}-1)\phi+\sum_{n> \mathsf Z_{\mathbb Z}}c_{-n}c_1 L_n^{mat}\phi.\tag{3.45}$$

The $n=-1$ contribution repeats $c_1$; more negative grades multiply ghost annihilators. Independence of the surviving ghost monomials proves precisely the old-covariant constraints (3.15) with $a=1$ in this representative family. The intercept arises from the weight of a ghost ket, not from a numeral address. For a critical open massless vector $\psi_A=c_1 A\cdot\alpha_{-1}v_p$, the gauge parameter $\lambda v_p$ gives

$$Q(\lambda v_p)=\lambda c_1 L_{-1}^{mat}v_p=\sqrt{2\alpha'}\lambda c_1(p\cdot\alpha_{-1})v_p,\quad p^2=\mathsf Z_{\mathbb R}.\tag{3.46}$$

The stationary matter term vanishes on this shell; higher terms either annihilate the matter vacuum or repeat an annihilator of the ghost vacuum. The polarization shift is $A\sim A+p\lambda'$ with the nonzero constant absorbed into $\lambda'$. It preserves transversality because $p^2$ is neutral, and both states satisfy the relative antighost condition. This is an explicit preimage of a spurious longitudinal shift. The generic old-covariant/BRST correspondence is the established no-ghost result with its momentum, critical rank and carrier hypotheses [3,7]; it is not inferred solely from this example.

### 3.3.5.3 Ghost degree two, pairing and nonexactness

For $\widehat\psi=c_{\mathsf Z_{\mathbb N}}c_1\phi$ the stationary contribution repeats $c_{\mathsf Z_{\mathbb N}}$. The ghost terms from the two anticommutators cancel or repeat a creator, and

$$Q(c_{\mathsf Z_{\mathbb N}}c_1\phi)=c_{\mathsf Z_{\mathbb N}}c_1\sum_{n> \mathsf Z_{\mathbb Z}}c_{-n}L_n^{mat}\phi,\qquad b_{\mathsf Z_{\mathbb N}}(c_{\mathsf Z_{\mathbb N}}c_1\phi)=c_1\phi.\tag{3.47}$$

Thus positive-mode conditions suffice for this representative to be closed even off shell. Away from neutral total weight the preimage (3.44) proves exactness; on shell it can represent the degree-two dual of the degree-one physical state. The appropriate BPZ pairing, normalized by the three distinguished ghost modes, is $\langle c_1\phi,c_{\mathsf Z_{\mathbb N}}c_1\chi\rangle_{BPZ}=\langle\phi,\chi\rangle_{mat}$ with the compatible momentum and conjugation conventions. It descends to cohomology by graded adjointness of $Q$. A closed dual with a nonneutral pairing with $\psi$ excludes exactness: if $\psi=Q\lambda$ the pairing transfers $Q$ to the closed dual and becomes neutral. Conversely vanishing pairing with one chosen dual does not prove exactness. A nondegenerate cohomological pairing or explicit image computation is needed. In the physical momentum sector the no-ghost theorem identifies the matter null quotient with the positive transverse Gram space. This pairing statement must not be confused with positive norms of raw ghost Fock states.

### 3.3.5.4 Exceptional reference momentum, ghost grades zero and three

At $p=\mathsf Z_V$ the invariant vacuum $v$ is closed and has neutral total weight. There is no negative-ghost-degree state at this weight capable of mapping to it: $b_{\mathsf Z_{\mathbb N}}v$ vanishes and all negative-degree creation candidates have weight too high. The complete absolute neutral-weight open-string block follows from the sole weight-minus-one creator $c_1$, stationary $c_{\mathsf Z_{\mathbb N}}$, and weight-one creators $c_{-1},\alpha_{-1}^\mu$:

| Ghost degree | Basis on $v$ | Dimension |
|---:|---|---:|
| REF | $\mathsf I$ | 1 |
| 1 | $c_{\mathsf Z_{\mathbb N}}, c_1\alpha_{-1}^\mu$ | $d+1$ |
| 2 | $c_{-1}c_1,c_{\mathsf Z_{\mathbb N}}c_1\alpha_{-1}^\mu$ | $d+1$ |
| 3 | $c_{-1}c_{\mathsf Z_{\mathbb N}}c_1$ | 1 |

The nonneutral differential on the listed basis is $Qc_{\mathsf Z_{\mathbb N}} v=2c_1c_{-1}v=-2c_{-1}c_1v$, obtained from the local $\{Q,c(z)\}=c\partial c(z)$ or its mode formula. All other basis differentials are neutral: the vector current times $c_1$ has neutral total weight and its positive constraints vanish at neutral momentum; multiplication by $c_{\mathsf Z_{\mathbb N}}$ produces no extra term because the ghost image repeats $c_1$. The remaining two scalar states have images killed by the ghost algebra and degree bounds. Thus $H^g$ has dimensions $1,d,d,1$. In particular $\bar v=c_{-1}c_{\mathsf Z_{\mathbb N}}c_1v$ is closed and is not exact, since its pairing with the closed $v$ equals one and would vanish if it were exact. The rank-one map pairs the two scalar intermediate states, not the transverse vector states. This exact finite matrix computation is reproduced in Section 3.11.

This is an exceptional fixed-momentum absolute Fock fiber, not the propagating lightcone spectrum. A smooth wave packet at a single momentum is not automatically normalizable, and the closed semirelative cohomology needs its own calculation, supplied for this flat bosonic shell in Section 10.2. In particular substituting neutral momentum into a chart requiring $1/p^+$ is invalid. The witness tracks momentum branch and relative conditions separately from the ghost grade. A missing momentum label cannot be interpreted as this exceptional fiber.

## 3.3.6 The open string field and its action

### 3.3.6.1 Free action and component chain

The classical open string field $\Psi$ is an off-shell degree-one vector in the combined carrier. In the space-filling critical sector its low-level expansion is

$$\Psi=\int d^{26}p\,[t(p)c_1+A_\mu(p)c_1\alpha_{-1}^\mu+B'(p)c_{\mathsf Z_{\mathbb N}}+\cdots]v_p,\qquad S_f=\tfrac12\langle\Psi,Q\Psi\rangle_{BPZ}.\tag{3.48}$$

The overall action sign and coupling depend on normalization. $B'$ includes the appropriate Fourier phase of a real auxiliary field. Fourier conjugation relates opposite momenta; BPZ signs must be fixed consistently. The variation of the quadratic action is $\langle\delta\Psi,Q\Psi\rangle$ by graded cyclicity, hence $Q\Psi=\mathsf Z_V$ with the nondegenerate pairing on the relevant degrees. Gauge transformation $\delta\Psi=Q\Lambda$ preserves it by nilpotency and adjointness. For the tachyon coefficient the charge yields $(\alpha'p^2-1)c_{\mathsf Z_{\mathbb N}}c_1 t(p)v_p$ and the quadratic form $\alpha'/2\int t(-p)(p^2-1/\alpha')t(p)d^{26}p$. This gives the usual tachyonic mass squared $-1/\alpha'$; neither the vacuum label nor the negative mass value is an invalid state in the representation. The perturbative bosonic vacuum is unstable.

For the vector block put $k=\sqrt{2\alpha'}p$, $h=k^2/2$. The two independent charge components are

$$\begin{aligned}Q\Psi_{A,B'}&=[(hA-kB')\cdot\alpha_{-1}c_{\mathsf Z_{\mathbb N}}c_1+(k\cdot A-2B')c_{-1}c_1]v_p,\\\delta A&=k\lambda,\qquad \delta B'=h\lambda .\end{aligned}\tag{3.49}$$

The charge on the vector follows from (3.45), while $Qc_{\mathsf Z_{\mathbb N}}v_p$ contains $-c_{\mathsf Z_{\mathbb N}}c_1 k\cdot\alpha_{-1}v_p-2c_{-1}c_1v_p$; the stationary $c_{\mathsf Z_{\mathbb N}}$ term repeats. Substitution of the gauge shift cancels both components identically because $k^2=2h$. This finite subcomplex is defined off shell and can be checked by exact arithmetic. Eliminating the auxiliary variable through its equation $B'=k\cdot A/2$ gives $(h\eta-kk/2)A=\alpha'(p^2\eta-pp)A$. The gauge-invariant auxiliary combination $B'-k\cdot A/2$ permits completing the square. In a bilinear algebraic convention at a fixed fiber a quadratic form proportional to

$$\tfrac12 h A^2-B'k\cdot A+(B')^2=\tfrac12\alpha' A\cdot(p^2\eta-pp)A+(B'-k\cdot A/2)^2\tag{3.50}$$

has these stationary equations (up to the sign of the second BRST component), and is invariant under the shift. In spacetime the BPZ pairing and Fourier phase give the corresponding real Maxwell kinetic form, since $F_{\mu\nu}=i(p_\mu A_\nu-p_\nu A_\mu)$ and the opposite-momentum contraction is twice the transverse Maxwell kernel. The overall physical sign is fixed in the spacetime action convention, not by a positive auxiliary norm. The witness retains the eliminated field's unique stationary value and its gauge transformation; it does not assert the auxiliary variable was absent. Higher fields are not consistently discarded from the interacting theory merely because this free block closes.

### 3.3.6.2 Cubic gluing and the interacting equation

The Witten star product glues open string halves, with a vertex defined by worldsheet conformal data [8]. It is associative on its appropriate domain, and the BPZ functional is graded cyclic. The critical $Q$ is a graded derivation. The classical cubic action (up to overall normalization) and gauge transformation are

$$S=\tfrac12\langle\Psi,Q\Psi\rangle+\tfrac13\langle\Psi,\Psi*\Psi\rangle,\qquad \delta\Psi=Q\Lambda+\Psi*\Lambda-\Lambda*\Psi.\tag{3.51}$$

For $F=Q\Psi+\Psi*\Psi$, the graded Leibniz rule and $Q^2=\mathsf Z_{\mathrm{Op}}$ give $QF+\Psi*F-F*\Psi=\mathsf Z_{V}$. Explicitly $QF=Q\Psi*\Psi-\Psi*Q\Psi$ and the cubic associator cancels. Likewise direct variation gives $\delta F=F*\Lambda-\Lambda*F$; the terms containing $Q\Lambda$ cancel pairwise. Cyclicity makes the action variation vanish by the Bianchi identity. These results require the product and its cyclic pairing, not merely the free oscillator algebra. For a finite truncation one must check associator, derivation and closure defects separately. A candidate projection that preserves $Q$ need not preserve the star product. Interacting tachyon condensation [9] is not established by setting the tachyon coefficient to its neutral value.

For closed strings use the semirelative carrier with $Q_c$, the total ghost degree two for the string field, and the free BPZ insertion $c_{\mathsf Z_{\mathbb N}}^-=(c_{\mathsf Z_{\mathbb N}}-\widetilde c_{\mathsf Z_{\mathbb N}})/2$. The relation $\{Q_c,b_{\mathsf Z_{\mathbb N}}^-\}=L_{\mathsf Z_{\mathbb N}}^-$ ensures invariance of that carrier. With the product of the two three-ghost saturation conditions, the insertion supplies the missing degree in $\langle\Psi,c_{\mathsf Z_{\mathbb N}}^-Q_c\Psi\rangle$. The free closed action has a conventional overall sign and normalization; interacting closed vertices require the moduli-space sewing and higher-product relations of closed string field theory [6]. They are not obtained by simply multiplying open cubic vertices.

# 3.4 Lightcone quantization

## 3.4.1 Gauge chart, constraint solution and physical clock

Choose the first spatial axis and temporal axis to form $X^\pm=(X^{\rm t}\pm X^{\rm s_1})/\sqrt2$. The metric is $-2dX^+dX^-+dX^idX^i$, with $r=d-2$ transverse coordinates. Target null components must be distinguished from worldsheet null derivatives. At $p^+\ne\mathsf Z_{\mathbb R}$ a canonical lightcone chart fixes $X^+$ to $x^++\alpha'p^+\tau$ on the cylinder or $x^++2\alpha'p^+\tau$ on the strip. To reach this gauge by a smooth classical residual diffeomorphism also requires chiral $X^+$ derivatives nonvanishing with compatible orientations. The explicit map is proportional to each chiral $X^+$, normalized by its period or endpoint reflection. If a derivative vanishes somewhere, this smooth chart is obstructed even when the integrated momentum is nonneutral. The algebraic quantum construction uses its declared regular canonical domain; it is not a global proof for every history.

The constraints become $2\partial_\pm X^+\partial_\pm X^-=(\partial_\pm X^i)^2$. With oscillatory $X^+$ removed, the chiral mode stress is $L_n=-\alpha_{\mathsf Z_{\mathbb N}}^+\alpha_n^-+L_n^\perp$ where $L_n^\perp=\frac12\sum_k:\alpha_{n-k}^i\alpha_k^i:$. The inverse map for the eliminated longitudinal oscillators is

$$\alpha_n^-=\frac{L_n^\perp}{\alpha_{\mathsf Z_{\mathbb N}}^+}\quad(n\ne \mathsf Z_{\mathbb Z}),\qquad \alpha_{\mathsf Z_{\mathbb N}}^-=\frac{L_{\mathsf Z_{\mathbb N}}^\perp-a}{\alpha_{\mathsf Z_{\mathbb N}}^+}.\tag{3.52}$$

The open reference oscillator is $\alpha_{\mathsf Z_{\mathbb N}}^+=\sqrt{2\alpha'}p^+$; in each closed sector it is $\sqrt{\alpha'/2}p^+$. No division is performed at the reference momentum $p^+=\mathsf Z_{\mathbb R}$. The center $x^-$ and its conjugate data must also be retained: oscillator reconstruction alone does not specify the embedding. For the closed string the two reference equations coincide only if levels match. This solves the constraint rather than deleting a target direction. The transverse oscillator commutators have positive metric, so the resulting oscillator representation is manifestly positive.

The target lightcone Hamiltonian on the open physical shell is

$$p^-=\frac{p_\perp^2+(N-a)/\alpha'}{2p^+},\tag{3.53}$$

and the closed version uses $4(N-a)/\alpha'$ with level matching. The evolution parameter of this reduced Hamiltonian is $X^+$ (with sign determined by the canonical one-form $-p^-dX^+-p^+dX^-+p_i dX^i$), not the arbitrary coordinate $\tau$. On a branch with admissible real momentum and a self-adjoint Hamiltonian, the spectral phase $e^{-ip^-\Delta X^+}$ is unitary. The tachyonic sector does not become stable merely by a phase in a chart; the physical range of momenta and the instability of the target background must be retained. A clock witness includes the origin, chosen null direction, monotonicity, parameter conversion, branch and the actual measured or represented interval. The ordinal of a recurrence is not a physical interval [C6]. The inverse map (3.52) is transported under the arithmetic profile of (3.3), with its nonneutral denominator predicate; the encoded value of that denominator is not a license to divide by a decoded neutral value.

## 3.4.2 Spectrum and massive little-group representations

At open level $N$, $M^2=(N-a)/\alpha'$; at closed matched level $M^2=4(N-a)/\alpha'$. At $a=1$ the open spectrum begins with a tachyon, a massless transverse vector of rank $r$ and the massive level-two state. The latter comprises $r$ grade-two states plus $r(r+1)/2$ symmetric pairs. Their sum is $r(r+3)/2=d(d-1)/2-1$, agreeing with the dimension of the massive symmetric traceless representation of $SO(d-1)$. The dimension alone does not prove representation equality. Branching that massive tensor under $SO(d-2)$ gives a transverse traceless symmetric tensor, a vector and a scalar. Their dimensions $r(r+1)/2-1$, $r$, and one match the oscillator states: the symmetric pair splits into trace and traceless parts, and the grade-two oscillator supplies the vector. The explicit null shifts of (3.28) recover the massive covariant tensor and its pairing. At $a>1$ the first open level is tachyonic and the covariant space can contain negative norms, while at $a<1$ the first open level would be massive with a vector of $d-1$ polarizations in the covariant description, not the $r$ transverse massless-vector count. Agreement of the free physical descriptions in all levels requires the critical conditions and the proper momentum domain, not a choice of reindexing.

## 3.4.3 Ground-state energy and regularization

For $n> \mathsf Z_{\mathbb Z}$ set $a_n^i=\alpha_n^i/\sqrt n$ and $a_n^{i\dagger}=\alpha_{-n}^i/\sqrt n$. Symmetric quantization of the energy of each oscillator gives $n(a_n^\dagger a_n+1/2)$. Introduce the same positive exponential regulator for all compared integer oscillators. Differentiating the geometric series yields

$$\sum_{n> \mathsf Z_{\mathbb Z}}ne^{-\epsilon n}=\frac{e^{-\epsilon}}{(1-e^{-\epsilon})^2}=\epsilon^{-2}-\frac1{12}+O(\epsilon^2).\tag{3.54}$$

Subtracting the universal $r/(2\epsilon^2)$ term in the symmetric transverse sum leaves $-r/24$, and the corresponding intercept is $a=r/24$. This finite part is not the ordinary convergent sum of positive integers. Its witness contains regulator, subtraction and limit, and the finite choice must satisfy quantum consistency. For shifted frequencies $j+s$, $j\ge \mathsf Z_{\mathbb N}$, $\mathsf Z_{\mathbb R}<s\le1$, the derivative of $e^{-s\epsilon}/(1-e^{-\epsilon})$ gives $\epsilon^{-2}-\frac12(s^2-s+1/6)+O(\epsilon)$; at $s=1/2$ the finite part before the symmetric half factor is $1/24$. Comparing it with $s=1$ reproduces the mixed shift $1/16$. The same mode frequencies must appear in the regulator on both sides of the comparison.

The zeta continuation can be derived independently: for $\operatorname{Re}s>1$, $\Gamma(s)\zeta(s)=\int_{\mathsf Z_{\mathbb R}}^\infty t^{s-1}/(e^t-1)\,dt$. Split at unity and subtract $t^{-1}-1/2+t/12$ on the lower part. The integrals of the subtracted powers give $1/(s-1)-1/(2s)+1/[12(s+1)]$; the remaining integral is holomorphic near $s=-1$. The residue of $\Gamma(s)$ at that point is minus one, giving $\zeta(-1)=-1/12$. This agrees with the finite exponential subtraction, not with an ordinary summation. A constant in the gauge-fixed stationary energy can absorb the common divergent term; this does not authorize a new ungauged Weyl-violating area term.

### 3.4.3.1 Independent Lorentz-algebra consistency

In the lightcone convention the dynamical boosts have oscillator contributions involving the reconstructed longitudinal modes. For an open string one common ordered expression is

$$J^{-i}=x^-p^i-\tfrac12\{x^i,p^-\}-\frac{i}{\alpha_{\mathsf Z_{\mathbb N}}^+}\sum_{n> \mathsf Z_{\mathbb Z}}\frac{L_{-n}^\perp\alpha_n^i-\alpha_{-n}^iL_n^\perp}{n}.\tag{3.55}$$

The full standard boost computation uses the center brackets, the Virasoro-oscillator bracket (3.13), the transverse Virasoro central polynomial, and the intercept in $p^-$. After the noncentral terms organize the ordinary Lorentz commutator, the antisymmetric transverse bilinear at each positive grade has anomaly coefficient proportional, up to the common overall bracket sign and factor, to

$$C_n=\frac{d-26}{12}\left(n-\frac1n\right)+\frac{2(a-1)}n .\tag{3.56}$$

In this conventional result [3,4], the transverse central contribution is $r(n^3-n)/(12n^2)$; reordering cross and center terms at unit intercept subtracts the corresponding 24-field coefficient, and the intercept shift contributes $2(a-1)/n$. The grade-one term is $2(a-1)$, so $a=1$ is necessary; the grade-two coefficient is then $(d-26)/8$. These two independent conditions suffice for all $n$ in (3.56). This is a consistency test in the lightcone Lorentz algebra, distinct from the two-antighost test (3.40). The present chapter uses the established full boost commutator rather than claiming a new independent derivation of every normally ordered boost term. Its two coefficients and their agreement with the covariant critical locus can be checked exactly. Neither a choice of temporal index nor changing the representation of the coefficients affects that locus.

## 3.4.4 Exact counting, partition witness and asymptotic growth

At each positive integer grade one transverse oscillator contributes $1+q^n+q^{2n}+\cdots$. The first term represents an unoccupied oscillator, not an absent oscillator definition. The trace over independent transverse states is

$$Z_{osc}(q)=q^{-a}\prod_{n\ge1}(1-q^n)^{-r},\quad d_N=[q^N]\prod_{n\ge1}(1-q^n)^{-r}.\tag{3.57}$$

The analytic product converges for $|q|<1$. The coefficient is also a formal finite calculation: no mode above $N$ contributes. Each mode with occupation $j$ in $r$ colors has multiplicity $\binom{r+j-1}{j}$; multiplying these finite coefficient arrays gives the exact recurrence

$$d_N^{(k)}=\sum_{j=\mathsf Z_{\mathbb N}}^{\lfloor N/k\rfloor}\binom{r+j-1}{j}d_{N-kj}^{(k-1)},\quad d_N^{(\mathsf Z_{\mathbb N})}=\delta_{N,\mathsf Z_{\mathbb N}}.\tag{3.58}$$

The superscript is a mode-cutoff ordinal. In an encoded implementation the base coefficient at the reference level is the encoded multiplicative unit, all others the encoded additive identity. Occupations use the tagged nonnegative domain, with an occupied reference count. A missing coefficient cannot be read as a proved neutral coefficient. At $N=1$ the count is $r$, and at $N=2$ it is $r+r(r+1)/2$. At $r=24$ the first entries are $1,24,324,319A,2564A$; the verification suite computes these from (3.58). The closed matched multiplicity is $d_N^2$, not a convolution over unequal levels. A closed trace before projection is a two-variable series; level matching is a distinct operation. A full amplitude also needs momentum integration, moduli and ghost/degeneration data; equality of oscillator traces is not a proof of amplitude equality.

For $q=e^{-t}$, $t> \mathsf Z_{\mathbb R}$, the Dedekind function satisfies $\eta(it/(2\pi))=e^{-t/24}\prod_{n\ge1}(1-e^{-nt})$, with modular inversion $\eta(-1/\tau)=\sqrt{-i\tau}\eta(\tau)$. Thus the unshifted product at small $t$ has leading form $(t/2\pi)^{r/2}\exp(A/t-rt/24)$, $A=r\pi^2/6$. Inverse coefficient extraction gives a saddle for the exponent $Nt+A/t$ at $t_*\sim\sqrt{A/N}$, with second derivative $2A/t_*^3$. The Gaussian along the vertical contour yields, under the standard dominant-cusp and remainder-arc estimates,

$$d_N\sim\frac{A^{(r+1)/4}}{2\sqrt\pi(2\pi)^{r/2}}N^{-(r+3)/4}\exp(2\sqrt{AN}).\tag{3.59}$$

The correction $-rt/24$ does not change this leading asymptotic. For $r=24$ the constant simplifies to $1/\sqrt2$, so $d_N\sim 2^{-1/2}N^{-27/4}e^{4\pi\sqrt N}$. The leading logarithm can alternatively be found by expanding the logarithm of each factor, then summing the geometric progression $1/(e^{jt}-1)\sim1/(jt)$ in the dominant small-$t$ term. The saddle calculation gives a high-level asymptotic, not a certified finite error estimate for every $N$; the exact recurrence provides independent finite checks. With $M\sim\sqrt{N/\alpha'}$ open and $M\sim2\sqrt{N/\alpha'}$ closed (multiplicity squared), the leading entropy $k_B\log d$ grows with common mass slope $4\pi k_B\sqrt{\alpha'}$. Hence the free critical inverse Hagedorn scale is

$$\beta_H=4\pi\sqrt{\alpha'},\qquad k_BT_H=1/\beta_H.\tag{3.60}$$

The dimension of $\alpha'$ is length squared; this expression has the correct inverse-energy dimension in natural units. It concerns the exponential free one-string density, not a demonstrated interacting thermal phase or cosmological prediction.

## 3.4.5 Contractible quartets and covariant-to-lightcone reconstruction

The critical covariant BRST description keeps target covariance but uses an indefinite carrier; the lightcone description makes positivity explicit on a regular chart. The no-ghost comparison relates their *physical quotients*, not arbitrary raw Fock vectors. We now construct a finite filtered witness of this reduction. Work in a relative, fixed-momentum, neutral-total-weight block with $p^+\ne\mathsf Z_{\mathbb R}$. The stationary antighost and weight conditions are imposed separately. With the down ghost reference $c_1v$, each positive mode has longitudinal and ghost creators $\alpha_{-n}^\pm,c_{-n},b_{-n}$. The leading differential in a lightcone filtration is $d_\ell=-\alpha_{\mathsf Z_{\mathbb N}}^+\sum_{n\ne \mathsf Z_{\mathbb Z}}c_{-n}\alpha_n^-$. At positive $n$, the annihilator $\alpha_n^-$ acts on $\alpha_{-n}^+$ with coefficient $-n$; at negative $n$, the ghost annihilator acts on $b_{-n}$ and the longitudinal factor creates $\alpha^-$. Rescale by the invertible mode magnitude and $\alpha_{\mathsf Z_{\mathbb N}}^+$ to obtain a quartet with even polynomial generators $x,y$ and odd generators $\theta,\beta$. The leading differential and partner are

$$d_\ell=\theta\partial_x+y\partial_\beta,\qquad s_\ell=x\partial_\theta+\beta\partial_y.\tag{3.61}$$

Left odd derivatives are used. On generators, $d_\ell x=\theta$, $d_\ell\beta=y$, $s_\ell\theta=x$, $s_\ell y=\beta$, with the other images neutral. Each squares to the neutral endomorphism, and their anticommutator is the occupation Euler operator on the four generators because the anticommutator is an even derivation acting as identity on each generator. On a monomial with occupation $q> \mathsf Z_{\mathbb N}$, division by $q$ contracts it. Sum over modes; let $i$ insert the quartet vacuum and $p_\perp$ project onto it, retaining transverse matter. With $h=s_\ell/q$ on positive total quartet occupation and neutral on the complement,

$$d_\ell h+hd_\ell=\mathsf I-ip_\perp,\quad p_\perp i=\mathsf I,\quad h^2=hi=p_\perp h=\mathsf Z_{\mathrm{Op}}.\tag{3.62}$$

The no-occupation monomial is the multiplicative unit and a legitimate quartet vacuum. The discarded nonvacuum part is contractible, not assumed empty. The division is only on the positive occupation domain. No such contraction has been defined when the lightcone normalization $\alpha_{\mathsf Z_{\mathbb N}}^+$ is neutral. A comparison on that exceptional momentum would require a different proof (see the explicit open block of Section 3.3.5).

### 3.4.5.1 Finite filtered reconstruction of the full relative charge

Give $\alpha^+$ filtration degree $+1$, $\alpha^-$ degree $-1$ and ghosts and transverse oscillators degree zero. On a complete fixed level, this degree is bounded. Let $\delta=Q_{rel}-d_\ell$; it has nonnegative filtration degree and $h$ raises degree by one. The finite geometric inverses

$$I=(\mathsf I+h\delta)^{-1}i,\quad P=p_\perp(\mathsf I+\delta h)^{-1},\quad H=(\mathsf I+h\delta)^{-1}h\tag{3.63}$$

are well defined because $h\delta$ and $\delta h$ are nilpotent on the finite block. Here capital $P$ maps to the transverse carrier, whereas the lower-case projection in (3.62) acts before perturbation. The inclusion satisfies $I=i-h\delta I$. Applying $d_\ell$ and using $d_\ell h=1-ip_\perp-hd_\ell$, together with $d_\ell\delta+\delta d_\ell=-\delta^2$, gives $(1+h\delta)Q_{rel}I=ip_\perp\delta I$, hence $Q_{rel}I=I(p_\perp\delta I)$. The induced differential is neutral because the retained relative transverse carrier is concentrated at ghost degree one. The homological perturbation identities then give $PI=\mathsf I$, $PQ_{rel}=\mathsf Z_{\mathrm{Op}}$, and

$$Q_{rel}H+HQ_{rel}=\mathsf I-IP.\tag{3.64}$$

For verification one can multiply the finite inverses out: in the homotopy relation adjacent terms cancel using (3.62) and $d_\ell\delta+\delta d_\ell=-\delta^2$; the remaining boundary terms are the identity and the two corrected maps. In particular a closed $\psi$ obeys $\psi=IP\psi+Q_{rel}H\psi$. Its difference from the lifted transverse representative has explicit primitive $H\psi$. The formulas are an application of finite homological perturbation on the stated block, not a uniform convergence proof for a momentum-integrated string amplitude. The relative ghost normalization and the matter pairing yield the usual no-ghost comparison: transverse leading representatives have positive oscillator pairing and higher positive-filtration terms in two lifted representatives do not contribute because the longitudinal pairing balances opposite filtration degrees. This uses the usual invariant pairing and the regular momentum domain. The absolute stationary ghost partner provides additional cohomology degree; the closed case combines the two chiral carriers with level matching and the semirelative condition. The physical pairing must be transported independently when comparing computational bases.

### 3.4.5.2 Finite determinant and normal-ordering comparison

With the same frequency regulator for a longitudinal bosonic pair and the odd pair, the stationary symmetric expression for the bosons is $\frac12\sum_{n\ne \mathsf Z_{\mathbb Z}}\eta_{ab}\alpha_{-n}^a\alpha_n^b=\sum_{n> \mathsf Z_{\mathbb Z}}\eta_{ab}\alpha_{-n}^a\alpha_n^b+\sum_{n> \mathsf Z_{\mathbb Z}}n$ on the paired longitudinal modes. The contraction trace is two. In the down ghost convention, $\sum_{n\ne \mathsf Z_{\mathbb Z}}nb_{-n}c_n=\sum_{n> \mathsf Z_{\mathbb Z}}n(b_{-n}c_n+c_{-n}b_n)-\sum_{n> \mathsf Z_{\mathbb Z}}n$. The constants cancel mode by mode. In a Gaussian integral the two bosons supply inverse square-root determinants and the matched odd pair the determinant on the corresponding nonstationary domain. Neither argument includes the stationary modes, center momentum integration or the moduli measure, which require separate insertions and regularization. One may record this as a finite paired determinant witness with a common cutoff; taking two unrelated cutoffs can leave a spurious finite remainder. This is why matching a vacuum trace without its carrier, regulator and stationary sector is insufficient for physical equivalence.

### 3.4.5.3 Algebraic all-level relative no-ghost result

The finite filtered argument is uniform as a theorem about each algebraic oscillator level, although the sizes of the matrices are not uniformly bounded. Here the underlying carrier is the algebraic Fock space (finite linear combinations of finite-occupation states), with critical $d=26$, intercept one, real fixed on-shell momentum with $p^+\ne \mathsf Z_{\mathbb R}$, and the relative conditions $b_{\mathsf Z_{\mathbb N}}=L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathrm{Op}}$. Normalize the Hermitian relative pairing by the $c_{\mathsf Z_{\mathbb N}}$ insertion so that the down ghost reference has unit pairing, as in Section 3.3.4. The charge is nilpotent by (3.41); its graded adjointness on this relative carrier follows from that of the full charge: on $L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathrm{Op}}$ the stationary decomposition is $Q=Q_{rel}+b_{\mathsf Z_{\mathbb N}} M+c_{\mathsf Z_{\mathbb N}}L_{\mathsf Z_{\mathbb N}}^{tot}$, and the term $M$ from moving $Q$ past the $c_{\mathsf Z_{\mathbb N}}$ insertion pairs to zero between states annihilated by $b_{\mathsf Z_{\mathbb N}}$. Indeed, for relative states $x,y$, write $y=b_{\mathsf Z_{\mathbb N}}c_{\mathsf Z_{\mathbb N}}y$ using $\{b_{\mathsf Z_{\mathbb N}},c_{\mathsf Z_{\mathbb N}}\}=1$. Moving $b_{\mathsf Z_{\mathbb N}}$ to the first argument gives zero since $b_{\mathsf Z_{\mathbb N}}x=\mathsf Z_V$, independently of the graded sign convention. The graded Jacobi identity gives $[b_{\mathsf Z_{\mathbb N}},M]=[L_{\mathsf Z_{\mathbb N}}^{tot},c_{\mathsf Z_{\mathbb N}}]-[Q,1]=\mathsf Z_{\mathrm{Op}}$, so $My$ is relative. In the convention where the full charge is Hermitian, $\langle Qx,c_{\mathsf Z_{\mathbb N}}y\rangle=\langle x,My-c_{\mathsf Z_{\mathbb N}}Qy\rangle=-\langle x,c_{\mathsf Z_{\mathbb N}}Qy\rangle$; the equivalent graded BPZ convention inserts its usual parity sign. Since $Q$ agrees with $Q_{rel}$ on the stationary relative subspace, exact states pair trivially with closed relative states.

For every level $N$, use the complete finite oscillator block, not a truncation that deletes states inside the level. There are finitely many partitions of $N$ and finitely many species. The degree in Section 3.4.5.1 is between $-N$ and $N$. The only degree-minus-one contribution of the relative charge is $d_\ell$; the transverse zero-mode terms have degree zero, the other longitudinal zero-mode term has degree plus one, the nonzero longitudinal quadratic terms have degree zero and the ghost cubic term has degree zero. Therefore $h\delta$ and $\delta h$ raise degree by at least one and their powers above $2N$ vanish, including for arbitrarily large finite $N$. Equations (3.63)–(3.64) provide the retraction at every such level. Since the retained carrier has ghost number one, the induced differential vanishes; all other relative ghost numbers have zero cohomology on this regular domain.

The pairing is also controlled algebraically: nonzero longitudinal contractions pair an $\alpha^+$ with an $\alpha^-$, the ghost insertion has degree zero, and transverse contractions have degree zero. Thus homogeneous oscillator states can pair nontrivially only if their filtration degrees sum to zero. Each lifted transverse state $Iv$ has degree-zero component $iv$ and all corrections have strictly positive degree. It follows that $\langle Iv,Iw\rangle_{rel}=\langle v,w\rangle_\perp$, with the latter the positive transverse Fock pairing. Any closed state equals its lift plus an exact state by (3.64). This proves positivity of the relative cohomology, rather than positivity of the entire indefinite Fock carrier. Its dimension at level $N$ is exactly $d_N$ of (3.57). The argument is at arbitrary algebraic level; it is not a numerical extrapolation from finitely many tested levels. At nonzero real momentum a null direction with nonzero lightcone component can be chosen; the zero-momentum complex is not covered. The tachyonic mass shell is not removed by positivity of the polarization pairing. A Hilbert completion, momentum-integrated topology, exceptional cohomology, and interacting amplitudes require separate treatment. The established old-covariant/no-ghost comparison cited elsewhere in this chapter has wider formulations; the proof here concerns specifically the critical relative BRST carrier.

# 3.5 Witness preservation, quotient certification and convention scope

## 3.5.1 A finite decision procedure for physical states

A canonical witness for a level block must identify its complete basis, coefficient domain, momentum branch, ghost grade, normal ordering, constraint matrices and pairing. In the old-covariant case calculate $D_N$ from $L_1,L_2$, a kernel basis $B$, and its restricted Gram matrix $G_K=B^\dagger G B$. The kernel of $G_K$ gives the radical expressed in physical coordinates. Choose a complement, calculate the descended Gram matrix and its inertia, and supply the change-of-basis matrices and rank certificates. A negative eigenvalue in the surviving physical form is evidence of a negative-norm physical state. A negative eigenvalue of the raw indefinite oscillator form is not. Exact rational coefficients and algebraic-number representations can be used at special momenta; general real or complex coefficients require their appropriate domains and error/decidability limits. Rank at an exceptional momentum cannot be inferred by a generic matrix inversion without checking its denominator.

For the critical BRST complex use complete level and ghost blocks and the finite projector construction of Chapter 2. With an auxiliary positive definite metric (not the physical indefinite pairing), choose harmonic representatives in the kernel of $Q$ orthogonal to the image. A contracting homotopy $h_Q$ and projector $P_Q$ satisfy $Qh_Q+h_QQ=\mathsf I-P_Q$, $QP_Q=P_QQ=\mathsf Z_{\mathrm{Op}}$, $P_Q^2=P_Q$. These identities certify the cohomology reduction if the matrices are defined on the full declared finite complex. Pairing the survivors uses the original BPZ or induced Hermitian physical form, not the auxiliary metric. A complete computation reports the differential square, closure and image checks, rank, basis, primitive and Gram data. Two quotients of equal dimension can carry different physical norms or little-group actions. To compare them, provide an intertwiner of the corresponding actions and pairings. In the regular lightcone chart (3.63) supplies a chain-equivalence witness with a preimage for discarded states.

## 3.5.2 Exact cutoff defect and what it proves

**Proposition 3.3 (truncation anomaly decomposition).** For any projector $P$ on a carrier where all the displayed products are defined, let $Q_P=PQP$ on its image. Then

$$Q_P^2=PQ^2P-PQ(\mathsf I-P)QP.\tag{3.65}$$

*Proof.* Insert $P+(\mathsf I-P)=\mathsf I$ between the two factors of $Q$ in $PQ^2P$ and rearrange. The identity is valid even when the original $Q$ is anomalous. The first term is the projection of that anomaly; the second is the omitted intermediate transition. $\square$

Take a four-dimensional graded space with $u$ at reference grade, $v,w$ at grade one, $z$ at grade two, $Qu=v+w$, $Qv=z$, $Qw=-z$, $Qz=\mathsf Z_{V}$. The original charge is nilpotent by cancellation. Project onto $u,v,z$. Then $Q_P^2u=z$ and the omitted transition is $-z$. A projector preserving the grade can fail to preserve the differential even when its input and output dimensions look consistent. Conversely a projected zero square can hide a full anomaly: the projection may erase its image. To certify a faithful computation, check the full-domain anomaly independently and the omitted transition (or the stronger closure of the retained subspace). A complete union of free fixed-total-level blocks at fixed momentum is invariant under $Q$ in the critical theory because $[Q,N^{tot}]=\mathsf Z_{\mathrm{Op}}$; it does not follow that a finite mode or factor-count truncation is invariant. Nor does it prove convergence of interacting amplitudes as the level cutoff increases.

For homogeneous operators $A,B$ of parities $a,b$, the same insertion proves

$$[PAP,PBP]_{gr}=P[A,B]_{gr}P-PA(1-P)BP+(-1)^{ab}PB(1-P)AP.\tag{3.66}$$

For a product the single omitted term is $PABP-PAPBP=PA(1-P)BP$. These identities generalize the BRST test to stress and operator products in Chapter 4. A representation-reduction witness must identify which operation and intermediate domain it preserves. If the retained subspace is invariant under both operations the defects vanish there; if not, cancellation of defects in one bracket does not imply each product is preserved. Under invertible basis transfer $S$, transform $P,Q,A,B$ by conjugation and transport the pairing contragrediently. Every defect transforms by the same conjugation, so the zero/nonzero conclusion is basis-independent. The arithmetic-transport theorem (3.3) likewise applies without changing the physical obstruction.

## 3.5.3 Conventions and comparison notes

The following source-related qualifications are established by the indicated derivations; the external lecture equations have not all been independently audited.

| Lecture identifiers | Treatment in this chapter |
|---|---|
| 3.16–3.18 | Auxiliary metric determinant has absolute factor; equivalence requires positive branch; (3.6). |
| 3.155–3.158 | Spurious grade-two norm is $2(d-26)$ in positive seed convention; (3.28). |
| 3.159–3.161 | Scalar ansatz inequality branches and singular denominators treated before division; (3.29). |
| 3.185–3.191 | Half-integral mixed oscillators yield integral stresses and weight $1/16$; (3.22). |
| 3.208–3.209 | Opposite DD gradient sign and distinct chiral arguments; Section 3.2.2.1. |
| 3.217–3.219 | Coupled vector and scalar constraint; explicit longitudinal Proca gauge; (3.25). |
| 3.242–3.249 | Vary traceless antighost with its metric constraint; (3.32)–(3.33). |
| 3.269–3.273 | Ghost $bc$ coefficient and finite central calculation; (3.36)–(3.37). |
| 3.289–3.293 | Charge square and intercept convention checked separately; (3.38)–(3.42). |
| 3.327–3.329 | Real Fourier fields, auxiliary phase and BPZ pairing; (3.48)–(3.50). |
| 3.338–3.343 | Lightcone chart requires nonneutral $p^+$; smooth map has stronger derivative condition; (3.52). |
| 3.359 | Massive symmetric traceless representation has $d(d-1)/2-1$ states. |
| 3.361–3.367 | Symmetric oscillator energy, regulated finite part and boost consistency; (3.54)–(3.56). |
| 3.374–3.379 | Correct asymptotic coefficient, power and inverse Hagedorn length; (3.59)–(3.60). |

# 3.6 Worked exercises and explicit witnesses

The eleven exercise identifiers below follow the original lecture order of the external lecture. The formulas use the decoded notation defined at the beginning of this chapter; the additional checks illustrate typed transport rather than replacing those derivations.

**Exercise 3.2.1 — Equal-time oscillator algebra.** Starting with $\{X,\mathcal P\}=\eta\delta$, differentiate in the spatial arguments to obtain the two terms in (3.10). The derivative in the second argument is the negative of the first, so the two cross terms in the same chirality add, while the mixed terms cancel. Integrating $W_+$ against $e^{im(\tau+\sigma)}$ and $W_-$ against $e^{im(\tau-\sigma)}$ gives opposite signs in the spatial derivative of the selector and thus the same $-im\eta\delta_{m+n,\mathsf Z_{\mathbb Z}}$ Poisson bracket. Multiply by $i$ for quantization. Inserting the two oscillator brackets and the center bracket into $[X(\sigma),\mathcal P(\sigma')]$ returns $i\eta[1+\sum_{n\ne \mathsf Z_{\mathbb Z}}e^{in(\sigma-\sigma')}]/(2\pi)$. The first term is indispensable and belongs to the occupied reference canonical pair.

**Exercise 3.2.2 — Fourier projection of the stress.** Substitute $\partial_+X=\sqrt{\alpha'/2}\sum_n\alpha_ne^{-in\sigma^+}$ and take the coefficient of $e^{-im\sigma^+}$ in $(\partial_+X)^2/\alpha'$. The result is $\frac12\sum_k\alpha_{m-k}\cdot\alpha_k$. The tilde modes give the other chirality. At reference grade, reorder the $k,-k$ terms to obtain $\alpha_{\mathsf Z_{\mathbb N}}^2/2+N$ plus the normal-ordering constant; the scalar reordering contribution at nonreference grades vanishes by the Kronecker selector.

**Exercise 3.2.3 — Virasoro-oscillator commutator.** In (3.12), commute $\alpha_n^\mu$ through the first and second factors. The two contributions are $\frac12\sum_k[k\delta_{k+n,\mathsf Z_{\mathbb Z}}\alpha_{m-k}^\mu+(m-k)\delta_{m-k+n,\mathsf Z_{\mathbb Z}}\alpha_k^\mu]$. Each selected coefficient is $-n/2$, giving (3.13). Metric contraction raises the correct index; the sign of the temporal metric does not introduce another factor.

**Exercise 3.2.4 — Sufficiency of the first two positive modes.** Assume the first two annihilate $\psi$. If $n\ge2$ and $L_n\psi=\mathsf Z_{V}$, the commutator of $L_1,L_n$ annihilates it. It equals $(1-n)L_{n+1}$, and $1-n$ is nonneutral. Induct. No central term appears because the sum of grades is positive. The induction would fail for an arbitrary truncated pair not satisfying the Virasoro commutator.

**Exercise 3.2.5 — Grade-two spurious vector.** For $\chi=(2L_{-2}+3L_{-1}^2)|h\rangle$, the weight constraint gives $h+2=1$. Using $h=-1$, the two positive actions in (3.28) are respectively neutral and $(d-26)|h\rangle$. Its norm is $\langle h|(2L_2+3L_1^2)\chi\rangle=2(d-26)$ with unit seed pairing. For a closed chiral sector this corresponds to $M^2=4/\alpha'$. It is physical spurious only when the positive constraints hold.

**Exercise 3.2.6 — Scalar ansatz.** With $x=2(a-2)$, $E=\eta+2c_3kk$, $v=c_2k$, substitute into (3.27) and solve first $c_2=-1-2c_3x$, then the trace equation for $c_3$. This gives (3.29) on its regular branch. The Gram contraction is $2[d+4c_3x+4c_3^2x^2+c_2^2x]$. Its substitution gives the factored numerator and squared denominator in (3.29). At $x=\mathsf Z_{\mathbb R}$ or $x=1/2$ solve the original equations as in that section. A typed undefined inverse is not a vanishing norm.

**Exercise 3.2.7 — NN endpoints.** In the first line of (3.21), differentiate $\cos n\sigma$ to get $-n\sin n\sigma$, which vanishes at both endpoints for integer grades. The center and linear temporal term are spatially constant. This verifies the Neumann conditions mode by mode, and for the full solution when termwise differentiation is justified by the declared function space.

**Exercise 3.2.8 — Exchanging ND and DN.** Use $f(u+2\pi)=-f(u)$ and the sum or difference of reflected chiral waves. At the Dirichlet edge the fluctuation cancels; at the Neumann edge its spatial derivative cancels. The half-integer spectrum is the same but the right-moving relative sign changes. The map exchanges the edge conditions and must also exchange the corresponding boundary witness.

**Exercise 3.2.9 — Mixed gluing.** At the Neumann edge, $\partial_\sigma X=\mathsf Z_{V}$ gives $\partial_+X=\partial_-X$; at the Dirichlet edge, fixed target value gives $\partial_\tau X=\mathsf Z_{V}$ and $\partial_+X=-\partial_-X$. Both imply equality of the two stresses. Equality of stresses alone would not specify which derivative gluing was imposed.

**Exercise 3.2.10 — Massive open level two.** Use $v=-Ek$ and $\operatorname{tr}E-2k\cdot Ek=\mathsf Z_{K}$. In the rest frame the 25 transverse-to-$k$ descendants remove spatial $v$ and the scalar null vector removes its temporal component. Consequently $E$ is purely spatial and traceless. Its rank is $25\cdot26/2-1=324$. The oscillator norm is twice the positive spatial tensor norm. The discarded components are accompanied by their null preimages, not arbitrarily projected out.

**Exercise 3.3.1 — Tachyon, vector and auxiliary field.** The tachyon charge is $(\alpha'p^2-1)c_{\mathsf Z_{\mathbb N}}c_1t v_p$; three-ghost saturation gives its free kinetic operator. The vector and auxiliary components in (3.49) vanish after the gauge shift by $k\lambda,h\lambda$ because $k^2=2h$. Solve $B'=k\cdot A/2$ and substitute into the vector equation or complete the square (3.50). Both return the Maxwell operator. Reality and the Fourier phase enter the pairing, rather than being inferred from the mass formula alone.

### 3.6.1 Additional exact worked checks

**Neutral grade versus empty carrier.** A reference closed oscillator $\alpha_{\mathsf Z_{\mathbb N}}=\sqrt{\alpha'/2}p$ with $p$ neutral is an occupied reference operator whose scalar payload is neutral on that fiber. Deleting the reference label in (3.11) would also delete the nonzero center bracket. In the odd stationary pair the two individual operators square to the neutral operator yet anticommute to unity. These are three different evidence predicates.

**Exact central cancellation.** With $d=26,m=2$, (3.14) gives 13 and (3.37) gives minus 13. With $d=25$ the sum is minus one half. The transported rational algebra must retain this sign and distinguish the result from both `Unknown` and `Absent`. An observed cancellation at grade one is not evidence of criticality because the central polynomial vanishes there for every rank.

**Boundary charge orientation.** For an oriented flat patch with tangent directions $(\tau,\sigma)$ the two-form pullback contains $B_{\mu\nu}\dot X^\mu X'^\nu$. Reversing the spatial orientation changes the sign of the oriented integral while preserving the area and stress. The orientation label is required even when two area values coincide.

**Finite complete spectrum.** At $r=24,N=2$, the two oscillator partitions have 24 and 29A states, not two copies of a single rank-24 state. The arithmetic sum is 324; the symmetric massive rest-frame quotient in Section 3.2.2.5 yields the same dimension by a distinct calculation and supplies its representation and pairing. This is a stronger cross-check than equality of a numerical count alone.

# 3.7 Witness bridges and independent dynamics

## 3.7.1 Canonical identity and typed bridge composition

Following [C2], a canonical mathematical object declares its carrier and equality mode independently of notation. In this chapter the following bridge profiles are required. Each specifies its source/target, hypotheses, preservation claim, expected loss, proof status and replay identity. Different maps can have different equivalence types even if their spectra agree.

| Bridge | Equality type and preserved data | Required inverse or evidence |
|---|---|---|
| Arithmetic transport | Isomorphism of transported algebra | Encoding and decoding, operations and topology when needed |
| Worldsheet chart | Gauge equivalence of embeddings/metrics | Diffeomorphism and inverse, boundary/period and orientation |
| Auxiliary metric elimination | On-branch equivalence modulo Weyl | Positive proportionality and metric equation |
| Fourier reconstruction | Isomorphism onto stated mode image | Reference variables and complete mode inversion |
| Old-covariant null quotient | Declared equivalence, not raw bijection | Constraint and radical witnesses, Gram form |
| BRST reduction | Chain homotopy equivalence on declared block | $I,P,H$ and identities |
| Lightcone comparison | Equivalence of regular physical quotients | Chart domain, constraints, pairing, reconstructed modes |
| Level or mode cutoff | Reduction with expected loss | Invariant block or explicit defect and tail estimate |

**Proposition 3.4 (composition of preservation bridges).** Let $F:X\to Y$ and $G:Y\to Z$ be admissible on their specified domains and suppose observables satisfy $O_YF=O_X$ and $O_ZG=O_Y$. Then $O_ZGF=O_X$. If $F,G$ are chain maps, their composite is a chain map. If they are chain homotopy equivalences with reverse maps and homotopies, their composite has a reverse and homotopy: for $I_1P_1=1-QH_1-H_1Q$ and $I_2P_2=1-Q'H_2-H_2Q'$ on the intermediate carrier, the composite homotopy on the first carrier is $H_1+I_1H_2P_1$, by substitution and the chain-map identities. Domain matching and pairing compatibility are additional hypotheses; equality of outputs of unrelated maps does not establish a bridge. $\square$

Thus a complete witness chain can begin with a worldsheet chart, extract modes, form a critical Fock block, certify the BRST reduction and compare its physical pairing with lightcone reconstruction. A replay of the chain may be valid on an algebraic domain without providing a uniform analytic limit. If a bridge is conjectural rather than proven, that status propagates into any conclusion depending on it. The contract's evidence-gap rule prevents repeated successful samples from silently upgrading such a bridge to a theorem.

## 3.7.2 Physical and recurrent time

Let $U_{t',t}$ be physical evolution on an admissible target clock branch, where $t$ now denotes a chosen physical time coordinate (for example $X^+$ in Section 3.4). In the free model it is generated by the corresponding reduced Hamiltonian. Let $W(t)$ be the canonical physical witness, $\widetilde W_j$ a recurrent computation record and $\mathcal E_j$ the evidence layer, as in Chapters 1 and 2 and [C7]. Their update laws have different types:

$$W(t')=\mathcal T_{t',t}W(t),\qquad \widetilde W_{j+1}=\mathcal R(\widetilde W_j,W(t'),\mathcal E_j),\qquad \mathcal E_{j+1}=\mathcal V(\mathcal E_j,\Pi_{j+1}).\tag{3.67}$$

The first relation encodes the physical solution map or quantum evolution, the second is a computational recurrence, and the third is an evidence update requiring new validation data. The replay index $j$ need not be a physical time step. A repeated record cannot by itself establish an external observation or a new physical interaction. For classical free histories the solution map composes by uniqueness of the wave equation on compatible initial and boundary data. For quantum free evolution on a physical clock branch, $U(t'',t')U(t',t)=U(t'',t)$ and $U(t',t)^\dagger U(t',t)=\mathsf I$ on its positive physical domain. If represented before quotienting, require the evolution to preserve the constraint and the image of the differential.

For an even generator $K$ commuting with $Q$ on an invariant domain, $QK\psi=KQ\psi$ implies preservation of both closed and exact states. The induced operator $K_H[\psi]=[K\psi]$ is well-defined. If $K=Qh+hQ$ with odd $h$, its induced action is neutral on cohomology. This is the first test of any proposed additional witness dynamics: a deformation acting only through a chain homotopy can alter representatives without changing physical propagation. A self-adjoint induced generator (with a specified analytic domain) generates a unitary group by the spectral theorem. Commutation as a formal algebraic identity is not by itself a proof of self-adjointness or analytic existence.

## 3.7.3 A candidate independent dynamics and its falsification conditions

As a research extension, consider a finite positive internal witness carrier $\mathcal K$ with self-adjoint dimensionless operator $J$ and a reference eigenstate with eigenvalue neutral. Tensor the free critical state space with $\mathcal K$. The original charge $Q\otimes\mathsf I$ remains nilpotent and the free cohomology tensors with $\mathcal K$ if this is the full carrier. Suppose a proposed *reduced* target lightcone Hamiltonian is

$$K_\lambda=p^-\otimes\mathsf I+\frac{\lambda}{2\alpha'p^+}\mathsf I\otimes J .\tag{3.68}$$

Here $\lambda$ is dimensionless, and the formula is restricted to a nonneutral $p^+$ branch; the original theory is recovered on the reference eigenstate or at neutral $\lambda$ (with extra degeneracy still present if the full $\mathcal K$ is retained). **Excluded naive reduced formula (not a physical spectrum).** If one formally infers a mass from (3.68) using the undeformed lightcone kinematic relation, the result would be $M^2_{\rm trial}=(N-a+\lambda j)/\alpha'$ on an eigenvector of $J$. This trial dispersion is inconsistent with retaining the original covariant constraints for a nonneutral $\lambda j$; it is written only as the input to the obstruction test below. It commutes with the original free BRST charge as an additional operator on the tensor carrier, and is self-adjoint on a suitable fixed-$p^+$ physical block when $J$ is. However, **this is not yet a covariant string theory**: the original $L_{\mathsf Z_{\mathbb N}}$ condition fixes the undeformed mass shell, so shifting the physical dispersion cannot be justified by simply reusing the old charge and shell. An enlarged worldsheet action or a compatible modified set of constraints and Lorentz generators is needed. A naive addition of $\lambda J$ only to the stationary Virasoro mode changes $[L_m,L_{-m}]$ relative to the Witt term by $-2m\lambda J$; retaining the other modes then gives an anomaly unless this change is compensated. This explicit obstruction is an important guard against conflating a computable reduced evolution with a consistent covariant theory.

A defensible candidate would have to specify its physical internal degrees, worldsheet stress, quantum central charge, ghost structure, BRST charge, boundary sectors, Lorentz transformations, interaction vertices and anomaly conditions. It would also need to prove positivity and recover the established theory in a precise limit. The excluded reduced formula would formally suggest a difference $\Delta M^2_{\rm trial}=\lambda(j_1-j_2)/\alpha'$ at fixed oscillator level, but this is not a prediction of a consistent string theory. A different covariant completion need not retain that trial dispersion. The compatibility theory predicts no such splitting. The proposed extension is a testable mathematical research direction only after a consistent physical model and experimentally applicable observables have been established. No evidence for an actual new particle, dimension, mass shift or modified critical rank is supplied by the Witness Contract alone.

# 3.8 Source equation concordance

The external lecture sequence spans printed pages 33–97 and equation identifiers 3.1–3.386 with additional lettered subequations. The concordance maps these identifiers to subject locations, not one-to-one equality of differently normalized formulas or an independent audit of the complete lecture. Section 3.6 includes all eleven source exercise identifiers.

**Inherited printed equation inventory: 435 distinct identifiers.** In the index, abbreviated end numbers denote subsections sharing the same initial prefix; e.g. 3.2.1.1–2 means 3.2.1.1 through 3.2.1.2. A range points to the corresponding treatment, not to identical equation numbers.

| Source | Page | Local locus | Source | Page | Local locus |
|---|---:|---|---|---:|---|
| 3.1 | 34 | 3.1.1–3.1.2 | 3.2 | 34 | 3.1.1–3.1.2 |
| 3.3 | 34 | 3.1.1–3.1.2 | 3.4 | 34 | 3.1.1–3.1.2 |
| 3.5 | 34 | 3.1.1–3.1.2 | 3.6 | 34 | 3.1.1–3.1.2 |
| 3.7 | 34 | 3.1.1–3.1.2 | 3.8 | 35 | 3.1.1–3.1.2 |
| 3.9 | 35 | 3.1.2 | 3.10 | 35 | 3.1.2 |
| 3.11 | 35 | 3.1.2 | 3.12 | 35 | 3.1.2 |
| 3.13 | 35 | 3.1.2 | 3.14 | 36 | 3.1.2 |
| 3.15 | 36 | 3.1.2 | 3.16 | 36 | 3.1.2 |
| 3.17 | 36 | 3.1.2 | 3.18 | 36 | 3.1.2 |
| 3.19 | 36 | 3.1.2 | 3.20 | 36 | 3.1.2 |
| 3.21 | 36 | 3.1.3 | 3.22 | 37 | 3.1.3 |
| 3.23 | 37 | 3.1.3 | 3.24 | 37 | 3.1.3 |
| 3.25 | 37 | 3.1.3 | 3.26 | 37 | 3.1.3 |
| 3.27 | 37 | 3.1.3 | 3.28 | 38 | 3.1.4 |
| 3.29 | 38 | 3.1.4 | 3.30 | 38 | 3.1.4 |
| 3.31 | 38 | 3.1.4 | 3.32 | 38 | 3.1.4 |
| 3.33 | 38 | 3.1.4 | 3.34 | 38 | 3.1.4 |
| 3.35 | 38 | 3.1.4 | 3.36 | 39 | 3.1.4 |
| 3.37 | 39 | 3.1.4 | 3.38 | 39 | 3.1.4 |
| 3.39 | 39 | 3.1.4 | 3.40 | 39 | 3.1.4 |
| 3.41 | 39 | 3.1.4 | 3.42 | 39 | 3.1.4 |
| 3.43 | 39 | 3.1.4 | 3.44 | 39 | 3.1.4 |
| 3.45 | 3A | 3.1.4 | 3.46a | 3A | 3.1.4 |
| 3.46b | 3A | 3.1.4 | 3.47 | 3A | 3.1.4 |
| 3.48 | 3A | 3.1.4 | 3.49a | 3A | 3.1.4 |
| 3.49b | 3A | 3.1.4 | 3.50 | 3A | 3.1.4 |
| 3.51 | 3A | 3.1.4 | 3.52 | 41 | 3.1.4 |
| 3.53a | 41 | 3.1.4 | 3.53b | 41 | 3.1.4 |
| 3.53c | 41 | 3.1.4 | 3.54 | 41 | 3.1.4 |
| 3.55 | 41 | 3.1.4 | 3.56 | 41 | 3.1.4 |
| 3.57 | 41 | 3.1.4 | 3.58a | 41 | 3.2.1.1–2 |
| 3.58b | 42 | 3.2.1.1–2 | 3.59 | 42 | 3.2.1.1–2 |
| 3.60 | 42 | 3.2.1.1–2 | 3.61 | 42 | 3.2.1.1–2 |
| 3.62 | 42 | 3.2.1.1–2 | 3.63 | 42 | 3.2.1.1–2 |
| 3.64a | 43 | 3.2.1.1–2 | 3.64b | 43 | 3.2.1.1–2 |
| 3.64c | 43 | 3.2.1.1–2 | 3.65 | 43 | 3.2.1.1–2 |
| 3.66 | 43 | 3.2.1.1–2 | 3.67 | 43 | 3.2.1.1–2 |
| 3.68 | 43 | 3.2.1.1–2 | 3.69 | 43 | 3.2.1.1–2 |
| 3.70 | 43 | 3.2.1.1–2 | 3.71 | 43 | 3.2.1.3 |
| 3.72 | 44 | 3.2.1.3 | 3.73 | 44 | 3.2.1.3 |
| 3.74 | 44 | 3.2.1.3 | 3.75 | 44 | 3.2.1.3 |
| 3.76 | 44 | 3.2.1.3 | 3.77 | 44 | 3.2.1.3 |
| 3.78a | 44 | 3.2.1.3 | 3.78b | 44 | 3.2.1.3 |
| 3.79 | 44 | 3.2.1.3 | 3.80 | 45 | 3.2.1.3 |
| 3.81 | 45 | 3.2.1.3 | 3.82 | 45 | 3.2.1.3 |
| 3.83 | 46 | 3.2.1.3 | 3.84 | 46 | 3.2.1.3 |
| 3.85 | 46 | 3.2.1.3 | 3.86 | 46 | 3.2.1.3 |
| 3.87 | 46 | 3.2.1.3 | 3.88 | 46 | 3.2.1.3 |
| 3.89 | 47 | 3.2.1.3–4 | 3.90 | 47 | 3.2.1.3–4 |
| 3.91 | 47 | 3.2.1.3–4 | 3.92a | 47 | 3.2.1.3–4 |
| 3.92b | 47 | 3.2.1.3–4 | 3.92c | 47 | 3.2.1.3–4 |
| 3.93a | 47 | 3.2.1.3–4 | 3.93b | 47 | 3.2.1.3–4 |
| 3.93c | 47 | 3.2.1.3–4 | 3.94 | 47 | 3.2.1.3–4 |
| 3.95 | 47 | 3.2.1.3–4 | 3.96 | 48 | 3.2.1.3–4 |
| 3.97 | 48 | 3.2.1.3–4 | 3.98 | 48 | 3.2.1.3–4 |
| 3.99 | 48 | 3.2.1.3–4 | 3.100 | 48 | 3.2.1.3–4 |
| 3.101 | 48 | 3.2.1.3–4 | 3.102 | 48 | 3.2.1.3–4 |
| 3.103 | 49 | 3.2.1.3–4 | 3.104 | 49 | 3.2.1.3–4 |
| 3.105 | 49 | 3.2.1.3–4 | 3.106 | 49 | 3.2.1.3–4 |
| 3.107a | 4A | 3.2.1.3–4 | 3.107b | 4A | 3.2.1.3–4 |
| 3.108 | 4A | 3.2.1.3–4 | 3.109 | 4A | 3.2.1.3–4 |
| 3.110a | 4A | 3.2.1.3–4 | 3.110b | 4A | 3.2.1.3–4 |
| 3.110c | 4A | 3.2.1.3–4 | 3.111 | 4A | 3.2.1.3–4 |
| 3.112 | 4A | 3.2.1.3–4 | 3.113 | 51 | 3.2.1.4 |
| 3.114a | 51 | 3.2.1.4 | 3.114b | 51 | 3.2.1.4 |
| 3.115 | 51 | 3.2.1.4 | 3.116a | 51 | 3.2.1.4 |
| 3.116b | 51 | 3.2.1.4 | 3.117 | 51 | 3.2.1.4 |
| 3.118 | 51 | 3.2.1.4 | 3.119 | 52 | 3.2.1.4 |
| 3.120a | 52 | 3.2.1.4 | 3.120b | 52 | 3.2.1.4 |
| 3.121 | 52 | 3.2.1.4 | 3.122 | 52 | 3.2.1.4 |
| 3.123 | 52 | 3.2.1.4 | 3.124 | 52 | 3.2.1.4 |
| 3.125 | 53 | 3.2.1.4 | 3.126 | 53 | 3.2.1.4 |
| 3.127 | 53 | 3.2.1.4 | 3.128 | 53 | 3.2.1.4 |
| 3.129 | 53 | 3.2.1.4 | 3.130 | 53 | 3.2.1.4 |
| 3.131 | 53 | 3.2.1.4 | 3.132 | 54 | 3.2.1.4 |
| 3.133 | 54 | 3.2.1.4–5 | 3.134 | 54 | 3.2.1.4–5 |
| 3.135 | 54 | 3.2.1.4–5 | 3.136a | 54 | 3.2.1.4–5 |
| 3.136b | 54 | 3.2.1.4–5 | 3.137 | 54 | 3.2.1.4–5 |
| 3.138 | 54 | 3.2.1.4–5 | 3.139 | 54 | 3.2.1.4–5 |
| 3.140 | 54 | 3.2.1.4–5 | 3.141 | 54 | 3.2.1.4–5 |
| 3.142 | 54 | 3.2.1.4–5 | 3.143 | 55 | 3.2.1.4–5 |
| 3.144 | 55 | 3.2.1.4–5 | 3.145 | 55 | 3.2.1.4–5 |
| 3.146 | 55 | 3.2.1.4–5 | 3.147 | 55 | 3.2.1.4–5 |
| 3.148 | 55 | 3.2.1.4–5 | 3.149 | 56 | 3.2.1.4–5 |
| 3.150 | 56 | 3.2.1.4–5 | 3.151 | 56 | 3.2.1.4–5 |
| 3.152 | 56 | 3.2.1.4–5 | 3.153 | 56 | 3.2.1.4–5 |
| 3.154 | 57 | 3.2.1.4–5 | 3.155 | 57 | 3.2.2.5 |
| 3.156a | 57 | 3.2.2.5 | 3.156b | 57 | 3.2.2.5 |
| 3.156c | 57 | 3.2.2.5 | 3.157a | 57 | 3.2.2.5 |
| 3.157b | 57 | 3.2.2.5 | 3.157c | 57 | 3.2.2.5 |
| 3.158 | 58 | 3.2.2.5 | 3.159 | 58 | 3.2.2.5 |
| 3.160 | 58 | 3.2.2.5 | 3.161 | 58 | 3.2.2.5 |
| 3.162 | 58 | 3.2.2.1–2 | 3.163 | 59 | 3.2.2.1–2 |
| 3.164 | 59 | 3.2.2.1–2 | 3.165 | 59 | 3.2.2.1–2 |
| 3.166 | 59 | 3.2.2.1–2 | 3.167 | 59 | 3.2.2.1–2 |
| 3.168 | 59 | 3.2.2.1–2 | 3.169 | 5A | 3.2.2.1–2 |
| 3.170 | 5A | 3.2.2.1–2 | 3.171 | 5A | 3.2.2.1–2 |
| 3.172 | 5A | 3.2.2.1–2 | 3.173a | 5A | 3.2.2.1–2 |
| 3.173b | 5A | 3.2.2.1–2 | 3.174 | 5A | 3.2.2.1–2 |
| 3.175 | 61 | 3.2.2.1–2 | 3.176 | 61 | 3.2.2.1–2 |
| 3.177 | 61 | 3.2.2.1–2 | 3.178 | 61 | 3.2.2.1–2 |
| 3.179 | 61 | 3.2.2.1–2 | 3.180 | 61 | 3.2.2.1–2 |
| 3.181 | 61 | 3.2.2.1–2 | 3.182 | 61 | 3.2.2.1–2 |
| 3.183 | 62 | 3.2.2.1–2 | 3.184 | 62 | 3.2.2.1–2 |
| 3.185 | 62 | 3.2.2.1–2 | 3.186a | 62 | 3.2.2.1–2 |
| 3.186b | 62 | 3.2.2.1–2 | 3.187 | 62 | 3.2.2.1–2 |
| 3.188 | 62 | 3.2.2.1–2 | 3.189a | 62 | 3.2.2.1–2 |
| 3.189b | 63 | 3.2.2.1–2 | 3.190 | 63 | 3.2.2.1–2 |
| 3.191a | 63 | 3.2.2.1–2 | 3.191b | 63 | 3.2.2.1–2 |
| 3.192 | 64 | 3.2.2.3–5 | 3.193 | 64 | 3.2.2.3–5 |
| 3.194 | 64 | 3.2.2.3–5 | 3.195 | 65 | 3.2.2.3–5 |
| 3.196 | 65 | 3.2.2.3–5 | 3.197 | 65 | 3.2.2.3–5 |
| 3.198 | 65 | 3.2.2.3–5 | 3.199 | 65 | 3.2.2.3–5 |
| 3.200 | 65 | 3.2.2.3–5 | 3.201 | 66 | 3.2.2.3–5 |
| 3.202 | 66 | 3.2.2.3–5 | 3.203 | 66 | 3.2.2.3–5 |
| 3.204 | 66 | 3.2.2.3–5 | 3.205a | 66 | 3.2.2.4 |
| 3.205b | 66 | 3.2.2.4 | 3.205c | 67 | 3.2.2.4 |
| 3.206 | 67 | 3.2.2.4 | 3.207 | 67 | 3.2.2.4 |
| 3.208 | 67 | 3.2.2.4 | 3.209a | 67 | 3.2.2.4 |
| 3.209b | 67 | 3.2.2.4 | 3.210 | 67 | 3.2.2.4 |
| 3.211 | 68 | 3.2.2.4 | 3.212 | 68 | 3.2.2.4 |
| 3.213 | 68 | 3.2.2.4 | 3.214 | 68 | 3.2.2.4 |
| 3.215 | 68 | 3.2.2.4 | 3.216 | 68 | 3.2.2.4 |
| 3.217 | 68 | 3.2.2.4 | 3.218 | 68 | 3.2.2.4 |
| 3.219 | 69 | 3.2.2.4 | 3.220 | 69 | 3.2.2.4 |
| 3.221 | 69 | 3.2.2.4 | 3.222 | 69 | 3.2.2.4 |
| 3.223 | 6A | 3.3.1 | 3.224 | 6A | 3.3.1 |
| 3.225 | 6A | 3.3.1 | 3.226 | 6A | 3.3.1 |
| 3.227 | 71 | 3.3.1 | 3.228 | 71 | 3.3.1 |
| 3.229 | 71 | 3.3.1 | 3.230 | 71 | 3.3.1 |
| 3.231 | 72 | 3.3.1 | 3.232 | 72 | 3.3.1 |
| 3.233 | 72 | 3.3.1 | 3.234 | 72 | 3.3.1 |
| 3.235 | 72 | 3.3.1 | 3.236 | 72 | 3.3.1 |
| 3.237 | 72 | 3.3.1 | 3.238 | 73 | 3.3.1 |
| 3.239 | 73 | 3.3.1 | 3.240 | 73 | 3.3.1 |
| 3.241 | 73 | 3.3.1 | 3.242 | 73 | 3.3.1.1 |
| 3.243 | 73 | 3.3.1.1 | 3.244 | 73 | 3.3.1.1 |
| 3.245 | 74 | 3.3.1.1 | 3.246 | 74 | 3.3.1.1 |
| 3.247 | 74 | 3.3.1.1 | 3.248 | 74 | 3.3.1.1 |
| 3.249 | 74 | 3.3.1.1 | 3.250 | 74 | 3.3.1.1 |
| 3.251 | 75 | 3.3.1.1 | 3.252a | 75 | 3.3.1.1 |
| 3.252b | 75 | 3.3.1.1 | 3.252c | 75 | 3.3.1.1 |
| 3.253 | 75 | 3.3.1.2–3.3.2 | 3.254 | 75 | 3.3.1.2–3.3.2 |
| 3.255 | 75 | 3.3.1.2–3.3.2 | 3.256 | 75 | 3.3.1.2–3.3.2 |
| 3.257 | 75 | 3.3.1.2–3.3.2 | 3.258 | 75 | 3.3.1.2–3.3.2 |
| 3.259 | 75 | 3.3.1.2–3.3.2 | 3.260 | 75 | 3.3.1.2–3.3.2 |
| 3.261 | 76 | 3.3.1.2–3.3.2 | 3.262 | 76 | 3.3.1.2–3.3.2 |
| 3.263 | 76 | 3.3.1.2–3.3.2 | 3.264 | 76 | 3.3.1.2–3.3.2 |
| 3.265 | 76 | 3.3.1.2–3.3.2 | 3.266a | 76 | 3.3.1.2–3.3.2 |
| 3.266b | 76 | 3.3.1.2–3.3.2 | 3.267 | 76 | 3.3.1.2–3.3.2 |
| 3.268a | 76 | 3.3.3 | 3.268b | 76 | 3.3.3 |
| 3.269 | 77 | 3.3.3 | 3.270 | 77 | 3.3.3 |
| 3.271 | 77 | 3.3.3 | 3.272a | 77 | 3.3.3 |
| 3.272b | 77 | 3.3.3 | 3.273 | 78 | 3.3.3 |
| 3.274 | 78 | 3.3.3 | 3.275 | 78 | 3.3.3 |
| 3.276a | 78 | 3.3.3 | 3.276b | 78 | 3.3.3 |
| 3.276c | 78 | 3.3.3 | 3.276d | 78 | 3.3.3 |
| 3.276e | 78 | 3.3.3 | 3.276f | 78 | 3.3.3 |
| 3.277 | 79 | 3.3.3 | 3.278 | 79 | 3.3.3 |
| 3.279 | 79 | 3.3.3 | 3.280 | 79 | 3.3.3 |
| 3.281 | 79 | 3.3.3 | 3.282 | 79 | 3.3.4 |
| 3.283 | 79 | 3.3.4 | 3.284 | 79 | 3.3.4 |
| 3.285 | 79 | 3.3.4 | 3.286 | 79 | 3.3.4 |
| 3.287 | 7A | 3.3.4 | 3.288 | 7A | 3.3.4 |
| 3.289 | 7A | 3.3.4 | 3.290 | 7A | 3.3.4 |
| 3.291 | 7A | 3.3.4 | 3.292 | 7A | 3.3.4 |
| 3.293 | 7A | 3.3.4 | 3.294a | 81 | 3.3.5.1–2 |
| 3.294b | 81 | 3.3.5.1–2 | 3.294c | 81 | 3.3.5.1–2 |
| 3.294d | 81 | 3.3.5.1–2 | 3.295 | 81 | 3.3.5.1–2 |
| 3.296 | 81 | 3.3.5.1–2 | 3.297 | 81 | 3.3.5.1–2 |
| 3.298 | 81 | 3.3.5.1–2 | 3.299 | 81 | 3.3.5.1–2 |
| 3.300 | 82 | 3.3.5.1–2 | 3.301 | 82 | 3.3.5.1–2 |
| 3.302 | 82 | 3.3.5.1–2 | 3.303 | 82 | 3.3.5.1–2 |
| 3.304 | 83 | 3.3.5.1–2 | 3.305 | 83 | 3.3.5.1–2 |
| 3.306 | 83 | 3.3.5.1–2 | 3.307 | 83 | 3.3.5.2–4 |
| 3.308 | 83 | 3.3.5.2–4 | 3.309 | 83 | 3.3.5.2–4 |
| 3.310 | 84 | 3.3.5.2–4 | 3.311a | 84 | 3.3.5.2–4 |
| 3.311b | 84 | 3.3.5.2–4 | 3.311c | 84 | 3.3.5.2–4 |
| 3.312 | 84 | 3.3.5.2–4 | 3.313 | 84 | 3.3.5.2–4 |
| 3.314 | 85 | 3.3.5.2–4 | 3.315 | 85 | 3.3.5.2–4 |
| 3.316 | 85 | 3.3.5.2–4 | 3.317 | 85 | 3.3.5.2–4 |
| 3.318 | 85 | 3.3.5.2–4 | 3.319 | 85 | 3.3.5.2–4 |
| 3.320 | 86 | 3.3.5.2–4 | 3.321 | 86 | 3.3.5.2–4 |
| 3.322 | 86 | 3.3.5.2–4 | 3.323 | 86 | 3.3.6 |
| 3.324 | 86 | 3.3.6 | 3.325 | 86 | 3.3.6 |
| 3.326 | 86 | 3.3.6 | 3.327 | 87 | 3.3.6 |
| 3.328 | 87 | 3.3.6 | 3.329 | 87 | 3.3.6 |
| 3.330 | 87 | 3.3.6 | 3.331a | 87 | 3.3.6 |
| 3.331b | 87 | 3.3.6 | 3.332 | 87 | 3.3.6 |
| 3.333 | 88 | 3.3.6 | 3.334 | 88 | 3.4.1 |
| 3.335a | 88 | 3.4.1 | 3.335b | 88 | 3.4.1 |
| 3.336a | 88 | 3.4.1 | 3.336b | 88 | 3.4.1 |
| 3.337 | 89 | 3.4.1 | 3.338 | 89 | 3.4.1 |
| 3.339a | 89 | 3.4.1 | 3.340 | 89 | 3.4.1 |
| 3.341 | 89 | 3.4.1 | 3.342 | 89 | 3.4.1 |
| 3.343 | 89 | 3.4.1 | 3.344 | 8A | 3.4.1 |
| 3.345 | 8A | 3.4.1 | 3.346 | 8A | 3.4.1 |
| 3.347 | 8A | 3.4.1 | 3.348 | 8A | 3.4.1 |
| 3.349 | 8A | 3.4.1 | 3.350 | 91 | 3.4.2 |
| 3.351 | 91 | 3.4.2 | 3.352 | 91 | 3.4.2 |
| 3.353 | 91 | 3.4.2 | 3.354 | 91 | 3.4.2 |
| 3.355 | 91 | 3.4.2 | 3.356 | 91 | 3.4.2 |
| 3.357 | 91 | 3.4.2 | 3.358 | 92 | 3.4.2 |
| 3.359 | 92 | 3.4.2 | 3.360 | 92 | 3.4.3 |
| 3.361 | 92 | 3.4.3 | 3.362 | 93 | 3.4.3 |
| 3.363 | 93 | 3.4.3 | 3.364 | 93 | 3.4.3 |
| 3.365 | 93 | 3.4.3 | 3.366 | 93 | 3.4.3 |
| 3.367 | 93 | 3.4.3 | 3.368 | 94 | 3.4.4 |
| 3.369 | 94 | 3.4.4 | 3.370 | 94 | 3.4.4 |
| 3.371 | 94 | 3.4.4 | 3.372 | 94 | 3.4.4 |
| 3.373 | 94 | 3.4.4 | 3.374 | 95 | 3.4.4 |
| 3.375 | 95 | 3.4.4 | 3.376 | 95 | 3.4.4 |
| 3.377 | 95 | 3.4.4 | 3.378 | 95 | 3.4.4 |
| 3.379 | 95 | 3.4.4 | 3.380 | 96 | 3.4.5 |
| 3.381 | 96 | 3.4.5 | 3.382a | 96 | 3.4.5 |
| 3.382b | 96 | 3.4.5 | 3.383 | 96 | 3.4.5 |
| 3.384 | 96 | 3.4.5 | 3.385 | 96 | 3.4.5 |
| 3.386 | 97 | 3.4.5 |  |  |  |

# 3.9 Geometric diagrams and replay conditions

The six schematic figures illustrate topology and boundary conditions, not metric-scale geometry. A sketch is not a proof or an executable witness record.

**Figure 3.1 — Spatial string carriers.** An open interval has two actual boundary points; the marked seam on a closed periodic slice is a chart convention.

```text
 Open:   A o---------------------o B

 Closed:        .-----------.
              /               \
             |                 * seam
              \               /
                '-----------'
```

**Figure 3.2 — Histories.** Evolution of the open slice produces a strip with two spatial edges; evolution of a periodic slice produces a cylinder. Time remains an interval in both.

```text
              Open strip          Closed cylinder
  tau ^      +----------+          .----------.
      |      |          |         /            \
      |      |          |         |            |
      |      |          |         |            |
      +-->   +----------+         \            /
   sigma     A          B          '----------'
```

**Figure 3.3 — Boundary variation.** In a local diagonal chart the outward normal and tangent are perpendicular. In the invariant formulation the conormal annihilates the tangent, and raising it uses the worldsheet metric.

```text
             n (outward)
             ^
  boundary --+--------------> t (tangent)
             |
       interior of surface
```

**Figures 3.4 and 3.5 — Brane and worldvolume.** The fixed spatial normal location defines the Dirichlet directions. Time extends the spatial brane to its worldvolume. The string embedding need not remain inside the brane away from its endpoints.

```text
      string in the ambient target
          .----------------.
         /                  \
    ----o--------------------o----  brane spatial slice
          tangent directions -->
             ^ normal direction

      time ^   +------------------+  worldvolume
           |   | brane at time t  |
           |   |                  |
           +-- +------------------+ --> spatial tangent
```

**Figure 3.6 — Separated branes.** Ordered endpoints retain the sector and orientation even when their positions coincide. The normal gradient depends on the signed displacement, the mass on its squared magnitude.

```text
       brane A                         brane B
          |                               |
          | A o-----------------------o B |
          |        Delta y = yB-yA        |
          |                               |
```

The six schematics are deliberately elementary. Their algebraic counterparts are (3.4)–(3.10) for topology, flux and orientation, and (3.21)–(3.25) for branes and stretched sectors.

# 3.10 Witness Contract concordance and conformance profile

## 3.10.1 Canonical objects and recursive evaluation

A free-string record can be canonical only relative to a declared ambient domain: target metric and rank, worldsheet topology, boundary sector, mode lattice, vacuum, normalization and coefficient profile. The canonical mathematical object of [C2] describes these independently of its surface notation. The witness is not just a serialized tensor. For a finite level block the construction includes the canonical basis of ordered creation monomials, complete ghost grading, constraint matrix or BRST charge, original graded pairing and its physical quotient. For a classical history it includes the mode extraction and inverse data; for an analytic trace, it includes its convergence and regulator domain.

The positive-baseline integration profile [C5] makes a specific operational distinction: a parent computation consumes a child's decoded payload, not its raw codeword. For example two finite matter central contributions of decoded six and seven are encoded as seven and eight at baseline one. Their correctly transported sum is fourteen, decoding to thirteen. Adding the raw encoded values would produce fifteen, decoding to fourteen, and could falsely indicate a failure of critical cancellation. Any nested stress or BRST calculation must decode child coefficients before performing the corresponding conventional operation, or use the transported operation throughout. The two methods agree by Proposition 3.1. This rule is distinct from the calibration of a physical signal; the positive-baseline contract does not make a normalized numerical codeword into a physical measurement without its calibration evidence.

A suggested physics-specific record is given here as an illustrative schema, not a claim that the existing runtime already implements these fields:

```yaml
FreeStringBlockWitness:
  canonical_domain: flat-bosonic-string
  topology: strip | cylinder
  boundary_sector: declared-sector-id
  coordinate_profile: time-first
  coefficient_profile: declared-exact-or-analytic-domain
  mode_profile: integer | shifted-half-integer
  momentum: canonical-momentum-object
  level: signed-grade-object
  ghost_degree: signed-grade-object
  vacuum_profile: plane | oscillator
  normal_ordering: declared-prescription
  carrier: absolute | relative | semirelative | matter
  basis: complete-ordered-creation-monomials
  constraint_or_charge: canonical-operator-object
  pairing: canonical-graded-or-Hermitian-form
  equivalence: declared-quotient-or-bridge
  certificates: closure, image, rank, homotopy, pairing
  replay: assumptions-and-computation-reference
  evidence_status: computed | theorem | conjectural
```

The record's evidence status is not promoted merely because a repeated evaluation returns the same digest. For instance the exact rank of a particular finite covariant block is computational evidence for that block, not a proof of positivity at all levels. The latter requires the no-ghost theorem and its hypotheses. An implementation may find candidate representatives by numerical methods, but their proposed closure and exactness must be checked on the same carrier. The distinction between a retrieval signature, a recurrent state and a canonical mathematical object is preserved as in [C7].

## 3.10.2 Temporal profiles and evidence gaps

Adapt the temporal profile [C6] to the physical-clock witness by specifying an origin event, time variable, unit and resolution, clock binding, orientation, reconstruction map and any drift or uncertainty if the quantity is measured. A coordinate parameter can be exact without being an external clock measurement. A replay counter can be exact without being a proper-time interval. For an observed history with missing samples record their expected clock intervals and absence reasons separately. In particular an absent oscillator observation does not prove its coefficient is neutral, and a missing portion of a reconstructed worldsheet does not establish continuity through that portion. For a mathematical solution with an exact evolution map continuity may follow from the equation and initial data; this is an inferential claim with a different evidence source from direct observation.

## 3.10.3 Contract mapping

| Contract reference | Imported mathematical obligation | Chapter 3 application |
|---|---|---|
| C1 | Four evidence pillars and compositional scope | 3.1, 3.5, 3.7, 3.10 |
| C2 | Canonical objects, ambient context, special states, equality modes and bridges | 3.1–3.5, 3.7.1, 3.10.1 |
| C3 | Non-collapse, evidence gap and layered verification | Throughout; especially reference modes, anomaly, exceptional fibers |
| C4 | Bijective digits and positive-baseline arithmetic | 3.1.1.1, 3.2, 3.3.4.1, 3.4.4 |
| C5 | Transported computation and decoded child interfaces | 3.1.1.1, 3.10.1, 3.11 |
| C6 | Temporal origin, clock binding, absence and replay gaps | 3.1.4.1, 3.4.1, 3.7.2, 3.10.2 |
| C7 | Separation of canonical, recurrent and attestation layers | 3.1, 3.7.2–3.7.3, 3.10.1 |

The following acceptance conditions carry into Chapter 4: specify the complete operator carrier, preserve the typed grade and coefficient identities, state the vacuum and normal-ordering convention, verify the full operator algebra before attributing anomalies to physics, check boundary and pairing compatibility, record any lost intermediate states, distinguish local from global equivalence, and separate the proposed physical extension from established string dynamics.

# 3.11 Exact finite verification

## 3.11.1 Executable checks and scope

The following Python 3 / SymPy verification script was executed for this book. The Python implementation uses ordinary integers and exact rational or symbolic coefficients as the decoded adapter. It verifies reversible encoding, selected transported operations and exact finite identities; it is not a new implementation of the entire Witness Contract runtime. The main covariant check uses a rational timelike momentum $k=(3/2,1/2,\mathsf Z_{\mathbb R},\ldots,\mathsf Z_{\mathbb R})$ with $k^2=-2$. A symmetric covariant tensor has 351 coordinates and the vector has 26, giving 377 in total. The constraint rank is 27. The radical has dimension $\operatorname{rank}D-\operatorname{rank}(DG^{-1}D^T)=26$, since the radical is $\ker D\cap\operatorname{im}G^{-1}D^T$. The computation also constructs 25 transverse null shifts and one scalar shift and proves they pair to the neutral scalar with every physical vector through the image criterion. The positive physical form follows from the rest-frame construction in Section 3.2.2.5, not from the rank alone. Other checks exercise the exceptional ghost block, auxiliary vector chain, finite mode sums, cutoff anomaly and partition recurrence.

```python
from fractions import Fraction as F
from math import comb
import sympy as s
ZN = len('')
ZQ = F()
BASE = len('123456789A')

# Bijective magnitude, sign and reference mode.
def word(n, B=BASE):
    assert n > ZN and B == BASE
    out = ''
    while n:
        n, r = divmod(n-1, B)
        out = '123456789A'[r] + out
    return out

def encode(n):
    return ('REF', '') if n == ZN else (
        '+' if n > ZN else '-', word(abs(n)))

def decode(t):
    sign, w = t
    if sign == 'REF':
        assert not w
        return ZN
    v = ZN
    for c in w:
        v = BASE*v + '123456789A'.index(c)+1
    return v if sign == '+' else -v

for a in range(-256, 257):
    assert decode(encode(a)) == a
assert word(BASE**2) == '9A'
assert len({encode(a) for a in range(-256,257)}) == 513
for a in range(-(2*BASE),21):
    for b in range(-(2*BASE),21):
        assert decode(encode(decode(encode(a)) +
                             decode(encode(b)))) == a+b
# Baseline identities for nonnegative rational payloads.
def add(p, q): return p+q-1
def mul(p, q): return (p-1)*(q-1)+1
assert add(F(1), F(2)) == 2
assert mul(F(2), F(3)) == 3
print('PASS: bijective encoding and transported arithmetic')

# Matter and mixed central finite sums.
for m in range(1, 33):
    for d in (1, 25, 26, 27):
        assert F(d,2)*sum(r*(m-r) for r in range(1,m)) == \
            F(d,12)*(m**3-m)
    raw = F(1,2)*sum(F(2*j+1,2)*(m-F(2*j+1,2))
                       for j in range(m))
    assert raw-2*m*F(1,16) == F(m**3-m,12)
assert F(26,2)-5-8 == ZQ
assert F(25,2)-5-8 == -F(1,2)
print('PASS: matter/ghost coefficient and mixed vacuum shift')

# At d=26, level two: exact 377-dimensional covariant block.
d=26
eta=s.diag(-1,*([1]*(d-1)))
k=s.Matrix([s.Rational(3,2),s.Rational(1,2)]+[ZN]*(d-2))
kl=eta*k
assert (k.T*eta*k)[ZN] == -2
pairs=[(i,j) for i in range(d) for j in range(i,d)]
D=s.zeros(d+1,len(pairs)+d)
metric=[]
for col,(i,j) in enumerate(pairs):
    D[i,col] += k[j]
    if i != j: D[j,col] += k[i]
    else: D[d,col] = eta[i,i]
    metric.append(2*eta[i,i] if i==j else 4*eta[i,i]*eta[j,j])
for i in range(d):
    col=len(pairs)+i
    D[i,col]=1
    D[d,col]=2*k[i]
    metric.append(2*eta[i,i])
# Diagonal tensor entries have norm 2*(eta_ii)^2.
for col,(i,j) in enumerate(pairs):
    if i==j: metric[col]=2
G=s.diag(*metric)
Gi=s.diag(*[1/s.sympify(x) for x in metric])
rankD=D.rank()
# radical = image(G^-1 D^T) intersect ker(D).
rankC=(D*Gi*D.T).rank()
assert (D.cols,rankD,rankC)==(377,27,1)
rad=rankD-rankC
assert D.cols-rankD-rad==324
# 25 transverse null shifts and one scalar shift.
def flatten(E,v):
    return s.Matrix([E[i,j] for i,j in pairs]+list(v))
Ts=(k.T).nullspace()
R=s.Matrix.hstack(*[flatten((kl*t.T+t*kl.T)/2,t)
                    for t in Ts],flatten(eta+3*kl*kl.T,5*kl))
assert D*R==s.zeros(d+1,d)
assert R.rank()==d
assert R.T*G*R==s.zeros(d,d)
# Orthogonality to all physical states follows if G R is in im D^T.
assert s.Matrix.hstack(D.T,G*R).rank()==rankD
print('PASS: 377-dimensional level-two block; quotient rank 324')

# Scalar trial identity, with exact symbolic rational simplification.
x,dd=s.symbols('x d')
c2=(dd-1)/(1-2*x); c3=(2*x-dd)/(2*x*(1-2*x))
assert s.simplify(1+2*c3*x+c2)==ZN
assert s.simplify(dd+2*c3*x+2*c2*x)==ZN
norm=2*(dd+4*c3*x+4*c3**2*x**2+c2**2*x)
expect=2*(dd-1)*(dd*(x+1)+4*x*x-5*x)/(1-2*x)**2
assert s.simplify(norm-expect)==ZN
print('PASS: scalar trial and symbolic norm (algebra only; not physical validity)')

# Stationary ghost module and exceptional absolute cohomology.
b=s.Matrix([[ZN,1],[ZN,ZN]]); c=b.T
assert b*b==c*c==s.zeros(2)
assert b*c+c*b==s.eye(2)
d=26
q_first=s.zeros(d+1,1); q_second=s.zeros(d+1); q_second[ZN,ZN]=-2
q_third=s.zeros(1,d+1)
assert q_second*q_first==s.zeros(d+1,1)
assert q_third*q_second==s.zeros(1,d+1)
assert [1-q_first.rank(),d+1-q_first.rank()-q_second.rank(),
        d+1-q_second.rank()-q_third.rank(),1-q_third.rank()]==[1,d,d,1]
print('PASS: stationary ghost and exceptional cohomology')

# Off-shell vector/auxiliary chain in rational Minkowski fiber.
k=s.Matrix([3,1,2]); eta=s.diag(-1,1,1)
kl=eta*k; h=(k.T*kl)[ZN]/2
q_first=kl.col_join(s.Matrix([h]))
q_second=(h*s.eye(3)).row_join(-kl).col_join(
    k.T.row_join(s.Matrix([[-2]])))
assert q_second*q_first==s.zeros(4,1)
print('PASS: off-shell vector/auxiliary nilpotency')

# Exact cutoff defect and explicit contracting homotopy.
Q=s.Matrix([[ZN,ZN,ZN,ZN],[1,ZN,ZN,ZN],[1,ZN,ZN,ZN],[ZN,1,-1,ZN]])
P=s.diag(1,1,ZN,1); I=s.eye(4)
assert Q*Q==s.zeros(4)
assert (P*Q*P)**2==P*Q*Q*P-P*Q*(I-P)*Q*P
assert (P*Q*P)**2 != s.zeros(4)
H=s.Matrix([[ZN,1,ZN,ZN],[ZN,ZN,ZN,ZN],[ZN,ZN,ZN,-1],[ZN,ZN,ZN,ZN]])
assert Q*H+H*Q==I
assert H*H==s.zeros(4)
print('PASS: truncation anomaly and exact contraction')

# Exact oscillator counting, complete level coefficients.
r=24; cap=12
v=[1]+[ZN]*cap
for n in range(1,cap+1):
    v=[sum(comb(r+j-1,j)*v[k-n*j]
           for j in range(k//n+1)) for k in range(cap+1)]
assert v[:5]==[1,24,324,3*BASE**3+2*BASE**2,2*BASE**4+5*BASE**3+6*BASE**2+5*BASE]
assert v[2]**2==BASE**5+4*BASE**3+9*BASE**2+7*BASE+6
print('PASS: exact partition recurrence through level 12')
print('ALL ASSERTIONS PASSED')
```

## 3.11.2 Recorded results

**Finite test parameters (not continuum coverage).** The signed encoding test covers all 513 integers from -256 to 256 and 1,681 ordered addition pairs from -1A to 1A. The matter central-term check covers 32 positive modes and four dimensions (1, 25, 26, 27), or 128 pairs, with 32 mixed-boundary sums. The massive covariant test is a single explicit 377-coordinate block at $d=26$ and the stated rational timelike momentum, with a $27$-row constraint matrix and a 26-vector radical certificate. The exceptional absolute ghost test uses grades of dimensions 1, 27, 27, 1; the auxiliary-vector calculation uses a three-dimensional rational momentum fiber. The cutoff example uses a four-dimensional complex, and the 24-colour transverse product is evaluated through level 12 (13 coefficients), using 12 factors; the script asserts the first five coefficients and the level-two square. These are exact finite conformance checks, not exhaustive momentum or all-level tests.


| Verification family | Result |
|---|---|
| Signed mode encoding, reference label and transported arithmetic | PASS (finite instance) |
| Finite matter central coefficients and mixed vacuum shift | PASS (finite instance) |
| Exact level-two covariant constraints and null quotient | PASS; 377 raw, 34A closed, 26 radical, 324 survivor |
| Symbolic scalar trial coefficients and norm | PASS on regular branch (algebra only; not physical validity) |
| Stationary ghost algebra and exceptional absolute cohomology | PASS; ranks 1, 26, 26, 1 |
| Off-shell auxiliary/vector finite chain | PASS (finite instance) |
| Exact cutoff defect and contracting homotopy | PASS (finite instance) |
| Complete transverse counting recurrence through level 12 | PASS (finite instance) |

All assertions in this included finite verification suite passed. It does not independently verify the infinite operator domains, full continuum path integral, interacting string vertices, every external lecture equation or the speculative extension (3.68). The ghost central contraction and critical Lorentz commutator are developed analytically above; the script tests their displayed coefficients, not an independent complete construction of every ghost or boost matrix. This boundary of evidence is explicit. A failed or missing computation would not change a mathematical theorem into a numerical neutral value; it would change the status of the evidence record.

# 3.12 Bibliography and contract references

The bibliography identifies the physics and mathematical specification sources. The preceding chapters supply the physics profiles. File provenance is documented separately from mathematical evidence.

v1.6 - Draft 5.3.18.zip:

`8d2db2b411d09b8cfa359e3c49bca1524e2820de7ea26f0f6bda23e03efa6676`


## 3.12.1 Pinned Witness Contract references

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`; *Syntax of Evidence Contract v1.0*, `authority/syntax_of_evidence_contract_v1_0.md`; *Pragmatics of Authority Contract v1.0*, `authority/pragmatics_of_authority_contract_v1_0.md`; *Semiotics of Replay Contract v1.0*, `authority/semiotics_of_replay_contract_v1_0.md`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

## 3.12.2 Physics and project references




[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>. Source of the lecture organization and original printed equation identifiers, 

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, supplied project manuscript.

[3] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[4] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[5] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, supplied project paper, 2026.

[6] B. Zwiebach, *Closed String Field Theory: Quantum Action and the Batalin–Vilkovisky Master Equation*, arXiv:hep-th/9206084. <https://arxiv.org/abs/hep-th/9206084>.

[7] M. Kato and K. Ogawa, *Covariant quantization of string based on BRS invariance*, Nucl. Phys. B 212 (1983), 443–460.

[8] E. Witten, *Non-commutative geometry and string field theory*, Nucl. Phys. B 268 (1986), 253–294. <https://doi.org/10.1016/0550-3213(86)90155-0>.

[9] M. Schnabl, *Analytic Solution for Tachyon Condensation in Open String Field Theory*, arXiv:hep-th/0511286. <https://arxiv.org/abs/hep-th/0511286>.

[10] J. Polchinski, *Dirichlet Branes and Ramond–Ramond Charges*, Phys. Rev. Lett. 75 (1995), 4724–4727.

[11] M. Henneaux and C. Teitelboim, *Quantization of Gauge Systems*, Princeton University Press, 1992.

[12] C. Schubert, *Perturbative Quantum Field Theory in the String-Inspired Formalism*, arXiv:hep-th/0101036. <https://arxiv.org/abs/hep-th/0101036>.

**Transition to Chapter 4.** The worldsheet Hilbert-space carrier, Virasoro and ghost algebras, physical quotient and finite reconstruction bridges constructed here will be expressed in terms of local operators, operator products, contour integrals and boundary conformal data. Their new calculations must preserve the same typed identities and distinguish omission of an intermediate channel from a genuine Ward or BRST anomaly.
