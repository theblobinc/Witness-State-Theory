---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 8: A dynamical radius witness and a postulated effective extension"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Purpose.** This chapter fixes a carrier, solves an exact string benchmark and constructs a distinct trial spacetime effective hypothesis. The benchmark is established Type II physics recast in the witness formalism; the balanced-radius ansatz and stabilizing potential are additional assumptions, not deductions of string theory or the witness pillars. The potential has no demonstrated worldsheet ultraviolet completion or experimental validation.

# 8.1 The physical carrier and the decision about dynamics

Use the periodic, supersymmetric spatial compactification of Type II string theory on $\mathbb R^{1,8}\times S^1$. Choose a dimensionless angular coordinate $\theta\sim\theta+2\pi$, $\ell_s=\sqrt{\alpha'}$, and a dimensionless real scalar $\rho=\log(R/\ell_s)$. The reference configuration has $\rho=0$ and $R=\ell_s$. For a constant background write $\rho=\lambda$; $\lambda$ is a dimensionless modulus parameter, not an extra oscillator or a replay counter. Its spacetime fluctuation is a propagating bosonic scalar, the radion. It is not a new independent tenth-plus-one worldsheet coordinate. The carrier is the space of positive-radius backgrounds and their normalizable physical metric fluctuations; the background value itself is boundary data rather than a normalizable one-particle state.

The nine-dimensional metric $g$, shifted dilaton $\phi_9=\Phi-\rho/2$, compact momentum and winding integers $(n,w)$, left and right spin sectors, cocycles, constraint differential, physical inner product and measurement prescription are retained in the witness $W$ of (1.1). The radius is gauge invariant under periodic coordinate changes preserving the fixed period (its invariant definition is the circumference of the isometry orbit divided by $2\pi$). For a varying circle metric the following truncation assumes an isometry and no off-diagonal background fields. Under nine-dimensional diffeomorphisms $\rho$ is a scalar; under the compact T-duality map it is odd and $n,w$ exchange. Right-moving worldsheet fermions in the compact direction reflect, exchanging IIA and IIB. The scalar fluctuation is represented by a BRST cohomology class, not by a gauge-invariant local coordinate operator on the worldsheet before constraints.

| Object | Type and role |
|---|---|
| $\rho(x)$ | Dimensionless spacetime scalar; physical radius modulus. |
| $\lambda$ | Constant value specifying a background; no new species when it tends to the neutral value. |
| $\varphi=\rho/\kappa_9$ | Canonically normalized radion in the nine-dimensional Einstein action. |
| $n,w$ | Signed integer charges, not probabilities or replay addresses. |
| $\mu$ | Nonnegative mass parameter of an additional EFT hypothesis only. |
| $\widetilde W,\mathcal E$ | Reconstruction and evidence; not energy-carrying fields. |

Three claims are distinct. **B** is the exact Type II circle benchmark, not an independent replacement for Type II. **S** is a trial balanced-radius ansatz, not a physical selection principle; other benchmark vacua remain admissible. **D** is a trial local effective law with a radius minimum; it changes the low-energy equations but has no demonstrated worldsheet completion. Neither S nor D is established physics.

# 8.2 Explicit worldsheet action and the all-orders local gate (B)

For a constant $\lambda$, the Euclidean matter action in superspace is the free $N=(1,1)$ sigma model on the flat product with $G_{\theta\theta}=\alpha'e^{2\lambda}$. In components the compact bosonic term and its deformation are

$$S_\theta(\lambda)=\frac{e^{2\lambda}}{4\pi}\int_\Sigma\sqrt h\,h^{ab}\partial_a\theta\partial_b\theta,\qquad S_\theta(\lambda)-S_\theta(0)=\frac{e^{2\lambda}-1}{4\pi}\int_\Sigma\sqrt h\,h^{ab}\partial_a\theta\partial_b\theta.\tag{8.1}$$

Here and below decoded zero in arguments and indices is ordinary mathematical notation, as allowed by §1.1.3. The noncompact bosons have the standard action $(4\pi\alpha')^{-1}\int\sqrt h h^{ab}\eta_{\mu\nu}\partial_aX^\mu\partial_bX^\nu$. The compact fermions in an orthonormal frame are a free left/right Majorana pair with kinetic terms proportional to $\psi\bar\partial\psi+\tilde\psi\partial\tilde\psi$ in complex coordinates. In the coordinate frame their target metric is the same $G_{\theta\theta}$ as the boson. The worldsheet gravitino completion is the conventional RNS supergravity coupling; we work in superconformal gauge with the $bc$ and $\beta\gamma$ ghosts of Chapter 6 and standard Type II GSO phases. The dilaton term is $(4\pi)^{-1}\int\sqrt h\,\Phi\,\mathcal R^{(2)}$ with $\Phi$ constant. For a fixed shifted dilaton, $\Phi=\phi_9+\lambda/2$.

On a local chart set $Y=R\theta$, so $Y(z)Y(0)\sim-(\alpha'/2)\log z$ in the holomorphic part. Define $J=i\sqrt{2/\alpha'}\partial Y$ and $\psi(z)\psi(0)\sim 1/z$. Then

$$J(z)J(0)\sim z^{-2},\qquad T_Y=\tfrac12:JJ:-\tfrac12:\psi\partial\psi: ,\qquad G_Y=:J\psi: .\tag{8.2}$$

Double contractions give $c_Y=1+1/2=3/2$ and $G_Y(z)G_Y(0)\sim z^{-3}+2T_Y(0)/z$. Single contractions give the expected weight-one and weight-one-half transformations. The $J\bar J$ perturbation has weight $(1,1)$, and its supersymmetric completion changes the constant metric. It has no $J\bar J/|z|^2$ term in its self-product, but absence of that term by itself would establish only a leading beta-function test. The stronger argument is that (8.1) is Gaussian at every finite positive radius: locally rescaling the orthonormal fields returns the same free OPE, with only the global periodicity changed. Thus the radius family is an exact free superconformal family, not a perturbative guess about higher terms. The Lorentzian target time is treated in the conventional constrained RNS theory rather than as a positive Euclidean target field.

**Proposition 8.1 (conditional benchmark consistency).** Assuming the standard critical RNS BRST construction, GSO projection and no-ghost equivalence on the specified regular carrier, for every finite $R>0$, the matter SCFT of this product admits the standard nilpotent Type II BRST construction and the periodic supersymmetric GSO projection. In the ordinary nonexceptional lightcone momentum sector its physical spectrum is positive and has the mass shell (8.5). This is a result about the standard circle compactification, relying on the usual RNS BRST and no-ghost equivalence, not a proof that every witness-induced deformation exists.

*Application of the reference theorems.* The nine noncompact supermultiplets contribute $27/2$ and the compact one contributes $3/2$. Consequently the matter central charge is 15 in each chirality, while the ghosts contribute $-26+11=-15$. The normalized local OPEs give the same super-Virasoro algebra and normal-ordering constants as the free ten-dimensional theory. The conventional BRST current with the same ghost and intercept data therefore has neutral integrated square. Compactification does not introduce a new constraint. Worldsheet supercurrents and stress tensors are single-valued with the standard spin-sector rules. The compact lattice constructed in §8.3 is integral and the usual periodic spin sum is available. Fix lightcone directions among the noncompact coordinates, with $p^+\ne0$. The free constraints solve the longitudinal modes in terms of eight transverse bosons and fermions; the standard no-ghost theorem identifies the physical BRST quotient with their GSO-projected Fock space, at nonexceptional momenta in the appropriate pictures. The compact transverse oscillator has positive norm, and the compact charge sectors have positive pairing. Compactification restricts the global Lorentz group to $SO(1,8)$; demanding the broken ten-dimensional boosts mixing the circle and noncompact space would be an incorrect gate. The unbroken Lorentz transformations act on the noncompact momenta and polarizations and preserve the charge labels, inner product and constraint algebra. The inherited critical-string construction supplies their quantum closure. Exceptional zero-momentum cohomology and off-shell picture equivalences are not covered by this proof. $\square$

$$c_m+c_{bc}+c_{\beta\gamma}=15-26+11=0,\qquad Q_\lambda^2=0.\tag{8.3}$$

The radius deformation in this benchmark is exactly marginal: the current product changes the Gaussian radius while every finite positive radius is again a free compact CFT with the same central charge. Consequently, an action that retains this entire family as stationary flat supersymmetric backgrounds at fixed $\phi_9$ must have $\partial_\rho V=0$ throughout an open interval. A differentiable potential is constant there; at a point its second derivative along the family is zero. Flatness of each background with constant scalars also requires the total vacuum energy to vanish by the Einstein equation. In the absence of a compensating source, this requires $V=0$ throughout the interval, not merely stationarity. In particular (8.19) with $\mu>0$ cannot arise while preserving the unmodified family as solutions. This is a restricted obstruction, not a theorem excluding backgrounds that lift moduli through additional interactions or supersymmetry breaking. A physical mechanism for such lifting has not been derived from the witness evidence interface.

Adding a decoupled, ordinary positive-norm free scalar supermultiplet instead would add $3/2$ to $c_m$ and fail this calculation with fixed ghosts and matter. The present construction avoids that obstruction by varying an existing compact multiplet, not by hiding a new one at neutral coupling. More generally an independent factor with positive central charge cannot be tensored into an already critical matter theory with all other sectors unchanged. The statement follows by additivity of the central pole; it is not a no-go theorem for interacting or compensating sectors.

# 8.3 Physical cohomology, spectrum and the nontrivial deformation

The charge lattice follows from the periodic coordinate and integer winding:

$$p_L=\ell_s^{-1}(ne^{-\lambda}+we^\lambda),\qquad p_R=\ell_s^{-1}(ne^{-\lambda}-we^\lambda).\tag{8.4}$$

For each chirality use $a_{\rm NS}=1/2$, $a_{\rm R}=0$, and $L=N_L-a_L$, $\bar L=N_R-a_R$. Subtract and add the two mass shell conditions $\alpha'(-M^2+p_{L,R}^2)/4+(L,\bar L)=0$. The result is

$$\begin{aligned}\alpha'M^2&=n^2e^{-2\lambda}+w^2e^{2\lambda}+2(L+\bar L),\\ L-\bar L+nw&=0.\end{aligned}\tag{8.5}$$

The GSO-projected transverse NS levels satisfy $L\ge0$ and Ramond levels satisfy $L\ge0$ with the proper chirality. Every term in the mass formula is nonnegative. At finite $R$, masslessness requires both charges and both shifted levels to be neutral. No bosonic-string enhanced gauge states are inserted in the Type II spectrum at the self-dual radius. For the massless neutral multiplet the left and right GSO-projected sectors contain eight bosonic and eight fermionic states each. Their tensor product has 128 bosonic and 128 fermionic physical polarizations; no extra copy of those states arises at $\lambda=0$. For $nw=0$ the same count holds for the lowest shifted levels of each allowed nonzero signed charge, interpreted as a massive nine-dimensional multiplet. For mixed charges, $L-\bar L=-nw$ imposes extra oscillator excitation. Its degeneracy depends on the projected Fock coefficients and cannot be inferred from the scalar mass alone.

For a fixed charge pair, the dimensionless difference from the reference background is

$$\alpha'\Delta M^2=n^2(e^{-2\lambda}-1)+w^2(e^{2\lambda}-1).\tag{8.6}$$

This is not the excluded scalar shift of §3.7.3. Both chiral stress tensors, charge lattice realization and right-moving supercurrent transformation have been specified. The constraints are derived from them, rather than retaining a covariant shell inconsistent with the proposed shift. At $\lambda\to0$ every fixed state has its reference mass and unchanged level-matching and oscillator multiplicity. The Hilbert spaces can be indexed by the same charge/oscillator labels, but their Hamiltonians differ; the identification is not in general an intertwiner of physical observables. The limit is pointwise in fixed levels and charges, not a uniform bound on the infinite mass tower.

For the lowest pure momentum and pure winding states set $m_K=e^{-\lambda}/\ell_s$ and $m_W=e^\lambda/\ell_s$. Their product is $1/\alpha'$ and their ratio is $e^{2\lambda}$. At $R=2\ell_s$ they have masses $M_s/2$ and $2M_s$, where $M_s=1/\ell_s$. At the reference radius both have mass $M_s$. The dimensionless unordered ratio $\max(m_K/m_W,m_W/m_K)=e^{2|\lambda|}$ distinguishes these backgrounds without choosing which is the momentum description. A similarity preserving all charges and the Hamiltonian could not change that ratio. This is new relative to a fixed reference background, not new relative to the established Type II moduli family.

# 8.4 Local vertices, cocycles and interaction tests

Let $K=(n,w)$ and define $V_K=\epsilon_K:e^{i p_LY_L+i p_RY_R}:$ with weights $h=\alpha'p_L^2/4$, $\bar h=\alpha'p_R^2/4$. Choose the cocycle multiplication $\epsilon_K\epsilon_{K'}=(-1)^{w n'}\epsilon_{K+K'}$. This is associative because the exponent is bilinear. The exchange commutator has sign $(-1)^{wn'+w'n}$ and cancels the compact exponential exchange phase in the chosen convention. For radial ordering the leading term is

$$V_K(z,\bar z)V_{K'}(0)\sim(-1)^{wn'}z^{\alpha'p_Lp_L'/2}\bar z^{\alpha'p_Rp_R'/2}V_{K+K'}(0)+\text{descendants}.\tag{8.7}$$

The spin difference is $h-\bar h=nw$; the mutual monodromy exponent is $nw'+wn'\in\mathbb Z$. The sphere compact three-point correlator is

$$\left\langle\prod_{i=1}^3 V_{K_i}(z_i)\right\rangle=\delta_{\sum K_i,0}\,C(K_i)\prod_{i<j} z_{ij}^{\alpha'p_{Li}p_{Lj}/2}\bar z_{ij}^{\alpha'p_{Ri}p_{Rj}/2},\tag{8.8}$$

where the ordered cocycle phase $C=\prod_{i<j}(-1)^{w_i n_j}$ in this convention. This compact correlator is not by itself a physical scattering amplitude. For example $K,-K,0$ is allowed, whereas $K,K,0$ for nonneutral $K$ is not; oscillator/ghost insertions and momentum conservation are additional gates.

For a lowest NS–NS pure-momentum state, use the conventional (-1,-1) representative

$$c\tilde c\,e^{-\phi_{\rm gh}-\tilde\phi_{\rm gh}}\,e_{AB}\psi^A\tilde\psi^B:e^{ik\cdot X+i p_LY_L+i p_RY_R}:\,\epsilon_K .\tag{8.9}$$

The polarization is transverse to the left/right ten-dimensional momenta and defined modulo their longitudinal gauge shifts. The radius vertex is the neutral NS–NS compact metric polarization $\psi^Y\tilde\psi^Y$ in this picture with the appropriate physical dilaton/metric basis; at zero noncompact momentum the integrated matter deformation is the $J\bar J$ operator from (8.1)–(8.2). Nonzero momentum radion emission uses the usual on-shell vertex. Ghost picture charge is balanced as in Chapter 6; the picture is not a new physical species.

For three lowest pure-momentum NS–NS external states, factorize each polarization into left and right vectors $e_i,\tilde e_i$ with $P_i\cdot e_i=P_i\cdot\tilde e_i=0$. Choose all incoming $P_i^2=0$, $\sum P_i=0$ and $\sum n_i=0$, using complex momenta if needed. The inherited sphere amplitude is proportional to $A_3(e)A_3(\tilde e)$, where

$$A_3(e)=(e_1\cdot e_2)e_3\cdot(P_1-P_2)+(e_2\cdot e_3)e_1\cdot(P_2-P_3)+(e_3\cdot e_1)e_2\cdot(P_3-P_1).$$

This follows from the three-vector open-string kinematic tensor in each chirality; its product is the closed-string tensor. For example replacing $e_1$ by $P_1$ gives a sum of two opposite products because $P_i\cdot P_j=0$ at three-point kinematics and $P_3=-P_1-P_2$. The charge delta and the conventional gravitational normalization multiply the product. This supplies a physical three-point slice in addition to the compact primary correlator, without claiming an independent all-sector amplitude derivation.

An explicit low-energy three-point coupling can be derived without guessing a new vertex normalization. At fixed $\phi_9$, normalize a complex charged scalar mode $\chi_K$ of the compactified physical multiplet to unit kinetic coefficient, using a constant Einstein-frame scale at the chosen vacuum. Its quadratic mass term is $-M_K^2(\rho)|\chi_K|^2$. For $\rho=\rho_0+\kappa_9\delta\varphi$ the soft radion coupling in the action is

$$\mathcal L_{\delta\varphi\chi\chi}=-g_K\,\delta\varphi|\chi_K|^2,\qquad g_K=\frac{2\kappa_9}{\alpha'}(w^2 e^{2\rho_0}-n^2e^{-2\rho_0}).\tag{8.10}$$

The common constant Einstein/string unit conversion is absorbed in $M_s$ here and in later mass comparisons. This is the on-shell mass derivative, or zero radion momentum insertion, not a general hard-momentum three-point amplitude for every polarization. The signs reverse under charge interchange and radius reflection, precisely compensating $\delta\varphi\to-\delta\varphi$. It is nonzero for a single unit KK mode at the reference radius, with $g_K=-2\kappa_9 M_s^2$, and opposite for the winding mode. Real on-shell equal-mass three-point kinematics can be degenerate; the coupling is accessible through analytic continuation, a soft background response, or exchange in four-point scattering.

For a physical four-point test use four lowest NS–NS pure-momentum external states with charges $(1,0),(-1,0),(1,0),(-1,0)$, all incoming, and transverse noncompact polarizations. Their ten-dimensional momenta $P_i=(k_i,n_i/R)$ satisfy $P_i^2=0$ and sum to zero. The local correlator is the ordinary ten-dimensional RNS one evaluated at these allowed momenta: left and right compact momenta agree. Define $s=-(P_1+P_2)^2$, $t=-(P_1+P_3)^2$, $u=-(P_1+P_4)^2$, $s+t+u=0$. In terms of nine-dimensional invariants, $s=s_9$, $t=t_9-4/R^2$, $u=u_9$ for this ordering. The conventional sphere four-NS–NS amplitude is

$$\begin{aligned}\mathcal M_4&=\mathcal N_9\,\mathcal K(P_i,e_i)\,F(x,y,z),\\ F&=\frac{\Gamma(-x)\Gamma(-y)\Gamma(-z)}{\Gamma(1+x)\Gamma(1+y)\Gamma(1+z)},\quad (x,y,z)=\frac{\alpha'}4(s,t,u).\end{aligned}\tag{8.11}$$

Here $\mathcal K$ is the standard polarization factor (for factorizable polarizations, the product of left and right $t_8F^4$ contractions). More explicitly, for $F_i^{AB}=P_i^A e_i^B-P_i^B e_i^A$, the left contraction is $8[\operatorname{tr}(F_1F_2F_3F_4)+\operatorname{tr}(F_1F_3F_2F_4)+\operatorname{tr}(F_1F_3F_4F_2)]-2[\operatorname{tr}(F_1F_2)\operatorname{tr}(F_3F_4)+\operatorname{tr}(F_1F_3)\operatorname{tr}(F_2F_4)+\operatorname{tr}(F_1F_4)\operatorname{tr}(F_2F_3)]$; the right expression uses right polarizations. The conventional overall constant $\mathcal N_9$ is fixed by matching the massless graviton pole to the normalized Einstein action, not by witness arithmetic. This formula imports the standard sphere amplitude with its kinematic factor; it does not claim a fresh all-polarization RNS path-integral derivation. Gauge decoupling is explicit because $F_i$ becomes neutral when its polarization is replaced by its momentum. The moduli integration and the gamma continuation are inherited from the same worldsheet action, not multiplied by the arbitrary bump of §1.8.2.

For generic $y$ away from coincident poles, $z=-x-y$ and the residues at $x=N$ are

$$\operatorname{Res}_{x=N}F=\begin{cases}1/y^2&N=0,\\ \displaystyle\frac{\prod_{j=1}^{N-1}(y+j)^2}{(N!)^2}&N\ge1.\end{cases}\tag{8.12}$$

*Derivation.* At positive integral $N$, $\operatorname{Res}_{x=N}\Gamma(-x)=(-1)^{N+1}/N!$. Dividing by $\Gamma(1+N)=N!$ and applying the gamma recurrence to $\Gamma(N+y)/\Gamma(1+y)$ and $\Gamma(-y)/\Gamma(1-N-y)$ gives the squared polynomial; for $N=0$ the two ratios are $1/y$ and $-1/y$. The massless limit $F\sim-1/(xyz)$ agrees with the first line. This proves the scalar pole formula, not positivity of each polarization by inspecting a scalar square. The charge of the $t$-channel intermediate state is $(2,0)$; hence its lowest physical pole is at $t_9=4/R^2$, with the rest at $4/R^2+4N/\alpha'$. The $s$ and $u$ channels have neutral charge. Thus the predicted movement of poles agrees with (8.5), and their origin is the full conventional compactified CFT rather than an inserted mass shift. In the dual winding description the right momenta and polarizations are reflected; the inherited free-CFT equivalence maps this amplitude. Arbitrary mixed winding external states require their appropriate left/right kinematics and cocycle factors; (8.11) has not been asserted for those without modification.

# 8.5 Sewing, genus one and the global consistency gate

At a separating node insert the inverse of the nondegenerate physical pairing on the appropriate intermediate carrier, together with the standard ghost and modulus insertions. Compact charge conservation forces the two sewn charges to be $K$ and $-K$. The cylinder propagator contains $q^{L_0-a}\bar q^{\bar L_0-\bar a}$ in a compatible convention, so the compact charge contribution is exactly $q^h\bar q^{\bar h}$. Angle integration imposes level matching; radial integration produces the pole of (8.5). The full intermediate sum includes the entire oscillator and charge tower, not only the labels seen at low energies. BRST exact states decouple on the physical residue under the conventional BRST Ward identity with the proper moduli boundaries. The free compact vertex OPE and its cocycle prove associativity of the compact factor; the reference theory supplies superghost, spin and gauge sewing. This is a concrete application of Chapter 5's bridge, not a proof of sewing for D.

For $\tau=\tau_1+i\tau_2$ with $\tau_2>0$ let $q=e^{2\pi i\tau}$. The compact boson factor is

$$Z_\rho(\tau)=\frac{\Theta_\rho(\tau)}{|\eta(\tau)|^2},\quad \Theta_\rho=\sum_{n,w\in\mathbb Z}e^{-\pi\tau_2(n^2e^{-2\rho}+w^2e^{2\rho})+2\pi i\tau_1nw}.\tag{8.13}$$

Absolute convergence at every fixed $\tau_2>0$ allows relabeling. Under $\tau\to\tau+1$ each term gains $e^{2\pi i nw}=1$, and the absolute eta factor is unchanged. For S apply one-dimensional Poisson summation in $n$:

$$\Theta_\rho(\tau)=\frac{e^\rho}{\sqrt{\tau_2}}\sum_{m,w}e^{-\pi e^{2\rho}|m-w\tau|^2/\tau_2}.\tag{8.14}$$

The replacement $\tau\to-1/\tau$ gives a relabeling $(m,w)\to(w,-m)$ and multiplies the prefactor by $|\tau|$. Since $|\eta(-1/\tau)|^2=|\tau||\eta(\tau)|^2$, $Z_\rho$ is modular invariant. This proof covers arbitrary complex $\tau$ in the upper half-plane, not just imaginary-axis samples. It also shows why Proposition 7.7 is respected: the positive quadratic coefficients are reciprocal, with determinant one. The compact fermion has the same spin structure as the other transverse fermions. The standard GSO spin-structure sum uses the characters of eight transverse fermions (the $V_8-S_8$ or $V_8-C_8$ combinations, with the appropriate right chirality). Their known modular transformations and the noncompact and ghost measure give the conventional modular-invariant Type II integrand. Multiplication by the compact lattice factor introduces no new modular phase. The supersymmetric vacuum spin sum vanishes by the Jacobi identity; this is cancellation of nonempty sectors, not evidence from a zero alone. Full supermoduli integration beyond genus one is inherited from the standard perturbative construction and not independently established in this chapter.

For reproducibility, on any fixed $\tau_2$ the theta tail outside a square $|n|,|w|\le L$ is bounded using $a=\pi\tau_2 e^{-2\rho}$, $b=\pi\tau_2 e^{2\rho}$. For $L\ge1$, $\sum_{k>L}e^{-a k^2}\le\int_L^\infty e^{-a x^2}dx\le e^{-aL^2}/(2aL)$. With $B(a)=1+\sqrt{\pi/a}$ a bound on the full one-dimensional sum, the union bound is

$$|\Theta-\Theta^{(L)}|\le B(b)\frac{e^{-aL^2}}{aL}+B(a)\frac{e^{-bL^2}}{bL}.\tag{8.15}$$

This provides an actual truncation certificate for the compact trace; it is not uniform at the cusp or decompactification without choosing cutoffs adapted to those limits.

# 8.6 Gravity and the propagating radion

The leading string-frame NS–NS action of Type II on the metric/dilaton subsector is $(2\kappa_{10}^2)^{-1}\int\sqrt{-G}\,e^{-2\Phi}[\mathcal R(G)+4(\nabla\Phi)^2]$. In the circle ansatz $ds^2=g_{\mu\nu}dx^\mu dx^\nu+\ell_s^2 e^{2\rho(x)}d\theta^2$, the volume factor is $\ell_s e^\rho$ and the curvature is $\mathcal R(G)=\mathcal R(g)-2\Box\rho-2(\nabla\rho)^2$. With $\Phi=\phi_9+\rho/2$, the dilaton kinetic term gives $4(\nabla\phi_9)^2+4\nabla\phi_9\cdot\nabla\rho+(\nabla\rho)^2$. Integrating the $-2\Box\rho$ term against $e^{-2\phi_9}$ gives $-4\nabla\phi_9\cdot\nabla\rho$ plus a boundary term. The cancellation leaves

$$S_9^{\rm str}=\frac1{2\kappa_9^2}\int d^9x\sqrt{-g}\,e^{-2\phi_9}[\mathcal R(g)+4(\nabla\phi_9)^2-(\nabla\rho)^2],\quad \kappa_9^2=\frac{\kappa_{10}^2}{2\pi\ell_s}.\tag{8.16}$$

This is the two-derivative zero-mode action with other fields consistently set to zero in the neutral metric/dilaton subsector; it is not an action for the full charged tower. Weyl rescaling $g_E=e^{-4\phi_9/7}g$ gives, up to boundary terms,

$$S_9^E=\frac1{2\kappa_9^2}\int\sqrt{-g_E}\,[\mathcal R_E-\tfrac47(\partial\phi_9)^2-(\partial\rho)^2].\tag{8.17}$$

The kinetic sign is positive for the canonical field $\varphi=\rho/\kappa_9$ in mostly-plus signature. Its mass is neutral in B and the classical vacuum value is a modulus. The scalar stress tensor is $T_{\mu\nu}=\partial_\mu\varphi\partial_\nu\varphi-\tfrac12g_{E\mu\nu}(\partial\varphi)^2$. Its divergence is $(\Box_E\varphi)\partial_\nu\varphi$, neutral on the scalar equation without sources. A fluctuating radius therefore gravitates. Flat constant backgrounds have zero scalar stress; this does not make the scalar absent. The field equation for varying $\rho$ must satisfy the sigma-model beta-function equations; arbitrary off-shell functions of spacetime do not define exact conformal backgrounds. The low-energy effective action is valid for gradients and curvature small compared with $M_s$, at weak coupling, and with retained modes appropriately below the omitted-mode thresholds.

# 8.7 A balanced-radius ansatz (S)

The exact benchmark leaves the radius undetermined. As a trial ansatz, not a principle implied by NC, EG or LV, restrict attention to the locus at which the masses of the two dual unit-charge probes coincide. Both charge states must exist, not be projected out. In units of $M_s$, define the signed imbalance $b(\rho)=m_W^2/M_s^2-m_K^2/M_s^2=e^{2\rho}-e^{-2\rho}$. The invariant witness cost is $b^2$. The ansatz is

$$\text{S:}\qquad b^2(\rho_*)=\min_{\rho\in\mathbb R}b^2(\rho).\tag{8.18}$$

**Proposition 8.2 (unique balanced circle).** The ansatz S identifies the self-dual radius. In the declared positive-radius family, $b^2\ge0$ and it vanishes precisely when $e^{4\rho}=1$, which for real $\rho$ implies $\rho=0$. The minimum is unique in the radius coordinate. The ansatz is invariant under T-duality because $b$ changes sign. This elementary equivalence is a property of the stipulated cost function; symmetry alone does not prefer this cost over any other even function or select a fixed point as a vacuum. No new gauge identification or loss of charge states is required. $\square$

S is a restriction on the trial background, not a projection on the physical Hilbert space, a derivation of a potential, or a physical vacuum-selection law. It is logically independent of the compatibility sector: the exact solution at $R=2\ell_s$ obeys all its local and global gates but violates S. Thus the witness axioms plus string consistency do not entail S. The ansatz does not exclude the other consistent radii of B. A different measured radius would rule out that ansatz for the measured sector, not the underlying benchmark. Chapter 11 explains why neither admissible evidence nor the admitted controlled microscopic sources enforce it.

# 8.8 An explicit additional effective law (D)

As a trial dynamical realization of the balanced-radius ansatz rather than a derived law, choose the following local, duality-even potential using the same existing radion. This is a new model assumption at the nine-dimensional EFT level:

$$S_D=S_9^E-\int\sqrt{-g_E}\,V(\rho),\qquad V(\rho)=\frac{\mu^2}{32\kappa_9^2}b(\rho)^2=\frac{\mu^2}{8\kappa_9^2}\sinh^2(2\rho).\tag{8.19}$$

The parameter $\mu$ has units of mass; $\kappa_9^2$ has mass dimension $-7$, so $V$ has mass dimension 9. This action explicitly fixes kinetic term, self-interaction and gravitational coupling. The shifted dilaton is a separate scalar; the new term is independent of it in the chosen Einstein frame. For the neutral subsector, its equation admits constant $\phi_9$. D assumes a fixed parameter $\mu>0$ and is not a claim that the potential is generated by the exact supersymmetric Type II vacuum. In fact, the unmodified maximally supersymmetric circle family has a flat radion direction: a potential of this form is not present in B. A completion must alter the corresponding supersymmetric/background data, including the rest of the multiplets. Adding the potential while claiming the original unbroken supersymmetry would be inconsistent. At $\mu=0$ the added term vanishes on the entire carrier and no new degree of freedom persists, unlike the extra-species obstruction in §2.10.3.

The classical scalar equation and stress tensor are

$$\begin{aligned}\Box_E\rho&=\kappa_9^2V'(\rho)=\tfrac{\mu^2}{4}\sinh(4\rho),\\ T_{\mu\nu}^{D}&=\partial_\mu\varphi\partial_\nu\varphi-g_{E\mu\nu}[\tfrac12(\partial\varphi)^2+V(\kappa_9\varphi)].\end{aligned}\tag{8.20}$$

Direct variation of the action gives the equation; differentiating $\sinh^2(2\rho)$ gives $2\sinh(4\rho)$. The covariant divergence of the stress is $[\Box_E\varphi-\partial_\varphi V]\partial_\nu\varphi$, neutral on shell. The diffeomorphism Noether identity is thus respected, and the metric obeys the Einstein equation with the total matter stress. Minimal coupling of the neutral scalar to the metric preserves the ordinary local tensor structure of gravity; if benchmark-like charged probes are added as a separate assumption, they also feel the radius-dependent mass (8.10), so universal free fall of different charge compositions is not an automatic property. D itself contains no such charged spectrum. A full test would need a matter sector and its compactification.

**Proposition 8.3 (local stability of D).** For $\mu^2>0$ at any fixed shifted dilaton, the mathematical potential function has a unique minimum in the radius coordinate at $\rho=0$. On the physical EFT carrier this is a local statement restricted to the neighborhood where the neutral two-derivative truncation is valid. The full scalar potential has a flat valley $(0,\phi_9)$, not a unique vacuum. The constant minimum has $V=0$, $V'=0$ and admits a flat nine-dimensional solution at any allowed constant shifted dilaton. Its small radion fluctuation has positive kinetic norm and mass $\mu$. *Proof.* Proposition 8.2 gives the minimum. $V''=\mu^2\cosh(4\rho)/\kappa_9^2$ is positive everywhere. Since $\varphi=\rho/\kappa_9$, the quadratic curvature in the canonical field is $\mu^2$. Linearizing gives $(\Box_E-\mu^2)\delta\varphi=0$; the free scalar Hamiltonian density is a sum of nonnegative gradient, momentum and mass terms on flat space. The canonically normalized shifted dilaton is $\chi=2\phi_9/(\sqrt7\kappa_9)$, with kinetic term $-(\partial\chi)^2/2$. The Hessian in $(\varphi,\chi)$ is $\operatorname{diag}(\mu^2,0)$: the dilaton remains massless at this order. The result is classical linearized neutral-scalar stability, not full moduli stabilization or a nonperturbative gravity stability theorem. $\square$

The expansion in the canonical fluctuation about the selected minimum is

$$V=\tfrac12\mu^2\varphi^2+\tfrac23\mu^2\kappa_9^2\varphi^4+O(\mu^2\kappa_9^4\varphi^6).\tag{8.21}$$

There is no cubic pure-radion contact term by duality reflection. The four-radion contact vertex has invariant amplitude $-16\mu^2\kappa_9^2$ in the convention $i\mathcal M=-i\,d^4 V/d\varphi^4$. Graviton exchange and ordinary higher-order operators are not included in this contact term. The propagator about flat space is $i/(-p^2-\mu^2+i\epsilon)$ in mostly-plus signature with the usual Fourier convention. These calculations distinguish the propagating physical scalar from the epistemic evidence record. The standard scalar-pole factorization of a local Hermitian EFT is available at tree level within its cutoff. In the low-energy regime a massive scalar can mediate a finite-range force between appropriately coupled retained sources. Its exponential range is $\mu^{-1}$; the precise static Green function in eight spatial dimensions is not the four-dimensional $e^{-\mu r}/(4\pi r)$ formula.

**Domain of the truncation.** At fixed shifted dilaton the benchmark's first momentum and winding masses give the gap $M_{\rm gap}(\rho)=M_s e^{-|\rho|}$. A neutral effective description used at characteristic energy $E$ needs $E,\mu\ll M_{\rm gap}$ as well as small curvatures and derivative corrections. At $\mu/M_s=10^{-3}$ the benchmark gap reaches $\mu$ at $|\rho|=\ln(1000)\simeq6.91$; well before this equality a controlled hierarchy is lost. The charged gap in D is not derived, so this is a benchmark warning, not an established D cutoff. Large $|\rho|$ also changes the ten-dimensional coupling at fixed $\phi_9$. The mathematical global minimum of the specified potential does not validate the EFT for arbitrarily large field excursions. The potential is exactly the S cost rescaled by a new parameter and provides no independent argument for S.

**Critical limitation.** No worldsheet stress tensor $T_D$, supercurrent $G_D$, deformed BRST charge $Q_D$, spin sum or genus-one amplitude has been constructed for (8.19). Its local spacetime consistency does not fill those gaps. The new potential breaks the flat moduli family, and the unmodified exact SCFT benchmark cannot be used as proof that D passes the worldsheet gates. The masses of charged string towers in D are not proved to remain (8.5); those masses follow from the benchmark or are leading probe assumptions only. The conditional tree-level consequence of D is the radion mass and contact term in the neutral EFT. Counterterms and radiative stability require an EFT renormalization scheme and a UV origin; choosing $V(0)=0$ is a classical parameter choice, not a solution to the cosmological constant problem.

## 8.8.1 A physical source of radius restoration: a dilute charge gas

A radius-restoring force need not be stipulated as a vacuum potential. A concrete, conventional mechanism uses the actual momentum and winding states of B. String-gas stabilization has been studied by Patil and Brandenberger, *Phys. Rev. D* 71, 103522 (2005), doi:10.1103/PhysRevD.71.103522. Here we derive a restricted Type II dilute-source example, not a new microscopic string interaction or a derivation of D. Work at fixed shifted dilaton, absorb its constant Einstein-frame mass factor into $M_*$, and assume adiabatic radius variation, negligible interparticle forces, nonrelativistic center motion and conserved comoving populations during the time interval of interest. Each population contains equal signs of its charge so there is no net gauge charge. The mass of the unit momentum state is $M_*e^{-\rho}$ and that of the unit winding state is $M_*e^\rho$, from (8.5). Let $n_K,n_W>0$ denote total physical number densities in eight noncompact spatial dimensions.

The conserved-population approximation neglects winding–anti-winding annihilation, momentum-state depletion through allowed interactions, and replenishment. Equal positive and negative charges do not protect the total populations from depletion. The fixed-density curvature applies only over intervals where such changes are negligible compared with the radius-response timescale. Near the self-dual radius these probes have string-scale masses and are not propagating light fields of the neutral low-energy EFT. They are retained as external heavy sources with adiabatic, small-momentum motion, not as a derived charged EFT spectrum; matching to the microscopic theory, finite-size effects and backreaction must be controlled separately.

The worldline action of these heavy probes is $-\sum_a\int m_a(\rho,\phi_9)\,ds_E$. At fixed volume and dilaton its rest energy density and radius derivatives are

$$U=M_*(n_Ke^{-\rho}+n_We^\rho),\quad U'=M_*(-n_Ke^{-\rho}+n_We^\rho),\quad U''=U.\tag{8.21a}$$

**Proposition 8.4 (conditional density-induced restoring force).** For positive fixed densities the unique minimum in the radius direction lies at $\rho_*=\tfrac12\log(n_K/n_W)$, with $U_*=2M_*\sqrt{n_Kn_W}$. For the canonical radion $\varphi=\rho/\kappa_9$ the local curvature is $m_{\rm gas}^2=2\kappa_9^2 M_*\sqrt{n_Kn_W}$. *Proof.* Solve $U'=0$ and use $U''=U>0$. As $\rho$ tends to either infinite endpoint one exponential diverges. The curvature in $\varphi$ is $\kappa_9^2 U''$. $\square$

The source exchanges under T-duality: $\rho\mapsto-\rho$, $n_K\leftrightarrow n_W$. Equal densities restore the radius toward the self-dual value; unequal densities displace it, so symmetry of the action alone does not force a symmetric state. For a common density $n$, $U=2nM_*\cosh\rho$. Expanding about the fixed-density minimum gives a quadratic coefficient $m_{\rm gas}^2/2$ and a quartic coefficient $m_{\rm gas}^2\kappa_9^2/24$ in the canonical field. The quartic vertex is therefore $-m_{\rm gas}^2\kappa_9^2$, different from D's $-16\mu^2\kappa_9^2$ at equal local curvature. These are derivatives of a fixed-source energy; they are not the full on-shell scattering amplitude in a medium whose density fluctuates.

In a homogeneous eight-spatial-dimensional expanding background with scale factor $a(t)$, conserved populations have $n_i=N_i/a^8$ (per unit comoving volume). At fixed dilaton the radius equation is $\ddot\rho+8H\dot\rho+\kappa_9^2 U'=0$, $H=\dot a/a$. The density-dependent mass-squared scales as $a^{-8}$ for fixed $M_*$. A positive density contributes positive stress-energy, so subtracting $U_*$ for plotting does not subtract it from Einstein's equation. Moreover in the nine-dimensional Einstein frame $M_*\propto e^{2\phi_9/7}$, so $\partial_{\phi_9}U=2U/7$ at fixed densities. The gas therefore sources the shifted dilaton unless an independent mechanism balances it. The fixed-dilaton calculation is conditional; it is not a static solution of the complete dilaton-gravity system. There is no Lorentz-invariant vacuum pole or constant mass in the zero-density limit. The construction explains a restoring force using standard physical sources and supplies a density-scaling discriminator, but neither realizes the stipulated vacuum potential (8.19) nor completes a new fundamental string theory.

## 8.8.2 Population depletion and the radius-response timescale

The approximation in Section 8.8.1 can be tested against explicit rate assumptions rather than charge neutrality alone. Consider spatially homogeneous, nonrelativistic populations, with each charge sign equally abundant, in a prescribed expanding Einstein-frame background. As a kinetic model, let $k_i=\langle\sigma_i v_{rel}\rangle\ge0$ for species $i=K,W$, with annihilation products outside the two populations and no inverse process. This is a stipulated coarse-grained rate coefficient, not a calculated string cross section. Since one event removes two particles and each sign has density $n_i/2$, the rate law is

$$\dot n_i+8H n_i=-k_i n_i^2/2,\qquad \Gamma_i=k_i n_i/2.$$

Here $k_i$ has units of length to the seventh power in natural units in eight spatial dimensions; $\Gamma_i$ has inverse-time units. Let $a(t)>0$, $N_i=a^8 n_i$. With given nonnegative integrable $k_i(t)$, separation of variables gives

$$N_i(t)=\frac{N_i(t_0)}{1+\tfrac12N_i(t_0)\int_{t_0}^t k_i(s)a(s)^{-8}\,ds}.$$

The fixed-time equilibrium and curvature of Proposition 8.4 still apply to the surviving densities. At fixed shifted dilaton their time derivatives obey

$$\dot\rho_*=(\Gamma_W-\Gamma_K)/2,\qquad \frac{d}{dt}\log m_{\rm gas}^2=-8H-(\Gamma_K+\Gamma_W)/2.$$

In particular if the rates and populations are equal, the equilibrium remains at zero but the restoring curvature decays faster than dilution alone. For $H=0$, constant equal $k$, and equal initial densities $n_0$, one obtains $m_{\rm gas}^2(t)=m_{\rm gas}^2(t_0)/(1+k n_0(t-t_0)/2)$. Let $u=\rho-\rho_*(t)$; Taylor expansion about the instantaneous minimum of $U$ gives

$$\ddot u+8H\dot u+m_{\rm gas}^2u=-\ddot\rho_*-8H\dot\rho_*+O(m_{\rm gas}^2u^3).$$

The small-deviation and slow-population assumptions require checks on both the forcing term and the variation of the coefficients. In a weakly damped regime $H,\Gamma_i\ll m_{\rm gas}$ with slowly varying rates, the displacement forced by a drifting equilibrium is small when $|\ddot\rho_*+8H\dot\rho_*|\ll m_{\rm gas}^2$; these are sufficient scale comparisons, not necessary conditions for all damped solutions. If the gas dominates a spatially flat nine-dimensional Friedmann solution and the radius velocity and other sources are negligible, then $28H^2=\kappa_9^2 U_*$. Consequently $H/m_{\rm gas}=1/\sqrt{28}$, so gas domination alone does not furnish a parametrically small Hubble-to-response ratio. The frozen dilaton is an external assumption in that estimate. Annihilation products also carry energy; omitting them from the rate model is not permission to omit their stress tensor from a self-consistent gravitational solution. Chapter 10 derives one exclusive microscopic threshold channel and its energy transfer. The zero-velocity tree rate excludes the balanced radius itself; Section 10.5.3 derives a local bare thermal moment there but not the interacting resonance width or inclusive rate. Section 10.6.1 gives a competing-source stability criterion, not a derived string vacuum. Chapter 11 derives a partial decay operator and a controlled-source obstruction, not the inclusive rate or microscopic vacuum. The inclusive thermal values of $k_i$, general scattering and production kernels, full backreaction, and joint stabilization of the dilaton remain to be calculated. This derivation identifies conditional rate bounds and failure modes, not a demonstration of cosmological stabilization or a derivation of the vacuum law D.

# 8.9 Preparation, measurement and recurrence

The physical Hilbert space for B in the declared regular sector is the direct sum of positive BRST cohomologies with charge labels. A preparation is a positive trace-one density operator $\sigma$ on that space; an outcome is a member of a positive operator-valued measure $\{E_a\}$ with $\sum_a E_a=I$. We explicitly adopt the standard Born rule, rather than deriving it from witness recurrence:

$$p(a|\sigma)=\operatorname{Tr}(\sigma E_a),\qquad \sum_a p(a|\sigma)=1.\tag{8.22}$$

The trace is on the physical quotient, not on the indefinite ghost carrier. Positivity follows by writing $\operatorname{Tr}(\sqrt\sigma E_a\sqrt\sigma)\ge0$; normalization follows by linearity. For the witness encoding, transport $\sigma,E_a$ and the pairing together; decoded probabilities are unchanged. Equal measured probabilities for one POVM do not establish equality of density operators. Full tomography on a declared finite-dimensional subspace would require an informationally complete set of effects.

For an explicit charge-compatible interference experiment consider two orthogonal physical states $|A\rangle,|B\rangle$ of equal total conserved charge, for example two-particle channels with pairs of opposite momentum or winding charges at the balanced radius. A preparation and recombination are postulated as physical operations within this common total-charge sector, not as direct coherent superposition of distinct superselection sectors without a charge reference. On this two-dimensional subspace take $|\psi\rangle=(|A\rangle+e^{i\delta}|B\rangle)/\sqrt2$ and $E_\pm=|\pm\rangle\langle\pm|$, $|\pm\rangle=(|A\rangle\pm|B\rangle)/\sqrt2$. If the environment interaction gives $|A\rangle|e_A\rangle+e^{i\delta}|B\rangle|e_B\rangle$ divided by $\sqrt2$, tracing the normalized environment states yields

$$p_\pm=\tfrac12\big[1\pm\operatorname{Re}(e^{i\delta}\langle e_A|e_B\rangle)\big].\tag{8.23}$$

Unit overlap retains interference; orthogonal environment records remove it from this reduced observable. The global state remains a coherent vector. The charge-compatible preparation and unitary coupling above define a measurement model, not proof that a particular laboratory apparatus can implement it or that gravity causes collapse. D uses the ordinary quantum EFT prescription and requires its own interacting physical Hilbert construction beyond perturbation theory. The Born rule remains an adopted axiom, and decoherence alone does not derive a unique outcome in each run. The separation is consistent with the evidence-gap axiom: a computationally repeated record does not generate probabilities or observations.

# 8.10 Quantitative conditional targets and exclusions

Write all benchmark numbers in a common mass unit $M_s$ at fixed shifted dilaton. The physically useful duality-invariant mass ratio is $\mathcal R_m=e^{2|\rho|}$. If an experiment in the specified sector resolves the first KK and winding masses and their charge assignment (or an invariant unordered pair), then $\ln\mathcal R_m/2$ measures $|\rho|$. With fractional independent errors $\epsilon_K,\epsilon_W\ll1$, the linearized uncertainty away from the ordering ambiguity is $\sigma_\rho\simeq\sqrt{\epsilon_K^2+\epsilon_W^2}/2$. At equality use a confidence interval for the signed log ratio before taking its absolute value; ordinary Gaussian propagation of the absolute value is not valid at its cusp.

| Background or hypothesis | $m_K/M_s$ | $m_W/M_s$ | Radion pole mass |
|---|---:|---:|---|
| B, $R=2\ell_s$ | 0.5 | 2 | neutral |
| B, $R=\ell_s$ | 1 | 1 | neutral |
| S, trial B radius | 1 | 1 | neutral |
| D, neutral EFT at $\rho=0$ | Not defined in D | Not defined in D | $\mu$ at tree level |

A measured ratio inconsistent with unity at the specified uncertainty would exclude the ansatz S for that sector, provided the states are established to be the two unit probes. As an illustrative sensitivity calculation, two independent 1% mass determinations give $\sigma_\rho\simeq0.00707$; a ratio of 1.10 differs from unity by $\log(1.10)/0.01414\simeq6.74$ standard deviations under those assumptions. This is not an observation or an available accelerator proposal. Observing equality would not distinguish S from conventional compactification at that radius.

For D choose a **benchmark parameter**, not a fitted value, $\mu/M_s=10^{-3}$. The conditional tree-level neutral scalar pole is $\alpha' m_\varphi^2=10^{-6}$ in the common fixed unit; the range is $10^3\ell_s$, and the pure-radion contact coefficient is $-16\mu^2\kappa_9^2$. A scalar response measurement at energies comparable to $\mu$ but much smaller than $M_s$ could distinguish the massive from the massless radion if it couples to known probes. A measured pole interval excluding $\mu$ would falsify that parameter point; a strictly massless radion with a sufficiently strong bound would exclude positive $\mu$ above that bound. The whole D family is not falsified by a finite upper bound alone because $\mu$ is continuously tunable. A real test also requires identifying the scalar, specifying other light fields and estimating loop and compactification corrections. Neither B, S nor D supplies the Standard Model, realistic four-dimensional matter, supersymmetry breaking or a measured cosmological constant. No experimental feasibility claim is made for accessing the string-scale tower. These quantities are conditional tree-level targets, not evidence of a new force.

# 8.11 Duality, branes and the nonperturbative boundary

The exact benchmark maps $\rho\to-\rho$, $K=(n,w)\to(w,n)$, $Y_R\to-Y_R$, $\tilde\psi^Y\to-\tilde\psi^Y$. The cocycle changes by a coboundary: with $a(K)=(-1)^{nw}$, the quotient $a(K)a(K')/a(K+K')=(-1)^{nw'+n'w}$ compensates the ratio of the exchanged cocycles. Thus the compact primary product is transported, not just the masses. The fixed shifted dilaton requires $\Phi' =\Phi-\rho$, or $g_s'=g_se^{-\rho}$. Neumann and Dirichlet conditions on the compact direction exchange, as do wrapped and transverse D-brane descriptions in the inherited Type II construction. For example a wrapped D$p$ tension times $2\pi R$ equals the dual D$(p-1)$ tension using $T_p=1/[(2\pi)^p g_s\ell_s^{p+1}]$ and the transformed coupling. The equality uses the same noncompact frame and standard leading protected tension convention. The locus specified by S is invariant on the duality quotient. D is invariant as an Einstein-frame neutral EFT under radius reflection and fixed shifted dilaton; that fact supplies no RR, brane or quantum string completion for D.

The IIA strong-coupling interpretation of B inherits the ordinary M-theory circle $R_{11}=g_s\ell_s$ and $\ell_{11}^3=g_s\ell_s^3$ in conventional units. This is evidence from established Type II/M-theory relations, not a derivation of eleven-dimensional dynamics from witness axioms. A flat circle product is not an asymptotically AdS background, so an AdS/CFT dictionary cannot be assigned without specifying a different background and boundary theory. Neither S nor D has a derived M-theory lift, string field theory or background-independent formulation. In particular the EFT action does not give a worldsheet sewing theory for its new potential. A nonperturbative completion remains open, not an omitted detail of this release.

# 8.12 Gate-by-gate result and relation to Chapters 1–7

| Gate | Exact benchmark B | Ansatz S / effective dynamics D |
|---|---|---|
| Carrier and action | Fixed circle SCFT; dynamical spacetime radion | S restricts trial backgrounds; D has explicit local EFT action |
| BRST, central charge, GSO | Standard critical RNS construction at every constant radius | S names an allowed SCFT; D worldsheet completion open |
| Physical spectrum and positivity | Eq. (8.5), standard no-ghost sector | D linear radion mass derived; full tower and quantum positivity open |
| Interactions and loops | Compact OPE, physical 4-point slice, modular proof | D contact and local tree amplitudes; string sewing and loops open |
| Measurement | Adopted Born rule, explicit reduced-state experiment | No independent measurement law derived |
| Gravity | Derived radion kinetic term and stress | Covariant EFT stress and stability; UV gravity open |
| Phenomenology | Radius-dependent charge spectrum | S trial mass-ratio condition; D tunable scalar pole and contact coefficient |
| Nonperturbative | Inherited duality evidence only | No completion |
| Novelty | Different vacuum of known theory, not novel laws | Additional hypotheses with conditional exclusion targets, not verified physics |

Chapter 1's ansatz now has an explicit realization in B and an explicit effective modification in D; its entire-function amplitude counterexample remains an obstruction to inferring consistency from poles alone. Chapter 2's two-species non-collapse issue is avoided by using an existing modulus instead of an added decoupled carrier. Chapter 3's excluded trial shift is not reinstated; the compactified mass formula is obtained from both chiral constraints. Chapter 4's central-charge condition is passed by B with the unchanged critical central charge. Chapter 5's amplitude bridge is exercised on a physical charge sector, and the compact trace has a provable error bound. Chapter 6's spin and BRST conditions are inherited by B but have not been established for D. Chapter 7's modular obstruction is respected by reciprocal coefficients rather than uniform rescaling. No earlier no-go result is removed or weakened.

# 8.13 References and evidence scope

The reference theory and conventional normalizations are inherited from Chapters 3–7 and their cited sources. Additional reference anchors for the standard benchmark: J. Polchinski, *String Theory*, Vols. 1–2 (Cambridge, 1998); D. Tong, *Lectures on String Theory*, especially circle compactification, https://www.damtp.cam.ac.uk/user/tong/string.html ; T. Buscher, *A symmetry of the string background field equations*, Phys. Lett. B 194 (1987) 59–62; M. B. Green, J. H. Schwarz and E. Witten, *Superstring Theory* (Cambridge, 1987). The free-circle OPE, T-duality, mass formula and radius reduction are standard results; compare the explicit discussion at https://adscft.org/string-ii/15-circle-compactification-tduality/ . The standard four-NS–NS gamma-function amplitude is used with its physical kinematic factor. The ansatz and effective potential (8.18)–(8.19) are trial hypotheses of this book and are not attributed to these references. The general mathematical reconstruction result and executable scope are in Chapter 9.
