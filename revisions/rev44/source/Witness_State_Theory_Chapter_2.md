---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 2: The relativistic particle"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Worldline foundations.** Relativistic trajectories, temporal witnesses, gauge orbits, mass-shell quantization, ghost and constraint algebras, BRST reduction, Green functions, exact reconstruction and recurrence.

**Scope.** Chapter 1 supplies the definitions, arithmetic profiles and propositions. The physical model is the free relativistic scalar particle. A representation-preserving reconstruction is not a new force law. Additional dynamics are separated in Section 2.10. The source equation concordance is a navigation aid, not a claim of literal equality. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

**Notation and scope.** Chapter 1, §1.1.3 supplies the normative carrier-indexed neutral vocabulary. $\mathsf Z_X$ is the additive identity in declared carrier $X$; $\mathsf Z_{\mathrm{Op}}$ is the zero map on the declared source, target and grade, $\mathsf Z_V$ the zero vector in the declared state or component space, and $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$ and $\mathsf Z_{\mathrm{Dist}}$ identify their respective field, tensor, form and distribution spaces. Decoded constants and external equation identifiers are not serialized witness tokens. The compatibility theorems and physical hypotheses have distinct evidential status.

A relativistic trajectory can be described by many coordinate histories, a constraint can vanish in several inequivalent senses, and a formal integral can represent a propagator or a distribution supported on the physical shell. The witness is therefore more than a list of coordinates. It specifies the carrier, admissible branch, transformations, physical observable, reconstruction data and evidence establishing the interpretation. The worldline is the simplest setting in which the four obligations from Chapter 1 can be imposed on the entire calculation: formation, scope, replay and non-collapse.

Use units $\hbar=c_{\rm light}=1$, flat target $M=\mathbb R^{1,d-1}$ with mostly-plus metric $\eta$, and a time-oriented frame with first named component $X^{\rm t}$ and spatial components $X^{\rm s_j}$. The index order is temporal first; this does not add a dimension. The variable $c$ below is an odd ghost, not the speed of light. A dot denotes differentiation in a worldline parameter $\lambda$; proper time will be denoted $s_{\rm p}$. The operator $s$ without subscript is the BRST differential. The baseline is $\beta$, not a time coordinate. $\mathsf Z_K$, $\mathsf Z_V$, $\mathsf Z_{\mathrm{Op}}$ denote carrier-specific additive identities; $\mathsf I$ is the identity map. Ordinary numerical constants in analytic expressions denote decoded mathematical values. A numeral word is not an algebraic value until decoded.

# 2.1 Classical worldlines and their physical equivalence

## 2.1.1 Domain, contract and the relativistic length action

The domain of a classical worldline witness includes an oriented parameter interval $I=[a,b]$, a target with declared metric and time orientation, fixed or explicitly variable endpoint conditions, a mass $m$, regularity of fields, the allowed reparametrization group, and a variational principle. A representative is $(X,e,P)$ when the first-order description is used. The core witness $W=(\mathcal D,x,A,\sim,O,\Pi)$ is augmented by the envelope $\mathfrak W$ of Chapter 1, Eq. (1.2). In the particle problem the admissibility predicate contains the equations of motion, shell and boundary conditions whenever an on-shell claim is made. Off-shell histories are legitimate elements of the action domain but must not be promoted to classical solutions. For a fixed-endpoint oriented orbit the evidence of equivalence includes the increasing chart map and inverse, together with the pullback checks for the fields.

| Contract layer | Worldline obligation |
|---|---|
| Syntax of Evidence [C1] | Identify field, density, scalar, tensor, operator, distribution and equation type. |
| Pragmatics of Authority [C1] | State mass branch, chart, time orientation, functional domain and whether the result is classical, quantum, formal or certified. |
| Semiotics of Replay [C1] | Record boundary conditions, parameter map, measure, regulator, normalization, exact arithmetic or error bound. |
| Metaphysics of Non-Collapse [C3] | Keep a gauge choice distinct from a physical clock, a vanishing norm distinct from a neutral vector, and a missing observation distinct from a neutral measurement. |

The length action for $m>\mathsf Z_{\mathbb R}$ and a timelike tangent is

$$S_{\rm len}[X]=-m\int_I d\lambda\,\sqrt{-\dot X^2},\qquad \dot X^2=\eta_{\mu\nu}\dot X^\mu\dot X^\nu.\tag{2.1}$$

Under an increasing smooth diffeomorphism $u=f(\lambda)$, the scalar history obeys $\widetilde X(f(\lambda))=X(\lambda)$. The tangent is divided by $f'$ and $du=f'd\lambda$. Positivity of $f'$ removes an absolute-value ambiguity and ensures the action is unchanged. A reversal of orientation is not in this specified group; it may change the time-oriented physical branch or boundary interpretation.

The Legendre map is obtained directly from the derivative of the square root:

$$P_\mu=\frac{\partial L}{\partial\dot X^\mu}=\frac{m\dot X_\mu}{\sqrt{-\dot X^2}},\qquad P^2=-m^2.\tag{2.2}$$

The Hessian is $m[\eta_{\mu\nu}/\sqrt{-\dot X^2}+\dot X_\mu\dot X_\nu/(-\dot X^2)^{3/2}]$. Contracting with $\dot X^\nu$ gives the neutral covector. This exhibits the longitudinal kernel rather than inferring it solely from the value of the Hamiltonian. Positive multiplication of the velocity preserves $P$. Euler homogeneity yields $P\cdot\dot X=-m\sqrt{-\dot X^2}=L$ and therefore the canonical Hamiltonian is $\mathsf Z_{\mathbb R}$. It does not follow that $P$ or $\dot X$ is neutral. In particular $\operatorname{NullNorm}(P)$ means $P^2=\mathsf Z_{\mathbb R}$, not $P=\mathsf Z_V$; for a massive particle neither holds.

## 2.1.2 Einbein formulation, independent variation and the null branch

Introduce a positive lapse $e$ with worldline metric $g_{\lambda\lambda}=-e^2$, inverse $g^{\lambda\lambda}=-e^{-2}$ and volume $\sqrt{-g}=e$. The quadratic action is

$$\begin{aligned}
S[X,e]&=-\frac12\int_I d\lambda\sqrt{-g}\,(g^{\lambda\lambda}\dot X^2+m^2)\\
&=\frac12\int_I d\lambda\,(e^{-1}\dot X^2-em^2).
\end{aligned}\tag{2.3}$$

This form is polynomial in velocities and well-defined also on the massless branch provided $e$ stays positive. A lapse is a density, $\widetilde e(f(\lambda))f'(\lambda)=e(\lambda)$. Independent variations of the two fields give

$$\delta_X S=[P_\mu\delta X^\mu]_a^b-\int_I d\lambda\,\dot P_\mu\delta X^\mu,\qquad P_\mu=e^{-1}\dot X_\mu,\tag{2.4}$$

$$\delta_e S=-\frac12\int_I d\lambda\,(e^{-2}\dot X^2+m^2)\delta e.\tag{2.5}$$

Thus the independent Euler conditions are $\dot P=\mathsf Z_V$ and $P^2+m^2=\mathsf Z_{\mathbb R}$. Boundary flux is neutral under the fixed target endpoint variation; for different boundary conditions it must be included in the evidence. For a timelike trajectory and positive mass the positive solution is $e=\sqrt{-\dot X^2}/m$. Inserting it produces two equal terms $-m\sqrt{-\dot X^2}$ in the integrand of (2.3) and returns (2.1). This is elimination of an auxiliary field on a specified branch, not fixing the gauge before variation.

For $m=\mathsf Z_{\mathbb R}$ the lapse equation instead requires a null tangent. The action (2.3) remains nontrivial: variation of the lapse enforces $P^2=\mathsf Z_{\mathbb R}$ and the position variation enforces constant $P$. Non-neutral future null momenta are allowed. Setting the mass to the additive identity in (2.1) prior to varying would make its functional identically neutral and would not recover this constraint. The branch map used for positive mass has no inverse at neutral mass. This failure is `undefined in branch`, not an absence of the massless sector.

In first-order form the action and constraint are

$$S[X,P,e]=\int_I d\lambda\,(P_\mu\dot X^\mu-eC),\qquad C=\tfrac12(P^2+m^2).\tag{2.6}$$

The variation in $P$ gives $\dot X^\mu=eP^\mu$; variation in $X$ gives $\dot P_\mu=\mathsf Z_{\mathbb R}$; variation in $e$ gives $C=\mathsf Z_{\mathbb R}$. In the phase space that includes $e$, its primary momentum $\pi_e$ is neutral. The total Hamiltonian is $eC+v\pi_e$, where $v$ is an arbitrary multiplier; $\dot\pi_e=-C$ gives the secondary constraint. The two constraints commute. With $\{X^\mu,P_\nu\}=\delta^\mu_\nu$, the infinitesimal gauge generated by $G_\epsilon=\epsilon C+\dot\epsilon\pi_e$ is $\delta X=\epsilon P$, $\delta P=\mathsf Z_V$, $\delta e=\dot\epsilon$. The integrand varies by $\partial_\lambda[\epsilon(P^2-C)]$ by the product rule. Endpoint conditions on $\epsilon$ remove this boundary term. On solutions, $\epsilon=ef$ gives the same $\delta X=f\dot X$, $\delta e=(ef)'$, $\delta P=f\dot P=\mathsf Z_{V}$. Off shell the transformations need not coincide. The canonical constraint bridge and the parameter-chart bridge are related, not identical definitions.

## 2.1.3 Coordinate, kinetic and Hamiltonian identities

For an increasing map the finite rules are

$$\widetilde X^\mu(f(\lambda))=X^\mu(\lambda),\qquad \frac{d\widetilde X^\mu}{du}(f(\lambda))=\frac{\dot X^\mu(\lambda)}{f'(\lambda)}.\tag{2.7}$$

$$-m\int_{\widetilde I}\sqrt{-\widetilde X'^2}\,du=-m\int_I f'\sqrt{-\dot X^2/(f')^2}\,d\lambda=S_{\rm len}.\tag{2.8}$$

The kinetic density $\widetilde e^{-1}\widetilde X'^2\,du$ equals $e^{-1}\dot X^2\,d\lambda$, and the mass density transforms identically. These two checks verify the action in (2.3), not just its on-shell value. For an infinitesimal passive shift $f(\lambda)=\lambda+\theta(\lambda)$, Taylor expansion at a fixed numerical argument gives

$$\widetilde\phi(\lambda+\theta)=\phi(\lambda)+\delta\phi(\lambda)+\theta\dot\phi(\lambda)+O(\theta^2).\tag{2.9}$$

$$\delta X=-\theta\dot X,\qquad \delta e=-(e\theta)',\qquad \delta\lambda=\theta.\tag{2.10}$$

The lapse law has both the derivative term $-\theta\dot e$ and the Jacobian term $-e\dot\theta$. These terms distinguish a density from a scalar. The Euler equations, computed before fixing a lapse, are

$$\frac{\delta S}{\delta e}=-\tfrac12(e^{-2}\dot X^2+m^2)=\mathsf Z_{\mathbb R},\qquad \frac{\delta S}{\delta X^\mu}=-\frac{d}{d\lambda}(e^{-1}\dot X_\mu)=\mathsf Z_{\mathbb R}.\tag{2.11}$$

At the linearized level the attempt to fix $e=1$ obeys

$$-(e\theta)'=1-e,\qquad \theta(\lambda)=\frac{\int_a^\lambda e(u)du-(\lambda-a)}{e(\lambda)}.\tag{2.12}$$

The formula fixes the initial endpoint. It also fixes the final endpoint precisely when $\int_a^b e=b-a$. A solution of the linearized equation is not proof that an arbitrarily prescribed finite chart has the requested modulus. The finite bridge below supplies that proof where it exists.

## 2.1.4 Lapse modulus, temporal witnesses and exact orbit reconstruction

Take the unit coordinate interval $[\mathsf Z_{\mathbb R},1]$ and $e$ continuous and strictly positive (smooth when a smooth diffeomorphism is required). Define

$$T=\int_{\mathsf Z_{\mathbb R}}^1 e(u)du,\qquad f_e(\lambda)=T^{-1}\int_{\mathsf Z_{\mathbb R}}^{\lambda}e(u)du.\tag{2.13}$$

The derivative is $e/T>\mathsf Z_{\mathbb R}$, the initial value is the declared origin, and the final value is unity. Hence $f_e$ is an increasing bijection and the transformed lapse is $T$. The equation $g'=e/T$ with fixed initial value has this unique solution. Two positive lapses have an endpoint-preserving bridge exactly when their $T$ values coincide; its map is $f_{e_2}^{-1}\circ f_{e_1}$. For the **complete histories** one must additionally verify $X_2(f_{e_2}^{-1}f_{e_1}(\lambda))=X_1(\lambda)$ and the pullback of the momentum and other data. The lapse equality alone is insufficient to prove equality of paths. A constant unit lapse exists on a rescaled interval of coordinate length $T$, not in general on the fixed unit interval.

On solutions the momentum is constant and the position is

$$P(\lambda)=p,\qquad X(\lambda)=x+p\int_{\mathsf Z_{\mathbb R}}^{\lambda}e(u)du.\tag{2.14}$$

With $p^2=-m^2$, the elapsed spacetime proper time on a massive timelike history is $\Delta s_{\rm p}=mT$. The endpoint separation of a real saddle obeys $(X_f-X_i)^2=-m^2T^2$. At neutral mass the elapsed proper time is neutral but $T$ is positive. This directly separates the physical norm of a curve from the modulus of the worldline metric. $T$ is integrated separately in the quantum kernel; no single real saddle exhausts that integral.

**Proposition 2.1 (canonical constant-lapse bridge).** On the declared endpoint-preserving, positive-lapse domain the map $(X,e,p)\mapsto(\widetilde X,T,\widetilde p)$ induces one constant-lapse representative per reparametrization orbit. The bridge preserves the action, orientation and endpoint values, and on solutions preserves the shell and accumulated proper time.

*Proof.* The derivative law following (2.13) proves existence; uniqueness follows from the first-order equation for $f_e$ with initial condition. The transformed fields are obtained by composition with $f_e^{-1}$, and (2.7)–(2.8) establish action and boundary preservation. Equation (2.14) then transforms by substitution, with constant momentum unchanged. Any two original representatives with the same constant representative are related by the composite inverse bridge. Different $T$ values cannot be related since the integral of a density is invariant. This is a statement on this orbit domain, not on arbitrary lapses or loop markings.

The temporal witness adapted from [C6] now has separate records for the parameter origin and its chart family, the accumulated lapse, a target coordinate clock, elapsed proper time, the time orientation, measurement or sample resolution, clock binding, and any absent or unresolved observations. For a future null curve the proper-time clock has no nontrivial elapsed reading: an affine parameter or a target observer clock is required. Missing samples of a timelike trajectory cannot be reinterpreted as a stationary segment. Gap accounting uses disjoint categories with explicit coverage; interpolation requires a separate model and error bound.

The following diagram shows the change of parameter schematically; marked events have equal lapse accumulation and hence uniform $u$ spacing.

```text
original lambda:  |----------|-------|------|-----|
                   a                              b
                         u = f_e(lambda)
constant lapse:   |-------|-------|-------|-------|
                  origin                         unit
                     T and target events invariant
```

## 2.1.5 Reduced coordinates, physical clock and exact arithmetic

At fixed massive momentum the constraint orbit shifts the reference event $x\mapsto x+\epsilon p$. The transverse representative is

$$x_\perp=x-\frac{x\cdot p}{p^2}p,\qquad x_\perp\cdot p=\mathsf Z_{\mathbb R}.$$

It is invariant under the shift, and the unique shift to the hyperplane follows from $p^2\ne\mathsf Z_{\mathbb R}$. At null momentum choose a covector $q$ with $q\cdot p\ne\mathsf Z_{\mathbb R}$ and use $x_q=x-(q\cdot x)/(q\cdot p)p$. Replacing $q$ by $q'$ gives the explicit gauge preimage $((q\cdot x)/(q\cdot p)-(q'\cdot x)/(q'\cdot p))p$. Neither inverse is valid when its denominator is neutral. At $p=\mathsf Z_V$ the shift orbit has a stabilizer equal to the full shift group and these charts fail; this singular case must not be treated as an ordinary null ray.

Let $t=X^{\rm t}$, with $p^{\rm t}>\mathsf Z_{\mathbb R}$. The covariant canonical component is $p_{\rm t}=-p^{\rm t}$ (the energy is the contravariant time component). The clock condition $\chi=X^{\rm t}-t=\mathsf Z_{\mathbb R}$ has $\{\chi,C\}=\partial C/\partial p_{\rm t}=-p_{\rm t}=p^{\rm t}$, which is invertible on the declared future branch. Solve $p^{\rm t}=E_{\mathbf p}=\sqrt{\mathbf p^2+m^2}$ and $p_{\rm t}=-E_{\mathbf p}$. The symplectic potential pulls back to $p_jdx^j-E_{\mathbf p}dt$. Thus $(x^j,p_j)$ are canonical reduced pairs and $H_{\rm phys}=E_{\mathbf p}$. One can check directly with the Dirac bracket for $(C,\chi)$: the correction to $\{x^i,p_j\}$ is neutral since $\{\chi,p_j\}=\{\chi,x^i\}=\mathsf Z_{\mathbb R}$. Hamilton's equations in the chosen physical clock are $dx^j/dt=p_j/E_{\mathbf p}$ and $dp_j/dt=\mathsf Z_{\mathbb R}$. This is compatible with the vanishing canonical Hamiltonian of the length action. The former is a reduced clock generator and the latter arises from reparametrization symmetry.

For an exact example take $m=1$, $p=(5/4,3/4,\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$ and $e_1(\lambda)=1+\lambda$ on the unit interval. Then $p^2=-(25/16)+(9/16)=-1$, $T=3/2$, and

$$f_{e_1}(\lambda)=\frac{2\lambda+\lambda^2}{3},\quad X_1(\lambda)=x+p(\lambda+\lambda^2/2),\quad X_2(u)=x+\tfrac32pu.$$

Substitution gives $X_2(f_{e_1}(\lambda))=X_1(\lambda)$. The inverse is $\sqrt{1+3u}-1$ on the branch of nonnegative coordinates. At the endpoints $\Delta X=(15/8,9/8,\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$; $\Delta X^2=-(225-81)/64=-9/4$ and $\Delta s_{\rm p}=3/2$. At $\lambda=1/2$ the accumulated lapse is $5/8$ and $u=5/12$. The coordinate time elapsed is $25/32$ and the spatial displacement $15/32$. Proper time is $5/8$. These are distinct values in the same physical record.

### 2.1.6 Transport into the bijective witness algebra

Use the signed rational profile of Chapter 1, §1.2.4: a decoded non-neutral scalar $r$ is encoded by $(\operatorname{sgn}r,E_\beta(|r|))$ with $E_\beta(v)=v+\beta$, $\beta=1$ in this example. The magnitude of the decoded rational and the encoded rational are reduced positive ratios, with numerator and denominator serialized by the bijective alphabet `123456789A`. A neutral value is `ADD_ID:Q`; an encoded magnitude is never permitted to decode to a neutral value under a positive or negative sign. This makes the representation canonical within the selected profile. The numerical unit has code `POS:2/1` whereas the additive identity is the typed word. In the nonnegative baseline profile its active codeword is unity. These are different profiles and must not be mixed without a declared conversion.

Write $\widehat f=E f D^{\times n}$ for the operation transport of Chapter 1. The encoded Minkowski form is a signed contraction on the decoded payloads, not ordinary multiplication of stored magnitudes. For the exact example the momenta have codes `POS:9/4`, `POS:7/4`, `ADD_ID:Q`, `ADD_ID:Q`; the encoded mass is `POS:2/1`. Their squared terms decode to $-25/16$, $9/16$, and $1$. Consequently

$$\widehat C(\widehat p,\widehat m)=\widehat{\tfrac12}\ \widehat\otimes\left(\widehat\eta(\widehat p,\widehat p)\widehat\oplus\widehat m^{\widehat 2}\right)=E_{\mathbb Q}(\mathsf Z_{\mathbb Q}).\tag{2.15}$$

Here $\widehat m^{\widehat 2}$ denotes the transported square operation, not exponentiation of the stored code. A direct baseline-only multiplication illustrates the danger: for nonnegative payloads $5/4$ and $3/4$ the codewords $9/4$ and $7/4$ have raw product $63/16$, whereas the correct encoded product is $31/16$ (decoded $15/16$). Treating a raw product as encoded multiplication would corrupt the shell. In the rational example the constraint is a successfully evaluated typed neutral scalar, not a missing record. The exact orbit equality (2.14) is checked on all components, not only on their invariant norm.

For a functional or differential equation the relevant carriers include the regularity class and boundary conditions. Define $\widehat\partial=E_{\rm tangent}\partial D_{\rm function}$ and $\widehat{\operatorname{Int}}=E_{\rm scalar}\int D_{\rm density}$. The encoded action is $\widehat S=E_{\mathbb R} S(D_X\widehat X,D_e\widehat e)$. Its variation is the transported first variation, a covector on the transported tangent space; differentiating numerical codewords as if their sign tags formed a smooth real line is not this operation. Chapter 1's transport proposition, with the topology and tangent structure transported as well, proves equivalence of (2.3)–(2.14), including the branch restrictions. No field equation is asserted for a raw memory address. This is the compatibility sector of WST.

# 2.2 Covariant quantization and the mass-shell carrier

## 2.2.1 The independent constraint survives gauge choice

On a coordinate interval admitting unit lapse, gauge fixing the matter action yields the free affine equation. It does not by itself impose the independent lapse variation. In Dirac quantization on the kinematic representation the mixed brackets are

$$[\hat x^\mu,\hat p_\nu]=i\delta^\mu_\nu\mathsf I,\quad [\hat x^\mu,\hat x^\nu]=[\hat p_\mu,\hat p_\nu]=\mathsf Z_{\mathrm{Op}}.\tag{2.16}$$

In (2.16) the momentum index is lower; raising it instead gives $[\hat x^\mu,\hat p^\nu]=i\eta^{\mu\nu}\mathsf I$. Use an invariant common domain, for example Schwartz functions in the momentum representation for polynomial multipliers and derivatives. Quantize the constraint as

$$\hat C|\psi\rangle=\mathsf Z_V,\qquad \hat C=\tfrac12(\hat p^2+m^2\mathsf I).\tag{2.17}$$

In coordinate space $\hat p_\mu=-i\partial_\mu$ and $\hat p^2=-\Box$, so the physical differential equation is $(\Box-m^2)\psi=\mathsf Z_{\mathrm{Fld}}$. A single vanishing expectation is weaker than closure. For example in a two-dimensional spectral model with $C=\operatorname{diag}(1,-1)$ and state $(1,1)/\sqrt2$, the expectation vanishes while the squared norm of $C\psi$ is unity. This is a cancellation witness, not a mass-shell witness. In a positive auxiliary Hilbert norm, $\|C\psi\|^2=\mathsf Z_{\mathbb R}$ implies closure for vectors in the domain; it does not hold as a test using an indefinite pairing.

## 2.2.2 Gauge-fixed solution, canonical brackets and Fourier carrier

The unit-lapse matter action and solutions read

$$\begin{aligned}S_{\rm gf}[X]&=\tfrac12\int d\lambda(\dot X^2-m^2),\quad P_\mu=\dot X_\mu,\\ \delta S_{\rm gf}/\delta X^\mu&=-\ddot X_\mu=\mathsf Z_{\mathbb R},\quad X^\mu(\lambda)=x^\mu+p^\mu\lambda,\quad P^\mu=p^\mu.\end{aligned}\tag{2.18}$$

The omitted lapse variation must still be imposed: $p^2+m^2=\mathsf Z_{\mathbb R}$. On the kinematic solution with $\hbar$ temporarily restored,

$$[\hat X^\mu(\lambda),\hat P^\nu(\lambda)]=[\hat x^\mu+\lambda\hat p^\mu,\hat p^\nu]=i\hbar\eta^{\mu\nu}\mathsf I.\tag{2.19}$$

The momentum term commutes; lowering the second index gives (2.16) at $\hbar=1$. Generalized momentum kets have the convention

$$\hat p_\mu|p\rangle=p_\mu|p\rangle,\quad \langle p'|p\rangle=\delta^{(d)}(p-p'),\quad |\Psi\rangle=\int d^dp\,a(p)|p\rangle.\tag{2.20}$$

The Fourier normalization is explicitly symmetric:

$$\begin{aligned}\psi(x)&=(2\pi)^{-d/2}\int d^dp\,a(p)e^{ip\cdot x},\\a(p)&=(2\pi)^{-d/2}\int d^dx\,\psi(x)e^{-ip\cdot x}.\end{aligned}\tag{2.21}$$

The constraint matrix element, before placing the kets on shell, is

$$\langle p'|(\hat p^2+m^2\mathsf I)|p\rangle=(p^2+m^2)\delta^{(d)}(p-p').\tag{2.22}$$

On a generalized physical state multiplication by $C$ annihilates its coefficient distribution. Differentiation under the Fourier transform, in the distributional sense, gives $\Box e^{ip\cdot x}=-p^2e^{ip\cdot x}$. The resulting Klein–Gordon equation retains both energy sheets until the additional one-particle pairing is specified. Equality of a single matrix element cannot establish the strong condition (2.17).

## 2.2.3 Shell distributions and positive energy

The kinematic space $L^2(\mathbb R^d,d^dp)$ has trivial square-integrable kernel of multiplication by $C$ for an ordinary positive-dimensional shell of Lebesgue measure zero. The physical generalized vectors belong to a different carrier. Use smooth compactly supported test functions in a regular shell patch, or a rigged Hilbert space with suitable growth and topology. For $m>\mathsf Z_{\mathbb R}$ the shell is regular. Locally $u=C$ is a normal coordinate, with tangential variables $y$.

If $uU=\mathsf Z_{\mathrm{Dist}}$ for a distribution $U$, choose a smooth cutoff $\chi(u)$ equal to unity near the shell. Decompose a test function as $\phi(u,y)=\chi(u)\phi(\mathsf Z_{\mathbb R},y)+u\varphi(u,y)$. The remainder is smooth by Taylor's integral formula and compactly supported in a suitable product chart. Then $U(\phi)=U(\chi\phi|_{u=\mathsf Z_{\mathbb R}})$. Therefore $U$ is a delta distribution in the normal variable with a tangential distribution coefficient. For derivatives, $u\delta^{(j)}(u)=-j\delta^{(j-1)}(u)$, $j\ge1$, so nontrivial normal derivatives are not in this kernel. The formula follows by differentiating $u\phi$ at the origin. At the massless vertex $p=\mathsf Z_V$, the gradient of $C$ vanishes and the normal coordinate proof does not apply. The positive-frequency massless one-particle space is defined on the nonzero future null cone, with appropriate infrared domain. No assertion about the full singular-vertex distribution complex is obtained by extrapolating the regular calculation.

Write $p=(p^{\rm t},\mathbf p)$ and $E_{\mathbf p}=\sqrt{\mathbf p^2+m^2}$. Integrating the positive-energy delta yields

$$\int d^dp\,\Theta(p^{\rm t})\delta(p^2+m^2)A(p)=\int\frac{d^{d-1}\mathbf p}{2E_{\mathbf p}}A(E_{\mathbf p},\mathbf p).\tag{2.23}$$

Indeed the derivative of $-(p^{\rm t})^2+\mathbf p^2+m^2$ at the future root is $-2E_{\mathbf p}$ and its absolute value gives the factor. $\delta(C)=2\delta(p^2+m^2)$, a normalization to be recorded in group averaging. With $d\mu=d^{d-1}\mathbf p/((2\pi)^{d-1}2E_{\mathbf p})$ use $\psi(x)=\int d\mu(p)\,f(p)e^{-iE_{\mathbf p}t+i\mathbf p\cdot\mathbf x}$. The Klein–Gordon pairing on a constant-time slice is

$$ (\psi_1,\psi_2)_{\rm KG}=i\int d^{d-1}\mathbf x\,\psi_1^*\overleftrightarrow{\partial_t}\psi_2=\int d\mu(p) f_1^*(p)f_2(p).$$

The time derivative gives the factor $2E_{\mathbf p}$ after the spatial Fourier delta sets the momenta equal. The current divergence vanishes by the two Klein–Gordon equations, so deformation of a Cauchy slice preserves the result if there is no flux through the lateral boundary. A negative-frequency wave gives the opposite sign. The shell equation does not choose a positive-frequency space; the time orientation and pairing are separate evidence.

**Proposition 2.2 (carrier and clock preservation).** On the regular future mass shell, the coefficient representation with measure $d\mu$ and the positive-frequency solution space completed in the KG pairing are isometrically isomorphic. Multiplication by $e^{-iE_{\mathbf p}(t'-t)}$ is unitary on the coefficient space, obeys composition and preserves the shell.

*Proof.* The displayed Fourier pairing verifies isometry on a dense class of smooth supported coefficients. The solution space is the completion of their transforms, giving surjectivity by definition; injectivity follows from the positive measure. The multiplier has unit modulus, its inverse is the reversed phase, and the phases multiply according to addition of time differences. The operator commutes with $C$ before restricting to the regular shell. Transporting both spaces and pairing by the encoders of Chapter 1 preserves the result. This is a bridge between declared Hilbert spaces, not between the shell and the Lebesgue-space kernel.

### 2.2.4 A physical-state carrier witness

| Predicate or record | Mathematical meaning |
|---|---|
| $\hat C\psi=\mathsf Z_{V}$ | Strong closure on the declared state carrier. |
| $\langle\psi,\hat C\psi\rangle=\mathsf Z_{\mathbb C}$ | A matrix-element identity, not sufficient for closure. |
| $\ker_{L^2}\hat C=\{\mathsf Z_{V}\}$ | Trivial Lebesgue-space kernel; not absence of shell states. |
| $uU=\mathsf Z_{\mathrm{Dist}}$ | Distribution supported on the regular shell without normal derivatives. |
| $p=\mathsf Z_V$ | Neutral vector, singular massless vertex if $m$ is neutral. |
| $p^2=\mathsf Z_{\mathbb R}$ | Null Lorentzian norm; can have non-neutral momentum. |
| $\mathsf{Unknown}$ | No established constraint value; cannot be classified by expectation or tolerance alone. |

A shell witness includes the multiplier, its spectral support, the carrier and topology, the time orientation, energy sheet and pairing, and the evidence used to establish closure. The typed inverse on a gapped spectral region exists; on the shell it is undefined. Replacing an ill-defined inverse by a large cutoff coefficient cannot prove equivalence. This prepares the distinction between kernel, image and quotient in the BRST problem.

# 2.3 Gauge fixing and BRST symmetry

## 2.3.1 Orbit coordinates and the Faddeev–Popov determinant

Let $\phi^i$ denote bosonic fields and $R_a$ their infinitesimal gauge derivations. The label $i$ may be a discrete component or a continuous coordinate; a repeated continuous label includes its declared integration measure. In a closed algebra with constant structure coefficients on a fixed basis assume $[R_a,R_b]=f_{ab}{}^c R_c$. The gauge variation is $\delta_\xi\phi^i=\xi^a R_a\phi^i$. For a local slice $G^A(\phi)=\mathsf Z_{\mathbb R}$ the orbit derivative is

$$M^A{}_a=R_aG^A.\tag{2.24}$$

Work first with a finite-dimensional regulator, invariant measure and a local orbit chart of dimension $r$ with exactly one transverse intersection in the domain under integration. These are hypotheses, not automatic consequences of the gauge choice. In a real change of variables the Jacobian is $|\det M|$. The Berezin integral uses the oriented determinant, for a convention where the signs are fixed consistently:

$$\int[d\bar c\,dc]\,\exp(-\bar c_A M^A{}_a c^a)=\det M.\tag{2.25}$$

For $r$ ghost pairs the term of degree $2r$ in the exponential is the only contributing term. Each row and column must occur once. Permuting the column ghosts produces the permutation sign, and the $r!$ permutations of rows cancel the exponential factorial. Fix the orientation to give the determinant of the identity equal to unity. This verifies the determinant through the alternating sum, not a positive square root of a determinant. If the sign of the real Jacobian changes across a chart boundary or the slice has multiple intersections, the same local ghost formula does not prove the global measure. A determinant with neutral value is an occupied singularity witness, not a missing determinant.

## 2.3.2 Multiplier integral and the measure bridge

In an orbit coordinate system with invariant group measure $dg$ and a unique transverse root $g_*$, the two delta identities are

$$1=\int d^r\xi\,\delta^{(r)}(\xi),\qquad 1=\int_{\mathcal G}dg\,\delta^{(r)}(G(\phi^g))|\det M(\phi^g)|.\tag{2.26}$$

The second follows from $G^A(\phi^{g(\xi)})=M^A{}_a(\phi^{g_*})(\xi-\xi_*)^a+O(|\xi-\xi_*|^2)$ in compatible coordinates; the delta selects the root with the reciprocal absolute Jacobian. In a more general group-coordinate measure the density factor must be included in the orbit derivative. The gauge-volume argument in the regulated integral is

$$\begin{aligned}
Z&=\frac{1}{\operatorname{Vol}\mathcal G}\int D\phi\,e^{iS[\phi]}\\
&=\frac{1}{\operatorname{Vol}\mathcal G}\int D\phi\int dg\,e^{iS[\phi]}\delta(G(\phi^g))|\det M(\phi^g)|\\
&=\int D\phi'\,e^{iS[\phi']}\delta(G(\phi'))|\det M(\phi')|.
\end{aligned}\tag{2.27}$$

The last step uses invariance of the entire integration cycle, density and action under $\phi'=\phi^g$. A field-dependent Jacobian, boundary crossing, stabilizer or repeated root is a separate obstruction. Global gauge fixing may require multiple charts or a stratification by stabilizer. In an infinite-dimensional system this argument is formal unless an appropriate regulated measure and limit are supplied.

The multiplier represents the delta; odd variables represent its Jacobian. With the Fourier convention and a specified Berezin orientation,

$$\delta^{(r)}(G)=\int\frac{d^r B}{(2\pi)^r}e^{iB_A G^A},\quad \int d\zeta\,1=\mathsf Z_{\mathbb R},\quad \int d\zeta\,\zeta=1,\tag{2.28}$$

$$\int d\zeta_1d\zeta_2\,\zeta_2\zeta_1=1,\qquad\int[d\bar c\,dc]e^{-\bar cMc}=\det M.\tag{2.29}$$

For a single pair, only the top monomial in $1-\bar c M c$ survives with the chosen orientation. For several pairs the alternating-sum argument in §2.3.1 proves the formula. In Lorentzian notation one may rephase the antighost to move the factor $i$ between the exponent and the measure, with the normalization transformed as well. Such a phase is a bridge with a changed convention, not a physical ghost mass term.

### 2.3.2.1 Grassmann coefficients and finite determinant verification

In the arithmetic profile of Chapter 1 an exterior monomial carries an ordered list of positive generator addresses and an encoded coefficient. The unit monomial has an empty list of factors but is an occupied algebra element. The product of two monomials with overlapping addresses is the algebraic additive identity; disjoint addresses are merged and the parity of the sorting permutation multiplies the coefficient by its sign. A Berezin functional selects the specified ordered top coefficient. It does not read a storage slot at address zero. For example with two generators $\theta_1,\theta_2$, the product $\theta_2\theta_1$ has coefficient $-1$ on $(1,2)$, and $\theta_1^2$ has typed neutral coefficient. Under encoding, the former coefficient has signed baseline magnitude two; the latter has the neutral coefficient tag. Neither case is a missing generator.

Take a two-row orbit matrix $M=\begin{pmatrix}2&1\\1&3\end{pmatrix}$. Its determinant is $6-1=5$. The encoded alternating sum is $E(2)\widehat\otimes E(3)\widehat\ominus E(1)\widehat\otimes E(1)=E(5)$, with the products grouped first. The determinant integral on the four odd generators selects the same coefficient by the fixed orientation. A singular matrix $\begin{pmatrix}1&2\\2&4\end{pmatrix}$ gives a cancellation and a non-neutral kernel vector $(-2,1)$. The inverse orbit map cannot be certified at that point. Thus the witness should include the determinant value *and* the inverse or rank evidence appropriate to the proposed use.

## 2.3.3 Left BRST differential, cohomology and the Ward identity

Use a left odd derivation $s$ whose Grassmann parity is odd and whose ghost grade increases by unity. For the closed constant-coefficient algebra take

$$s\phi^i=c^aR_a\phi^i,\quad sc^a=-\tfrac12 f_{bc}{}^a c^b c^c,\quad s\bar c_A=B_A,\quad sB_A=\mathsf Z_{\Lambda}.\tag{2.30}$$

The ghost has grade $1$, antighost grade $-1$, multiplier reference grade. The signed grading is a mathematical label independent of its positive storage address. The ghost number and parity are different types. In the minimal construction parity is the grade modulo two; other representations must state their assignments. On matter functionals the square is $(sc^a)R_a+\tfrac12c^ac^b[R_a,R_b]$, which equals $\tfrac12 c^ac^b([R_a,R_b]-f_{ab}{}^cR_c)$ after substituting the minus sign in $sc^a$, and vanishes by the assumed algebra. On ghosts the coefficient is the antisymmetrized Jacobi combination; on the auxiliary pair closure is immediate. An open or field-dependent algebra can require additional terms; this calculation makes no claim for such systems.

With gauge fermion $\Psi=\bar c_A G^A$, the action is

$$S_{\rm gf}=S+s\Psi=S+B_A G^A-\bar c_A M^A{}_a c^a.\tag{2.31}$$

The two terms follow from the sign in the graded Leibniz rule. Since $sS=\mathsf Z_{\Lambda}$ and $s^2\Psi=\mathsf Z_{\Lambda}$, the gauge-fixed action is classically invariant. At the quantum level an integrated variation also requires a measure and cycle invariant under $s$, admissible boundary conditions and a regulator without an uncancelled anomaly. For an even closed insertion $O$ the normalized first variation is

$$\delta_\Psi\langle O\rangle=i\bigl(\langle O\,s\delta\Psi\rangle-\langle O\rangle\langle s\delta\Psi\rangle\bigr)=\mathsf Z_{\mathbb C},$$

provided integration of the BRST total variation yields no boundary term and the normalization exists. The proof differentiates numerator and denominator and uses $sO=\mathsf Z_{\Lambda}$; other grades carry the appropriate graded sign. This is not a statement about changing a physical modulus. It is a conditional Ward identity for an admissible gauge change.

For a quantum charge $Q$ on a common invariant domain, the cohomology is

$$H^g(Q)=\ker(Q:V^g\to V^{g+1})/\operatorname{im}(Q:V^{g-1}\to V^g).\tag{2.32}$$

The quotient is defined because $Q^2=\mathsf Z_{\mathrm{Op}}$ implies $\operatorname{im}Q\subseteq\ker Q$. Equivalence of closed representatives is witnessed by an allowed $\lambda$ with $\psi_2-\psi_1=Q\lambda$. A closure certificate does not supply such a preimage. If the pairing admits the required graded adjointness, exact vectors pair trivially with closed ones. A nondegenerate physical pairing may require a specific grade or insertion. Positivity is another theorem, not a consequence of the word `physical`.

## 2.3.4 Explicit graded cancellation and amplitude witnesses

For all homogeneous field and ghost generators $\phi^I$ put $S^I=s\phi^I$, and use left superderivatives $\partial_I$. Then

$$s^2F=(sS^I)\partial_I F+(-1)^{|\phi^I|+1}S^I S^J\partial_I\partial_JF=(s^2\phi^I)\partial_I F.\tag{2.33}$$

The second derivative term cancels on interchanging $I,J$: moving the two coefficients past each other contributes $(-1)^{(|\phi^I|+1)(|\phi^J|+1)}$, interchanging derivatives contributes $(-1)^{|\phi^I||\phi^J|}$, and the coefficient sign changes by $(-1)^{|\phi^I|+|\phi^J|}$. Their product is minus unity. On the generators the explicit squares are

$$\begin{aligned}s^2B_A&=\mathsf Z_{\Lambda},\quad s^2\bar c_A=sB_A=\mathsf Z_{\Lambda},\\s^2\phi^i&=\tfrac12c^a c^b([R_a,R_b]-f_{ab}{}^cR_c)\phi^i=\mathsf Z_{\Lambda}.
\end{aligned}\tag{2.34}$$

$$\begin{aligned}s^2c^a&=\tfrac14 f_{bc}{}^a f_{de}{}^b c^d c^e c^c-\tfrac14 f_{bc}{}^a f_{de}{}^c c^b c^d c^e\\&=\tfrac12 f_{bc}{}^a f_{de}{}^b c^d c^e c^c=\mathsf Z_{\Lambda}.
\end{aligned}\tag{2.35}$$

The equality in the last line uses lower-index antisymmetry and the even cycle of three ghosts. Total antisymmetrization of the coefficient is Jacobi. The left derivation formula gives $s(\bar c_A G^A)=B_A G^A-\bar c_A c^aR_aG^A$, reproducing the action. These are off-shell identities in the uneliminated field algebra.

For a quantum operator $U$ of parity $|U|$, let $s_{\rm op}U=i[Q,U]_{\rm gr}=i(-1)^{|U|+1}[U,Q]_{\rm gr}$. Expanding a double bracket yields $Q^2U-(-1)^{|U|}QUQ+(-1)^{|U|}QUQ-UQ^2=[Q^2,U]$. Nilpotency of the adjoint action permits a central square; it does not prove that the charge square is neutral on states. For instance an odd two-dimensional matrix exchanging an even and odd basis state has square the identity, so its double graded adjoint action vanishes while its image is not contained in its kernel. The quotient would be invalid. This is a useful non-collapse counterexample independent of the worldline dynamics.

For compatible external insertions $V_i,V_f$, the formal unnormalized transition amplitude and first variation are

$$\begin{aligned}\mathcal M_{fi}[\Psi]&=\int D\Phi\,V_fV_i e^{i(S+s\Psi)},\\\mathcal M_{fi}[\Psi+\delta\Psi]-\mathcal M_{fi}[\Psi]&=i\int D\Phi\,V_fV_i s(\delta\Psi)e^{i(S+s\Psi)}+O((\delta\Psi)^2).
\end{aligned}\tag{2.36}$$

Here $\Phi$ contains matter, ghosts and multipliers. Closed insertions and invariant integration data make the first variation a total BRST variation; it vanishes if the boundary term does. Along a connected admissible family this implies gauge independence, not equivalence across unrelated integration cycles. At operator level exact shifts decouple because $\langle Q\lambda,\psi\rangle=\pm\langle\lambda,Q\psi\rangle=\mathsf Z_{K}$ for closed $\psi$ and an admissible graded pairing. Both the primitive and the closed state must lie on the correct carrier.

**Proposition 2.3 (transported BRST certificate).** Let $E_g:V^g\to\widehat V^g$ be the bijections of a declared arithmetic/representation profile, with transported vector operations. Define $\widehat Q_g=E_{g+1}Q_gD_g$. Then $\widehat Q_{g+1}\widehat Q_g=\mathsf Z_{\widehat V^g\to\widehat V^{g+2}}$ if and only if $Q_{g+1}Q_g=\mathsf Z_{\mathrm{Op}}$. The induced map on cohomology is bijective and preserves any pairing transported with it.

*Proof.* Composition cancels $D_{g+1}E_{g+1}$; applying the decoder shows both directions. Closure of an encoded representative is equivalent to closure after decoding. An exact shift transports with the same preimage encoded in the lower grade. Thus kernel and image both map bijectively, and equivalence classes and pairings descend. The proof applies to linear maps on their transported domains even if the original encoders are not linear in raw stored codeword coordinates. It does not assert that a finite approximation to an infinite domain is a bijection.

# 2.4 Local worldline BRST and the residual charge

## 2.4.1 Vector fields, density actions and distribution kernels

For fixed coefficient functions $f,g$ let $D_f=f\partial_\lambda$ on scalars and $D_f^{(1)}e=(fe)'$ on densities. The test-function operator bracket uses $fg'-gf'$. For field-space derivations $R_f X=f\dot X$, $R_f e=(fe)'$ with parameters held fixed, the composition $R_fR_gX=g(f\dot X)'$ gives the opposite coefficient $gf'-fg'$. This distinction is essential when transferring a Lie algebra convention into the ghost rule. For passive $\lambda\mapsto\lambda+\theta$, the fixed-coordinate variations have minus signs as in (2.10).

A distribution kernel for the test-function bracket is

$$K(\lambda;\sigma,\rho)=\delta(\lambda-\sigma)\partial_\lambda\delta(\lambda-\rho)-\delta(\lambda-\rho)\partial_\lambda\delta(\lambda-\sigma).\tag{2.37}$$

Smearing with $f(\sigma)g(\rho)$ yields $fg'-gf'$ because differentiation in the output point differentiates the evaluated test function. The equivalent kernel $\delta'(\sigma-\rho)[\delta(\sigma-\lambda)+\delta(\rho-\lambda)]$ is understood as the distribution defined by smearing in the independent variables. In the first term integrating over $\rho$ gives $g'(\sigma)$; in the second integrating over $\sigma$ gives $-f'(\rho)$. The kernel has the same tested action. The identity $\delta'(x-y)=(\partial_x-\partial_y)\delta(x-y)/2$ fixes the derivative convention. Distributions are not pointwise real values; a coincident-point expression is only valid when its distributional operation is defined.

For the active field-space convention the structure kernel is $-K$, so the odd BRST rule is

$$sX=c\dot X,\quad se=(ce)',\quad sc=c\dot c,\quad s\bar c=B,\quad sB=\mathsf Z_{\Lambda}.\tag{2.38}$$

Indeed $\tfrac12\int d\sigma d\rho\,Kc(\sigma)c(\rho)=\tfrac12(c\dot c-\dot c c)=c\dot c$. Then $s^2X=(c\dot c)\dot X-c(\dot c\dot X+c\ddot X)=\mathsf Z_{\mathrm{Fld}}$. For the density, $s^2e=[(sc)e-c(ce)']'=\mathsf Z_{\Lambda}$. For $s^2c$, the two terms $c\dot c\dot c-c(c\dot c)'$ vanish using the odd squares and Leibniz rule. The auxiliary pair closes identically. The density $L$ in (2.3) has $sL=(cL)'$; allowed endpoint ghosts eliminate the corresponding flux. This verifies local off-shell closure without eliminating the lapse or multiplier.

## 2.4.2 The constant-lapse slice and stationary modes

On the unit interval at fixed positive $T$, let $G(e)=e-T$. An endpoint-vanishing gauge function gives $\int se=[ce]_a^b=\mathsf Z_{\Lambda}$. At $e=T$ the linearized map is $M=T\partial_\lambda$ from endpoint-vanishing functions to the mean-neutral density fluctuations. It has the inverse on that range

$$f(\lambda)=T^{-1}\int_{\mathsf Z_{\mathbb R}}^{\lambda}v(u)du,\qquad \int_{\mathsf Z_{\mathbb R}}^{1}v(u)du=\mathsf Z_{\mathbb R}.$$

The inverse satisfies both endpoint conditions. The mean lapse mode is outside the range and varies the modulus; it must be integrated separately. On a periodic circle constant gauge functions are a kernel of $\partial_\lambda$, representing rigid translations of the marking. A reduced determinant excludes that kernel and the residual group volume is treated separately. A stationary ghost mode is an occupied `REF` mode, not an absent field. Whether it is included depends on the specified boundary problem. The fixed-endpoint interval and an unmarked circle are not identical ghost complexes.

At unit lapse on the rescaled coordinate interval the local density before elimination is obtained using $\Psi=\int d\lambda\,\bar c(e-1)$:

$$L_{\rm gf}=\tfrac12(e^{-1}\dot X^2-em^2)+B(e-1)-\bar c(ce)'.\tag{2.39}$$

Integrating the last term by parts gives, up to a declared boundary term,

$$L_{\rm gf}\equiv\tfrac12(e^{-1}\dot X^2-em^2)+B(e-1)+\dot{\bar c}ce.\tag{2.40}$$

Variation of $B$ imposes $e=1$ on the chosen slice. Variation of $e$ gives $B=\tfrac12(\dot X^2+m^2)-\dot{\bar c}c$ at that slice. Eliminating the two fields yields

$$L_{\rm red}=\tfrac12(\dot X^2-m^2)+\dot{\bar c}c.\tag{2.41}$$

The local Euler equations are $\ddot X=\mathsf Z_{V}$, $\dot c=\mathsf Z_{\Lambda}$, $\dot{\bar c}=\mathsf Z_{\Lambda}$, with the variational boundary conditions specified. The induced transformation $s_{\rm red}\bar c=B$ uses the substituted expression, not an independent auxiliary field. Its square is $\dot c\,\dot X^2$ off shell (see §2.8, Exercise 2.8.6), and vanishes on the reduced equations. The uneliminated algebra is the off-shell nilpotent one. Invariance of the reduced action up to a total derivative does not imply off-shell closure of the reduced transformations. These are distinct evidence types under [C3].

## 2.4.3 Noether charge and the indefinite ghost pairing

The residual canonical constraint charge acts on one odd conjugate pair:

$$\{b,c\}=\mathsf I,\quad b^2=c^2=\mathsf Z_{\mathrm{Op}},\quad Q=c\hat C,\quad\{Q,b\}=\hat C.\tag{2.42}$$

Here $\hat C$ acts on the matter carrier and commutes with the ghosts. Therefore $Q^2=c^2\hat C^2=\mathsf Z_{\mathrm{Op}}$ on the common invariant domain. In the constant-ghost sector $i[Q,X^\mu]=cp^\mu$, $i[Q,P]=\mathsf Z_{\mathrm{Op}}$, $i\{Q,c\}=\mathsf Z_{\mathrm{Op}}$, and $i\{Q,b\}=i\hat C$. The phase $b=i\bar c$ matches the reduced solution convention for $\bar c$. The canonical charge remains the implementation of the independent mass-shell constraint even when the functional determinant with fixed endpoint ghosts excludes the constant gauge mode. The latter boundary integral and the former algebra must not be equated without a bridge.

Let $|\downarrow\rangle$ be the occupied reference ghost vector of grade $\mathsf{REF}$ (decoded grade additive identity), with $b|\downarrow\rangle=\mathsf Z_{V}$; set $|\uparrow\rangle=c|\downarrow\rangle$. Then $b|\uparrow\rangle=|\downarrow\rangle$ and $c|\uparrow\rangle=\mathsf Z_{V}$. Both have positive storage addresses in the ordered basis. The ghost metric is

$$G_{\rm gh}=\begin{pmatrix}\mathsf Z_{\mathbb Q}&1\\1&\mathsf Z_{\mathbb Q}\end{pmatrix}.\tag{2.43}$$

It has eigenvalues $1,-1$ and is nondegenerate. The matrices of $b,c$ are adjoint to themselves in this metric: $b^\dagger G_{\rm gh}=G_{\rm gh}b$, $c^\dagger G_{\rm gh}=G_{\rm gh}c$. The basis vectors have neutral self-pairings but unit mutual pairing. In particular neither is the neutral vector. $N_{\rm gh}=cb$ has eigenvalues reference and unity; $bc=\mathsf I-N_{\rm gh}$. Its storage address is not its eigenvalue. The indefinite ghost form is distinct from the positive auxiliary matrix metric and the future-shell matter pairing. A numerical algorithm that discards every vector whose self-pairing vanishes would delete the entire basis and fail to preserve the algebra.

## 2.4.4 Smeared generators and sign verification

Use a continuous generator label $\sigma$ for the passive variation, with $\delta_\theta=\int d\sigma\,\theta(\sigma)\delta_\sigma$. Then

$$\begin{aligned}\delta_\sigma X^\mu(\lambda)&=-\delta(\lambda-\sigma)\dot X^\mu(\lambda),\\\delta_\sigma e(\lambda)&=-\partial_\lambda\{\delta(\lambda-\sigma)e(\lambda)\}=\delta'(\sigma-\lambda)e(\sigma).
\end{aligned}\tag{2.44}$$

The second equality holds after smearing, including the term from the lapse derivative: $\int d\sigma\,\partial_\sigma\delta(\sigma-\lambda)f(\sigma)=-f'(\lambda)$. Put $d_i=\delta(\lambda-\sigma_i)$. The ordered field variation $\delta_{\sigma_1}\delta_{\sigma_2}X=d_2(d_1'\dot X+d_1\ddot X)$ gives upon antisymmetrization $(d_2d_1'-d_1d_2')\dot X$. It equals $\int du\,K(u;\sigma_1,\sigma_2)\delta_uX$ with the passive signs. The acceleration term cancels without invoking a field equation. Changing both generators to the active convention reverses the structure coefficient relative to the chosen generator basis, hence yields the ghost rule of (2.38). The proof is on smooth test functions, not an unregulated multiplication of arbitrary distributions.

## 2.4.5 Eliminate the multiplier and derive the charge

At fixed $T$, the local formal integral has the stages (constant-lapse gauge on the rescaled interval)

$$\begin{aligned}Z_T&=\int DX\,De\,DB\,D\bar c\,Dc\,e^{i\int d\lambda\,L_{\rm gf}}\\&=\int DX\,De\,D\bar c\,Dc\,\delta(e-1)\,e^{i\int d\lambda\,[\frac12(e^{-1}\dot X^2-em^2)+\dot{\bar c}ce]}\\&=\int DX\,D\bar c\,Dc\,e^{i\int d\lambda\,L_{\rm red}}.
\end{aligned}\tag{2.45}$$

Here $L_{\rm gf}$ is (2.40); the delta and multiplier modes refer to the gauge fluctuations at fixed modulus, with normalization and residual symmetries treated by the boundary prescription. No integration over a non-existent mean-lapse gauge direction is performed. The local Euler derivative in $e$ is $-\dot X^2/(2e^2)-m^2/2+B+\dot{\bar c}c$, confirming the auxiliary substitution. On the local solutions the ghost coefficients are constant when allowed by the boundary conditions and $X=x+p\lambda$.

For Noether's calculation multiply the odd differential by an even test coefficient $\chi(\lambda)$, treating the odd variation algebra separately. Write $v=\dot X$ and $B=\tfrac12(v^2+m^2)-\dot{\bar c}c$. Direct variation gives $s_{\rm red}L_{\rm red}=(cv^2)'$ (see the expanded exercise). Localizing the coefficient then gives

$$\delta_\chi L_{\rm red}=\chi s_{\rm red}L_{\rm red}+\dot\chi(cv^2+Bc)=(\chi cv^2)'+\dot\chi Bc.\tag{2.46}$$

Since $Bc=Cc$ by $c^2=\mathsf Z_{\Lambda}$, the coefficient after subtracting the total derivative gives $Q=cC$ with the stated sign convention. Quantization with the first-order symplectic form gives (2.42). The independent check $i[Q,X^\mu]=cp^\mu$ fixes normalization. It is not necessary to assume the constraint already holds in order to derive the charge; doing so would erase the generator being quantized.

## 2.4.6 First-order odd brackets and the two-state module

The phase $b=i\bar c$ gives $\dot{\bar c}c=-i\dot b c$. The product rule gives $-i\dot b c=ib\dot c-i\frac{d}{d\lambda}(bc)$. Thus the two kinetic representatives differ by exactly the displayed total derivative. Both give the same odd symplectic form with compatible endpoints. Define right derivatives by $\delta L=(\partial^R L/\partial\dot\theta)\delta\dot\theta$, left derivatives by $\delta L=\delta\dot\theta(\partial^L L/\partial\dot\theta)$. For $ib\dot c$ the right momentum of $c$ is $ib$, left momentum $-ib$; for $-i\dot b c$ the right momentum of $b$ is $ic$, left momentum $-ic$. Do not assign both independent momenta from different kinetic representatives. The symmetric kinetic representative imposes the corresponding second-class relations.

Use the polynomial representation $c$ as multiplication and $b=\partial_c$ as left differentiation. For $F=F_\downarrow+cF_\uparrow$, $(c\partial_c+\partial_c c)F=F$ by the graded product rule. Thus $\pi_c^R=i\partial_c$ and the two-state module is exact. In its declared basis,

$$c=\begin{pmatrix}\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}\\1&\mathsf Z_{\mathbb Q}\end{pmatrix},\quad b=\begin{pmatrix}\mathsf Z_{\mathbb Q}&1\\\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}\end{pmatrix},\quad cb=\operatorname{diag}(\mathsf Z_{\mathbb Q},1),\quad bc=\operatorname{diag}(1,\mathsf Z_{\mathbb Q}).$$

The unit entries are not neutral baseline codewords: in signed arithmetic their scalar code is positive magnitude two. The matrix products are transported products and contractions, with the target matrix identity encoded componentwise. Multiplying the decoded matrices gives the exact identities, then the transport theorem verifies the encoded algebra:

$$\begin{gathered}c|\uparrow\rangle=\mathsf Z_{V},\quad\langle\downarrow,c\downarrow\rangle_{\rm gh}=\langle\uparrow,b\uparrow\rangle_{\rm gh}=1,\\\{Q,c\}=\mathsf Z_{\mathrm{Op}},\qquad[Q,\hat p_\mu]=\mathsf Z_{\mathrm{Op}},\qquad\{Q,b\}=\hat C.\end{gathered}\tag{2.47}$$

Adjointness of matter operators refers to the matter kinematic inner product on its declared domain. Adjointness of ghosts refers to $G_{\rm gh}$. Neither is raw Euclidean transposition in an arbitrary encoded basis. Under an invertible change of ghost basis $S$ the pairing matrix becomes $(S^{-1})^\dagger G_{\rm gh}S^{-1}$, while $b,c,Q$ transform by conjugation. These transformations certify that the unit contraction is independent of the chosen coordinate basis, not of the choice of pairing.

## 2.4.7 Cohomology at momentum and in spaces of sections

At fixed spectral label $p$, the two grades have differential given by multiplication by $C(p)$ from the lower to the upper, and the next differential is neutral. The lower state is closed exactly on the shell. The upper state is always closed and is exact when $C(p)\ne\mathsf Z_{\mathbb R}$ because the lower preimage is $C(p)^{-1}|\downarrow,p\rangle$. At $C(p)=\mathsf Z_{\mathbb R}$ both grades survive in the absolute fiber. The relative condition $b\psi=\mathsf Z_{V}$ selects the lower slot and leaves the mass-shell condition. It is an additional restriction, not deletion of an arbitrarily inconvenient grade.

On an invertible spectral region set $h=b\hat C^{-1}$. The homotopy identity is $Qh+hQ=\mathsf I$, so every closed vector there is exact with preimage $h\psi$. If $|C|\ge\delta>\mathsf Z_{\mathbb R}$, then $\|\hat C^{-1}\|\le1/\delta$ in the auxiliary momentum norm. Near the shell there is no uniform inverse estimate. Using a numerical threshold to promote off-shell states into the shell would change the cohomology, even for a small residual.

The fiber calculation cannot be applied unmodified to a space of sections. For a regular normal coordinate $u=C$, first use $C_c^\infty$ in both grades in a product chart. Multiplication by $u$ has trivial kernel, since a smooth function supported on a codimension-one submanifold must vanish. Its image consists precisely of the functions with neutral restriction to $u=\mathsf Z_{\mathbb R}$, by the smooth integral remainder formula. The upper quotient is the space of smooth compactly supported tangential restrictions, with an extension constructed using a cutoff. Thus the lower and upper cohomologies differ from the absolute shell fiber.

In the distribution dual, the lower kernel is the shell delta from §2.2.3. Multiplication by $u$ is locally surjective: for any distribution $A$, define

$$V(\phi)=A\left(\frac{\phi(u,y)-\chi(u)\phi(\mathsf Z_{\mathbb R},y)}{u}\right).$$

The quotient extends smoothly and is continuous on the test-function topology in a fixed product chart with suitable cutoff. Evaluating on $u\phi$ gives $(uV)(\phi)=A(\phi)$ since the restriction of $u\phi$ is neutral. In particular $u(-\delta')=\delta$. An upper shell delta can therefore be exact in the distribution complex although the corresponding absolute shell fiber upper vector survives. This explicit preimage is a decisive reason to store the carrier and the allowed primitive domain in every cohomology witness.

| Carrier | Lower cohomology | Upper cohomology |
|---|---|---|
| Fixed off-shell fiber | Trivial | Trivial |
| Fixed shell fiber | One dimension | One dimension |
| Smooth compactly supported sections, regular patch | Trivial | Tangential restriction space |
| Distributions, regular product patch | Normal delta with tangential coefficient | Trivial |
| Relative fiber, $b\psi=\mathsf Z_{V}$ and $Q\psi=\mathsf Z_{V}$ | Shell lower slot | Excluded by relative condition |

The table is scoped to the regular carrier and the minimal two-term complex, not a global classification at a singular massless vertex. It is a counterexample to identifying physical states solely through a scalar eigenvalue or the dimension of a fiber. For a Hilbert completion, images may fail to be closed; reduced cohomology and algebraic cohomology then require separate definitions.

## 2.4.8 Spacetime action and the complete ghost contractions

In the lower grade put $|\Psi\rangle=\psi|\downarrow\rangle$. With the unit ghost contraction a quadratic functional is

$$-2\langle\Psi,Q\Psi\rangle_{\rm gh,kin}=-\int d^dx\,\psi^*(-\Box+m^2)\psi.\tag{2.48}$$

The conjugation is explicit for a complex scalar; for a real field omit it and choose the conventional factor of one half. The functional is formed on a kinematic test domain before imposing the equation of motion. In the two-state basis the maps are

$$\begin{gathered}Q|\downarrow,p\rangle=C(p)|\uparrow,p\rangle,\quad Q|\uparrow,p\rangle=\mathsf Z_{V},\\N_{\rm gh}|\downarrow,p\rangle=\mathsf Z_{V},\quad N_{\rm gh}|\uparrow,p\rangle=|\uparrow,p\rangle.
\end{gathered}\tag{2.49}$$

A lower fiber state cannot be a non-neutral image in the minimal module because there is no lower primitive grade. The upper preimage on an invertible fiber is

$$|\uparrow,p\rangle=Q\big(C(p)^{-1}|\downarrow,p\rangle\big),\qquad C(p)\ne\mathsf Z_{\mathbb R}.\tag{2.50}$$

For $|\Psi\rangle=\int d^dp\,a(p)|\downarrow,p\rangle$, the full contraction is

$$\begin{aligned}\langle\Psi,Q\Psi\rangle&=\int d^dp'\,d^dp\,a^*(p')a(p)\langle\downarrow,p'|Q|\downarrow,p\rangle\\&=\int d^dp'\,d^dp\,a^*(p')a(p)C(p)\delta^{(d)}(p'-p)\\&=\int d^dp\,a^*(p)C(p)a(p)\\&=\tfrac12\int d^dx\,\psi^*(-\Box+m^2)\psi.
\end{aligned}\tag{2.51}$$

The second line used the off-diagonal unit ghost pairing; the final line used the Fourier convention (2.21). Independent variation of $\psi^*$ gives $(\Box-m^2)\psi=\mathsf Z_{\mathrm{Fld}}$, and integration by parts gives the conventional Lorentzian complex scalar action $-\int(\partial_\mu\psi^*\partial^\mu\psi+m^2\psi^*\psi)$ when boundary terms vanish. Evaluating on already physical representatives would produce a neutral action and could not derive the unconstrained Euler equation. In string field theory the particle's minimal complex is replaced by oscillator and ghost complexes with a suitable graded pairing. The witness obligations are the same: carrier, grading, differential, pairing, domain and actual primitive.

# 2.5 Propagators, group averaging and regulated kernels

## 2.5.1 Positive-modulus evolution and the full-line shell distribution

For a fixed positive lapse modulus $T$, the phase-space action (2.6) generates the formal Lorentzian operator $e^{-iT\hat C}$ on the kinematic space. In momentum representation $\hat C$ is a real multiplier and the operator is unitary for real $T$. This is evolution in the lapse parameter, not in the target observer time. Indeed the operator acts trivially on an exact shell distribution whenever the product with the smooth phase is defined. The target-time unitary of Proposition 2.2 is instead nontrivial on general shell wave packets.

After Euclidean continuation with the declared metric and choice of contour, the corresponding positive operator is $\hat C_E=(-\Delta_E+m^2)/2$. The normalized kernel is

$$\begin{aligned}K_T(X_f,X_i)&=\int\frac{d^dk}{(2\pi)^d}\,e^{ik\cdot(X_f-X_i)-T(k^2+m^2)/2}\\&=(2\pi T)^{-d/2}\exp\left[-\frac{|X_f-X_i|^2}{2T}-\frac{Tm^2}{2}\right].\end{aligned}\tag{2.52}$$

The Gaussian integral is obtained one coordinate at a time by Fourier transformation of a positive-width Gaussian. Its prefactor is fixed by the identity-distribution limit as $T\downarrow\mathsf Z_{\mathbb R}$. The Euclidean action saddle at fixed $T$ is the straight interpolation of the endpoints, with classical action $|X_f-X_i|^2/(2T)+Tm^2/2$; the fluctuation determinant supplies the normalization. The semigroup law follows by integrating over the shared endpoint, which gives a momentum delta and multiplies the phases:

$$\int d^dX\,K_{T_2}(X_f,X)K_{T_1}(X,X_i)=K_{T_1+T_2}(X_f,X_i).\tag{2.53}$$

For massive Euclidean theory the integral over positive $T$ yields $\hat C_E^{-1}=2(-\Delta_E+m^2)^{-1}$, with the factor of two following from the generator convention. A loop trace identifies endpoints and integrates $K_T(X,X)$, giving volume times $(2\pi T)^{-d/2}e^{-Tm^2/2}$ in flat space. The unmarked loop has a residual translation of its parameter origin; the familiar $dT/T$ measure of the worldline trace follows from the appropriate treatment of the loop modulus and translation symmetry [8], with any orientation and symmetry factors and ultraviolet subtractions depending on the observable. It is not the endpoint-to-endpoint Green-function measure. The calculation of a finite heat kernel at positive $T$ does not prove convergence of the loop integral near its endpoint.

In Lorentzian signature with the stated Fourier sign the resolvent is

$$i\int_{\mathsf Z_{\mathbb R}}^{\infty} dT\,e^{-iT(C-i\epsilon)}=(C-i\epsilon)^{-1},\qquad\epsilon>\mathsf Z_{\mathbb R}.\tag{2.54}$$

This follows from the elementary exponential integral with damping $e^{-\epsilon T}$. In the scalar spectral variable the distributional boundary value is $(C-i\mathsf Z_{\mathbb R})^{-1}=\operatorname{PV}(1/C)+i\pi\delta(C)$; this notation denotes the limit from strictly positive $\epsilon$, not a literal inverse of a neutral scalar. Multiplication by $C$ gives unity in the distributional sense. In contrast, integration over the full real parameter line gives $\int_{\mathbb R}dT\,e^{-iTC}=2\pi\delta(C)$ with $C\delta(C)=\mathsf Z_{\mathrm{Dist}}$. The latter is group averaging toward shell states, not an ordinary bounded idempotent on the kinematic Lebesgue space. A product such as $\delta(C)^2$ is not defined by this calculation. On a regular shell the distribution can be understood via (2.23); at singular vertices the domain and extension need separate treatment.

A Green operator therefore solves an inhomogeneous equation while a shell distribution solves a homogeneous one. The integration range, normalization and boundary prescription are structural witness fields. A positive energy Wightman distribution is another object: it restricts the mass-shell measure to the future sheet, and has its own normalization. It is not the same as the time-ordered Green function. A description that only preserves the formal integral symbol while dropping these fields does not preserve the physical observable.

### 2.5.1.1 A regulated lapse quotient and position-space propagator

For the open interval with fixed endpoints, a useful finite phase-space regulator partitions $[\mathsf Z_{\mathbb R},1]$ into $N$ steps and uses the integrated lapses $\ell_i>\mathsf Z_{\mathbb R}$. Set $T=\sum_i\ell_i$ and let $\epsilon_{\mathsf Z_{\mathbb N}}=\epsilon_N=\mathsf Z_{\mathbb R}$. The finite abelian lapse shift is $\delta\ell_i=\epsilon_i-\epsilon_{i-1}$, the discretization of the canonical transformation $\delta e=\dot\epsilon$. At fixed $T$ the positive lapse simplex is convex; every point has a unique shift to the equal-lapse slice. Explicit coordinates are $\epsilon_j=\sum_{i\le j}(\ell_i-T/N)$, giving $\ell_i=T/N+\epsilon_i-\epsilon_{i-1}$. The absolute Jacobian from $(T,\epsilon_1,\ldots,\epsilon_{N-1})$ to $(\ell_1,\ldots,\ell_N)$ is one: in cumulative coordinates $s_j=\sum_{i\le j}\ell_i$ the triangular map from the lapses has determinant one, and $s_N=T$, $s_j=jT/N+\epsilon_j$ gives the same absolute determinant. Thus the flat lapse measure factors as $dT\,d^{N-1}\epsilon$. Gauge fixing with $\prod_{j<N}\delta(\epsilon_j)$ has unit determinant in these orbit coordinates. This is a specified regulated canonical measure, not a proof of equality to every possible diffeomorphism-group measure. No global translations remain for the interval with fixed parameter endpoints.

For the free phase-space Gaussian, integrating intermediate positions imposes equality of all step momenta. The normalized Fourier kernel is consequently $\int d^dp/(2\pi)^d\,e^{ip\cdot(X_f-X_i)}e^{-iTC(p)}$, independent of the lapse split, and the quotient with the above regulator gives the positive $dT$ integral of (2.54). On the Euclidean branch each step is the heat kernel (2.52); Gaussian convolution gives the same total-time kernel exactly for every positive partition. The regulator therefore reproduces the free propagator without assigning the loop's residual $1/T$ to an interval. For a curved or interacting background this calculation must be replaced by an appropriate measure, ordering and convergence argument.

For $r=|X_f-X_i|>\mathsf Z_{\mathbb R}$ and $m>\mathsf Z_{\mathbb R}$, the conventional Euclidean Klein–Gordon inverse is half of the constraint inverse. Substituting $s=T/2$ and using the integral representation of the modified Bessel function gives

$$G_E(r)=\int_{\mathsf Z_{\mathbb R}}^\infty\frac{ds}{(4\pi s)^{d/2}}e^{-m^2s-r^2/(4s)}=\frac{1}{(2\pi)^{d/2}}\left(\frac{m}{r}\right)^{d/2-1}K_{d/2-1}(mr).$$

Indeed $\int_{\mathsf Z_{\mathbb R}}^\infty ds\,s^{-\nu-1}e^{-as-b/s}=2(a/b)^{\nu/2}K_\nu(2\sqrt{ab})$ for $a,b>\mathsf Z_{\mathbb R}$, with $\nu=d/2-1$. The Lorentzian time-ordered two-point distribution with mostly-plus metric is $G_F(x)=\int d^dp/(2\pi)^d\,e^{ip\cdot x}i/(-p^2-m^2+i\epsilon)$ as a boundary value. Equivalently $G_F(x)=G_E(\sqrt{\mathbf x^2-(|x^{\rm t}|-i\mathsf Z_{\mathbb R})^2})$ by continuation of the positive-time Euclidean kernel, interpreted as a distribution at the light cone and coincident point. Integrating the energy contour picks the positive-frequency pole for positive time and the negative-frequency pole for negative time, giving the Fourier spatial factor $e^{-iE_{\mathbf p}|x^{\rm t}|}/(2E_{\mathbf p})$. The factor $i$ and the sign relative to (2.54) arise from the conventional time-ordered two-point normalization $G_F=-i(C-i\mathsf Z_{\mathbb R})^{-1}/2$. This specifies the position-space Feynman function; it is distinct from the shell projector and from a Euclidean trace.

## 2.5.2 Residual and error bounds for a finite proper-time cutoff

Define the Euclidean regulated operator $R_L=\int_{\mathsf Z_{\mathbb R}}^{L}e^{-T\hat C_E}dT$ for $L>\mathsf Z_{\mathbb R}$. The spectral theorem gives $\hat C_E R_L=\mathsf I-e^{-L\hat C_E}$. For $m>\mathsf Z_{\mathbb R}$, $\hat C_E\ge m^2/2$, so

$$\begin{aligned}\|\hat C_E R_L-\mathsf I\|&\le e^{-Lm^2/2},\\\|\hat C_E^{-1}-R_L\|&\le\frac{2}{m^2}e^{-Lm^2/2}.
\end{aligned}\tag{2.55}$$

The first is a defining-equation residual, the second an actual inverse error bound. They use the positive auxiliary Euclidean $L^2$ norm, not the indefinite ghost form. For a massless field the same proof applies on a spectral subspace with $C_E\ge\delta>\mathsf Z_{\mathbb R}$, replacing $m^2/2$ by $\delta$. Without a positive gap it supplies no uniform inverse estimate. At $m=1$, $L=8$, the residual is bounded by $e^{-4}$ and the inverse error by $2e^{-4}$. A rational bound follows from $e^4>\sum_{j=\mathsf Z_{\mathbb N}}^6 4^j/j! =437/9$ (the sum is $437/9$ after exact rational arithmetic); hence $e^{-4}<9/437$ and the inverse error is less than $18/437$. The exact sum is checked in §2.11.

In Lorentzian signature, for fixed $\epsilon>\mathsf Z_{\mathbb R}$, the tail of (2.54) starting at $L$ has spectral norm at most $e^{-\epsilon L}/\epsilon$ because the undamped phase is unitary. This estimate is not uniform as $\epsilon$ tends to the neutral boundary. Exchanging the two limits requires a distributional estimate on the test observables. Even pointwise convergence at non-neutral $C$ does not prove uniform convergence near the shell.

### 2.5.3 Recursive kernel composition and baseline safety

A composition record carries a shared endpoint integration, the measure and a modulus addition. If $K_{T_1},K_{T_2}$ are computed as encoded kernels, the contraction is the transported integral of the transported product. In the nonnegative baseline profile the kernel code is $P_i=K_{T_i}+\beta_i$ pointwise on real Euclidean kernel entries. Multiplying the codewords directly would integrate constant and linear baseline terms and can diverge over an infinite endpoint volume. Instead the parent kernel is

$$P_{12}=\beta_{12}+\int d^dX\,(P_2-\beta_2)(P_1-\beta_1).\tag{2.56}$$

Where the kernels are distributions or complex Lorentzian amplitudes, the corresponding signed/complex profile and declared operator composition replace this positive scalar formula. The principle is the decoded child interface in [C4,C5]. It ensures the recursive structure of the propagator respects its mathematical operation. Baselines are representational, not an extra background source in the field equation.

For approximations $A_1,A_2$ to bounded operators $U_1,U_2$, with $\|A_i-U_i\|\le\epsilon_i$, the telescoping identity $A_2A_1-U_2U_1=(A_2-U_2)U_1+U_2(A_1-U_1)+(A_2-U_2)(A_1-U_1)$ gives the bound $\epsilon_2\|U_1\|+\|U_2\|\epsilon_1+\epsilon_2\epsilon_1$. For contraction semigroups this is at most $\epsilon_1+\epsilon_2+\epsilon_1\epsilon_2$. Recursively composing approximate kernels must propagate such errors. A repeated approximation does not gain proof status through replay alone. This is the evidence-gap axiom in a concrete analytic calculation.

# 2.6 BRST charge for several constraints

## 2.6.1 Lie algebra and ghost representation

Let $F_a$ be even operators on a common invariant domain with $[F_a,F_b]=f_{ab}{}^cF_c$ and constant structure coefficients in the declared convention. Introduce odd ghosts with $\{b_a,c^b\}=\delta_a^b\mathsf I$, other like-ghost anticommutators neutral, and matter operators commuting with ghosts. Define $F_a^{\rm gh}=-f_{ab}{}^c c^b b_c$. The ghost algebra gives $[F_a^{\rm gh},c^b]=-f_{ad}{}^b c^d$ and $[F_a^{\rm gh},b_b]=f_{ab}{}^d b_d$. Applying these two identities to the bilinear representation and using Jacobi yields $[F_a^{\rm gh},F_b^{\rm gh}]=f_{ab}{}^cF_c^{\rm gh}$. Thus the odd BRST generator and its antighost test are

$$Q=c^aF_a+\tfrac12 c^aF_a^{\rm gh}=c^aF_a-\tfrac12 f_{ab}{}^c c^a c^b b_c,\qquad\{Q,b_a\}=F_a+F_a^{\rm gh}.\tag{2.57}$$

For the single residual particle constraint the structure constants vanish, so $Q=c\hat C$. For the unreduced worldline reparametrization group the parameter bracket is not abelian; the local ghost derivative in (2.38) reflects that distinction. The reduced residual charge and the unreduced field-space differential act on different carriers.

## 2.6.2 Expanded contractions and Jacobi cancellation

From the basic anticommutators, the product identities are

$$\begin{aligned}[c^i b_j,c^k]&=\delta_j^k c^i,\quad[c^i b_j,b_k]=-\delta_k^i b_j,\\{}[c^i b_j,c^k b_l]&=\delta_j^k c^i b_l-\delta_l^i c^k b_j.
\end{aligned}\tag{2.58}$$

For the last identity expand both products, use $b_jc^k=\delta_j^k\mathsf I-c^kb_j$, and move the two creation factors and the two antighost factors to the same order. The quartic terms then cancel. Substitution gives

$$\begin{aligned}[F_a^{\rm gh},c^k]&=-f_{ai}{}^k c^i,\quad[F_a^{\rm gh},b_k]=f_{ak}{}^j b_j,\\{}[F_a^{\rm gh},F_b^{\rm gh}]&=(f_{ai}{}^j f_{bj}{}^l-f_{bi}{}^j f_{aj}{}^l)c^i b_l\\&=-f_{ab}{}^j f_{ji}{}^l c^i b_l=f_{ab}{}^jF_j^{\rm gh}.
\end{aligned}\tag{2.59}$$

The second equality follows from the coefficient Jacobi identity $f_{ab}{}^j f_{ji}{}^l+f_{bi}{}^j f_{ja}{}^l+f_{ia}{}^j f_{jb}{}^l=\mathsf Z_{\mathbb R}$. Use $Q=A+B$ with $A=c^aF_a$ and $B=-\tfrac12 f_{ab}{}^c c^ac^bb_c$. The ghost and antighost brackets are

$$\begin{aligned}\{Q,c^k\}&=-\tfrac12 f_{ab}{}^k c^a c^b,\\\{Q,b_k\}&=F_k-\tfrac12 f_{ab}{}^c(\delta_k^a c^b b_c-\delta_k^b c^a b_c)=F_k+F_k^{\rm gh}.
\end{aligned}\tag{2.60}$$

The two antighost contractions add by antisymmetry of the structure coefficients. The three contributions to the square are

$$\begin{aligned}A^2&=\tfrac12c^a c^b[F_a,F_b]=\tfrac12 f_{ab}{}^r c^ac^bF_r,\\\{A,B\}&=-\tfrac12 f_{ab}{}^r c^ac^b F_r,\\B^2&=\tfrac14 f_{ab}{}^r f_{de}{}^s c^ac^b(\delta_r^d c^e-\delta_r^e c^d+c^dc^e b_r)b_s\\&=\tfrac12 f_{ab}{}^r f_{re}{}^s c^ac^bc^e b_s=\mathsf Z_{\mathrm{Op}}.
\end{aligned}\tag{2.61}$$

In the last computation the term with two antighosts and four ghosts cancels on exchanging the original cubic factors; the remaining coefficient is antisymmetrized over three indices by the three ghosts and is neutral by Jacobi. The first two lines cancel. Hence $Q^2=\mathsf Z_{\mathrm{Op}}$, and the graded Jacobi identity gives $[Q,F_a+F_a^{\rm gh}]=\mathsf Z_{\mathrm{Op}}$ from (2.57). The proof uses the common domain; an unregulated infinite sum of ghost terms would require additional control of ordering and convergence.

If the matter algebra instead contains a central term $k_{ab}\mathsf I$, the same construction leaves the residual $\tfrac12 c^ac^bk_{ab}\mathsf I$ in $Q^2$. Its non-neutral value is a genuine obstruction unless other contributions cancel it in the full declared algebra. An incomplete finite computation can also produce a defect, but these two mechanisms must be separated. In the string case the matter and ghost sectors, normal ordering and stationary generators all enter the central-charge calculation. Re-encoding the coefficients cannot eliminate a central extension: the proof of Proposition 2.3 works in both directions.

### 2.6.3 Typed exterior computation and a nonabelian example

A finite exterior module with $r$ ordered generators can be indexed by subsets of the positive generator addresses, with the empty subset representing the unit monomial. In a decoded implementation, $c^a$ inserts address $a$ if absent, with sign $(-1)^k$ where $k$ counts earlier addresses; it returns the typed neutral vector if present. $b_a$ removes an occupied address with the same sign and otherwise returns the neutral vector. Every basis vector remains occupied regardless of the numerical signs or neutral entries of its matrix representation. On this module the canonical anticommutators follow by separating the two cases of whether an address is present. Encoded arithmetic evaluates the same product and contraction by Proposition 2.3.

For a concrete three-generator example use the real Lie algebra $f_{ab}{}^c=\varepsilon_{abc}$ with positive address order and the defining adjoint representation $(F_a)^i{}_j=f_{aj}{}^i$. These matrices obey $[F_a,F_b]=\varepsilon_{abc}F_c$. With the eight-dimensional exterior module the total tensor carrier has dimension twenty-four. Formula (2.57) defines a finite rational matrix $Q$ on it. The exact verifier in §2.11 constructs the exterior matrices and checks the full charge square, the antighost identity and the matter-algebra closure without an eigenvalue tolerance. This verifies a nonabelian algebraic model; it is not a new particle spectrum. A successful finite example does not prove the infinite worldsheet BRST theorem, whose central and ordering conditions remain to be derived in Chapter 3.

# 2.7 Certified reduction of finite BRST complexes

## 2.7.1 Harmonic projector, contracting homotopy and evidence

Take a finite graded complex $(V^\bullet,Q)$ with $Q_{g+1}Q_g=\mathsf Z_{\mathrm{Op}}$ in every grade and a chosen positive auxiliary metric on each grade. The auxiliary metric is for exact or certified numerical linear algebra and is not assumed to be the physical indefinite pairing. Let $Q^*$ denote its adjoint, $\Delta=QQ^*+Q^*Q$, and $H=\ker\Delta$. Positivity gives $\langle v,\Delta v\rangle=\|Q^*v\|^2+\|Qv\|^2$, hence $H=\ker Q\cap\ker Q^*$. Nilpotency implies $\operatorname{im}Q\perp\operatorname{im}Q^*$; their orthogonal complement is $H$. Let $P$ project orthogonally onto $H$ and let $G$ be the inverse of $\Delta$ on $H^\perp$, extended by the neutral operator on $H$. Since $Q\Delta=\Delta Q$ by nilpotency, $QG=GQ$. Put $h=Q^*G$. Then

$$Qh+hQ=\mathsf I-P,\qquad P^2=P,\qquad QP=PQ=\mathsf Z_{\mathrm{Op}}.\tag{2.62}$$

The equality follows because $(QQ^*+Q^*Q)G=\mathsf I-P$. Thus a closed $\psi$ has the decomposition $\psi=P\psi+Q(h\psi)$. The harmonic representative is not the original vector, but its difference has a specified primitive. For closed $\psi_1,\psi_2$ equality of their $P$ images holds precisely when their difference is exact: the forward direction follows by applying (2.62) to the difference; the reverse follows from $PQ=\mathsf Z_{\mathrm{Op}}$. This is the explicit physical-quotient bridge of Chapter 1's witness preservation principle. The quotient is an actual mathematical relation, not a similarity clustering.

**Proposition 2.4 (reduction certificate).** Suppose a finite graded carrier has maps $Q,P,h$ with $Q^2=\mathsf Z_{\mathrm{Op}}$ and (2.62). Then $\operatorname{im}P$ is isomorphic to the cohomology through $v\mapsto[v]$, and the primitive $h\psi$ reconstructs a closed vector modulo its projected representative. The statement requires neither an orthogonal projector nor a numerical spectral method once the identities have been certified.

*Proof.* $QP=\mathsf Z_{\mathrm{Op}}$ ensures the map is well-defined. For any closed vector, (2.62) proves surjectivity. If $v=Pv$ and $v=Q\lambda$, then $v=PQ\lambda=\mathsf Z_{V}$, proving injectivity. Reconstruction is the same identity with $hQ\psi=\mathsf Z_{V}$. If the physical pairing descends through the quotient, its reduced version is obtained by evaluating it on $P$ representatives, not by replacing it with the auxiliary inner product. This proves preservation for the stated class of observables and no more.

To compare positive auxiliary metrics giving $(P,h)$ and $(P',h')$, use $P'$ restricted to $\operatorname{im}P$. For harmonic $\psi$, $\psi-P'\psi$ is exact, so $PP'\psi=\psi$; reversing the roles gives $P'P\psi'=\psi'$ on $\operatorname{im}P'$. These are explicit inverse quotient bridges. A different auxiliary representative does not by itself change physical states. The finite construction uses invertibility on $H^\perp$; an approximately estimated null space needs an actual spectral separation or exact rank certificate before a numerical projector is trusted.

## 2.7.2 Three-grade exact example

Take $V^{\mathsf{REF}}=\mathbb Q^2$, $V^1=\mathbb Q^3$, $V^2=\mathbb Q^2$ with Euclidean auxiliary metrics and decoded matrices

$$Q_{\mathsf{REF}}=\begin{pmatrix}1&\mathsf Z_{\mathbb Q}\\1&\mathsf Z_{\mathbb Q}\\\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}\end{pmatrix},\qquad Q_1=\begin{pmatrix}1&-1&\mathsf Z_{\mathbb Q}\\\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}\end{pmatrix}.\tag{2.63}$$

Their product is the neutral $2\times2$ matrix, verified by multiplying its first row by the first column to get $1-1=\mathsf Z_{\mathbb Q}$; all other entries have neutral contributions. The outer grade Laplacians are $\operatorname{diag}(2,\mathsf Z_{\mathbb Q})$ and the middle Laplacian is $\operatorname{diag}(2,2,\mathsf Z_{\mathbb Q})$. The harmonic projectors are the diagonal selectors of the last direction in each grade. The two nontrivial homotopy components are

$$h_1=\begin{pmatrix}1/2&1/2&\mathsf Z_{\mathbb Q}\\\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}\end{pmatrix},\qquad h_2=\begin{pmatrix}1/2&\mathsf Z_{\mathbb Q}\\-1/2&\mathsf Z_{\mathbb Q}\\\mathsf Z_{\mathbb Q}&\mathsf Z_{\mathbb Q}\end{pmatrix}.\tag{2.64}$$

For example $Q_{\mathsf{REF}}h_1$ on the middle space projects onto $(1,1,\mathsf Z_{\mathbb Q})$, and $h_2Q_1$ onto $(1,-1,\mathsf Z_{\mathbb Q})$; their sum is $\operatorname{diag}(1,1,\mathsf Z_{\mathbb Q})=\mathsf I-P_1$. In the lower and upper grades the products similarly give $\mathsf I-P_g$. A closed middle vector $(t,t,z)$ projects to $(\mathsf Z_{\mathbb Q},\mathsf Z_{\mathbb Q},z)$ and the primitive $h_1\psi=(t,\mathsf Z_{\mathbb Q})$ supplies the exact remainder. In particular for $(3,3,2)$ the canonical harmonic representative is $(\mathsf Z_{\mathbb Q},\mathsf Z_{\mathbb Q},2)$, and the preimage $(3,\mathsf Z_{\mathbb Q})$ reconstructs the discarded part exactly. The signed positive-baseline codes for this input are `POS:4/1`, `POS:4/1`, `POS:3/1`; output neutral entries are occupied `ADD_ID:Q` records. The preimage is not merely a count of discarded dimensions.

Changing the first row of $Q_1$ to $(1,-1+\eta,\mathsf Z_{\mathbb Q})$ gives $Q'_1Q_{\mathsf{REF}}$ with first entry $\eta$. Any non-neutral exact $\eta$ breaks the complex. For a rational $\eta=1/99999A$ its smallness does not make its exact product neutral. A tolerance is meaningful only when it bounds uncertainty in an underlying exact relation; changing the algebra to a nearby non-nilpotent one and calling it closed is a different action. The conformance certificate in §2.11 verifies this example with exact fractions.

## 2.7.3 Transfer under a change of basis and cutoff defect

For grade-preserving invertible maps $S_g$ define $Q'_g=S_{g+1}Q_gS_g^{-1}$, $P'_g=S_gP_gS_g^{-1}$ and $h'_g=S_{g-1}h_gS_g^{-1}$. Multiplication of the adjacent factors proves (2.62) for the primed maps and the square transforms as $Q'_{g+1}Q'_g=S_{g+2}Q_{g+1}Q_gS_g^{-1}$. The exact shift $\psi_2-\psi_1=Q\lambda$ transports with primitive $S\lambda$. The metric transforms contragrediently, making the transformed $P$ orthogonal in the transported metric if the original was. Physical pairings and observable operators also require their own transport. Matching cohomology dimensions alone cannot prove equality of amplitudes.

For a different operation, a cutoff projection $J$ on the full graded carrier, define the candidate $Q_J=JQJ$. Inserting $\mathsf I=J+(\mathsf I-J)$ between the two factors in $JQ^2J$ proves

$$Q_J^2=JQ^2J-JQ(\mathsf I-J)QJ.\tag{2.65}$$

This identity, anticipated in Chapter 1 and used in Chapter 3, distinguishes an intrinsic anomaly from the omitted intermediate transition. Grade preservation of $J$ alone is not enough. In the example above, projecting out the second middle basis direction while retaining the first makes the product on the first lower basis vector non-neutral although the uncut square is neutral. The missing path carried the cancellation. Even when $Q_J^2$ is neutral, a reduced cohomology may differ if the projection removes genuine classes or primitives. A sufficient certificate is a chain equivalence with an inclusion $i$, projection $p$ and homotopy $h$ satisfying $pi=\mathsf I$, $ip=\mathsf I-Qh-hQ$ and the chain-map identities. These show that the reduction preserves the quotient; the physical pairing still requires its own verification. This is not an arbitrary compression criterion.

## 2.7.4 Cohomological evidence and exact replay

A candidate producer may use approximate ranks, compression or heuristics to find a representative or basis. A verifier then checks the exact or rigorously bounded identities on the declared domain. A usable finite certificate contains the ordered graded bases, coefficient field and encoders, matrix data, nilpotency products in each grade, projector/homotopy data, preimages for exact vectors, pairing and observable tests, and the provenance and replay parameters. A separate status records whether an identity is exact, interval-certified, approximate, disproved or unresolved. The certificate is not itself a physical state; the recurrent state that stores it is not its authoritative identity. These are the producer/verifier and non-collapse boundaries in [C1,C2,C3,C7].

The continuum counterpart of the homotopy proof is the off-shell contraction $b\hat C^{-1}$ from §2.4.7; it becomes singular near the shell. In an infinite-dimensional complex a finite-level calculation must additionally specify the limit, domain of the differential, topology of the image and possible completion, and the physical pairing. A convergent sequence of ranks is insufficient to prove convergence of operator cohomology or of amplitudes. Chapter 3 will apply these restrictions to complete oscillator blocks and anomaly cancellation.

# 2.8 Worked exercises and independent derivations

The six lecture exercise identifiers identify the worked examples below. The solutions use passive chart and active BRST conventions, with identities interpreted on their declared carriers.

## Exercise 2.8.1 — Infinitesimal coordinate and lapse changes

Set $\widetilde\lambda=\lambda+\theta(\lambda)$ with endpoints fixed. Expand $\widetilde X(\lambda+\theta)=X(\lambda)+\delta X+\theta\dot X+O(\theta^2)=X(\lambda)$. Therefore $\delta X=-\theta\dot X$. Expand the density equation $\widetilde e(\lambda+\theta)(1+\dot\theta)=e(\lambda)$ to get $\delta e=-\theta\dot e-e\dot\theta$. The coordinate label itself has $\delta\lambda=\theta$. These signs are a consequence of comparing at a fixed numerical argument. Active field-space transformations in (2.38) have the opposite sign from these passive variations. This proves the required rules, including the lapse's weight.

## Exercise 2.8.2 — Variation of the einbein action

From the scalar variation $\delta\dot X=-\theta\ddot X-\dot\theta\dot X$ and the density variation, use $\delta e^{-1}=-e^{-2}\delta e$ to obtain $\delta(e^{-1}\dot X^2)=-\theta(e^{-1}\dot X^2)'-\dot\theta e^{-1}\dot X^2$. Likewise $\delta(em^2)=-(\theta em^2)'$ for constant $m$. Thus $\delta L=-(\theta L)'$ and $\delta S=-[\theta L]_a^b$, which is neutral for endpoint-vanishing parameters. For finite transformations the integral is unchanged by the density law. Both statements require the domain and endpoint assumptions; the finite bridge is not obtained merely by treating an infinitesimal expansion as exact.

## Exercise 2.8.3 — Infinitesimal unit-lapse gauge

The equation $-(e\theta)'=1-e$ integrates with $\theta(a)=\mathsf Z_{\mathbb R}$ to $\theta(\lambda)=e(\lambda)^{-1}\int_a^\lambda(e(u)-1)du$. Differentiation verifies the equation. The final endpoint condition requires $\int_a^b e=b-a$. If this fails, use the mean lapse $\bar e=(b-a)^{-1}\int_a^b e$ as the constant target and replace the unit by $\bar e$ in the integral, or rescale the interval to its modulus. This is precisely the existence condition proven by the finite map in (2.13).

## Exercise 2.8.4 — Same bracket on the lapse

Compute $D_f^{(1)}D_g^{(1)}e-D_g^{(1)}D_f^{(1)}e=[f(ge)'-g(fe)']'=((fg'-gf')e)'$. It equals the density operator with coefficient $fg'-gf'$. On scalars, the same bracket follows because the terms $fg\ddot X$ and $gf\ddot X$ cancel. For active field-space variations $R_fR_gX=g(f\dot X)'$, and their difference reverses the order of coefficients. The smearing of (2.37) verifies both distributional kernel forms independently of any equations of motion.

## Exercise 2.8.5 — Local ghost variation and off-shell closure

Smear $K$ with the odd coefficients $c(\sigma)c(\rho)$ to obtain $c\dot c-\dot c c=2c\dot c$. The field-space sign and the factor of one half give $sc=c\dot c$. The product rule gives $s(c\dot X)=(c\dot c)\dot X-c(\dot c\dot X+c\ddot X)=\mathsf Z_{\mathrm{Fld}}$. Also $s((ce)')=[(c\dot c)e-c(\dot ce+c\dot e)]'=\mathsf Z_{\Lambda}$. For $c$, $s(c\dot c)=(c\dot c)\dot c-c(\dot c\dot c+c\ddot c)=\mathsf Z_{\Lambda}$. Finally $s^2\bar c=sB=\mathsf Z_{\Lambda}$. All these are off-shell identities for the original differential. The vanishing of a repeated Grassmann generator is a typed algebraic identity, not removal of its coordinate from the carrier.

## Exercise 2.8.6 — Reduced action and induced differential

With $v=\dot X$ and $B=(v^2+m^2)/2-\dot{\bar c}c$, the reduced matter variation is $\dot c v^2+c v\cdot\dot v$. The ghost term varies as $s_{\rm red}(\dot{\bar c}c)=\dot B c-\dot{\bar c}c\dot c$. Since $\dot B c=(v\cdot\dot v)c-\ddot{\bar c}c^2-\dot{\bar c}\dot c c=c v\cdot\dot v+\dot{\bar c}c\dot c$, the ghost variation is $c v\cdot\dot v$. Therefore $s_{\rm red}L_{\rm red}=(cv^2)'$. On the eliminated antighost,

$$\begin{aligned}
s_{\rm red}^2\bar c&=s_{\rm red}B=\dot c v^2+c v\cdot\dot v-\dot Bc+\dot{\bar c}c\dot c\\
&=\dot c v^2+c v\cdot\dot v-(c v\cdot\dot v+\dot{\bar c}c\dot c)+\dot{\bar c}c\dot c\\
&=\dot c v^2=\dot c\,\dot X^2.
\end{aligned}$$

The square vanishes with the ghost equation $\dot c=\mathsf Z_{\Lambda}$; on $X,c$ the original graded calculation remains valid. The integrated reduced action is invariant with the declared endpoint flux condition without first imposing the matter equation, but the reduced differential is only on-shell nilpotent on the antighost. This makes explicit the distinction between a Ward calculation and a closure certificate.

## Additional worked checks

**Clock branch.** Take a non-neutral null momentum $(1,1,\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$. Then $p^2=\mathsf Z_{\mathbb R}$, $p^{\rm t}=1$, $\Delta s_{\rm p}=\mathsf Z_{\mathbb R}$ on a null affine history but $\Delta X^{\rm t}=T>\mathsf Z_{\mathbb R}$ with positive lapse. The temporal-gauge inverse exists; the massive transverse inverse does not. A covector $q$ with non-neutral contraction, for instance the covector selecting $p^{\rm t}$, gives a valid null reference chart.

**Carrier-sensitive exactness.** The upper shell fiber vector has no primitive because its lower differential is neutral. In the regular distribution complex the upper delta has primitive $-\delta'$. Smearing $u(-\delta')$ with a test $\phi$ gives $(u\phi)'|_{u=\mathsf Z_{\mathbb R}}=\phi(\mathsf Z_{\mathbb R})$. This verifies the image without conflating it with the fixed fiber.

**Auxiliary versus physical form.** In the two-state ghost space, $G_{\rm gh}$ has neutral diagonal entries but determinant $-1$. Both reference and excited vectors are self-null and linearly independent. Their sum has norm $2$ and their difference norm $-2$. The eigenvalues and pairing are exact; dropping the neutral diagonal entries as absent data would prevent reconstructing the form.

**Resolvent versus projector.** For a real spectral label $C$, multiplication by $C$ sends the half-line boundary value $(C-i\mathsf Z_{\mathbb R})^{-1}$ to the unit distribution, while it sends $2\pi\delta(C)$ to the neutral distribution. Their domains and equations prove they cannot represent the same linear operator under any identity-preserving bridge that keeps $C$ and its product. This is stronger than identifying that the two integrals have different limits.

# 2.9 Source equation concordance

The concordance maps external lecture identifiers [1] to local equations and derivations. It is a subject and convention mapping, not literal equality of differently normalized expressions or an independent audit of all external lecture pages.

| Lecture identifier | Local equation | Treatment |
|------|------|------------------------------------|
| 2.1 | (2.1) | Relativistic length action in Minkowski signature. |
| 2.2 | (2.7) | Scalar pullback and the chain rule for its derivative. |
| 2.3 | (2.8) | Action invariance from the Jacobian and square root. |
| 2.4 | (2.2) | Canonical momenta from differentiating the length. |
| 2.5 | (2.2) | Momentum norm and mass-shell constraint. |
| 2.6 | (2.2) | Vanishing canonical Hamiltonian, shown by direct contraction. |
| 2.7 | (2.3) | Quadratic action with positive lapse. |
| 2.8 | (2.3) | Action in terms of the one-dimensional metric. |
| 2.9 | (2.3) | One-dimensional determinant and inverse, expanded below in the coordinate calculation. |
| 2.10 | (2.9) | Taylor expansion at the shifted parameter. |
| 2.11 | (2.3) | Finite density law following the quadratic action. |
| 2.12a | (2.10) | Fixed-coordinate lapse variation. |
| 2.12b | (2.10) | Fixed-coordinate position variation. |
| 2.12c | (2.10) | Shift of parameter. |
| 2.13a | (2.11) | Lapse Euler equation. |
| 2.13b | (2.11) | Position Euler equation and constant momentum. |
| 2.14 | (2.18) | Unit lapse on a compatible chart. |
| 2.15 | (2.12) | Equation for the infinitesimal change of lapse. |
| 2.16 | (2.12) | Integrated solution and endpoint conditions. |
| 2.17 | (2.18) | Reduced matter action. |
| 2.18 | (2.18) | Free straight-line equation. |
| 2.19 | (2.18) | Kinematic momentum at unit lapse. |
| 2.20 | (2.18) | Retained lapse equation restored as a separate constraint. |
| 2.21a | (2.18) | Affine position solution. |
| 2.21b | (2.18) | Constant momentum solution. |
| 2.22 | (2.19) | Equal-parameter mixed commutator with both indices raised. |
| 2.23 | (2.19) | Initial canonical brackets by removing the commuting momentum term and lowering an index. |
| 2.24 | (2.20) | Momentum eigenket equation. |
| 2.25 | (2.20) | Delta normalization of generalized kets. |
| 2.26 | (2.20) | Expansion of a state in momentum kets. |
| 2.27 | (2.22) | Constraint matrix element and its vanishing on physical support. |
| 2.28 | (2.22) | Strong operator condition discussed after the displayed matrix element. |

| Lecture identifier | Local equation | Treatment |
|------|------|------------------------------------|
| 2.29 | (2.21) | Inverse Fourier relation with a declared normalization. |
| 2.30 | (2.21) | Klein–Gordon equation derived from the Fourier multiplier. |
| 2.31 | (2.26) | Discrete contraction convention in the introductory paragraph. |
| 2.32 | (2.26) | Continuous label contraction convention in that paragraph. |
| 2.33 | (2.26) | Gauge variation with an explicit parameter contraction. |
| 2.34 | (2.30) | Gauge Lie algebra assumed in the construction and used in the square. |
| 2.35 | (2.27) | Group-volume-normalized regulated integral. |
| 2.36 | (2.26) | Normalized coordinate delta insertion. |
| 2.37 | (2.26) | Delta insertion on a transverse orbit with Jacobian. |
| 2.38 | (2.27) | Double integral after inserting the orbit identity. |
| 2.39 | (2.27) | Change of integration representative and cancellation of group volume. |
| 2.40 | (2.28) | Fourier multiplier representation of the slice delta. |
| 2.41 | (2.29) | Berezin representation and degree-selection calculation for the determinant. |
| 2.42 | (2.28) | One-variable Berezin integral and its grade selector. |
| 2.43 | (2.29) | Two-variable orientation and integration normalization. |
| 2.44 | (2.29) | Combined integral over matter, multipliers and ghosts. |
| 2.45 | (2.31) | Gauge-fixed action with the antighost phase declared. |
| 2.46a | (2.30) | BRST on the matter fields. |
| 2.46b | (2.30) | BRST on the multiplier. |
| 2.46c | (2.30) | Antighost-multiplier pair, with the phase stated in the calculation. |
| 2.46d | (2.30) | Ghost transformation in the left-derivation convention. |
| 2.47 | (2.33) | Nilpotency on functionals from nilpotency on generators. |
| 2.48 | (2.33) | Explicit second-superderivative cancellation. |
| 2.49 | (2.34) | Multiplier square. |
| 2.50 | (2.34) | Antighost square. |
| 2.51 | (2.34) | Matter square and the constraints on the gauge algebra. |
| 2.52 | (2.35) | Ghost square reduced to Jacobi. |
| 2.53 | (2.31) | Gauge fermion differentiated into the multiplier and determinant terms. |
| 2.54 | (2.35) | Invariance of the gauge-fixed action immediately after the square calculation. |
| 2.55 | (2.35) | Charge action in both left and right graded-bracket conventions. |
| 2.56 | (2.35) | Double commutator and the separate operator test for nilpotency. |
| 2.57 | (2.32) | Equivalence by a specified exact shift. |

| Lecture identifier | Local equation | Treatment |
|------|------|------------------------------------|
| 2.58 | (2.32) | Grade-wise kernel modulo image. |
| 2.59 | (2.36) | Transition integral in a chosen gauge. |
| 2.60 | (2.36) | First-order gauge-fermion variation and decoupling of the exact insertion. |
| 2.61 | (2.36) | Closure of physical external representatives. |
| 2.62 | (2.36) | Vanishing pairing between an exact state and a closed state. |
| 2.63 | (2.3) | Reference quadratic action for the local worldline calculation. |
| 2.64 | (2.44) | Passive scalar gauge transformation recovered by smearing. |
| 2.65 | (2.44) | Passive density gauge transformation recovered by smearing. |
| 2.66 | (2.44) | Matter-field labels specialized to X µ and e. |
| 2.67 | (2.44) | Continuous parameter address and smearing with $\theta(\sigma)$. |
| 2.68 | (2.44) | Scalar distribution kernel. |
| 2.69 | (2.44) | Density distribution kernel. |
| 2.70 | (2.44) | Unsmeared scalar commutator with explicit cancellation of the acceleration terms. |
| 2.71 | (2.37) | First form of the worldline structure kernel. |
| 2.72 | (2.37) | Equivalent smeared-derivative form of the same kernel. |
| 2.73a | (2.38) | Odd parameter substituted into the scalar variation. |
| 2.73b | (2.38) | Odd parameter substituted into the density variation. |
| 2.73c | (2.38) | Auxiliary pair in the rephased convention. |
| 2.73d | (2.44) | Two distribution contractions giving the ghost variation. |
| 2.74 | (2.45) | Gauge-fixed worldline action after integration by parts in the odd term. |
| 2.75 | (2.45) | Two stages of eliminating the multiplier and lapse. |
| 2.76 | (2.41) | Reduced matter and ghost kinetic terms. |
| 2.77 | (2.45) | Lapse Euler derivative solving for the multiplier. |
| 2.78a | (2.45) | Reduced scalar variation. |
| 2.78b | (2.45) | Reduced ghost variation. |
| 2.78c | (2.45) | Reduced antighost variation with the lapse equation substituted. |
| 2.79a | (2.45) | Ghost Euler equation and constant mode. |
| 2.79b | (2.45) | Antighost Euler equation and constant mode. |
| 2.79c | (2.45) | Matter Euler equation and affine solution. |
| 2.80a | (2.46) | Matter momentum in the canonical calculation following the charge. |
| 2.80b | (2.46) | Ghost momentum with the right and left derivative conventions distinguished. |
| 2.80c | (2.46) | Antighost momentum after the boundary-term change of kinetic representative. |

| Lecture identifier | Local equation | Treatment |
|------|------|------------------------------------|
| 2.81a | (2.19) | Equal-parameter bosonic canonical commutator. |
| 2.81b | (2.42) | Odd canonical anticommutator, derived via the two-state representation. |
| 2.82 | (2.47) | Adjoints in the kinematic matter pairing and the distinct indefinite ghost pairing. |
| 2.83 | (2.47) | Ghost creation kills the upper state. |
| 2.84 | (2.43) | Self-null basis and nondegenerate mixed ghost pairing. |
| 2.85 | (2.47) | Unit matrix elements with one ghost insertion. |
| 2.86 | (2.47) | Noether charge brackets with the momentum and both ghost slots. |
| 2.87 | (2.49) | Lower-state closure gives the mass shell. |
| 2.88 | (2.49) | Upper-state closure follows from the square of the ghost. |
| 2.89 | (2.49) | Kernel by grade, with the momentum-fiber carrier specified. |
| 2.90 | (2.49) | Ghost number on both basis states. |
| 2.91 | (2.49) | Lower class requires a grade-minus-one preimage, absent in the minimal complex. |
| 2.92 | (2.49) | Lower-to-upper charge coefficient with the factor of one half in C. |
| 2.93 | (2.50) | Explicit off-shell preimage of the upper state. |
| 2.94 | (2.50) | Absolute cohomology on the shell after computing both grades. |
| 2.95 | (2.51) | Lower-grade momentum-superposition field used in the quadratic variation. |
| 2.96 | (2.51) | Closure as multiplication by the shell function, before the quadratic calculation. |
| 2.97 | (2.51) | Fourier-space closure carried to the Klein–Gordon equation. |
| 2.98 | (2.48) | Quadratic evaluation with the BRST charge and an explicit overall normalization. |
| 2.99 | (2.51) | All momentum contractions and the spacetime kinetic action. |
| 2.100 | (2.42) | Particle charge as ghost times the residual constraint. |
| 2.101 | (2.57) | Constraint Lie algebra in the assumptions of the charge construction. |
| 2.102 | (2.58) | Ghost algebra used to expand the bilinears, with anticommutators fixed in the construction. |
| 2.103 | (2.59) | Ghost-sector generators defined before their commutators. |
| 2.104 | (2.59) | Action of the ghost generators on a ghost. |
| 2.105 | (2.59) | Action of the ghost generators on an antighost. |
| 2.106 | (2.59) | Closure of the ghost-sector representation. |
| 2.107 | (2.59) | Index contraction of the ghost bilinears with Jacobi. |
| 2.108 | (2.59) | Coefficient form of the Jacobi identity. |
| 2.109 | (2.57) | BRST charge in generator and expanded ghost form. |
| 2.110 | (2.60) | Charge action on a ghost. |
| 2.111 | (2.60) | Two antighost contractions yield the total constraint. |

| Lecture identifier | Local equation | Treatment |
|------|------|------------------------------------|
| 2.112 | (2.61) | Expansion of the three terms of the charge square and the final Jacobi cancellation. |

# 2.10 Witness recurrence and relativistic dynamics

## 2.10.1 A physical transition is not a coordinate replay

Chapter 1 separates the canonical witness $W_t$, the recurrent information state $\widetilde W_t$, and the attestation or evidence layer $\Pi_t$ [C7]. For a worldline there are at least three independent notions of progression: the arbitrary parameter, the physical observer time, and the index of a replay or observation. A recurrence that takes one step when the record is updated does not thereby determine a physical time interval. For this chapter the time used in the physical transition is $t=X^{\rm t}$ on the regular future branch. The lapse parameter remains available as a separate gauge/modulus label. The sample or proof-step counter is metadata with its own temporal profile.

Classically, on the reduced phase space, the free transition from $t$ to $t'$ is the map

$$U_{t',t}(\mathbf x,\mathbf p)=\left(\mathbf x+\frac{\mathbf p}{E_{\mathbf p}}(t'-t),\mathbf p\right).\tag{2.66}$$

It is well-defined on the massive branch and on the nonzero massless future branch. It preserves $\mathbf p$ and the energy, and the transition composition law follows from addition of time differences. Its pullback preserves the reduced symplectic form: differentiating the shift in $x^i$ produces $(t'-t)\partial^2 E/\partial p_i\partial p_j\,dp_j$, whose antisymmetric wedge with $dp_i$ vanishes by Hessian symmetry. The inverse is $U_{t,t'}$. The temporal role of $t$ is a choice of target coordinate frame; the physical equivalence of that description under frame transformations is established by the Lorentzian geometry and branch transformation, not by treating every clock as the same coordinate.

The quantum transition on the future-shell coefficient Hilbert space is the unitary of Proposition 2.2. The parameter evolution generated by $C$ is distinct: it is a gauge flow classically and acts trivially on the exact constrained quantum states. A recurrent witness should not replace one of these maps by the other just because their formulas contain an exponential or a sequence index.

For the compatible state envelope use the construction

$$\begin{aligned}x_{t'}&=U_{t',t}x_t,\\W_{t'}&=\operatorname{Witness}(x_{t'},\mathcal D,A,\sim,O,\Pi_{t'}),\\\widetilde W_{t'}&=\mathcal R(\widetilde W_t,W_{t'},e_{t'}).
\end{aligned}\tag{2.67}$$

Here $x_t$ may be a classical reduced representative or a quantum state on the declared carrier; the notation $U$ refers to the relevant map. $e_{t'}$ denotes the newly available scoped evidence, not the einbein. The recurrent state may contain prior transitions, sparse relations, estimates or compression. Its reversibility is not assumed. The physical transition can be reversible while a memory update discards replay data; losing replay data reduces what can be independently checked, not the physical energy of the particle. A missing observation may obstruct an empirical claim of continuity without implying a discontinuity in the assumed free classical solution.

**Proposition 2.5 (compatibility recurrence).** If $U$ respects physical equivalence and admissibility and is a bijection on physical classes, then $E U D$ on the transported witness carrier induces the same physical transition. If the original evolution is symplectic or unitary in its declared structure, the transported evolution has the same property. A recurrent update of the separate informational record cannot change that result as long as it is not used to modify $U$ or the declared physical carrier.

*Proof.* The transition respects equivalence by hypothesis, so Chapter 1's quotient proposition gives its induced map. Encoded composition cancels adjacent encoder-decoder pairs, and inversion uses the transported inverse. The symplectic form or Hilbert pairing is transported together with the operations, so the original preservation identity is preserved. The recurrence in (2.67) has no arrow back into the physical law; consequently changing it alone has no effect on the decoded trajectory or wavefunction. This is a compatibility theorem with explicit hypotheses, not a proof that nature maintains a recurrent memory record.

## 2.10.2 A constraint-preserving evolution on cohomology

A more general quantum witness transition may act before projection. On a common invariant dense domain suppose an even generator $H$ satisfies $[H,Q]=\mathsf Z_{\mathrm{Op}}$ and admits a unitary propagator $U(t',t)$ that preserves that domain and commutes with $Q$. In the time-independent bounded case this follows directly by expanding the exponential; unbounded cases require domain control or strong commutation. Then $U$ maps closed vectors to closed vectors and exact ones to exact ones: $Q U\psi=UQ\psi$ and $UQ\lambda=QU\lambda$. It therefore induces a map $[\psi]\mapsto[U\psi]$ on the physical cohomology. A transported physical pairing is preserved when the induced map is unitary for that pairing. If $[H,Q]$ is non-neutral, the same conclusion does not follow. For time-dependent $Q_t$, the sufficient intertwinement is $Q_{t'}U_{t',t}=U_{t',t}Q_t$ on the proper domains, not an equality of unrelated matrices. Differentiating this identity for $i\partial_{t'}U_{t',t}=H_{t'}U_{t',t}$ gives $\dot Q_t+i[H_t,Q_t]=\mathsf Z_{\mathrm{Op}}$ on a differentiable common domain. This is a useful constraint-transport equation for later chapters.

A reduced finite evolution requires a corresponding chain map. If $i,p,h$ give a certified deformation retract as in §2.7.3 and $U$ is a chain map, then $U_{\rm red}=pUi$ acts on the reduced carrier. For two such transitions, $pU_2ipU_1i-pU_2U_1i=-pU_2(Qh+hQ)U_1i$. This difference is chain-homotopic to the neutral map because $i,p,U_i$ commute with their respective differentials. On cohomology the compositions agree. They need not be identical as raw maps on off-shell representatives. This extends the bridge composition idea to a reduction with controlled exact loss.

## 2.10.3 Testing a prospective change of physical dynamics

The original scalar particle has no independent physical witness degree of freedom. It is useful to formulate a precise test for proposals claiming one. Suppose a candidate changes the constraint to $C'=F(C)$ with $F(u)=u g(u)$, where $g$ is a smooth nowhere-neutral real function on the relevant region. The regular shell and fiber kernel remain the same because $g(C)$ is invertible there; at the shell the derivative is rescaled by $g(\mathsf Z_{\mathbb R})$. In the classical first-order action the constraint generates the same on-shell orbit up to lapse rescaling on a region where $g>\mathsf Z_{\mathbb R}$. Locally the quantum complexes are isomorphic by rescaling the upper ghost grade, using the invertibility of $g(C)$ on the relevant carrier. The group-averaging delta acquires the corresponding absolute Jacobian; it is not automatically identical without transporting the measure. If $g$ has a root, the shell may gain an extra component, or the regularity and kernel of distributions may change. Thus even a very small formal deformation of the written equation can be representational or dynamical depending on its exact domain and roots. The witness contract demands that distinction.

As a concrete *hypothesis*, consider an extra internal two-dimensional carrier with Hermitian positive mass-squared operator $M^2=m^2\mathsf I+\kappa\sigma_3$, where $\kappa$ has units of mass squared and $|\kappa|<m^2$. Here $\sigma_3=\operatorname{diag}(1,-1)$ is an internal matrix, not a spatial component. Define the following **conditional two-sector model (non-collapse qualification)**. At $\kappa=\mathsf Z_{\mathbb R}$ the enlarged carrier retains two independent internal directions, and it does not reduce to the original one-species theory without an additional justified restriction or quotient. At nonneutral coupling the two mass eigenvalues differ. An observable interference claim requires specified preparation and measurement maps connecting the sectors; degeneracy or a relative phase alone is not evidence of interference.

$$C_\kappa=\tfrac12(p^2\mathsf I+M^2),\qquad Q_\kappa=c\,C_\kappa.\tag{2.68}$$

The enlarged free field action in the flat background is $-\int d^dx[\partial_\mu\Phi^\dagger\partial^\mu\Phi+\Phi^\dagger M^2\Phi]$ for a two-component complex scalar $\Phi$. It is Lorentz invariant because the internal index is a scalar under spacetime transformations. The constraint commutes with $c$, so $Q_\kappa^2=\mathsf Z_{\mathrm{Op}}$. Diagonalizing the Hermitian mass matrix gives two ordinary massive scalar sectors with $m_\pm^2=m^2\pm\kappa$. Both future-sheet norms are positive; in a fixed observer frame their relative phase over a time interval $\Delta t$ is $(E_+-E_-)\Delta t$ with $E_\pm=\sqrt{\mathbf p^2+m_\pm^2}$. At small $|\kappa|/E_{\mathbf p}^2$, the energy difference is $\kappa/E_{\mathbf p}+O(\kappa^3/E_{\mathbf p}^5)$ by Taylor expansion. An interference effect would require preparation and measurement operators connecting the two sectors. If the internal labels are unobservable or superselected, the phase alone is not a measured signal.

This explicit candidate changes the number of degrees of freedom and the spectrum. It is mathematically a conventional coupled-carrier extension, **not** a consequence of the Witness Contract. It cannot be inferred merely from the existence of a canonical and recurrent record. To identify an internal state with a genuinely physical witness relation requires independent axioms specifying its transformation, allowed couplings, measurement rule and conservation conditions. The compatibility sector has one scalar species; at $\kappa=\mathsf Z_{\mathbb R}$ the two-species candidate becomes degenerate, but still has two internal directions and does not literally reduce to the one-species theory unless an additional restriction or quotient is supplied and justified. This non-collapse test is especially important when comparing the limit of a proposed model with established physics.

The candidate satisfies elementary Lorentz, shell and BRST tests in a free flat model, but it establishes neither a new force nor empirical support. For later interacting theories one must separately examine locality, causality, unitarity, gauge invariance and the relevant anomaly conditions. The admissibility of an evidence record does not determine the value of $\kappa$ or license additional physical terms. This example specifies what it would mean for witness dynamics to become a falsifiable physical proposal rather than a reversible encoding.

# 2.11 Finite computational checks and conformance scope

## 2.11.1 Independent executable checks

The following short reference verifier uses Python standard-library rational arithmetic and SymPy exact matrices. The listing is written in the converted form recorded in Section 11.6.41: every identity in it is the typed identity of its carrier — the rational identity from the carrier's empty construction, the counting identity as the length of the empty word, the numeral base as the alphabet's size — and no bare zero literal appears in it. The arithmetic profile is specified by the encode/decode interface; the adapter verifies its exact mathematical payload. The script checks the orbit, shell, transported multiplication, ghost algebra, finite homotopy, cutoff defect, nonabelian charge and a rational proper-time tail bound. It is a finite conformance calculation, not proof of every analytic identity in this chapter.

```python
from fractions import Fraction as F
from itertools import combinations
from math import factorial
import sympy as S

# Typed identities (zero-consistency conversion, Section 11.6.41):
# ZQ is the rational carrier's typed identity, from the carrier's
# empty construction; ZN is the counting carrier's typed identity,
# the length of the empty word. No bare zero literal appears here.
ZQ = F()
ZN = len('')

# Decoded arithmetic adapter for the signed rational profile.
alphabet = '123456789A'
BASE = len(alphabet)
def word(n):
    assert n > ZN
    out = ''
    while n:
        n, r = divmod(n - 1, BASE)
        out = alphabet[r] + out
    return out

def unword(s):
    assert s and all(ch in alphabet for ch in s)
    n = ZN
    for ch in s:
        n = n * BASE + alphabet.index(ch) + 1
    return n

def enc(v):
    v = F(v)
    if not v:
        return 'ADD_ID:Q'
    q = abs(v) + 1
    return ('POS:' if v > ZQ else 'NEG:') + word(q.numerator) + '/' + word(q.denominator)

def dec(s):
    if s == 'ADD_ID:Q':
        return ZQ
    sign, q = s.split(':')
    a, b = map(unword, q.split('/'))
    v = F(a, b) - 1
    assert sign in ('POS', 'NEG') and v > ZQ and enc(v if sign == 'POS' else -v) == s
    return v if sign == 'POS' else -v

def op(f, a, b):
    return enc(f(dec(a), dec(b)))

p = [F(5,4), F(3,4), ZQ, ZQ]
assert -p[ZN]**2 + sum(x*x for x in p[1:]) == -1
assert [enc(x) for x in p] == ['POS:9/4','POS:7/4','ADD_ID:Q','ADD_ID:Q']
for n in range(-15, 16):
    for d in range(1, 9):
        q = F(n, d)
        assert dec(enc(q)) == q
        assert dec(op(lambda a,b:a*b,enc(q),enc(F(3,4)))) == q*F(3,4)
        assert dec(op(lambda a,b:a+b,enc(q),enc(-q))) == ZQ
l = S.symbols('l', real=True)
T = S.Rational(3,2)
f = (2*l+l*l)/3
assert S.expand(T*f-l-l*l/2) == ZQ
assert S.expand(T*S.diff(f,l)-1-l) == ZQ
assert (F(15,8)**2-F(9,8)**2) == F(9,4)
assert (F(5,4)*F(3,4)+1) == F(31,16)
assert S.Matrix([[2,1],[1,3]]).det() == 5
assert S.Matrix([[1,2],[2,4]])*S.Matrix([-2,1]) == S.zeros(2,1)

# One ghost pair and indefinite pairing.
c = S.Matrix([[ZQ,ZQ],[1,ZQ]])
b = c.T
G = S.Matrix([[ZQ,1],[1,ZQ]])
assert c*c == b*b == S.zeros(2)
assert b*c+c*b == S.eye(2)
assert b.T*G == G*b and c.T*G == G*c
C = S.symbols('C', real=True)
Q = c*C
assert Q*Q == S.zeros(2) and Q*b+b*Q == C*S.eye(2)

# Three grades, exact homotopy and cutoff defect.
q_first = S.Matrix([[1,ZQ],[1,ZQ],[ZQ,ZQ]])
q_second = S.Matrix([[1,-1,ZQ],[ZQ,ZQ,ZQ]])
h1, h2 = q_first.T/2, q_second.T/2
P_first, P_second, P_third = S.diag(ZQ,1), S.diag(ZQ,ZQ,1), S.diag(ZQ,1)
assert q_second*q_first == S.zeros(2)
assert h1*q_first == S.eye(2)-P_first
assert q_first*h1+h2*q_second == S.eye(3)-P_second
assert q_second*h2 == S.eye(2)-P_third
assert q_first*P_first == P_second*q_first == S.zeros(3,2)
assert q_second*P_second == P_third*q_second == S.zeros(2,3)
v = S.Matrix([3,3,2])
assert P_second*v+q_first*h1*v == v
eta = S.Rational(1,BASE**6)
assert S.Matrix([[1,-1+eta,ZQ],[ZQ,ZQ,ZQ]])*q_first == S.diag(eta,ZQ)
J = S.diag(1,ZQ,1)
assert q_second*J*q_first == S.diag(1,ZQ)
assert q_second*J*q_first == -q_second*(S.eye(3)-J)*q_first

# Finite nonabelian adjoint representation and three exterior generators.
labels = list(range(3))
basis = [t for k in range(4) for t in combinations(labels,k)]
idx = {v:i for i,v in enumerate(basis)}
cre = []
for a in labels:
    A = S.zeros(8)
    for j,t in enumerate(basis):
        if a not in t:
            new = tuple(sorted((*t,a)))
            A[idx[new],j] = (-1)**sum(i<a for i in t)
    cre.append(A)
ann = [A.T for A in cre]
for a in labels:
    for j in labels:
        assert ann[a]*cre[j]+cre[j]*ann[a] == int(a==j)*S.eye(8)
        assert cre[a]*cre[j]+cre[j]*cre[a] == S.zeros(8)
        assert ann[a]*ann[j]+ann[j]*ann[a] == S.zeros(8)
fabc = S.LeviCivita
Fs = [S.Matrix(3,3,lambda i,j:fabc(a,j,i)) for a in labels]
for a in labels:
    for j in labels:
        rhs = sum((fabc(a,j,k)*Fs[k] for k in labels), S.zeros(3))
        assert Fs[a]*Fs[j]-Fs[j]*Fs[a] == rhs
Q = S.zeros(24)
Fgh = [S.zeros(8) for _ in labels]
for a in labels:
    Q += S.kronecker_product(cre[a], Fs[a])
    for j in labels:
        for k in labels:
            Fgh[a] -= fabc(a,j,k)*cre[j]*ann[k]
            Q -= S.Rational(1,2)*fabc(a,j,k)*S.kronecker_product(cre[a]*cre[j]*ann[k],S.eye(3))
assert Q*Q == S.zeros(24)
for a in labels:
    Ba = S.kronecker_product(ann[a],S.eye(3))
    assert Q*Ba+Ba*Q == S.kronecker_product(S.eye(8),Fs[a])+S.kronecker_product(Fgh[a],S.eye(3))

# Rational bound using a finite positive Taylor sum for exp(4).
assert sum((F(4**j,factorial(j)) for j in range(7)),ZQ) == F(437,9)
print('PASS: orbit, arithmetic, ghost algebra, homotopy, cutoff, nonabelian Q, exponential bound')
```

**Execution result.** The verifier was executed successfully for the included script; all assertions passed. The exact nonabelian calculation uses a twenty-four-dimensional tensor carrier, rather than testing a numerical approximation of a differential. The recorded output is:

```text
PASS: orbit, arithmetic, ghost algebra, homotopy, cutoff, nonabelian Q, exponential bound
```

## 2.11.2 Conformance gates for subsequent chapters

| Gate | Required witness |
|-------------|-----------------------------------|
| Formation and types | Domain, coefficient field, basis, grading, operation and identity types. |
| Gauge admissibility | Actual orbit map or admissible primitive, branch, determinant/range and endpoint test. |
| Temporal structure | Coordinate role, lapse modulus, physical clock, orientation and absence accounting. |
| Quantum closure | Operator domain, exact or rigorously certified square, state closure and primitive domain. |
| Physical quotient | Chain reduction identities and separately preserved physical pairing. |
| Amplitude | Normalization, integration measure, regulator, boundary conditions and convergence scope. |
| Recurrence | Physical transition, canonical witness, informational update and independent evidence kept distinct. |
| Novelty | Distinguish inherited results, equivalence constructions, finite checks and hypotheses. |

The chapter establishes these finite checks under their stated assumptions. It does not claim a proof of the full continuum path-integral measure, global gauge independence on every orbit, a uniform massless Green operator, or the physical reality of the proposed internal carrier. A finite matrix verification is evidence for that exact model, not evidence for a different system merely because its algebra looks similar. In Chapter 3 the worldsheet constraints, oscillator levels, central extension and ghost ordering will require separate certificates.

# 2.12 Contract concordance and bibliography

## 2.12.1 Contract concordance

Witness Contract archive: `v1.6 - Draft 5.3.18.zip`. SHA-256: `8d2db2b411d09b8cfa359e3c49bca1524e2820de7ea26f0f6bda23e03efa6676`.



File provenance is recorded separately. A digest does not establish mathematical equality, theoretical correctness or the truth of a physical claim.

| Contract reference | Provision adapted | Chapter 2 location |
|------|------------------------------|----------------|
| C1 | Formation, scope, replay and evidential strength | 2.1, 2.3, 2.7, 2.11 |
| C2 | Canonical object, ambient context, typed special states, equality modes, mathematical bridges | 2.1–2.7, 2.10 |
| C3 | Non-collapse, evidence gap, layered verification | Throughout; especially 2.2, 2.4, 2.5, 2.7 |
| C4 | Bijective numeral alphabet, positive baseline, transported arithmetic and decoded recursive child interface | 2.1.6, 2.3.2.1, 2.5.3, 2.6.3, 2.11 |
| C5 | Typed baseline integration and explicit evidence | 2.1.6, 2.5.3, 2.11 |
| C6 | TemporalWitness, AbsenceWitness and gap accounting | 2.1.4–2.1.5, 2.10 |
| C7 | Canonical/recurrent/attestation separation and producer/verifier roles | 2.7.4, 2.10, 2.11 |

The physics profiles, transported carrier results, exact finite examples and proposed physical extension are applications of the witness framework. The lecture concordance is a navigation aid; external lecture pages and contract formal models have not been independently audited in full. The computational verification results cover the included script only.

## 2.12.2 Pinned Witness Contract references

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`; *Syntax of Evidence Contract v1.0*, `authority/syntax_of_evidence_contract_v1_0.md`; *Pragmatics of Authority Contract v1.0*, `authority/pragmatics_of_authority_contract_v1_0.md`; *Semiotics of Replay Contract v1.0*, `authority/semiotics_of_replay_contract_v1_0.md`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation: A Rigorous Framework for Bijective Symbol Systems, Recursive Hexagonal Aggregation, and Always-On Physical Encoding*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`, especially Sections 2–6, 9, 12 and 14.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

## 2.12.3 Physics and project references



[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>. Source of the lecture organization and equation identifiers.

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, project manuscript, especially U and Sections 2, 3, 14, 20H and 20AC.

[3] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[4] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[5] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, project paper, 2026.

[6] B. Zwiebach, *Closed String Field Theory: Quantum Action and the Batalin–Vilkovisky Master Equation*, arXiv:hep-th/9206084. <https://arxiv.org/abs/hep-th/9206084>.

[7] M. Henneaux and C. Teitelboim, *Quantization of Gauge Systems*, Princeton University Press, 1992.

[8] C. Schubert, *Perturbative Quantum Field Theory in the String-Inspired Formalism*, arXiv:hep-th/0101036. <https://arxiv.org/abs/hep-th/0101036>.

The bibliography identifies background sources, not an independent review of every publication.
