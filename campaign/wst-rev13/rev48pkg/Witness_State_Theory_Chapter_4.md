---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 4: Conformal field theory on the worldsheet"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Worldsheet operator witnesses.** Radial quantization, conformal covariance, graded products, BRST descent, boundary sectors, analytic sewing, and exact preservation tests.

**Scope.** Chapters 1–3 supply the foundational witness profiles. The flat critical bosonic string is the reference theory. A transported equation is not a different physical law; an additional law must have its own admissibility and observable tests. All local calculations use ordinary complex area $d^2z=dx\,dy$, $\hbar=1$, mostly-plus target signature and $\alpha\prime>\mathsf Z_{\mathbb R}$. Lecture identifiers are external references. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

**Notation and scope.** Chapter 1, §1.1.3 supplies the normative carrier-indexed neutral vocabulary. $\mathsf Z_X$ is the additive identity in declared carrier $X$; $\mathsf Z_{\mathrm{Op}}$ is the zero map on the declared source, target and grade, $\mathsf Z_V$ the zero vector in the declared state or component space, and $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$ and $\mathsf Z_{\mathrm{Dist}}$ identify their respective field, tensor, form and distribution spaces. Decoded constants and external equation identifiers are not serialized witness tokens. The compatibility theorems and physical hypotheses have distinct evidential status.

# 4.1 CFT and string theory

Lecture locus [1], pp. 98–119. A string history has two locally independent chiral directions; after conformal gauge fixing, the stress constraints are represented by their local operator algebra. The Euclidean surface allows the same algebra to be tested by contours and propagation between cuts. This is not an assertion that target time is Euclidean radius. The Wick rotation, worldsheet clock, target physical clock and computational replay sequence are different witnesses.

## 4.1.1 Witness carrier, arithmetic and the cylinder chart

Define a local operator witness by extending the Chapter 1 object $W=(\mathcal D,x,A,\sim,O,\Pi)$:

$$\begin{aligned}x&=(\Sigma,\mathcal U,\mathcal B,\mathcal H,\Phi,\Gamma,\mathcal N),\\ \mathfrak W&=(W,\widetilde W,\mathcal E).\end{aligned}\tag{4.1}$$

Here $\Sigma$ is the oriented surface with marked points and cuts; $\mathcal U$ the chart and local coordinate atlas; $\mathcal B$ boundary, monodromy and spin or grading data; $\mathcal H$ the matter-ghost carrier with its pairing and domains; $\Phi$ the inserted field or state; $\Gamma$ the contour, integration cycle or ordered sequence; $\mathcal N$ normal ordering, subtraction and normalization. Admissibility $A$ includes the appropriate conformal weight, singularity separation, ghost degree, boundary labels and allowed BRST primitives. The observable may be a residue, a pairing, a cohomology class, a correlator or an integrated amplitude. They are not interchangeable. $\widetilde W$ is a recurrent reconstruction record and $\mathcal E$ the evidential layer, not extra physical degrees of freedom.

| Contract pillar | Operational consequence in CFT |
|---|---|
| Syntax of Evidence | Type fields, operators, test functions, local coordinates, contours and state spaces. |
| Pragmatics of Authority | Test the actual analytic domain, gauge, branch, regulator and operator domain. |
| Semiotics of Replay | Store coefficient extraction, contour deformation, inverse chart, sewing map and pairing. |
| Metaphysics of Non-Collapse | Distinguish neutral value, absent field, vanishing residue, exact class, null vector and unknown coefficient. |

The non-collapse, evidence-gap and layered-verification axioms [C1,C3] are adapted here as mathematical proof obligations. Repetition of an observed coefficient is not a theorem about the OPE; exact agreement of a restricted test is not evidence of equality on every carrier. An explicitly justified quotient is allowed. Software authority and attestation mechanisms are not assumed to be laws of nature.

For integer grades use the signed bijective profile of Chapters 1 and 3: $E_{\mathbb Z}(n)$ is `REF` for the additive identity and otherwise a sign and the unique positive bijective base-$B$ magnitude word. The optional positive address is $1$ for `REF`, $2n$ for positive magnitude $n$, and $2n+1$ for negative magnitude $n$. A shifted coset such as $\mathbb Z+1/2$ has no stationary grade. Its monodromy must be stored separately, rather than inserting a fictitious reference oscillator. A field vacuum is `VAC`, not `REF`. A zero vector is $\mathsf Z_V$, a neutral scalar $\mathsf Z_K$, and a neutral endomorphism $\mathsf Z_{\mathrm{Op}}$. Conventional source labels $L_{\mathsf Z_{\mathbb N}},b_{\mathsf Z_{\mathbb N}},|\mathsf Z_{\mathbb N}\rangle$ and conventional decoded constants appear in bridge formulas in this typed form so their relation to the reference theory is exact. In the witness layer these labels are typed, not digit strings containing an untyped neutral value.

For exact real or complex coefficients use the canonical carrier profile of Chapter 1, with $\widehat u=E_K(u)$ and decoding $D_K$. In a complex profile encode the real and imaginary components separately; the two neutral components specify the complex additive identity, not an absent complex number. Explicitly, if $u=a+ib$, $v=c+id$,

$$\begin{aligned}\widehat u\oplus\widehat v&=E_{\mathbb C}((a+c)+i(b+d)),\\\widehat u\otimes\widehat v&=E_{\mathbb C}((ac-bd)+i(ad+bc)),\\ \widehat{\bar u}&=E_{\mathbb C}(a-ib),\qquad \widehat{u^{-1}}=E_{\mathbb C}((a-ib)/(a^2+b^2)).\end{aligned}\tag{4.2}$$

The inverse requires $a^2+b^2\ne\mathsf Z_{\mathbb R}$. An exact rational is represented by reduced signed numerator and positive denominator. An arbitrary real is not asserted to have a finite word: use the analytic carrier or a specified symbolic or enclosure representation. The positive baseline offset of [C4] works for nonnegative payloads; it is not a globally positive translation of the signed real line. Grassmann multiplication is transported with its original parity signs, not replaced by commutative numeral multiplication. For example $E(\theta_1)\otimes E(\theta_2)=E(\theta_1\theta_2)$ and the sum with the reversed product equals $\widehat{\mathsf Z}_{\Lambda}$; the individual odd generators are occupied elements.

**Proposition 4.1 (analytic transport).** On a declared common domain, transport every operation $F$ by $\widehat F=E_{\rm out}\circ F\circ(D_1,\ldots,D_k)$. Then its evaluation commutes with decoding, including differentiation, composition, distributions on transported tests and integration whenever the decoded operation exists.

*Proof.* The cancellation $D E=I$ at every internal vertex of an expression tree establishes the algebraic assertion. For limits equip the transported carrier with the topology making $E$ a homeomorphism. For distributions, transport both the functional and its test space, using the decoded linear pairing; this preserves its action on each test. For analytic differentiation use $E(\partial D\widehat f)$, not differentiation of a numeral string. Thus analyticity and the residue integral are inherited, not properties of the digit alphabet. This also proves that the transported anomaly equals the encoding of the ordinary anomaly. $\square$

Fix a fiducial metric. Its combined diffeomorphism and Weyl variation gives $(\mathcal L_\xi\hat g)_{ab}+2\omega\hat g_{ab}=\mathsf Z_{\mathrm{Ten}}$ and $\omega=-\nabla\cdot\xi/2$. The trace-free equation in flat null coordinates is $\partial_-\xi^+=\partial_+\xi^-=\mathsf Z_{\mathbb R}$. Local vector fields need not extend globally on the surface; the choice of global conformal Killing fields belongs to the gauge-volume calculation. With $\tau=-it$, set $w=t+i\sigma$, $\bar w=t-i\sigma$. Then $z=e^w$, $\bar z=e^{\bar w}$ maps the cylinder of circumference $2\pi$ to $\mathbb C^\times$; the omitted points are its two limiting ends, not missing spatial states. On a patch the analytic logarithm recovers $w$ modulo $2\pi i$. A strip of width $\pi$ maps to the upper half-plane. Its distinct edges are the positive and negative real rays, so boundary conditions at each ray matter. At fixed $t$ the cut is a circle or semicircle respectively.

$$ S_X=\frac1{\pi\alpha'}\int d^2z\,\partial X\cdot\bar\partial X,\qquad S_{gh}=\frac1\pi\int d^2z\,(b\bar\partial c+\bar b\partial\bar c).\tag{4.3}$$

Here $\partial=(\partial_x-i\partial_y)/2$. The factor in the measure is fixed throughout. The free equations are $\partial\bar\partial X=\bar\partial b=\bar\partial c=\mathsf Z_{\mathrm{Fld}}$ and their barred counterparts. Lorentzian target contractions in the Euclidean calculation require the usual continuation for the timelike coordinate. A primary has pullback $\phi_w(w)=(f'(w))^h\phi_z(f(w))$ and independent barred factor. A branch of the weight power is needed where it is fractional. For $f=e^w$ the factor is $z^h$; a periodic cylinder field gives integral modes, or shifted ones if its monodromy is declared.

**Exercise 4.1.1 (both mode transforms).** For a chiral field of weight $h$,

$$\phi(z)=\sum_{n\in\mathcal L}\phi_n z^{-n-h},\qquad \phi_m=\oint\frac{dz}{2\pi i}z^{m+h-1}\phi(z).\tag{4.4}$$

The product has exponent $m-n-1$, so the residue is $\delta_{mn}$ on a compatible lattice and contour. Conversely apply Cauchy's formula on an annulus and expand the outer and inner kernels geometrically; their difference gives the Laurent expansion of $z^h\phi$. For operator-valued fields the argument is on matrix elements with other insertions outside the annulus. For $j,b,c$ the weights are $1,2,-1$ respectively; their indices are signed mode grades, not array addresses. On a twisted sector choose the cover on which the coefficient test is single valued.

**Exercises 4.1.2–4.1.3 (vector and primary brackets).** Write $\ell_n=-z^{n+1}\partial$. Expanding $[f\partial,g\partial]$ cancels the second derivatives and leaves $(fg'-gf')\partial$, hence $[\ell_m,\ell_n]=(m-n)\ell_{m+n}$. On weight $h$ functions define $D_f=f\partial+hf'$. The same calculation gives $[D_f,D_g]=D_{fg'-gf'}$, because the remaining multiplication term is $h(fg''-gf'')$. A passive change of components is $\delta_f=-D_f$, while the quantum charge acts as $+D_f$. A local finite flow obeys $\partial_s f_s(z)=\epsilon(f_s(z))$, $f_{s=\mathsf Z_{\mathbb R}}(z)=z$ and $\partial_s\log f'_s=\epsilon'(f_s)$. These integrate the derivative and weight terms. The flow is used only while the chart and branch remain regular.

## 4.1.2 Radial ordering, residues and the contour witness

For homogeneous fields $A,B$ with parity $a,b$, respectively, radial ordering is $A(z)B(w)$ for $|z|>|w|$ and $(-1)^{ab}B(w)A(z)$ in the reverse annulus. Equal radius is a distributional limit, not an arbitrary product. Let $Q_f=\oint dz\, f(z)A(z)/(2\pi i)$. Subtract two positively oriented circles, one outside and one inside $w$. If the swept annulus contains no other pole or cut, the difference is the positive circle about $w$:

$$[Q_f,B(w)]_{\rm gr}=\operatorname{Res}_{z=w}f(z)A(z)B(w).\tag{4.5}$$

A contour witness stores winding numbers around singularities, orientation, analytic branch, the allowed deformation and the tested field. If an additional pole crosses the contour, its residue is an additional term. If a branch cut crosses, the discontinuity across the cut is required; a formal Laurent coefficient cannot certify its absence. The encoded residue is $E_{\mathbb C}(\operatorname{Res} D\widehat F)$ on the appropriate matrix element. An omitted input field and a computed neutral residue are different states of evidence.

## 4.1.3 Stress tensor and the Ward action

Variation with respect to the metric before gauge fixing produces the stress tensor. Its conservation and tracelessness on a flat patch give $\bar\partial T=\partial\bar T=\mathsf Z_{\mathrm{Fld}}$ off insertions. This local statement does not remove the curved-metric Weyl anomaly. Define $Q_\epsilon=\oint dz\,\epsilon T/(2\pi i)$. A primary of weight $h$ obeys

$$ T(z)\phi(w)\sim \frac{h\phi(w)}{(z-w)^2}+\frac{\partial\phi(w)}{z-w}.\tag{4.6}$$

The tests $\epsilon=1,z-w$ reproduce translation and scaling; higher powers test additional poles. A nonprimary can carry higher poles. In a vacuum correlator, deforming the contour to all marked insertions gives the sum of these differential actions. At infinity the state and outgoing coordinate prescribe any extra contour contribution. An equality of two integrated Ward expressions holds only after accounting for every crossed insertion.

## 4.1.4 Operator products, central pole and non-collapse

A local OPE in a radial domain expands $A(z)B(w)$ into fields $C(w)$ and descendants with powers $h_C-h_A-h_B$, together with barred powers for bulk fields. The leading coefficient is additional dynamical data, not determined by the exponents. A witness must contain the full chosen channel and its convergence or formal interpretation. Normal ordering is a declared subtraction, not setting a divergent product equal to the neutral value.

**Exercise 4.1.4.** In the stress OPE the identity term has fourth-order pole with coefficient $c/2$. Translation fixes the coefficient of $\partial T$ to one; dilation fixes that of $T$ to two. Exchanging the two tensors and expanding at the other point excludes an independent third pole, as the identity derivative vanishes. Therefore

$$T(z)T(w)\sim\frac{c/2}{(z-w)^4}+\frac{2T(w)}{(z-w)^2}+\frac{\partial T(w)}{z-w}.\tag{4.7}$$

A test of degree three detects the central coefficient even though the translation and scaling tests do not. The symbol $c$ here is the central charge; $c(z)$ below is an odd ghost. These are distinct canonical objects. Encoding the central term gives $E(c/2)$, not a new coefficient obtained by adding the baseline to each term without transporting multiplication.

## 4.1.5 Virasoro algebra, Schwarzian and recurrence

**Exercises 4.1.5–4.1.7.** Define $L_n=\oint dz\, z^{n+1}T(z)/(2\pi i)$. The inner contour of the double product gives $w^{m+1}\partial T+2(m+1)w^mT+c(m+1)m(m-1)w^{m-2}/12$. Integrate the derivative by parts against $w^{n+1}$. This yields

$$[L_m,L_n]=(m-n)L_{m+n}+\frac{c}{12}(m^3-m)\delta_{m+n,\mathsf Z_{\mathbb Z}}\,I.\tag{4.8}$$

The barred copy commutes on the tensor product. In encoded form the central term is present only if $E(m+n)=\mathrm{REF}$; its coefficient can then be neutral or nonneutral. The mode bracket with a primary is $[L_m,\phi_n]=((h-1)m-n)\phi_{m+n}$ by expanding $z^m(z\partial+h(m+1))\phi$. The lattice must be stable under integer shifts. The stress variation from the cubic test is $[Q_\epsilon,T]=\epsilon\partial T+2\epsilon'T+c\epsilon'''/12$. The finite transformation is

$$T_w(w)=(f')^2 T_z(f(w))+\frac c{12}\{f,w\},\quad \{f,w\}=\frac{f'''}{f'}-\frac32\left(\frac{f''}{f'}\right)^2.\tag{4.9}$$

**Proposition 4.2 (compositional chart witness).** If the derivatives of regular maps $f,g$ are nonzero, the Schwarzian satisfies $\{f\circ g,w\}=(g')^2\{f,g(w)\}+\{g,w\}$. Consequently the affine stress transformation composes exactly with the pullback on its overlap.

*Proof.* Write $u_f=f''/f'$, so $\{f,w\}=u'_f-u_f^2/2$. The logarithmic derivative for a composition is $(u_f\circ g)g'+u_g$. Differentiate and subtract its square divided by two. The cross term cancels since $g''=g'u_g$, leaving the stated formula. The inverse follows by taking the composition to be the identity. This is an example of a MathBridgeRecord [C2]: source and target charts, map, inverse, nonvanishing derivatives, branch and preserved Ward identities are recorded. A missing derivative is a failed chart witness, not a central-charge measurement. $\square$

For $f=e^w$, the Schwarzian is $-1/2$; hence $T_{\rm cyl}=z^2T(z)-c/24$. The cylinder generator is $H_{\rm cyl}=L_{\mathsf Z_{\mathbb N}}+\bar L_{\mathsf Z_{\mathbb N}}-(c+\bar c)/24$ with circumference $2\pi$. This shift is a physical normalization of the Euclidean transfer generator; replacing it with an array baseline would be erroneous. For a radial annulus of modulus $s=\log(r_2/r_1)$ the transfer operator is $U(s)=e^{-sH_{\rm cyl}}$ when defined. The product of successive annuli adds their moduli. On a spectral subspace of finite energies the inverse exists algebraically, but on the full Hilbert space it can be unbounded. A forward replay certificate is not a proof of backward stability. Radial evolution is Euclidean, not real-time unitarity.

## 4.1.6 Global maps of the sphere

Under $\zeta=1/z$ a vector $\epsilon(z)\partial_z$ becomes $-\zeta^2\epsilon(1/\zeta)\partial_\zeta$. Holomorphy at both ends restricts $\epsilon$ to polynomials of degree at most two. Their modes $L_{-1},L_{\mathsf Z_{\mathbb N}},L_1$ have neutral central polynomial. The group is $PSL(2,\mathbb C)$, acting by $f(z)=(az+b)/(cz+d)$ with $ad-bc=1$ modulo overall sign. Its Schwarzian vanishes. The global generators do not diagnose the full anomaly. To fix distinct $z_1,z_2,z_3$ to $\infty,1,\mathsf Z_{\mathbb C}$ use $f(z)=(z-z_3)(z_2-z_1)/[(z-z_1)(z_2-z_3)]$. If points coincide the frame fails; the ghost determinant detects the failure. Its rank is not restored by renaming the punctures.

## 4.1.7 Radial states, BPZ and coordinate changes

An empty incoming disk prepares the plane vacuum `VAC`, conventionally $|\mathsf Z_{\mathbb N}\rangle$. Regularity gives $L_n|\mathsf Z_{\mathbb N}\rangle=\mathsf Z_V$ and $b_n|\mathsf Z_{\mathbb N}\rangle=\mathsf Z_V$ for $n\ge-1$, $c_n|\mathsf Z_{\mathbb N}\rangle=\mathsf Z_V$ for $n\ge2$. These are equations about operators acting on a nonzero reference state. A momentum ket in the noncompact theory is a distribution; wave packets are a separate carrier. For $\phi$ in the untwisted vacuum sector, $|\phi\rangle=\phi(\mathsf Z_{\mathbb C})|\mathsf Z_{\mathbb N}\rangle=\phi_{-h}|\mathsf Z_{\mathbb N}\rangle$ where the mode convention permits it. Translation gives $\phi(z)|\mathsf Z_{\mathbb N}\rangle=e^{zL_{-1}}|\phi\rangle$ with the barred analogue. A general state-operator map has its own sector, local coordinates and domain; for boundary-changing fields the incoming semicircle carries the appropriate open sector.

**Exercise 4.1.8.** Choose BPZ inversion $I(z)=-1/z$, with derivative $z^{-2}$. For integer weight, substitute in the contour and reverse its orientation; the coefficient transforms as

$$\operatorname{bpz}(\phi_n)=(-1)^{n+h}\phi_{-n}.\tag{4.10}$$

For fractional powers retain the lift. Thus $\operatorname{bpz}(L_n)=(-1)^nL_{-n}$, $\operatorname{bpz}(b_n)=(-1)^nb_{-n}$ and $\operatorname{bpz}(c_n)=(-1)^{n-1}c_{-n}$. The map is a graded anti-operation with signs on products. BPZ is bilinear and not the antilinear Hermitian adjoint. The latter in the standard real radial representation sends $L_n^\dagger=L_{-n}$. The pairing obtained by an outgoing insertion uses its transported coordinate and normalization, not a bare limit at infinity. E.g. for a primary, $z^{2h}\bar z^{2\bar h}\phi(z,\bar z)$ gives the usual limit up to the chosen inversion phase. No positivity follows from BPZ signs.

For the active charge convention $U_f\phi(z)U_f^{-1}=(f')^h\phi(f(z))$. In a coordinate transition the inverse chart determines the inverse component map. Even a map fixing the puncture changes descendants; see Section 4.5.4. The exact representation relation includes the central lift for transformations generated by the stress tensor.

## 4.1.8 Descendants, Gram witnesses and null quotients

**Exercise 4.1.9.** Insert a primary at the origin and apply (4.6). Its only nonneutral positive-index test would require a pole of order above two. Thus $L_n|h\rangle=\mathsf Z_V$ for $n> \mathsf Z_{\mathbb Z}$, $L_{\mathsf Z_{\mathbb N}}|h\rangle=h|h\rangle$. The lowering modes raise the grade by $n$ for $L_{-n}$. Ordered products form the PBW spanning list of a Verma module; relations can lower the dimension of its irreducible quotient. At level two, with contravariant normalization $\langle h|h\rangle=1$, the basis $(L_{-2}|h\rangle,L_{-1}^2|h\rangle)$ has matrix

$$G_2=\begin{pmatrix}4h+c/2&6h\\6h&4h(2h+1)\end{pmatrix}.\tag{4.11}$$

The diagonal entries follow from $[L_2,L_{-2}]$ and $[L_1,L_{-1}]$ twice; the off-diagonal follows from $[L_2,L_{-1}]=3L_1$. An isotropic vector in an indefinite pairing may not belong to its radical. Only after checking its pairing with every basis vector, and the invariant submodule or actual gauge relation, may one quotient a null direction. The encoded Gram matrix must decode entrywise to (4.11); an additive-identity determinant indicates degeneracy, not an empty module.

## 4.1.9 Plane correlation functions

The vacuum one-point function is constant by translation; a nonneutral constant requires both weights neutral. For two primaries translation and dilation yield $G_{12}z_{12}^{-h_1-h_2}$ in a chiral factor. The special conformal equation at $z_2=\mathsf Z_{\mathbb C}$ gives $(h_1-h_2)G_{12}=\mathsf Z_{\mathbb R}$. Equal weights permit a pairing matrix; they do not fix it. The independent barred equations give the full two-point function.

**Exercise 4.1.10.** With $z_{ij}=z_i-z_j$ the three-point chiral factor is

$$G_3=\frac{C_{123}}{z_{12}^{h_1+h_2-h_3}z_{13}^{h_1+h_3-h_2}z_{23}^{h_2+h_3-h_1}}.\tag{4.12}$$

The three exponents solve the linear equations that the sum of powers incident at each point equals twice its weight. This is obtained by the derivative factors of the fractional linear transformation. The barred factor is analogous; sector multiplicities may couple the coefficients. Four distinct points leave the cross ratio $\chi=z_{12}z_{34}/(z_{13}z_{24})$, so the global Ward identities alone leave an arbitrary function of $\chi,\bar\chi$. Crossing and single-valuedness are extra requirements. Equality of three numerical conformal weights is neither equality of OPE coefficients nor equivalence of theories.

# 4.2 Closed-string CFT

Lecture locus [1], pp. 119–134. The free matter sector and the odd ghost sector are separate graded factors. They share the geometry, but their anomaly contributions and pairings have distinct witnesses.

## 4.2.1 Matter theory: Green functions, modes and Wick products

Integration by parts in (4.3) gives inverse propagator $-2\partial\bar\partial/(\pi\alpha')$. In the ordinary area convention $\bar\partial(1/z)=\pi\delta^{(2)}(z)$, so $\partial\bar\partial\log|z|^2=\pi\delta^{(2)}(z)$. For the oscillator covariance,

$$\langle X^\mu(z,\bar z)X^\nu(w,\bar w)\rangle_{\rm osc}=-\frac{\alpha'}2\eta^{\mu\nu}\log|z-w|^2.\tag{4.13}$$

The additive harmonic part is determined by infrared and boundary conditions. Its value must not be confused with the constant target coordinate that supplies the momentum delta. For a flat noncompact nonwinding direction set $j^\mu=i\sqrt{2/\alpha'}\,\partial X^\mu$ and $\alpha_{\mathsf Z_{\mathbb N}}^\mu=\tilde\alpha_{\mathsf Z_{\mathbb N}}^\mu=\frac{\sqrt{\alpha'}}{\sqrt{2}}\,p^\mu$. Integrating the current gives

$$X^\mu=x^\mu-\frac{i\alpha'}2p^\mu\log|z|^2+i\sqrt{\frac{\alpha'}2}\sum_{n\ne \mathsf Z_{\mathbb Z}}\frac{\alpha_n^\mu z^{-n}+\tilde\alpha_n^\mu\bar z^{-n}}n.\tag{4.14}$$

The stationary data are separated because division by the neutral grade is undefined; the current itself includes the stationary oscillator. Winding changes the two chiral logarithms (Chapter 7). The commutator with $x$ fixes momentum translation. Differentiate the Green function to obtain

$$j^\mu(z)j^\nu(w)\sim\frac{\eta^{\mu\nu}}{(z-w)^2},\qquad j^\mu(z)X^\nu(w,\bar w)\sim\frac{-i\sqrt{\alpha'/2}\eta^{\mu\nu}}{z-w}.\tag{4.15}$$

**Exercise 4.2.1.** In the current-current OPE a candidate double pole $A\eta^{\mu\nu}/(z-w)^2$ contributes $Am\eta^{\mu\nu}\delta_{m+n,\mathsf Z_{\mathbb Z}}$ by the mode contour, and a candidate simple-pole field contributes its mode $B_{m+n}^{\mu\nu}$. The free oscillator algebra fixes $A=1$, $B=\mathsf Z_{\mathrm{Fld}}$. Independently, the oscillator contraction $\sum_{r> \mathsf Z_{\mathbb Z}}rz^{-r-1}w^{r-1}=1/(z-w)^2$ on the outer annulus proves the singular part. For $T_X=\tfrac12:j\cdot j:$, one contraction in $T_Xj$ gives $j(z)/(z-w)^2$ and Taylor expansion gives weight one. Two contractions in $T_XT_X$ give $D/(2(z-w)^4)$; the four single contractions give $2T_X/(z-w)^2+\partial T_X/(z-w)$. Here $D=\operatorname{tr}(\eta^{-1}\eta)$ includes the timelike boson positively. Thus $c_X=D$. A negative Lorentz norm does not count as a negative central-charge contribution.

## 4.2.1.2 Plane waves, mass levels and polarization

Set $V_p=:e^{ip\cdot X}:$, $k=\sqrt{\alpha'/2}\,p$. A current contracted with each power of the exponential sums to $j^\mu(z)V_p(w)\sim k^\mu V_p/(z-w)$. It shifts the momentum label by $p$ via the stationary commutator with $e^{ipx}$. The label is not an expectation value of an off-shell wave packet.

**Exercise 4.2.2.** Two contractions of $T_X$ with the exponential give $k^2V_p/(2t^2)$, $t=z-w$, and the single contraction gives $:k\cdot j V_p:/t=\partial V_p/t$. Hence $h=\bar h=\alpha'p^2/4$. An integrated closed ground vertex has weights $(1,1)$, giving $M^2=-4/\alpha'$. A generic level $(N,\bar N)$ requires both weights one, so $N=\bar N$ in the nonwinding flat sector and $\alpha'M^2=4(N-1)$.

**Exercise 4.2.3.** Put $U^\mu=:j^\mu V_p:$. The contraction of one current with $j^\mu$ and the other with $V_p$ gives the third pole. Other contractions yield

$$T_X(z)U^\mu(w)\sim\frac{k^\mu V_p}{t^3}+\frac{(1+k^2/2)U^\mu}{t^2}+\frac{\partial U^\mu}{t}.\tag{4.16}$$

For $E_{\mu\nu}:j^\mu\bar j^\nu V_p:$ the two independent third poles enforce $p^\mu E_{\mu\nu}=E_{\mu\nu}p^\nu=\mathsf Z_V$, and weight one requires $p^2=\mathsf Z_{\mathbb R}$. At nonzero null $p$ the longitudinal shifts $E\mapsto E+p\otimes a+b\otimes p$, $p\cdot a=p\cdot b=\mathsf Z_{\mathbb R}$, are gauge representatives; the explicit primitives are in Section 4.6.2. The transverse tensor has $(D-2)^2$ components before irreducible decomposition, with symmetric traceless part $(D-2)(D-1)/2-1$, antisymmetric part $(D-2)(D-3)/2$ and a trace scalar. For $D=26$ these are 299, 276 and 1. At neutral momentum the rank changes and the generic quotient cannot be used. A nonzero null momentum, a neutral vector, a vanishing contraction and an exact polarization are four distinct witness claims.

## 4.2.1.3 Gaussian correlations and charged currents

Write $X=x+X_{\rm osc}$. The constant integral produces $(2\pi)^D\delta^{(D)}(\sum p_i)$ in the Fourier convention used here. Each pair of exponentials contributes $-p_i\cdot p_j\langle X_iX_j\rangle_{\rm osc}$ to the exponential. Summing the Wick combinatorial coefficients gives

$$\left\langle\prod_iV_{p_i}(z_i,\bar z_i)\right\rangle=(2\pi)^D\delta^{(D)}\!\left(\sum_i p_i\right)\prod_{i<j}|z_i-z_j|^{\alpha'p_i\cdot p_j}.\tag{4.17}$$

Here the delta is a distribution on momentum tests; it is not the neutral scalar on the shell. In one chiral factor the exponent is $\alpha'p_i\cdot p_j/2$. A single additional current at $u$ multiplies by $\sum_i k_i^\mu/(u-z_i)$. Two currents add their direct covariance $\eta^{\mu\nu}/(u-v)^2$ to the product of the two single factors. With no exponentials an odd number of currents has vanishing vacuum expectation; four currents give the three distinct pairings. A Ward contour of the current gives $\sum k_i$ on the support of the delta. The Fourier integral fixes the normalization which this selection rule does not. For $p_2=-p_1$ the power is $-\alpha'p_1^2=-4h$, checking (4.12) for two points. Descendant insertions require subtraction of their own direct Wick contractions before coincidence, not subtraction of interactions with all other vertices.

## 4.2.2 Ghost CFT

The kinetic inverse of the odd action gives $b(z)c(w)\sim c(z)b(w)\sim 1/t$, while $bb$ and $cc$ are regular. The modes have $\{b_m,c_n\}=\delta_{m+n,\mathsf Z_{\mathbb Z}}$; the other two anticommutators are neutral. Signs in Wick contractions are fixed by the displayed odd order. The encoded parity record is retained under all bridges. For weights $(\lambda,1-\lambda)$,

$$T_\lambda=-\lambda:b\partial c:-(\lambda-1):(\partial b)c:.\tag{4.18}$$

**Exercise 4.2.4.** In $T_\lambda(z)b(w)$ contract the differentiated $c$ to obtain $-1/t^2$, and the undifferentiated $c$ to obtain $1/t$. Including coefficients and Taylor terms gives $\lambda b/t^2+\partial b/t$. In the product with $c(w)$ the first contraction crosses the second odd field; the sign gives $(1-\lambda)c/t^2+\partial c/t$. At $\lambda=2$ these are weights $2,-1$.

**Exercise 4.2.5.** Let $A=:b\partial c:$ and $B=:(\partial b)c:$. The double-pair coefficients of $AA,AB,BA,BB$ are $-1,-2,-2,-1$ respectively, all multiplying $t^{-4}$. For example the two cross contractions of $AA$ give $1/t^2$ and $-1/t^2$, with positive Wick pairing sign, hence $-1/t^4$. The mixed derivative in $AB$ gives $-2/t^3$ paired with $1/t$. With the coefficients in (4.18),

$$\frac{c_\lambda}{2}=-\lambda^2-4\lambda(\lambda-1)-(\lambda-1)^2,\qquad c_\lambda=1-3(2\lambda-1)^2.\tag{4.19}$$

Single contractions give the translation and weight-two Ward terms; explicitly the third poles on $A,B$ have coefficients $2(1-\lambda):bc:$ and $2\lambda:bc:$, canceling in $T_\lambda T_\lambda$. Thus $c_{gh}=-26$ at $\lambda=2$. The anomaly cancellation certificate is the transported sum $\widehat D\oplus E(-26)=\widehat{\mathsf Z}_{\mathbb Z}$, equivalent to $D=26$ in this matter model. Each separate tensor still has a nonneutral anomaly coefficient.

## 4.2.2.2 Ghost charge, primaries and pairing

The current $j_{gh}=-:bc:$ has charge $+1$ on $c$ and $-1$ on $b$. Its stress OPE is $(1-2\lambda)/t^3+j_{gh}/t^2+\partial j_{gh}/t$. The cubic term follows from the double contractions of $A,B$ with the current. Thus the ghost measure is anomalous even though the current has local weight one. The plane operators $1,c,c\partial c,\tfrac12c\partial c\partial^2c$ have $(h,gh)=(\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb Z}),(-1,1),(-1,2),(\mathsf Z_{\mathbb R},3)$. Differentiating the primary ghost OPE and using the repeated odd factor's square eliminates the extra poles in these composites. Their states at the origin are $|\mathsf Z_{\mathbb N}\rangle,c_1|\mathsf Z_{\mathbb N}\rangle,c_1c_{\mathsf Z_{\mathbb N}}|\mathsf Z_{\mathbb N}\rangle,c_1c_{\mathsf Z_{\mathbb N}}c_{-1}|\mathsf Z_{\mathbb N}\rangle$. In particular ghost degree and stationary mode index are different types.

**Exercise 4.2.6.** On the sphere the three holomorphic conformal Killing coefficients are $1,z,z^2$; the closed unpunctured sphere has no holomorphic quadratic differentials. In the convention $\langle c_{-1}c_{\mathsf Z_{\mathbb N}}c_1\rangle=1$, evaluation at three positions gives a determinant of rows $(z_i^2,z_i,1)$:

$$\langle c(z_1)c(z_2)c(z_3)\rangle=z_{12}z_{13}z_{23}.\tag{4.20}$$

The Vandermonde is nonneutral exactly at distinct finite positions. The barred factor has its own saturation test, not a share of one aggregate ghost count. On surfaces with moduli or other boundary conditions the selection rule must be changed using the actual ghost carrier. Repeated positions cause the determinant to vanish even when the number of written insertions is three.

## 4.2.3 BRST current, nilpotency and descent

Take the plane normal-ordered current and contour charge

$$j_B=:cT_X:+:bc\partial c:+\frac32\partial^2c,\qquad Q=\oint\frac{dz}{2\pi i}j_B(z).\tag{4.21}$$

The improvement is a derivative, hence contributes no residue on the closed single-valued contour, but is not a neutral local operator. In $T^{tot}(z)j_B(w)$ the fourth pole from matter is $c_Xc/(2t^4)$. In the ghost contribution the cubic gives $-4c/t^4+3\partial c/t^3$; the improved derivative gives $-9c/t^4-3\partial c/t^3$. The third poles cancel and the fourth vanishes at $c_X=26$. The rest are the weight-one Ward terms. The $j_B b$ residue is $T_X-:b\partial c:-\partial(:bc:)=T_X+T_{gh}$. The improvement contributes a third pole with $b$ and no residue. The two chiral charges anticommute on the graded tensor product.

**Exercises 4.2.7–4.2.8.** Let $s=[Q,\cdot]_{gr}$. The matter contraction gives $sX^\mu=c\partial X^\mu+\bar c\bar\partial X^\mu$ for the total charge. Moving the external $c$ through two odd factors in the cubic produces $sc=c\partial c$; at the origin $Qc_1|\mathsf Z_{\mathbb N}\rangle=c_1c_{\mathsf Z_{\mathbb N}}|\mathsf Z_{\mathbb N}\rangle$. Apply the odd product rule: $s(c\partial c)=(c\partial c)\partial c-c\partial(c\partial c)=\mathsf Z_{\mathrm{Fld}}$, using $c^2=(\partial c)^2=\mathsf Z_{\mathrm{Fld}}$ in these local composites.

**Exercise 4.2.9.** By graded Jacobi, using $\{Q,b_m\}=L_m^{tot}$ and the Virasoro bracket,

$$\{[Q^2,b_m],b_n\}=\{Q,[L_m^{tot},b_n]\}-[L_m^{tot},L_n^{tot}]=-\frac{c_X-26}{12}(m^3-m)\delta_{m+n,\mathsf Z_{\mathbb Z}}I.\tag{4.22}$$

The noncentral pieces cancel. The ghost square commutes with the matter modes after the Witt terms cancel and its adjoint action on $c$ is neutral. In the free irreducible oscillator carrier at fixed momentum, comparison against all $b,c$ modes determines the remaining quadratic ghost operator; the difference would be ghost-scalar of ghost degree two, hence absent. Explicit local verification is given in Section 4.6.3. In plane normalization,

$$Q^2=\frac{c_X-26}{24}\oint\frac{dz}{2\pi i}(\partial^3c)c=\frac{c_X-26}{12}\sum_{m> \mathsf Z_{\mathbb Z}}(m^3-m)c_{-m}c_m.\tag{4.23}$$

The contour derivative is $\partial^3c=\sum_n-(n^3-n)c_nz^{-n-2}$; the $\pm m$ terms combine with the odd sign. At $m=2$ the coefficient is $(c_X-26)/2$. Test with $b_2,b_{-2}$ in the written order to get the negative sign of (4.22). The integrated charge is nilpotent at criticality. This is not regularity of the local $j_Bj_B$ product. Nor can the three global modes detect the anomaly. In transported algebra, $\widehat Q\circ\widehat Q=\widehat{\mathsf Z}_{\mathrm{Op}}$ exactly when the operator identity holds on the declared domain.

**Exercise 4.2.10.** Contract $j_B$ with $j_{gh}=-:bc:$ using the odd Wick signs. Single contractions give $-:cT_X:-:bc\partial c:$ in the residue. The cubic double contractions yield $-\partial c(z)/t^2-c(z)/t^3$; Taylor expansion gives $-\partial^2c-\partial^2c/2$. The explicit improvement contributes only a third pole at $w$ and no residue. Thus $[Q,j_{gh}]=-j_B$ in this improvement convention. Integrating yields $[N_{gh},Q]=Q$. The local equality and integrated grading are separate tests; another derivative improvement can change the former without changing the charge.

**Exercise 4.2.11.** For a matter primary $V_h$, $sV_h=c\partial V_h+h\partial c\,V_h$. The odd rule gives

$$s(cV_h)=(1-h)c\partial c\,V_h,\qquad sV_1=\partial(cV_1).\tag{4.24}$$

On the boundary $s\int_a^b dx\,V_1=(cV_1)(b)-(cV_1)(a)$; for a bulk $(1,1)$ field, $sV_{1,1}=\partial(cV_{1,1})+\bar\partial(\bar c V_{1,1})$. Integration uses Stokes including deleted puncture disks and actual boundary edges. If a collision contribution survives, the local descent identity still holds but it does not establish decoupling of the integrated amplitude.

The unintegrated closed representative $c\bar cV_{1,1}$ has weights $(\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$ and ghost bidegree $(1,1)$. The integrated matter vertex is a two-form density. For $V=:U\bar Ue^{ipX}:$ weights require $h_U+\alpha'p^2/4=\bar h_U+\alpha'p^2/4=1$, plus vanishing higher poles. The physical cohomology uses the correct relative or semirelative carrier, including level matching for the closed string. A list of closed local operators is not a computation of all exceptional-momentum classes.

# 4.3 Open-string CFT

Lecture locus [1], pp. 134–153. The open-string carrier is not the closed string with its right-moving degrees simply erased. Boundary conditions identify the chiral currents in a prescribed way and select a boundary-sector space on a semicircle. We must preserve that identification, its geometry, and the orientation of every ordered product.

## 4.3.1 Boundary conformal symmetry and doubling

For $w=t+i\sigma$, $\mathsf Z_{\mathbb R}<\sigma<\pi$, the chart $z=e^w$ maps the strip into $\mathbb H$. Its fixed-time segment becomes a semicircle. If the edges are labelled $A,B$, the origin is a changing insertion and the cut carries the $AB$ sector. A residual chart must preserve the real boundary; in a compatible local chart the derivative coefficients there are real. For a real fractional linear map,

$$\operatorname{Im}\frac{az+b}{cz+d}=\frac{(ad-bc)\operatorname{Im}z}{|cz+d|^2}.\tag{4.25}$$

Hence positive determinant preserves the upper half-plane and its orientation. Normalize it to one and quotient the common sign to obtain $PSL(2,\mathbb R)$. This group preserves cyclic order. An orientation-reversing map is not an admissible gauge transformation for an oriented ordered disk amplitude without a separate equivalence rule.

The real-boundary stress flux is proportional to $T-\bar T$, so conformality requires $T(x)=\bar T(x)$. The doubled chiral stress extends across the real line at points where the boundary condition is uniform. In the closed channel on $|z|=1$, equate $z^2T(z)$ to $\bar z^2\bar T(\bar z)$ and extract Fourier coefficients. This gives $(L_n-\bar L_{-n})|B\rangle=\mathsf Z_V$. It is a condition on a boundary state, not a global identity on the unrestricted closed Hilbert space.

## 4.3.1.1 Reflection and boundary Ward identity

Let $\Omega_B$ be the gluing map on chiral factors. A right field at $\bar z$ becomes its holomorphic reflected field at $z^*=\bar z$ below the line, with $\Omega_B$ acting on its field indices. Along a segment with no insertion, the opposite orientations on the two sides cancel because the boundary values match. Thus a contour in the doubled chart tests both members of a bulk primary:

$$\delta^{\rm charge}_\epsilon\Phi=\left(\epsilon(z)\partial_z+h\epsilon'(z)+\epsilon(z^*)\partial_{z^*}+\bar h\epsilon'(z^*)\right)\Phi.\tag{4.26}$$

At an actual boundary insertion one full doubled contour tests its single weight. A sweep across a boundary-condition-changing field is different: $\Omega_B$ can jump and a monodromy contribution is required. The reflected coordinate is not a second physical bulk point. A doubling bridge is an equality of correlators with specified gluing, not an isomorphism between every closed state and an open state.

## 4.3.2 Matter with a boundary

For a flat parallel brane let $P_N,P_D$ project onto its tangent and normal spaces, $P_N+P_D=I$, $P_NP_D=\mathsf Z_{\mathrm{Op}}$, and set $R=P_N-P_D$. The metric is preserved by $R$, so $R^2=I$, $R^T\eta R=\eta$ and $R$ is self-adjoint for the target metric. Neumann variation imposes $\partial_n X_N=\mathsf Z_V$ and Dirichlet variation fixes $X_D=y_D$, so allowed $\delta X_D$ is neutral. These are different boundary admissibility conditions, not an equality of all derivatives. The current gluing is $j(x)=R\bar j(x)$. In terms of one doubled boson $Y$,

$$X(z,\bar z)=Y(z)+RY(\bar z)+y_D.\tag{4.27}$$

The N constant coordinate supplies the dynamical center; the D constant cancels between the two chiral terms and the specified location remains. Current gluing alone cannot reconstruct a missing constant location. In general a bulk polarization $E_{ij}U_i\bar U_j$ becomes $E_{ij}U_i(z)(\Omega_B)_j{}^kU_k(\bar z)$ in a compatible basis. All matrix coefficients and the allowed sector sum must remain. A trace of $R$ alone cannot distinguish two branes with the same number of Neumann directions but different orientations.

## 4.3.2.1 Image Green function and mixed derivatives

Translation on the real line forces a uniform-boundary one-point function to depend only on $y=\operatorname{Im}z$; scaling fixes $(2y)^{-h-\bar h}$. Acting with the quadratic Ward operator gives $2iy(h-\bar h)$ times the function. A nonzero one-point coefficient therefore requires equal weights. The actual coefficient is boundary data.

In (4.27), pair the direct chiral terms and the image chiral terms separately. The orthogonality of $R$ gives

$$G_R^{\mu\nu}(z,w)=-\frac{\alpha'}2\left[\eta^{\mu\nu}\log|z-w|^2+R^{\mu\nu}\log|z-\bar w|^2\right].\tag{4.28}$$

Here $R^{\mu\nu}=R^\mu{}_{\rho}\eta^{\rho\nu}$. At the real line the D logs cancel, while the N normal derivatives cancel. The oscillator covariance excludes the separate N momentum-volume integral; allowed harmonic constants are prescription-dependent.

**Exercise 4.3.1.** Apply $\partial_z\bar\partial_w$ to the two logs. The direct term is neutral at separate points; the image term is $-\alpha'R^{\mu\nu}/[2(z-\bar w)^2]$. Subtract the bulk direct singularity, then set $w=z$ in the interior. This gives

$$\langle:\partial X^\mu\bar\partial X^\nu:(z,\bar z)\rangle_B=\frac{\alpha'R^{\mu\nu}}{2|z-\bar z|^2}.\tag{4.29}$$

The sign differs between N and D spatial components. Contracting indices produces $\operatorname{tr}R$ times the common factor. At $y=\mathsf Z_{\mathbb R}$ the image pole becomes singular: subtracting it before taking the limit would be a different boundary-normal-ordering convention. The witness distinguishes a direct local subtraction from the finite image contribution.

## 4.3.2.2 Bulk exponential, one-point coefficient and transverse Fourier probe

Normal order $V_p$ in the bulk, and reflect its right-moving factor only after that subtraction. There is one reflected self-pair at distinct doubled positions. The tangent constant is integrated, the normal location is fixed. The result is

$$\langle V_p(z,\bar z)\rangle_B=N_B(2\pi)^{d_N}\delta^{(d_N)}(p_N)e^{ip_D\cdot y_D}(2y)^{\alpha'p\cdot Rp/2}.\tag{4.30}$$

Here $d_N=\operatorname{rank}P_N$ includes time for an ordinary static D-brane. $N_B$ remains the boundary normalization. The pair coefficient is $-p_\mu p_\nu G_{\rm image}^{\mu\nu}(z,z)/2$, giving the indicated power. Independently, on the support $p_N=\mathsf Z_V$ we have $p\cdot Rp=-p_D^2$, and the scaling exponent is $-\alpha'p_D^2/2=-h-\bar h$. Doubling that exponent would violate the Ward identity. For a closed on-shell tachyon on that support the power is $-2$. A transverse phase is not a delta distribution, because there was no transverse position integration. If a boundary is completely Neumann, the corresponding full target momentum delta follows instead.

For the Euclidean transverse off-shell Fourier probe define $a=(\alpha'/2)\log(2y)$ relative to a chosen coordinate reference scale. When $a>\mathsf Z_{\mathbb R}$ the ordinary Fourier integral exists:

$$\int\frac{d^{d_D}p_D}{(2\pi)^{d_D}}e^{-ip_D\cdot x_D+ip_D\cdot y_D-ap_D^2}=(4\pi a)^{-d_D/2}e^{-|x_D-y_D|^2/(4a)}.\tag{4.31}$$

Completing the square in each Euclidean direction fixes the normalization; variance per component is $2a$. The $a=\mathsf Z_{\mathbb R}$ limit is a delta on tests, not a Gaussian with a positive finite variance. For $a<\mathsf Z_{\mathbb R}$ the integral over real momenta diverges; a different analytic continuation would require its own prescription. The coordinate dependence of $a$ forbids interpreting this as a measurement of an intrinsic brane width. The distinction between an off-shell Fourier probe and a physical closed-state one-point function is essential.

## 4.3.2.3 Bulk-to-boundary expansion and boundary fields

Near a conformal boundary, the expansion is

$$\Phi(x+iy,x-iy)\sim\sum_\beta B^\beta_\Phi(2y)^{h_\beta-h-\bar h}\big[\psi_\beta(x)+\text{descendants}\big].\tag{4.32}$$

Scaling fixes the powers; the coefficients are data. Extract a specific boundary field by projection onto the channel, subtraction of other lower powers and rescaling. A raw limit may diverge or vanish. The identity channel can be detected by (4.30) after normalizing its pairing. A neutral limit is not evidence that the coefficient of every subleading field is neutral. In the free model expand the two image factors about $x$ on the declared branch.

From $\partial_x=\partial+\bar\partial$, $\partial_y=i(\partial-\bar\partial)$, the finite boundary components obey $\partial_yX_N=\mathsf Z_{\mathrm{Fld}}$, $\partial_xX_N=2\partial Y_N$, $\partial_xX_D=\mathsf Z_{\mathrm{Fld}}$, $\partial_yX_D=2i\partial Y_D$. The chosen inward normal is $+y$; an outward normal reverses the scalar insertion. In the N directions, $W_k(x)=:e^{2ik\cdot Y_N(x)}:$ has current charge $\sqrt{2\alpha'}\,k$ and weight $\alpha'k^2$. On an ordered positive-real chart its field expansion is

$$X_N(x)=x_N-i2\alpha' k\log x+i\sqrt{2\alpha'}\sum_{n\ne \mathsf Z_{\mathbb Z}}\frac{\alpha_n x^{-n}}n,\qquad \alpha_{\mathsf Z_{\mathbb N}}=\sqrt{2\alpha'}k.\tag{4.33}$$

Other rays require continuation. The boundary ground weight is its matter stationary eigenvalue. A pure D ordinary plane wave restricted to the boundary after removing the self-image factor is the fixed phase $e^{ip_Dy_D}$. A D-changing insertion is a different sector with a displacement charge. The full-circle state-operator map in the interior is different from the semicircle boundary map.

For a bulk exponential (4.32) has leading field $e^{ip_Dy_D}W_{p_N}(x)$; its power is $\alpha'p_N^2-\alpha'p^2/2=\alpha'p\cdot Rp/2$. The first correction follows from $Y(x\pm iy)=Y(x)\pm iy\partial Y(x)+\cdots$, proportional to $p_D\cdot\partial Y_D$. This checks the relative sign of the two reflected charges and explains why the boundary leading field alone does not contain the entire bulk state.

## 4.3.2.4 Ordered boundary correlators

Translation, scaling and the real quadratic generator fix the uniform boundary one-point coefficient to vanish except at weight zero, and the equal-weight two-point function to $G_{ij}|x_1-x_2|^{-2h}$ on the selected order. In a changing sector $AB$ it pairs with $BA$ to restore the original boundary. The three-point function uses the powers (4.12) in one chiral copy with its ordering, not a product of two copies. For tangent waves, $\langle X_N(x)X_N(u)\rangle=-2\alpha'\log|x-u|$ and

$$\left\langle\prod_iW_{k_i}(x_i)\right\rangle_B=N_B(2\pi)^{d_N}\delta^{(d_N)}\!\left(\sum_i k_i\right)\prod_{i<j}|x_i-x_j|^{2\alpha'k_i\cdot k_j}.\tag{4.34}$$

The modulus fixes the scalar Gaussian factor on one ordered component; it is not a commutation rule for arbitrary boundary-changing fields or odd insertions. Endpoint order and Chan–Paton factors are separate from the analytic expression. For a four-point boundary amplitude the two relevant OPE channels must be sewn in that same component.

## 4.3.2.5 Boundary changes, ND twists and stretched strings

Let $\psi_i^{AB}$ change the boundary from $A$ to $B$. Composable insertions $AB,BC$ have an $AC$ channel:

$$\psi_i^{AB}(x)\psi_j^{BC}(u)\sim\sum_k C_{ij}^{k;ABC}(x-u)^{h_k-h_i-h_j}[\psi_k^{AC}(u)+\cdots].\tag{4.35}$$

Use matrix units $E_{AB}E_{CD}=\delta_{BC}E_{AD}$; an endpoint mismatch is the neutral matrix product, not the assertion that the $AB$ or $CD$ sector is absent. Associative matrix multiplication certifies endpoint compatibility but not OPE associativity. Pairing of $AB$ with $BA$ also needs its coefficient. A typed composition ledger stores source and target sector, weight, parity, branch and the actual coefficient, and refuses to interpret an undefined geometric gluing as a computed neutral coefficient.

One ND change reverses the sign of the doubled current around the puncture. Its lattice is $r\in\mathbb Z+1/2$, with no reference mode. To compute its ground shift, start from $\sum_{n\ge \mathsf Z_{\mathbb N}}e^{-\epsilon(n+a)}=e^{-a\epsilon}/(1-e^{-\epsilon})$ and differentiate with respect to $\epsilon$. The expansion gives

$$\sum_{n\ge \mathsf Z_{\mathbb N}}(n+a)e^{-\epsilon(n+a)}=\epsilon^{-2}-\tfrac12(a^2-a+1/6)+O(\epsilon).\tag{4.36}$$

Using the same subtraction, half the difference at $a=1/2$ and $a=1$ is $1/16$. This fixes the twist ground weight for one real coordinate. The $r=-1/2$ creation mode gives $j(z)\sigma_{ND}(\mathsf Z_{\mathbb C})\sim z^{-1/2}\tau(\mathsf Z_{\mathbb C})$ with $h_\tau=h_\sigma+1/2$. Two reversals can restore integer monodromy. For independent ND coordinates the weights add. This is a normal-ordering difference, not an assignment of the missing integer reference grade to a half-integer slot.

For two fixed D endpoints with separation $\Delta y=y_B-y_A$, the classical solution is $X_{cl}=y_A+\sigma\Delta y/\pi$. A doubled change $\Delta_{AB}=:e^{iq\cdot Y_D}:$ generates $-i\alpha'q\log z/2$ in $Y$. Subtracting the reflected logarithm gives $\alpha' q\sigma$, so $q=\Delta y/(\pi\alpha')$, with sign reversed by opposite orientation. Its weight is $\alpha'q^2/4$. Combining with tangent momentum $k$ and oscillator level $N$,

$$h=\alpha'k^2+\frac{\Delta y^2}{4\pi^2\alpha'}+N,\qquad M^2=\frac{\Delta y^2}{4\pi^2\alpha'^2}+\frac{N-1}{\alpha'}.\tag{4.37}$$

The same formula follows from the classical tension energy and the open intercept. A Dirichlet separation has integer oscillator modes if both ends have the same reflection sign. Its displacement is not an ND twist. Under composition $q_{AB}+q_{BC}=q_{AC}$ and the OPE power $\alpha'q_{AB}\cdot q_{BC}/2$ equals the difference of their weights. When $\Delta y=\mathsf Z_{\mathbb R}$ the local D exponential becomes the identity but an off-diagonal Chan–Paton factor can remain. This is an explicit non-collapse example: vanishing physical displacement does not erase an internal sector label.

## 4.3.3 Boundary ghosts and the open BRST charge

On a real boundary $b(x)=\bar b(x)$ and $c(x)=\bar c(x)$ in the chosen chart. Reflect the right-moving pair to get one chiral pair of central charge $-26$. A doubled contour is the deformation of the two half contours with matching orientations. Counting two full contours would double the charge incorrectly. At criticality the improved current glues consistently with the total stress. The three conformal Killing directions on the disk are real, and the single ghost determinant is (4.20) at the three real points in the selected order. It has one real gauge-volume normalization rather than two independent sphere factors.

## 4.3.4 Open physical states

A boundary matter primary $V_1$ gives the unintegrated $cV_1$ of weight neutral and ghost grade one, or the integrated $V_1dx$. For a massless tangent vertex $\epsilon_a:\partial_xX_N^a W_k:$ the third pole is proportional to $\epsilon\cdot k$, so transversality is required; a normal scalar $\epsilon_i:\partial_yX_D^i W_k:$ has no such pole when $k$ is tangent. At generic nonzero null $k$ a longitudinal polarization is a derivative and has the primitive in Section 4.6.2. For stretched strings use the total doubled current charge including $q$; the normal direction may participate in the massive vector quotient (Chapter 3). The same weight and a single Virasoro algebra do not imply identical physical spectra across boundary conditions.

# 4.4 Open–closed correlation functions

Lecture locus [1], pp. 153–156. A correlator witness includes the surface topology, local coordinates, matter and ghost insertions, their pairings and all relevant conservation distributions. A string amplitude additionally has gauge fixing, moduli and an integration cycle. The doubled disk is not a sphere with an independent copy of each physical insertion.

## 4.4.1 Three elementary gauge frames

On the sphere three distinct complex positions fix the projective frame, with three holomorphic and three antiholomorphic $c$ factors. On the disk three distinct ordered real positions fix the real projective frame, with one determinant. For one bulk $z=x+iy$ and one boundary $u$, first send $z$ to $i$ by $v\mapsto(v-x)/y$. The stabilizer of $i$ acts transitively on the real projective boundary and sends the image of $u$ to the origin. This fixes all three real parameters. The doubled ghost order $c(z)c(\bar z)c(u)$ gives

$$G_{gh}=(z-\bar z)(z-u)(\bar z-u).\tag{4.38}$$

A phase is included in the disk normalization according to the integration orientation. For physical weight-one matter insertions the weight factors cancel those of the ghosts. With just one bulk puncture the real stabilizer remains. Its matter expectation (4.30) is well-defined but a scattering amplitude requires the residual gauge volume and ghost treatment.

## 4.4.2 Sphere correlators and block pairing

For $\Phi_i=\sum_{a,b}E^{i}_{ab}F_{i,a}(z_i)\bar F_{i,b}(\bar z_i)$ evaluate chiral and barred blocks with their allowed pairing and sum over the external coefficients. In a noncompact free nonwinding theory the left and right sectors share one momentum delta, not two independent deltas. In a general CFT collect local chiral blocks into a vector $\mathcal F$ and barred blocks into a vector $\bar{\mathcal F}$. A pairing $M$ gives $\mathcal F^T M\bar{\mathcal F}$. For continuation with matrices $U,\bar U$ single-valuedness requires

$$U^T M\bar U=M\tag{4.39}$$

on the actual paired block space (or the corresponding equality after restricting to the realized span). This uses bilinear notation, not an implicit Hermitian adjoint. The barred continuation follows the physical conjugate path. A single block can have nontrivial monodromy while the sum is invariant. A witness of a complete local correlator includes the pairing matrix and its change of basis, not just each block's conformal weights. The sphere ghost pairing is independent of the matter block coefficients.

## 4.4.3 Bulk insertions on the disk

For $m$ bulk exponential fields form the doubled list $(z_a,p_a),(\bar z_a,Rp_a)$. Distinct doubled entries of the same physical insertion contribute one self-image pair. Direct and image cross-pairs between different insertions are each counted once. The sum of doubled charges is $2\sum_a(p_a)_N$, while the physical constant integral gives $\delta^{(d_N)}(\sum_a(p_a)_N)$ with its ordinary normalization. In particular $\delta^{(d_N)}(2P)=2^{-d_N}\delta^{(d_N)}(P)$, so changing the argument requires a Jacobian. The normal phase is fixed by $y_D$. Reflection therefore transports both the contraction graph and the physical constant integration; it is not a bijection of all unconstrained chiral momentum assignments.

## 4.4.4 Boundary insertions and cycle witnesses

For $n$ boundary insertions use the ordered trace $\operatorname{Tr}(\lambda_1\cdots\lambda_n)$ when the matter correlator is independent of the Chan–Paton cycle. Matrix units show that only cycles with matching intermediate endpoints contribute. For separated branes or differing gluing, the sector weights and coefficients can depend on the cycle, so do not pull out a universal trace without checking that assumption. In an ordered product $E_{AB}E_{BC}E_{CA}$ has trace one, while a mismatched intermediate label gives a neutral trace. Equal trace for two cycles is not identity of the cycles or their analytic factors. The orientation and physical endpoint history stay in the witness.

## 4.4.5 Mixed disk kernel and exact pair enumeration

For a parallel flat boundary with uniform reflection, take the full list of chiral entries

$$\mathcal L=\{(z_a,p_a),(\bar z_a,Rp_a):1\le a\le m\}\sqcup\{(x_i,2k_i):1\le i\le n\}.\tag{4.40}$$

The disjoint union here denotes distinct labelled occurrences, even if some charges happen to have equal values. Positions must be distinct in the allowed configuration. Write its entries as $(u_A,K_A)$. The Wick contraction of distinct entries is $\prod_{A<B}(u_A-u_B)^{\alpha'K_A\cdot K_B/2}$ with the chosen branch; the witness stores the unordered-pair ledger and orientation of complex factors. Pairing conjugate distances yields the real-coordinate scalar kernel

$$\begin{aligned}\mathcal K={}&\prod_a(2y_a)^{\alpha'p_a\cdot Rp_a/2}\prod_{a<b}|z_a-z_b|^{\alpha'p_a\cdot p_b}|z_a-\bar z_b|^{\alpha'p_a\cdot Rp_b}\\&\times\prod_{a,i}|z_a-x_i|^{2\alpha'(p_a)_N\cdot k_i}\prod_{i<j}|x_i-x_j|^{2\alpha'k_i\cdot k_j}.\end{aligned}\tag{4.41}$$

Multiply by $N_B(2\pi)^{d_N}\delta^{(d_N)}(\sum_a(p_a)_N+\sum_i k_i)$ and $\exp(iy_D\cdot\sum_a(p_a)_D)$. Ghosts, ordered matrices, possible cocycles, sector coefficients and tensor descendants are additional factors. The real magnitude alone does not specify complex phases of a general block. With $n=\mathsf Z_{\mathbb N}$ recover the bulk-only formula; with $m=\mathsf Z_{\mathbb N}$ recover (4.34). The number of unordered pairs of $2m+n$ entries is $(2m+n)(2m+n-1)/2$: $m$ self pairs, $4\binom m2$ pairs between distinct bulks, $2mn$ bulk-boundary pairs and $\binom n2$ boundary pairs. This counts occurrences, not just distinct charge values.

For one closed tachyon and one open tachyon impose $\alpha'p^2/4=1$, $\alpha'k^2=1$, $k=-p_N$. Then $p\cdot Rp=2p_N^2-p^2=-2/\alpha'$, so the kernel is $(2y)^{-1}|z-u|^{-2}$. Its magnitude cancels (4.38) exactly. This checks both image and mixed powers independently of choosing the real frame. For $z_1\to z_2$ in the interior, extract the direct factor $|z_1-z_2|^{\alpha'p_1\cdot p_2}$; all other factors become those of the fused momentum by bilinearity and self-adjointness of $R$. For $z_1\to x$ at the boundary, extract its self-image power, combine its two distances to every other insertion, and get the boundary charge $p_{1N}$. This is the distinct bulk-to-boundary degeneration. Agreement of one degeneration does not test the other.

**Proposition 4.3 (Gaussian sewing witness).** For the free covariance and a declared common analytic branch, replacing a subset of labelled charges by their sum preserves all limiting cross-exponents with other entries. At a bulk fusion also combining both reflected pairs preserves the self-image exponent after factoring out the singular direct OPE. For boundary charges with matching endpoint chain the fused sector is the composite sector.

*Proof.* In any external pair the sum of the exponents $\alpha'K_A\cdot K_B/2$ over the fusing members is the exponent for their sum. For a bulk self-image, expand $(p+q)\cdot R(p+q)$ and use $p\cdot Rq=q\cdot Rp$; the two cross-image exponents give the required cross term. Endpoint matching follows from the matrix-unit product. The result is exact for the leading extracted powers. Descendants follow by Taylor expanding the cross factors within their convergence radii and retaining the corresponding normal products. This is not a proof of associativity for an arbitrary CFT with unspecified OPE coefficients. $\square$

## 4.4.6 Chart covariance and moduli

Under $f(u)=(au+b)/(cu+d)$ of determinant one,

$$|f(u)-f(v)|=\frac{|u-v|}{|cu+d||cv+d|},\qquad 2\operatorname{Im}f(z)=\frac{2y}{|cz+d|^2}.\tag{4.42}$$

For each doubled entry the denominator exponent in the product is $\alpha'K_A\cdot\sum_{B\ne A}K_B/2$. On the momentum-conservation support the charge sum is neutral, so this becomes $-\alpha'K_A^2/2$. The transformed kernel thus carries $|cu_A+d|^{\alpha'K_A^2/2}$ at each chiral entry, as required by its weight $\alpha'K_A^2/4$. The physical unintegrated ghosts cancel the matter factors at weight one. This test uses the support of the distribution, not a claim of covariance for a free unconstrained total charge without an insertion at infinity.

Counting real puncture coordinates and residual group parameters gives $2m-6$ real moduli for $m\ge3$ generic sphere punctures, and $2m+n-3$ for the disk with a freely acting real projective group. Stabilizers for fewer insertions must be handled separately. On the disk, one bulk and one boundary or three boundary punctures have no residual moduli in the generic component. The dimension of the quotient is not a count of absent states. Chapter 5 adds the moduli integration, antighost or integrated-vertex measure and degeneration prescriptions.

## 4.4.7 Explicit boundary sewing and certified descendant tails

For a cycle $A\to B\to C\to D\to A$ of parallel D changes, set $q_i=(y_{i+1}-y_i)/(\pi\alpha')$. The charge sum is neutral by telescoping. In the ordered component $K_4=\prod_{i<j}|x_{ij}|^{\alpha'q_i\cdot q_j/2}$ times the sector normalization and cycle trace. Fusing 1,2 gives $q_1+q_2$; the cross factors with $j>2$ can be written as $|x_{2j}|^{\alpha'(q_1+q_2)\cdot q_j/2}(1+x_{12}/x_{2j})^{\alpha'q_1\cdot q_j/2}$ on a compatible local branch. The power series converges for $|x_{12}/x_{2j}|<1$. Fusing 2,3 gives another expansion of the same function. Their leading powers and descendant polynomials are not arbitrary, but comparison between disjoint local disks requires analytic continuation along a declared path.

For a constructive certificate let $(1+u)^\gamma=\sum_{n\ge \mathsf Z_{\mathbb N}}a_nu^n$, with $a_{\mathsf Z_{\mathbb N}}=1$, $a_{n+1}=a_n(\gamma-n)/(n+1)$. If $|u|\le r<1$ and $n\ge N+1$, then $|a_{n+1}u^{n+1}|\le r(1+|\gamma|/(N+2))|a_nu^n|$. For $\rho=r(1+|\gamma|/(N+2))<1$,

$$\left|(1+u)^\gamma-\sum_{n=\mathsf Z_{\mathbb N}}^Na_nu^n\right|\le\frac{|a_{N+1}|r^{N+1}}{1-\rho}.\tag{4.43}$$

This follows by bounding the remainder by a geometric series. For terminating series use the exact polynomial. Each coefficient can be represented by the rational witness arithmetic when $\gamma$ is rational, and the inequality is an exact rational bound for rational $r$. For a product of several factors use telescoping products with separate upper bounds on magnitudes; this keeps truncation error separate from uncertainty in momenta or positions. If the radius condition fails, the certificate is invalid for that point, not evidence that the amplitude vanishes. This adds an explicit analytic certification to the original free sewing example.

# 4.5 Contour calculations and representation checks

These independent derivations are included so that a local calculation can be replayed at the level of test functions and pairings rather than compared only by its final expression.

## 4.5.1 Nested contours and the formal delta

At fixed $w\ne \mathsf Z_{\mathbb C}$ the outer and inner radial expansions of the simple pole are

$$\iota_{z,w}\frac1{z-w}=\sum_{k\ge \mathsf Z_{\mathbb N}}z^{-k-1}w^k,\qquad \iota_{w,z}\frac1{z-w}=-\sum_{k\ge \mathsf Z_{\mathbb N}}z^kw^{-k-1}.\tag{4.44}$$

Their difference is the formal delta $\sum_{n\in\mathbb Z}z^{-n-1}w^n$. Multiplying by a Laurent test $f(z)$ and taking the residue produces $f(w)$, because only the matching mode contributes. Higher poles follow by differentiation in $w$:

$$\operatorname{Res}_z f(z)(\iota_{z,w}-\iota_{w,z})(z-w)^{-r}=\frac{f^{(r-1)}(w)}{(r-1)!}.\tag{4.45}$$

The sign is positive because the derivative is in $w$. The distributions are equal on the declared Laurent tests, not ordinary convergent functions on the same circle. When the fields are odd, the exchange factor in the radial difference is the graded sign. The formal delta has a reference term in its lattice, but its action is not the scalar additive identity. A numerical approximation to a distribution requires a separate test-space and convergence certificate.

For a twist field, use the appropriate power of the covering coordinate and transform the test function and measure together. The monodromy witness determines whether the contour closes after one circuit. For a local integer-mode operator at a regular point, the one-turn residue formula suffices. A failure of a contour to close in the chosen branch is an invalid residue test, not a physical anomaly.

## 4.5.2 Global Ward equations and explicit solutions

With a regular vacuum at infinity, $\langle T(z)\prod_i\phi_i\rangle$ falls as $z^{-4}$. Expand the sum of the simple and double Ward poles in inverse powers of $z$. The first three coefficients must vanish, giving

$$\sum_i\partial_iG=\mathsf Z_{\mathbb R},\quad \sum_i(z_i\partial_i+h_i)G=\mathsf Z_{\mathbb R},\quad \sum_i(z_i^2\partial_i+2h_i z_i)G=\mathsf Z_{\mathbb R}.\tag{4.46}$$

With a nonvacuum state at infinity use its inverted OPE instead of the vacuum falloff. The barred equations hold independently on the sphere. For two insertions translation gives $G=G(r)$ with $r=z_1-z_2$. Dilation gives $r\partial_rG=-(h_1+h_2)G$. The quadratic equation at $z_2=\mathsf Z_{\mathbb C}$ gives $(r^2\partial_r+2h_1r)G=\mathsf Z_{\mathbb R}$. Since $r\ne \mathsf Z_{\mathbb R}$, their difference is $(h_1-h_2)G=\mathsf Z_{\mathbb R}$. If the weights agree, taking the correctly weighted outgoing limit obtains the pairing coefficient. If they differ, the neutral correlator is a selection rule on this carrier, not proof of either state's absence.

For the three-point frame in Section 4.1.6 write $f(z)=A(z-z_3)/(z-z_1)$. At the outgoing puncture $\lim_{z\to z_1}f'(z)/f(z)^2=1/[A(z_3-z_1)]$. Combining its power with the two finite derivatives gives exactly the three powers in (4.12). This step is needed because an unweighted field at infinity generally has no finite nonzero limit. On the boundary the frame is real and has to preserve the chosen cyclic order. At four points, every Möbius denominator appears once upstairs and once downstairs in $\chi$, so any differentiable function of the ratio can remain after the weights are factored out. Thus even all global Ward equations do not determine crossing data. A witness can preserve the global constraints and still require further evidence for the local operator algebra.

## 4.5.3 Descendant pairings and singular-vector tests

The contravariant form absorbs the mode signs of the chosen BPZ convention. Let $v_r=L_{-1}^r|h\rangle$. Expand the commutator with $L_1$ by the product rule and move $L_{\mathsf Z_{\mathbb N}}$ to the primary using $[L_{\mathsf Z_{\mathbb N}},L_{-1}]=L_{-1}$. The sum over $r$ positions gives $L_1v_r=r(2h+r-1)v_{r-1}$. Iterating gives

$$\langle v_r,v_r\rangle=r!\prod_{j=\mathsf Z_{\mathbb N}}^{r-1}(2h+j)\langle h,h\rangle.\tag{4.47}$$

For the plane vacuum the first translation is a relation, not an independent vector with a negative norm. In a general Verma module at a singular weight the spanning vectors need not have been quotiented yet. For $v=aL_{-2}|h\rangle+bL_{-1}^2|h\rangle$ the positive-mode tests are

$$\begin{aligned}L_1v&=[3a+2(2h+1)b]L_{-1}|h\rangle,\\ L_2v&=[(4h+c/2)a+6hb]|h\rangle.\end{aligned}\tag{4.48}$$

All higher positive modes vanish by grade. The Gram determinant is $4h[(4h+c/2)(2h+1)-9h]$. At $h=\mathsf Z_{\mathbb R}$ first check the level-one relation. For the nonvacuum example $h=c=1/2$, $(a,b)=(4,-3)$ solves both rows: $12-12=\mathsf Z_{\mathbb R}$ and $(9/4)4-9=\mathsf Z_{\mathbb R}$. The vector is nontrivial in the unquotiented Verma basis and generates a proper singular submodule. Its Gram pairings vanish. The quotient changes the character even though the original list of words is unchanged. With a positive inner product every self-null vector is neutral, but with an indefinite or degenerate pairing the proper radical test uses the entire Gram matrix. For example $G=\operatorname{diag}(1,-1)$ gives self-pairing zero for $(1,1)$ and nonzero pairing with $(1,\mathsf Z_{\mathbb R})$, so that vector is not in the radical.

A finite exact Gram certificate supplies the basis, the matrix, nullspace generators, and the induced quotient form with its inertia where relevant. A basis change acts by congruence, preserving the radical and inertia, not necessarily the numeric matrix entries. This is a particular Mathematical Canon bridge [C2]. The pairing used for a physical claim must be the original physical pairing, not the auxiliary positive norm used to find representatives.

## 4.5.4 Outgoing coordinates and local reparametrization

For the BPZ inversion $I=-1/z$ the Schwarzian is neutral and $I'=z^{-2}$. Transforming the stress test gives the mode relation (4.10). Using $+1/z$ instead changes the lift and coordinate phases. For ghost fields use their weights and the graded inversion convention; for the Hermitian adjoint use the separate antilinear operation. On the half-plane the real inversion preserving the upper half-plane is $-1/z$. The ghost determinant and local coordinates specify the outgoing boundary pairing.

To see why fixing a marked point does not fix its descendants, let $f(z)=az+bz^2+O(z^3)$, $a\ne \mathsf Z_{\mathbb C}$. For a primary the pullback at the origin is $a^h\phi(\mathsf Z_{\mathbb C})$. Differentiate before taking the limit:

$$\left.\partial_z[(f')^h\phi(f(z))]\right|_{z=\mathsf Z_{\mathbb C}}=a^{h+1}\partial\phi(\mathsf Z_{\mathbb C})+2hb\,a^{h-1}\phi(\mathsf Z_{\mathbb C}).\tag{4.49}$$

The coefficient comes from the derivative of $(f')^h$ and $f''(\mathsf Z_{\mathbb C})=2b$. At $a=1$ this is the action of $bL_1$ on the first descendant, because $L_1L_{-1}|h\rangle=2h|h\rangle$. The inverse chart has linear coefficient $a^{-1}$ and quadratic coefficient $-ba^{-3}$, and its transformation cancels the lower-level term. Thus comparing off-shell puncture insertions solely by position can silently discard physical or gauge-relevant data. Fractional $h$ requires reciprocal compatible branches for $a^h$ and its inverse. The local coordinate is therefore part of the canonical witness, not a display-only attribute.

# 4.6 Independent free-field and BRST calculations

## 4.6.1 Normal ordering and the stationary coordinate

Split a chiral free coordinate into creation and annihilation parts $Y_-,Y_+$ and its stationary terms. With $|w|<|z|$, the oscillator bracket is

$$[Y_+^\mu(z),Y_-^\nu(w)]=\frac{\alpha'}2\eta^{\mu\nu}\sum_{n> \mathsf Z_{\mathbb Z}}\frac{(w/z)^n}{n}=-\frac{\alpha'}2\eta^{\mu\nu}\log(1-w/z).\tag{4.50}$$

The two mode factors contribute $\alpha'/(2n^2)$ and the oscillator bracket supplies $n$. The Baker–Campbell–Hausdorff identity for scalar commutator yields $(1-w/z)^{\alpha'p\cdot q/2}$ when moving the annihilation exponential past the creation exponential. The logarithm is the branch defined by the series. The missing factor of $z$ is not a normal-ordering ambiguity: in the stationary closed factor, ordering $e^{ipx}$ to the left of $|z|^{\alpha'p\cdot\hat P}$ gives $|z|^{\alpha'p\cdot q}$ on commuting the latter through $e^{iqx}$. Combining both chiral contractions gives $|z-w|^{\alpha'p\cdot q}$, the pair factor of (4.17). The left and right stationary momenta are shared in this theory. Independent delta functions would change the carrier and normalization. The leading operator at the collision is $V_{p+q}$; Taylor coefficients of the jointly normal-ordered product generate its descendants.

For arbitrary additional currents, enumerate all partial matchings of their labelled occurrences. A pair $(a,b)$ contributes $\eta^{\mu_a\mu_b}/(u_a-u_b)^2$. An unmatched current contributes $\sum_i k_i^{\mu_a}/(u_a-z_i)$ with $k_i=\sqrt{\alpha'/2}p_i$. Multiply by the exponential correlator. Induct on the number of currents: the first current either contracts with a remaining one or with one exponential; the reduced problem then gives the other partial matchings, each exactly once. At coincidence forming an excited vertex, omit contractions internal to that vertex according to its normal product. The factor of $i$ depends on using $j=i\sqrt{2/\alpha'}\,\partial X$ rather than $\partial X$ itself. For this normalized $j$ the exponential current charge is real for real $p$; no additional $i$ multiplies $k_i$. This normalization is consistent with the OPE (4.6).

## 4.6.2 A longitudinal representative and its primitive

At nonzero null $p$, the chiral $V_p$ has weight zero. Its BRST variation is $sV_p=c\partial V_p=c\,k\cdot:jV_p:$. For a closed factor in the opposite sector with weight-one matter part $\bar U$ use the primitive $V_p$ tensored with its BRST-closed unintegrated factor $\bar c\bar U$ (in a chiral factorization of the bulk field). The total graded charge gives the longitudinal variation of the ghost-dressed closed vertex. For the right shift use the sign from moving the odd right charge past the left ghost. The required relative or semirelative carrier is checked: the local primary primitive has weight neutral, no stationary ghost insertion obstructing the antighost condition, and level matching. At neutral momentum its derivative vanishes; it does not generate a nonzero longitudinal quotient there. On the boundary use the same proof with $W_k$ at $k^2=\mathsf Z_{\mathbb R}$.

At separated points the integrated longitudinal replacement differentiates the scalar pair product. For one chiral factor at $z_i$ the derivative multiplies by $\sum_{j\ne i}\alpha'p_i\cdot p_j/[2(z_i-z_j)]$. This equals the current contraction with the longitudinal polarization. On the disk the image factors and the normal prescription are included in the derivative. On an integration region the resulting total derivative has collision boundaries and possibly a physical boundary. Exactness of a local class is established by its primitive; integrated decoupling requires an additional boundary calculation.

## 4.6.3 Local BRST-current product: higher poles and the integrated square

Use $t=z-w$, $A=:cT_X:$, $B=:bc\partial c:$, $C=\partial^2c$, so $j_B=A+B+3C/2$. The noncentral matter term of $AA$ contributes $2(\partial c)cT_X/t$; $AB$ and $BA$ each contribute $c\partial c T_X/t$, canceling it. The matter fourth pole and Taylor expansion yield

$$ (AA)_{\rm central}=-\frac{c_Xc\partial c}{2t^3}-\frac{c_Xc\partial^2c}{4t^2}-\frac{c_Xc\partial^3c}{12t}.\tag{4.51}$$

In ghost contractions use $\partial_z^a\partial_w^b(1/t)=(-1)^a(a+b)!/t^{a+b+1}$. To compute $BB$, write $d=\partial c$. The four double pairings in $b_zc_zd_zb_wc_wd_w$ leave

$$\frac{d_zd_w}{t^2}+\frac{c_zd_w}{t^3}-\frac{d_zc_w}{t^3}-\frac{c_zc_w}{t^4}.\tag{4.52}$$

For example pairing $(b_z,c_w)$ and $(d_z,b_w)$ crosses odd entries once; its product has a negative derivative and the crossing contributes another negative sign. Expand each remaining factor at $w$, anticommute it into the stated order, and discard repeated identical odd factors. Single-pair terms vanish in the singular part because a repeated $c$ or $\partial c$ occurs in the necessary Taylor coefficients. For $BC$ the contraction gives $2c_zd_z/t^3$, and for $CB$ it gives $2c_wd_w/t^3$. $CC$ is regular. The singular coefficients before weighting $BC,CB$ by $3/2$ are:

| Product | $c\partial c/t^3$ | $c\partial^2c/t^2$ | $c\partial^3c/t$ | $(\partial c)(\partial^2c)/t$ |
|---|---:|---:|---:|---:|
| $BB$ | 3 | $3/2$ | $2/3$ | $-3/2$ |
| $BC$ | 2 | 2 | 1 | 1 |
| $CB$ | 2 | $\mathsf Z_{\mathbb R}$ | $\mathsf Z_{\mathbb R}$ | $\mathsf Z_{\mathbb R}$ |
| $AA$ central | $-c_X/2$ | $-c_X/4$ | $-c_X/12$ | $\mathsf Z_{\mathbb R}$ |

Adding gives

$$j_B(z)j_B(w)\sim\frac{(9-c_X/2)c\partial c}{t^3}+\frac{(9/2-c_X/4)c\partial^2c}{t^2}+\frac{(c_X-26)(\partial^3c)c}{12t}.\tag{4.53}$$

At $c_X=26$ the third and second poles are still $-4c\partial c$ and $-2c\partial^2c$, but the simple pole is neutral. Half the double residue recovers (4.23). The improved current is primary at criticality and its unsmeared charge is nilpotent, but its local self-OPE is not regular. A nonconstant smearing function tests the surviving poles. The distinction is a direct example of the non-collapse axiom: equality of a specified integral does not assert equality of all integrands or all smeared observables. In the encoded coefficient table the two higher critical coefficients are negative magnitudes, not absent entries. The neutral coefficient in the simple pole has a completed cancellation witness.

## 4.6.4 Antighost insertion and outgoing falloff

Contract an antighost through four ordered ghosts. Each contraction with the $i$th insertion passes $i-1$ odd factors, leaving the three-ghost determinant:

$$\left\langle b(u)\prod_{j=1}^4c(z_j)\right\rangle=\sum_{i=1}^4\frac{(-1)^{i-1}}{u-z_i}\left\langle\prod_{j\ne i}^{\rm ordered}c(z_j)\right\rangle.\tag{4.54}$$

Expand in $1/u$. The first three coefficients contain alternating minors of the evaluation matrix with rows of powers $1,z,z^2$; the additional row for each of the first three powers is linearly dependent. They vanish exactly. The first possible term is $u^{-4}$, the outgoing falloff of a weight-two antighost. The disk uses this same identity on its single chiral carrier. On the sphere perform the barred saturation test independently. A total ghost count may hide an unsaturated barred sector.

At criticality, $\{Q,b_{\mathsf Z_{\mathbb N}}\}=L_{\mathsf Z_{\mathbb N}}^{tot}$. On a closed state $Q\psi=\mathsf Z_V$ with eigenvalue $\ell\ne \mathsf Z_{\mathbb R}$, $Q(b_{\mathsf Z_{\mathbb N}}\psi/\ell)=\psi$ in the unrestricted complex. At the reference weight division fails; one must compute cohomology. In a relative complex the admissible subspace already imposes the antighost and weight conditions; do not use a primitive outside it. This contraction is a linear-algebra statement, not a consequence of ghost number saturation. Conversely a nonneutral three-ghost determinant does not establish a positive physical pairing for every state.

# 4.7 Boundary calculations in both channels

## 4.7.1 Reflection and boundary state reconstruction

A uniform brane has a strip channel with an open-state cut and a disk channel with a closed boundary state. At the unit circle, normal and tangent derivatives are proportional to $z\partial+\bar z\bar\partial$ and $i(z\partial-\bar z\bar\partial)$. Neumann normal derivative vanishes, while Dirichlet tangent derivative vanishes and the prescribed constant remains. For the nonwinding theory, Fourier extraction gives

$$ (\alpha_n+R\tilde\alpha_{-n})|B\rangle=\mathsf Z_V\ (n\ne \mathsf Z_{\mathbb Z}),\qquad \hat p_N|B\rangle=\mathsf Z_V,\qquad (\hat x_D-y_D)|B\rangle=\mathsf Z_V.\tag{4.55}$$

The formal solution for the matter state is

$$|B_X\rangle=N_B\exp\!\left[-\sum_{n> \mathsf Z_{\mathbb Z}}\frac{\alpha_{-n}\cdot R\tilde\alpha_{-n}}n\right]|p_N=\mathsf Z_{\mathbb R},x_D=y_D\rangle.\tag{4.56}$$

For $n> \mathsf Z_{\mathbb Z}$ commute $\alpha_n$ through the exponential. The oscillator commutator supplies $n$ and cancels the inverse grade, leaving $-R\tilde\alpha_{-n}$. The barred annihilator gives the negative-grade condition. Contract the current gluing twice, using orthogonality of $R$ and the matching stationary weights, to get $(L_n-\bar L_{-n})|B\rangle=\mathsf Z_V$. The displayed state is a distribution in zero modes and a formal oscillator completion, not a finite positive-norm vector. Test it against finite-level bras or after a suitable radial propagation. This reproduces the support $p_N=\mathsf Z_{\mathbb R}$ and the phase for fixed $y_D$ in (4.30) (with the incoming vertex convention). The oscillator factor and momentum measure determine the annulus comparison only after normalizations are fixed, which belongs to Chapter 5. Equality of one boundary gluing equation does not give the normalization of all boundary amplitudes.

## 4.7.2 The local ND twist test

For a real positive-metric coordinate with ND twist at the origin and inverse twist at infinity, the current contraction becomes

$$\sum_{\substack{r> \mathsf Z_{\mathbb Z}\\r\in\mathbb Z+1/2}}rz^{-r-1}w^{r-1}=\frac{z+w}{2\sqrt{zw}(z-w)^2},\qquad |z|>|w|.\tag{4.57}$$

Sum by differentiating the geometric series in $w/z$ on the chosen square-root branch. At $z=w+t$ the prefactor $(z+w)/(2\sqrt{zw})$ is $1+t^2/(8w^2)+O(t^3)$. Using the common untwisted subtraction $1/t^2$ in $T=\tfrac12:jj:$ gives $\langle T(w)\rangle_{ND}=1/(16w^2)$. Thus the twist weight is $1/16$, independently of the regulated mode difference (4.36). Subtracting the entire twisted contraction would remove this finite contribution and change the operator prescription. The half-integer creation term produces the excited twist of weight $1/16+1/2$. Independent coordinates add their weights. In contrast, two Dirichlet edges with different positions have integer monodromy and a classical logarithmic charge $q$. Their stress double pole is $\alpha'q^2/4$ and the tangent contribution adds orthogonally. Coincident endpoints neutralize $q$ without deleting the Chan–Paton label.

## 4.7.3 Two-bulk disk invariant and its two limits

For two distinct interior points define

$$\rho=\frac{|z_1-z_2|^2}{|z_1-\bar z_2|^2},\qquad 1-\rho=\frac{4y_1y_2}{|z_1-\bar z_2|^2},\qquad \mathsf Z_{\mathbb R}<\rho<1.\tag{4.58}$$

The second identity follows by subtracting squared distances; both ratios are invariant under the real projective group by (4.42). With tangent balance $p_{1N}+p_{2N}=\mathsf Z_V$, the two-bulk part of (4.41) reduces to

$$\mathcal K_2=\prod_{i=1}^2(2y_i)^{-\alpha'p_i^2/2}\rho^{\alpha'p_1\cdot p_2/2}(1-\rho)^{\alpha'p_{1N}^2}.\tag{4.59}$$

Indeed $p_1\cdot p_2+p_1\cdot Rp_2=2p_{1N}\cdot p_{2N}=-2p_{1N}^2$. Substitute $|z_1-\bar z_2|^2=4y_1y_2/(1-\rho)$ into the combined direct and image factors; adding the two self-image powers gives (4.59). The phase $e^{iy_D\cdot(p_{1D}+p_{2D})}$ remains. At $\rho\to\mathsf Z_{\mathbb R}$ with both heights bounded from the boundary, the direct bulk OPE power is recovered. At $y_1\to\mathsf Z_{\mathbb R}$ with the other point interior, $\rho\to1$ and $1-\rho$ is proportional to $y_1$. The power of $y_1$ becomes $\alpha'p_{1N}^2-\alpha'p_1^2/2$, the boundary weight difference in (4.32). These are two different analytic degenerations of the same witness, not two chosen normalizations.

## 4.7.4 Current derivatives and boundary descent

For a normalized left current at $u$, a distinct bulk plane wave contributes

$$\sqrt{\alpha'/2}\left(\frac{p_a^\mu}{u-z_a}+\frac{(Rp_a)^\mu}{u-\bar z_a}\right),\qquad \frac{\sqrt{2\alpha'}\,k_i^\mu}{u-x_i}\quad\text{for a boundary wave}.\tag{4.60}$$

The right current uses reflection on both the argument and the polarization. When the current belongs to an excited bulk vertex, subtract the direct contraction with its own exponential, but retain the distinct reflected partner. Two currents add their doubled direct contraction except for those excluded by the local normal product. Thus the no-exponential product $:j^\mu\bar j^\nu:$ has $R^{\mu\nu}/(z-\bar z)^2$, equivalent to (4.29) when converted back to derivatives. Erasing all self-pairs indiscriminately would eliminate the brane contribution.

In a boundary interval between insertions $x_a,x_b$ introduce a positive cutoff $\epsilon$. Equation (4.24) gives $s\int_{x_a+\epsilon}^{x_b-\epsilon}V_1dx=(cV_1)(x_b-\epsilon)-(cV_1)(x_a+\epsilon)$. If the sector is $AB$, ghost action preserves that label. Adjacent intervals need not cancel because their ordered OPE and matrix factors may differ. For bulk descent there is a real-line boundary contribution and small-circle contributions at removed punctures. Use (4.32) and the specified orientation to compute the real-line term before removing the cutoff. A convergence domain may give neutral endpoint contributions; analytic continuation to a physical amplitude then has its own proof obligations. In particular, the witness of exactness of an unintegrated field does not on its own certify the integrated decoupling claim.

# 4.8 Witness checks, conventions and finite reduction examples

Chapter A computes the absolute and semirelative spectra for the flat bosonic carrier, including its zero-momentum shell. The present section concentrates on the relative carrier. The regular doubly relative closed spectrum is computed in Section 4.8.4. One explicit relative cohomology calculation is available at the massless open level on nonzero null momentum $p$: in the usual ghost-number-one relative complex, the state $c_1\epsilon\cdot\alpha_{-1}|p\rangle$ is closed precisely when $p\cdot\epsilon=\mathsf Z_{\mathbb R}$. The ghost-number-zero relative primitive $|p\rangle$ has image proportional to $c_1 p\cdot\alpha_{-1}|p\rangle$, as in Section 4.6.2. At this total level and with $b_{\mathsf Z_{\mathbb N}}=\mathsf Z_{\mathrm{Op}}$, the only ghost-number-one basis states are the vector states: the first nonstationary extra ghost excitation has higher level, while $c_{\mathsf Z_{\mathbb N}}$ is excluded by $b_{\mathsf Z_{\mathbb N}}$. The ghost-number-zero primitive is the scalar, so the cohomology is $p^\perp/\mathbb Rp$ over the real polarization space (or its complexification). Choose null $q$ with $p\cdot q=-1$ and write $\epsilon=ap+bq+\epsilon_\perp$. Closure gives $b=\mathsf Z_{\mathbb R}$, exactness removes $a$, and the induced metric on the $D-2$ transverse directions is positive. This is an actual computation of the specified low-level relative quotient; it does not prove the full no-ghost theorem or exceptional-momentum cohomology.

## 4.8.1 A missed intermediate state can imitate a Ward anomaly

Let $P$ be an even idempotent on the declared common carrier and $A,B$ homogeneous of parities $a,b$. Let $J=I-P$. Work either in finite dimension or on a common invariant domain on which all the products below exist. Inserting $P+J$ between the two operators gives the exact identity

$$\begin{aligned}[PAP,PBP]_{\rm gr}={}&P[A,B]_{\rm gr}P\\&-PAJBP+(-1)^{ab}PBJAP.\end{aligned}\tag{4.61}$$

**Proposition 4.4 (Ward preservation).** On $\operatorname{im}P$, a projected graded bracket equals the projection of the full graded bracket if and only if the two omitted transitions in (4.61) cancel with their indicated signs. Invariance of the retained subspace under both operators suffices but is not necessary.

*Proof.* Subtract the two sides of the desired equality and use (4.61). The difference is exactly the stated signed sum. Invariance gives $JAP=JBP=\mathsf Z_{\mathrm{Op}}$ and hence each term vanishes separately. Conversely, cancellation of the sum does not require each omitted transition to be neutral. $\square$

For a primary line let $P$ retain only $|h\rangle$, with $L_1|h\rangle=\mathsf Z_V$. Both projected $L_{\pm1}$ are neutral, but $P[L_1,L_{-1}]P=2hP$. The term $PL_1JL_{-1}P=2hP$ supplies exactly the difference. The missing level-one intermediate has a certified contribution. There is no central term for this bracket. A test at level zero that retains only its external states therefore cannot infer a Ward anomaly. In contrast, for the plane vacuum $L_2L_{-2}|\mathsf Z_{\mathbb N}\rangle=(c/2)|\mathsf Z_{\mathbb N}\rangle$ and $L_{-2}L_2|\mathsf Z_{\mathbb N}\rangle=\mathsf Z_V$. The complete level-two intermediate has central coefficient $D/2-13$, neutral precisely at $D=26$. The double BRST test (4.22) gives its negative for $(m,n)=(2,-2)$. Reversing the antighost order reverses the sign of that test. A nonneutral three-ghost determinant in a noncritical theory is compatible with a nonnilpotent BRST charge: it measures a different property.

**Proposition 4.5 (finite reachability certificate).** To compute a matrix element of a fixed finite word $A_k\cdots A_1$ between vectors in finite grading blocks, it is sufficient to retain the full reachable intermediate blocks at each step, provided all operators have a declared finite set of grade shifts and those blocks are finite dimensional. It is not in general sufficient to retain only the external grades.

*Proof.* Starting from the initial block, let $S_j$ contain all grades obtained from $S_{j-1}$ by the shifts of $A_j$, and let $P_j$ be the projection onto the complete corresponding blocks. By induction $A_j\cdots A_1v$ lies in $S_j$, so inserting $P_j$ there acts as the identity. The final pairing agrees. This is a sufficient certificate; further subspace reduction is possible with explicit range witnesses. Infinite sums of operator words need a separate convergence certificate. $\square$

As an algorithm, build the grade sets for each ordered word contributing to the Ward identity, not just their net shift. Evaluate exact matrices on the required blocks. Record any omitted paths, their signed coefficients and the difference (4.61). For a BRST cohomology computation use the complete invariant level blocks of Chapter 3, not a generic Ward cutoff that fails to preserve $Q$. Where a homotopy certificate is used, also require $Q^2=\mathsf Z_{\mathrm{Op}}$, $Qh+hQ=I-P$, $P^2=P$, $PQ=QP=\mathsf Z_{\mathrm{Op}}$ and the physical pairing on the survivor space. The first condition must not be manufactured by erasing the anomaly-bearing transitions.

## 4.8.2 Two-sided OPE and normalization checks

For $p_N=\mathsf Z_{\mathbb R}$ the scaling $z\mapsto\lambda z$ on the real positive dilation branch gives $\lambda^{-\alpha'p_D^2/2}$ by the bulk dimension, by the sole doubled pair $p,-p$, and by the Gaussian self-image Wick coefficient $1/2$. With $\alpha'=1,p_D=2,\lambda=2$ the result is $1/4$, not $1/16$. A code reporting the latter has not preserved the stated operator normalization. For two-sided OPE sewing, retain the direct and image factors in one analytic chart, extract the powers specified by the channel, and compare the remaining coefficients in an overlap or along a continuation path. Agreement of a leading exponent does not fix all descendant coefficients. If a result was compared only through its trace, keep the paired component-level test outstanding.

## 4.8.3 Consistency checks and scope

| Reference locus | Reconstructed treatment |
|---|---|
| 4.21–4.27 | The exponential map covers the punctured plane; shifted modes require a monodromy witness. |
| 4.37–4.46 | Passive versus active signs and graded radial exchange are fixed. |
| 4.66–4.74 | The fourth pole and Schwarzian are explicit; the global group is projective. |
| 4.90–4.104 | BPZ inversion has a specified lift; its bilinear pairing is distinct from Hermitian conjugation. |
| 4.147–4.159 | The stationary closed logarithm is $-i\alpha'p\log|z|^2/2$; transversality acts on both indices. |
| 4.183–4.195 | The improved current and integrated square are distinguished; descent retains boundary terms. |
| 4.202–4.205 | Real projective maps have positive determinant; the boundary carrier uses one doubled algebra. |
| 4.228–4.248 | Image signs, the self-pair factor, normal derivatives and transverse Fourier domain are fixed. |
| 4.258–4.274 | Full versus semicircle cuts, ordered sectors, ND twist and DD slope are independent. |
| 4.282–4.288 | The mixed disk kernel includes exactly one reflected self-pair per bulk vertex and one physical tangent momentum measure. |

Section 4.10 maps external source equation identifiers to subject locations. The normalized-current insertion rule in Section 4.6.1 has the real charge appropriate to $j=i\sqrt{2/\alpha\prime}\,\partial X$. The analytic descendant-tail bound and explicit chart, sewing and finite reachability certificates establish their stated mathematical results for the reference theory. None implies a different measured string spectrum. These notes state the conventions and derivations used here; they do not assert defects in the external lectures, which have not been independently revalidated in full.

## 4.8.4 Closed-string doubly relative cohomology

For critical flat closed bosonic strings at nonzero real momentum, impose both $b_{\mathsf Z_{\mathbb N}}=\bar b_{\mathsf Z_{\mathbb N}}=\mathsf Z_{\mathrm{Op}}$ and $L_{\mathsf Z_{\mathbb N}}^{tot}=\bar L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathrm{Op}}$. Work at a matched finite left/right level, not on the larger semirelative complex where only $b_{\mathsf Z_{\mathbb N}}-\bar b_{\mathsf Z_{\mathbb N}}$ is imposed. The left and right complexes have the same nonzero momentum and independent oscillator and ghost modes. With left ghost grade $g$, the total relative differential on their graded tensor product is $D=Q_L\otimes1+(-1)^g\otimes Q_R$. The two cross terms cancel in $D^2$.

**Proposition 4.6 (regular doubly relative tensor reduction).** Under the hypotheses in the preceding paragraph and the regular chiral retractions of Section 3.4.5, the closed doubly relative cohomology is concentrated at total ghost number two, has dimension $d_N^2$, and carries the tensor product of the positive transverse pairings.

*Proof.* The algebraic retractions of Section 3.4.5 give inclusions $I_L,I_R$, projections $P_L,P_R$, and odd homotopies $H_L,H_R$ with $QH+HQ=1-IP$. Use graded tensor products (an odd right operator gains the sign of the left grade) and define

$$J=I_L\otimes I_R,\quad K=P_L\otimes P_R,\quad \mathcal H=H_L\otimes1+(I_LP_L)\otimes H_R.$$

Then $KJ=1$, $DJ=KD=\mathsf Z_{\mathrm{Op}}$; computing the graded anticommutator cancels the opposite-sector cross terms and gives

$$D\mathcal H+\mathcal H D=(1-I_LP_L)\otimes1+I_LP_L\otimes(1-I_RP_R)=1-JK.$$

This supplies both a representative and an exact primitive for any closed tensor state, without assuming a cohomology tensor-product theorem as a black box. The cohomology is concentrated at total ghost number two, with dimension $d_N^2$ and positive physical pairing (normalize the two independent stationary ghost insertions). At the massless level it is $(p^\perp/\mathbb Rp)\otimes(p^\perp/\mathbb Rp)$: for $r=d-2$ it splits into symmetric traceless, antisymmetric and trace parts of dimensions $r(r+1)/2-1$, $r(r-1)/2$, and one. At $r=24$ these are 299, 276 and 1. This gives the polarization content and an all-level algebraic reduction in the specified doubly relative complex. It neither computes exceptional momentum nor identifies the full semirelative or interacting cohomology; the moduli insertions of a sewn amplitude are not supplied by the tensor retraction. $\square$ Chapter A treats the absolute and semirelative zero modes and the conditional reduction of physical cuts.

# 4.9 Worldsheet diagrams

The four plates contain twenty-five diagrams. A reflected point in the doubled plane is a mathematical image, not a duplicate physical insertion; contours have the orientation described in Sections 4.1 and 4.3. The captions are transcribed in the accessible index below.

![Plate 1: Figures 4.1–4.7. Worldsheet diagrams.](Witness_State_Theory_Chapter_4_assets/plate_1.png){width=7A%}

![Plate 2: Figures 4.8–4.13. Worldsheet diagrams.](Witness_State_Theory_Chapter_4_assets/plate_2.png){width=7A%}

![Plate 3: Figures 4.14–4.20. Worldsheet diagrams.](Witness_State_Theory_Chapter_4_assets/plate_3.png){width=7A%}

![Plate 4: Figures 4.21–4.25. Worldsheet diagrams.](Witness_State_Theory_Chapter_4_assets/plate_4.png){width=7A%}

## 4.9.1 Accessible diagram index

- Figure 4.1: Constant Euclidean time on the cylinder becomes a circle around the plane puncture.
- Figure 4.2: A coefficient contour measures one Laurent mode.
- Figure 4.3: Subtracting outer and inner contours leaves the small positive loop at the crossed insertion.
- Figure 4.4: Interchanging nested stress-tensor contours produces the vector bracket and tests the central pole.
- Figure 4.5: A local coordinate change fixes the insertion only when it fixes its marked point.
- Figure 4.6: The Euclidean strip maps to the half-plane and a fixed-time segment to a semicircle.
- Figure 4.7: The physical bulk point and its reflected argument in the doubled plane.
- Figure 4.8: Doubling uses boundary gluing on the reflected field.
- Figure 4.9: Reflection puts both local Ward residues in the doubled positive-contour convention.
- Figure 4.10: The pair of local contours can be deformed to enclose the two doubled points together.
- Figure 4.11: The distance entering the bulk-to-boundary expansion is y = Im z, with image separation 2y.
- Figure 4.12: A transverse Fourier probe gives a Gaussian whose variance depends on the coordinate prescription.
- Figure 4.13: Approaching the boundary selects an OPE channel and may require subtraction and rescaling.
- Figure 4.14: Tangential and inward normal derivatives at the real boundary.
- Figure 4.15: An ordered boundary two-point channel keeps the approach order and the opposite label changes.
- Figure 4.16: The ordered boundary product can pass through B and land in the AC sector.
- Figure 4.17: Encircling the change from N to D reverses the doubled current.
- Figure 4.18: Two Dirichlet endpoints define a stretched sector and a signed doubled charge.
- Figure 4.19: Three closed insertions on the sphere.
- Figure 4.20: Three boundary insertions on the disk, in one cyclic order.
- Figure 4.21: One interior closed and one boundary open insertion, with three doubled ghost arguments.
- Figure 4.22: Sphere correlators pair two chiral sectors and a shared matter momentum integral.
- Figure 4.23: A disk with only interior insertions includes one reflected partner for each physical vertex.
- Figure 4.24: Boundary-only disk correlators keep the ordering around the single boundary.
- Figure 4.25: The mixed disk list keeps interior points, their images, and single boundary entries.

# 4.10 Printed equation index

The source identifiers and printed pages below are mapped to subject locations. The concordance is a coverage inventory, not an independent line-by-line audit of external equations.

The table contains **342** source equation and subequation identifiers.

| Source | Page | Revised locus | Source | Page | Revised locus |
|---|---:|---|---|---:|---|
| 4.1 | 98 | 4.1 | 4.2 | 98 | 4.1 |
| 4.3 | 98 | 4.1 | 4.4 | 98 | 4.1 |
| 4.5 | 99 | 4.1 | 4.6 | 99 | 4.1 |
| 4.7 | 99 | 4.1 | 4.8 | 99 | 4.1 |
| 4.9a | 99 | 4.1 | 4.9b | 99 | 4.1 |
| 4.10 | 99 | 4.1 | 4.11 | 99 | 4.1 |
| 4.12a | 9A | 4.1 | 4.12b | 9A | 4.1 |
| 4.13 | 9A | 4.1 | 4.14a | 9A | 4.1 |
| 4.14b | 9A | 4.1 | 4.14c | 9A | 4.1 |
| 4.15a | 9A | 4.1 | 4.15b | 9A | 4.1 |
| 4.16 | 9A | 4.1 | 4.17 | 9A | 4.1 |
| 4.18 | 9A | 4.1 | 4.19 | A1 | 4.1 |
| 4.20 | A1 | 4.1 | 4.21 | A1 | 4.1.1 |
| 4.22a | A1 | 4.1.1 | 4.22b | A1 | 4.1.1 |
| 4.22c | A1 | 4.1.1 | 4.23 | A1 | 4.1.1 |
| 4.24 | A3 | 4.1.1 | 4.25 | A3 | 4.1.1 |
| 4.26 | A3 | 4.1.1 | 4.27 | A3 | 4.1.1 |
| 4.28a | A3 | 4.1.1 | 4.28b | A3 | 4.1.1 |
| 4.28c | A3 | 4.1.1 | 4.29 | A4 | 4.1.1 |
| 4.30 | A4 | 4.1.1 | 4.31 | A4 | 4.1.1 |
| 4.32 | A4 | 4.1.1 | 4.33 | A4 | 4.1.1 |
| 4.34 | A4 | 4.1.1 | 4.35 | A5 | 4.1.1 |
| 4.36 | A5 | 4.1.1 | 4.37 | A5 | 4.1.1 |
| 4.38 | A5 | 4.1.1 | 4.39 | A5 | 4.1.1 |
| 4.40 | A5 | 4.1.2 | 4.41 | A6 | 4.1.2 |
| 4.42 | A6 | 4.1.2 | 4.43 | A6 | 4.1.3 |
| 4.44 | A6 | 4.1.3 | 4.45 | A6 | 4.1.3 |
| 4.46 | A6 | 4.1.3 | 4.47 | A7 | 4.1.3 |
| 4.48 | A7 | 4.1.4 | 4.49 | A8 | 4.1.4 |
| 4.50 | A8 | 4.1.4 | 4.51 | A8 | 4.1.4 |
| 4.52 | A8 | 4.1.4 | 4.53 | A8 | 4.1.4 |
| 4.54 | A8 | 4.1.4 | 4.55 | A8 | 4.1.4 |
| 4.56 | A9 | 4.1.4 | 4.57 | A9 | 4.1.4 |
| 4.58 | A9 | 4.1.4 | 4.59 | A9 | 4.1.4 |
| 4.60 | A9 | 4.1.4 | 4.61 | AA | 4.1.4 |
| 4.62 | AA | 4.1.4 | 4.63 | AA | 4.1.4 |
| 4.64 | AA | 4.1.4 | 4.65 | AA | 4.1.4 |
| 4.66 | AA | 4.1.4 | 4.67 | AA | 4.1.5 |
| 4.68 | 111 | 4.1.5 | 4.69 | 111 | 4.1.5 |
| 4.70 | 111 | 4.1.5 | 4.71 | 111 | 4.1.5 |
| 4.72 | 111 | 4.1.6 | 4.73a | 111 | 4.1.6 |
| 4.73b | 112 | 4.1.6 | 4.73c | 112 | 4.1.6 |
| 4.74a | 112 | 4.1.6 | 4.74b | 112 | 4.1.6 |
| 4.74c | 112 | 4.1.6 | 4.75 | 112 | 4.1.6 |
| 4.76 | 112 | 4.1.6 | 4.77 | 112 | 4.1.7 |
| 4.78 | 112 | 4.1.7 | 4.79 | 112 | 4.1.7 |
| 4.80a | 112 | 4.1.7 | 4.81a | 113 | 4.1.7 |
| 4.81b | 113 | 4.1.7 | 4.82 | 113 | 4.1.7 |
| 4.83a | 113 | 4.1.7 | 4.83b | 113 | 4.1.7 |
| 4.84 | 113 | 4.1.7 | 4.85 | 113 | 4.1.7 |
| 4.86a | 113 | 4.1.7 | 4.86b | 113 | 4.1.7 |
| 4.86c | 113 | 4.1.7 | 4.86d | 113 | 4.1.7 |
| 4.87 | 113 | 4.1.7 | 4.88 | 114 | 4.1.7 |
| 4.89 | 114 | 4.1.7 | 4.90 | 114 | 4.1.7 |
| 4.91 | 114 | 4.1.7 | 4.92 | 114 | 4.1.7 |
| 4.93 | 114 | 4.1.7 | 4.94 | 114 | 4.1.7 |
| 4.95 | 114 | 4.1.7 | 4.96a | 115 | 4.1.7 |
| 4.96b | 115 | 4.1.7 | 4.97 | 115 | 4.1.7 |
| 4.98 | 115 | 4.1.7 | 4.99 | 115 | 4.1.7 |
| 4.100 | 115 | 4.1.7 | 4.101 | 116 | 4.1.7 |
| 4.102a | 116 | 4.1.8 | 4.102b | 116 | 4.1.8 |
| 4.103 | 116 | 4.1.8 | 4.104 | 116 | 4.1.8 |
| 4.105 | 117 | 4.1.9 | 4.106 | 117 | 4.1.9 |
| 4.107 | 117 | 4.1.9 | 4.108 | 118 | 4.1.9 |
| 4.109 | 118 | 4.1.9 | 4.110 | 118 | 4.1.9 |
| 4.111 | 118 | 4.1.9 | 4.112 | 118 | 4.1.9 |
| 4.113 | 118 | 4.1.9 | 4.114 | 119 | 4.1.9 |
| 4.115 | 119 | 4.1.9 | 4.116 | 119 | 4.2.1 |
| 4.117 | 119 | 4.2.1 | 4.118 | 119 | 4.2.1 |
| 4.119a | 11A | 4.2.1 | 4.119b | 11A | 4.2.1 |
| 4.120a | 11A | 4.2.1 | 4.120b | 11A | 4.2.1 |
| 4.121 | 11A | 4.2.1 | 4.122 | 11A | 4.2.1 |
| 4.123 | 11A | 4.2.1 | 4.124 | 11A | 4.2.1 |
| 4.125 | 121 | 4.2.1 | 4.126 | 121 | 4.2.1 |
| 4.127 | 121 | 4.2.1 | 4.128 | 121 | 4.2.1 |
| 4.129 | 121 | 4.2.1 | 4.130a | 121 | 4.2.1 |
| 4.130b | 121 | 4.2.1 | 4.130c | 121 | 4.2.1 |
| 4.131 | 122 | 4.2.1 | 4.132 | 122 | 4.2.1 |
| 4.133 | 122 | 4.2.1 | 4.134 | 122 | 4.2.1 |
| 4.135 | 122 | 4.2.1 | 4.136 | 123 | 4.2.1 |
| 4.137 | 123 | 4.2.1 | 4.138 | 123 | 4.2.1 |
| 4.139 | 123 | 4.2.1.2 | 4.140 | 123 | 4.2.1.2 |
| 4.141 | 123 | 4.2.1.2 | 4.142 | 123 | 4.2.1.2 |
| 4.143 | 124 | 4.2.1.2 | 4.144a | 124 | 4.2.1.2 |
| 4.144b | 124 | 4.2.1.2 | 4.144c | 124 | 4.2.1.2 |
| 4.145 | 124 | 4.2.1.2 | 4.146 | 124 | 4.2.1.2 |
| 4.147 | 124 | 4.2.1.2 | 4.148 | 124 | 4.2.1.2 |
| 4.149 | 125 | 4.2.1.2 | 4.150 | 125 | 4.2.1.2 |
| 4.151 | 125 | 4.2.1.2 | 4.152 | 125 | 4.2.1.2 |
| 4.153 | 125 | 4.2.1.2 | 4.154 | 126 | 4.2.1.2 |
| 4.155 | 126 | 4.2.1.2 | 4.156 | 126 | 4.2.1.2 |
| 4.157a | 127 | 4.2.1.3 | 4.157b | 127 | 4.2.1.3 |
| 4.157c | 127 | 4.2.1.3 | 4.157d | 127 | 4.2.1.3 |
| 4.158 | 127 | 4.2.1.3 | 4.159 | 127 | 4.2.1.3 |
| 4.160 | 127 | 4.2.1.3 | 4.161 | 128 | 4.2.1.3 |
| 4.162 | 128 | 4.2.1.3 | 4.163 | 128 | 4.2.1.3 |
| 4.164 | 128 | 4.2.1.3 | 4.165 | 128 | 4.2.2 |
| 4.166 | 128 | 4.2.2 | 4.167 | 129 | 4.2.2 |
| 4.168 | 129 | 4.2.2 | 4.169 | 129 | 4.2.2 |
| 4.170 | 129 | 4.2.2 | 4.171a | 129 | 4.2.2 |
| 4.171b | 129 | 4.2.2 | 4.172a | 129 | 4.2.2 |
| 4.172b | 129 | 4.2.2 | 4.173 | 129 | 4.2.2 |
| 4.174 | 12A | 4.2.2.2 | 4.175 | 12A | 4.2.2.2 |
| 4.176 | 12A | 4.2.2.2 | 4.177a | 12A | 4.2.2.2 |
| 4.177b | 12A | 4.2.2.2 | 4.178a | 12A | 4.2.2.2 |
| 4.178b | 12A | 4.2.2.2 | 4.178c | 12A | 4.2.2.2 |
| 4.179a | 131 | 4.2.2.2 | 4.179b | 131 | 4.2.2.2 |
| 4.179c | 131 | 4.2.2.2 | 4.179d | 131 | 4.2.2.2 |
| 4.180 | 131 | 4.2.2.2 | 4.181 | 131 | 4.2.2.2 |
| 4.182 | 131 | 4.2.2.2 | 4.183 | 131 | 4.2.3 |
| 4.184 | 132 | 4.2.3 | 4.185 | 132 | 4.2.3 |
| 4.186 | 132 | 4.2.3 | 4.187 | 132 | 4.2.3 |
| 4.188 | 132 | 4.2.3 | 4.189 | 132 | 4.2.3 |
| 4.190 | 132 | 4.2.3 | 4.191 | 132 | 4.2.3 |
| 4.192 | 133 | 4.2.3 | 4.193 | 133 | 4.2.3 |
| 4.194a | 133 | 4.2.3 | 4.194b | 133 | 4.2.3 |
| 4.194c | 133 | 4.2.3 | 4.194d | 133 | 4.2.3 |
| 4.195 | 133 | 4.2.3 | 4.196 | 134 | 4.2.3 |
| 4.197 | 134 | 4.2.3 | 4.198 | 134 | 4.2.3 |
| 4.199a | 135 | 4.3.1 | 4.199b | 135 | 4.3.1 |
| 4.200 | 135 | 4.3.1 | 4.201 | 135 | 4.3.1 |
| 4.202 | 135 | 4.3.1 | 4.203a | 135 | 4.3.1 |
| 4.203b | 135 | 4.3.1 | 4.204 | 135 | 4.3.1 |
| 4.205 | 135 | 4.3.1 | 4.206 | 137 | 4.3.1.1 |
| 4.207 | 138 | 4.3.1.1 | 4.208 | 138 | 4.3.1.1 |
| 4.209 | 139 | 4.3.2 | 4.210 | 139 | 4.3.2 |
| 4.211a | 139 | 4.3.2 | 4.211b | 139 | 4.3.2 |
| 4.212 | 139 | 4.3.2 | 4.213a | 139 | 4.3.2 |
| 4.213b | 139 | 4.3.2 | 4.214 | 139 | 4.3.2 |
| 4.215 | 13A | 4.3.2 | 4.216 | 13A | 4.3.2 |
| 4.217a | 13A | 4.3.2 | 4.217b | 13A | 4.3.2 |
| 4.218a | 13A | 4.3.2 | 4.218b | 13A | 4.3.2 |
| 4.219 | 13A | 4.3.2 | 4.220 | 13A | 4.3.2 |
| 4.221 | 13A | 4.3.2 | 4.222 | 141 | 4.3.2 |
| 4.223 | 141 | 4.3.2 | 4.224 | 141 | 4.3.2 |
| 4.225 | 141 | 4.3.2 | 4.226a | 141 | 4.3.2 |
| 4.226b | 141 | 4.3.2 | 4.227 | 141 | 4.3.2.1 |
| 4.228 | 142 | 4.3.2.1 | 4.229 | 142 | 4.3.2.1 |
| 4.230 | 142 | 4.3.2.1 | 4.231a | 142 | 4.3.2.1 |
| 4.231b | 142 | 4.3.2.1 | 4.232 | 143 | 4.3.2.2 |
| 4.233 | 143 | 4.3.2.2 | 4.234 | 143 | 4.3.2.2 |
| 4.235 | 143 | 4.3.2.2 | 4.236 | 144 | 4.3.2.2 |
| 4.237 | 144 | 4.3.2.3 | 4.238 | 144 | 4.3.2.3 |
| 4.239 | 145 | 4.3.2.3 | 4.240a | 145 | 4.3.2.3 |
| 4.240b | 145 | 4.3.2.3 | 4.241a | 145 | 4.3.2.3 |
| 4.241b | 145 | 4.3.2.3 | 4.242 | 145 | 4.3.2.3 |
| 4.243 | 146 | 4.3.2.3 | 4.244 | 146 | 4.3.2.3 |
| 4.245 | 146 | 4.3.2.3 | 4.246 | 146 | 4.3.2.3 |
| 4.247 | 146 | 4.3.2.3 | 4.248 | 146 | 4.3.2.3 |
| 4.249 | 146 | 4.3.2.3 | 4.250 | 146 | 4.3.2.3 |
| 4.251 | 147 | 4.3.2.3 | 4.252 | 147 | 4.3.2.3 |
| 4.253 | 147 | 4.3.2.3 | 4.254 | 147 | 4.3.2.3 |
| 4.255 | 147 | 4.3.2.3 | 4.256 | 147 | 4.3.2.3 |
| 4.257 | 147 | 4.3.2.3 | 4.258 | 148 | 4.3.2.3 |
| 4.259 | 148 | 4.3.2.3 | 4.260 | 148 | 4.3.2.4 |
| 4.261 | 148 | 4.3.2.4 | 4.262 | 148 | 4.3.2.4 |
| 4.263 | 149 | 4.3.2.4 | 4.264 | 149 | 4.3.2.4 |
| 4.265 | 149 | 4.3.2.4 | 4.266 | 149 | 4.3.2.4 |
| 4.267 | 149 | 4.3.2.5 | 4.268a | 14A | 4.3.2.5 |
| 4.268b | 14A | 4.3.2.5 | 4.268c | 14A | 4.3.2.5 |
| 4.268d | 14A | 4.3.2.5 | 4.269 | 14A | 4.3.2.5 |
| 4.270 | 151 | 4.3.2.5 | 4.271 | 151 | 4.3.2.5 |
| 4.272 | 151 | 4.3.2.5 | 4.273 | 151 | 4.3.2.5 |
| 4.274 | 151 | 4.3.2.5 | 4.275 | 152 | 4.3.3 |
| 4.276a | 152 | 4.3.3 | 4.276b | 152 | 4.3.3 |
| 4.277 | 152 | 4.3.3 | 4.278 | 152 | 4.3.3 |
| 4.279 | 152 | 4.3.3 | 4.280 | 152 | 4.3.4 |
| 4.281 | 152 | 4.3.4 | 4.282 | 154 | 4.4.2 |
| 4.283 | 154 | 4.4.2 | 4.284 | 154 | 4.4.3 |
| 4.285 | 154 | 4.4.3 | 4.286 | 155 | 4.4.4 |
| 4.287 | 155 | 4.4.4 | 4.288 | 156 | 4.4.5 |

# 4.11 Canonical operator witnesses, recurrence and dynamics

## 4.11.1 Equality modes and typed neutral statements

The Mathematical Canon Contract [C2] requires a canonical object to specify its ambient context, coefficient domain, normalization, construction and assumptions. For a CFT field this means specifying the theory, representation, chiral and barred weights, parity, sector, operator domain, normal product, and where appropriate its local chart and branch. A serialization or retrieval digest can locate a proposed object; its identity must follow from its construction or declared equivalence. Two fields with identical weights and central charge need not have the same OPE. Two OPE expressions can differ in notation and yet be identical on their declared test domain.

| Equality or evidence mode | Example | Required certificate |
|---|---|---|
| Literal/definitional equality | A renamed normal product | Same construction and conventions |
| Isomorphism | Two bases of a finite Virasoro block | Inverse linear map, transported action and form |
| Physical equivalence | Two BRST representatives | Admissible primitive and common closed carrier |
| Distributional equality | Two expansions of the contact term | Equality against all declared tests |
| Analytic equality | Two channels of a free sewing kernel | Domain, continuation and full coefficient comparison |
| Numerical proximity | Finite descendant approximation | Error bound, precision and input uncertainty |
| Conjectural correspondence | New CFT witness dynamics | Independent consistency and predictive tests |

The profile must distinguish $\mathsf Z_{\mathbb C}$ (neutral scalar), $\mathsf Z_{\mathrm{Op}}$ (neutral operator), `REF` (occupied reference grade), `VAC` (vacuum state), empty intermediate sector, isotropic vector, radical, missing coefficient, undefined division, and unknown evidence. For example the local BRST self-OPE at criticality has a neutral simple pole but nonneutral higher poles, while a field in the radical of a quotient can be represented by a nonneutral original vector. None of these statements implies that an unobserved operator is absent.

The positive-baseline integration profile [C5] is especially important for sums of contractions. A parent operation must consume the decoded child payload or use the transported operation. If two nonnegative Wick multiplicities two and three have baseline-one codes three and four, their sum has code six, not seven. For signed central contributions, use the signed coefficient profile; adding raw positive identifiers cannot certify anomaly cancellation. This is an exact consequence of operation transport in Proposition 4.1, not a rule about physical signal amplitudes.

## 4.11.2 Compositional bridges and recurrent reconstruction

A bridge between two operator descriptions has the source and target contexts, the allowed map and inverse or preimage, the operations and pairings it preserves, the range of its assertion, and its proof status. For an invertible linear map $S$ on the relevant carrier, let $A'=SAS^{-1}$ and transform a bilinear pairing $G'=S^{-T}GS^{-1}$ (use adjoints for a sesquilinear pairing). Then

$$[A',B']_{gr}=S[A,B]_{gr}S^{-1},\qquad (Sx)^TG'(Sy)=x^TGy.\tag{4.62}$$

Here $S$ is even and invertible. These identities follow by cancellation of adjacent inverse factors. They give a coordinate-change certificate, not a proof that an arbitrary projection or reflection is invertible. If the map is a reduction, use Proposition 4.4 and the quotient/homotopy conditions instead. For a block pairing in (4.39), a basis transformation of chiral and barred blocks likewise transforms the coefficient matrix contragrediently.

Let $s$ be a radial evolution modulus in a fixed chart, and $j$ a positive replay address. Use distinct state variables

$$\begin{aligned}W(s')&=\mathcal T_{s',s}W(s),\\\widetilde W_{j+1}&=\mathcal R(\widetilde W_j,W(s'),\mathcal E_j),\\\mathcal E_{j+1}&=\operatorname{Verify}(\mathcal E_j,\Pi_{j+1}).\end{aligned}\tag{4.63}$$

The first map may be the physical or Euclidean transfer law of the declared carrier; the second is reconstruction, and the third is evidence update. A replay index is not a worldsheet interval, a target proper-time measurement or a dynamical generator. The temporal profile [C6] records the origin, unit, orientation, clock binding, resolution and uncertainty of any measured time. For the radial chart the exact modulus is $\log(r'/r)$; it is dimensionless for a fixed circumference convention. An absent sample requires its own absence record and cannot establish a neutral operator coefficient. A mathematically exact continuation from initial data and a measured continuation have different evidence origins. The research alignment [C7] keeps canonical objects, recurrent states and attestations separate. Their reuse in a calculation cannot promote a computational result to a theorem without a proof.

## 4.11.3 Candidate independent witness dynamics and consistency gates

The previous sections derive the unchanged reference CFT. To investigate additional dynamics one must add a physical structure, not just encode an existing one. As a controlled candidate, consider a decoupled internal witness sector $\mathcal H_W$ with a local stress tensor $T_W$ and central charge $c_W$. If it is realized as a consistent CFT, the enlarged matter stress is $T_{mat}=T_X+T_W$, with no singular cross term for a tensor product. The BRST construction requires

$$c_X+c_W-26=\mathsf Z_{\mathbb R},\qquad Q_{new}^2=\mathsf Z_{\mathrm{Op}}.\tag{4.64}$$

The first equality follows by adding the fourth poles; it is necessary for the ordinary bosonic ghost system, not sufficient for consistency of the new theory. At fixed $D=26$ a nontrivial extra sector with nonneutral $c_W$ cannot simply be appended while retaining the reference BRST operator. A sector of central charge zero is also not automatically a physically consistent nontrivial sector. One must specify its representation, positivity or physical quotient, OPE, locality and boundary data. Adding a known free compact boson changes the central charge by one and is already conventional CFT, not evidence of novel witness physics. Its use here is a diagnostic baseline.

For an infinitesimal proposed deformation $Q_\epsilon=Q+\epsilon q+O(\epsilon^2)$ with odd $q$, first-order nilpotency requires $\{Q,q\}=\mathsf Z_{\mathrm{Op}}$. A deformation $q=[K,Q]$ for even $K$ is an infinitesimal similarity transform and, with the corresponding pairing and domain, changes only representation. Nontrivial candidates must be tested modulo these equivalences. If an integrated local $(1,1)$ operator $\mathcal V$ is proposed to modify the worldsheet action by $g\int\mathcal Vd^2z$, its classical weights make it marginal at first order. At higher order, collision singularities can generate logarithms. For instance a $|z|^{-2}\mathcal V(\mathsf Z_{\mathbb C})$ term in $\mathcal V(z)\mathcal V(\mathsf Z_{\mathbb C})$ integrates to $2\pi\log(R/\epsilon)\mathcal V(\mathsf Z_{\mathbb C})$ over an annulus of radii $\epsilon,R$. This produces a coupling renormalization unless it is canceled; first-order marginality is not exact marginality. The coefficient and renormalization prescription belong to the beta-function witness, which Chapter 5 develops.

A genuine new dynamics proposal must provide an action or operator law, a carrier with causal and symmetry assumptions, a consistent gauge algebra, a pairing and observable, and predictions that are not merely another representation of the old theory. For a CFT realization the minimum further gates are: full OPE associativity/crossing, appropriate single-valuedness, modular consistency, BRST nilpotency and the physical no-ghost or positivity test, plus compatible open-boundary factorization when present. These are requirements, not assertions that the internal sector has been constructed or that it is an experimentally established physical degree of freedom. Witness recurrence remains an information-reconstruction law until a specific physical coupling passes these tests.

# 4.12 Finite computational checks and conformance scope

The following self-contained Python script uses SymPy and exact rational arithmetic. It verifies selected finite calculations independently of a floating-point tolerance: signed bijective words, transported complex arithmetic, Schwarzian composition, the Virasoro finite projection defect, level-two singular state, ghost determinant and outgoing falloff, BRST pole coefficients, ND twist, mixed disk pair exponents and a certified binomial tail. These are finite conformance tests; they do not substitute for the analytic and continuum hypotheses of the derivations.


```python
from fractions import Fraction as F
import itertools as it
import math
import sympy as S
ZN = len('')
ZQ = F()
BASE = len('123456789A')

# Signed bijective numeral profile: no zero digit in a magnitude.
def enc(n, B=BASE):
    if n == ZN:
        return ('REF', ())
    sign, n = (1 if n > ZN else -1), abs(n)
    w = []
    while n:
        n, r = divmod(n-1, B)
        w.append(r+1)
    return sign, tuple(reversed(w))

def dec(code, B=BASE):
    sign, w = code
    if sign == 'REF':
        return ZN
    n = ZN
    for d in w:
        assert 1 <= d <= B
        n = B*n+d
    return sign*n

for n in range(-(5*BASE**2),5*BASE**2+1):
    assert dec(enc(n)) == n
assert len({enc(n) for n in range(-(5*BASE**2),5*BASE**2+1)}) == BASE**3+1
for a,b in it.product(range(-8,9), repeat=2):
    assert dec(enc(dec(enc(a))+dec(enc(b)))) == a+b
print('PASS signed arithmetic')

a,b,c,d = map(F, [2,-3,-4,5])
prod = (a*c-b*d,a*d+b*c)
assert tuple(dec(enc(int(x))) for x in prod) == (7,22)
assert (a*a+b*b) == 13
print('PASS complex product')

z,w,t = S.symbols('z w t', nonzero=True)
def sch(f,x):
    return S.diff(f,x,3)/S.diff(f,x)-S.Rational(3,2)*(S.diff(f,x,2)/S.diff(f,x))**2
f,g = z**2+z, w**2+w+1
assert S.simplify(sch(f.subs(z,g),w)-S.diff(g,w)**2*sch(f,z).subs(z,g)-sch(g,w)) == ZN
assert S.simplify(sch(S.exp(w),w)) == -S.Rational(1,2)
assert S.simplify(sch((2*z+1)/(z+1),z)) == ZN
print('PASS Schwarzian bridge')

h = S.symbols('h')
P = S.diag(1,ZN)
I = S.eye(2)
A = S.Matrix([[ZN,2*h],[ZN,ZN]])  # L1
B = S.Matrix([[ZN,ZN],[1,ZN]])    # L-1
assert P*(A*B-B*A)*P == 2*h*P
assert P*A*P*B*P-P*B*P*A*P == S.zeros(2)
assert P*A*(I-P)*B*P == 2*h*P
print('PASS projected Ward defect')

cc = S.symbols('c')
G = S.Matrix([[4*h+cc/2,6*h],[6*h,4*h*(2*h+1)]])
assert S.expand(G.det()-4*h*((4*h+cc/2)*(2*h+1)-9*h)) == ZN
Gg = G.subs({h:S.Rational(1,2),cc:S.Rational(1,2)})
assert Gg*S.Matrix([4,-3]) == S.zeros(2,1)
assert Gg.rank() == 1
print('PASS singular Gram state')

# Ghost evaluation and the three vanishing asymptotic coefficients.
x = [-3,-1,2,5]
def ghost(xs):
    return S.Matrix([[v*v,v,1] for v in xs]).det()
assert ghost(x[:3]) == math.prod(x[i]-x[j] for i in range(3) for j in range(i+1,3))
for power in range(3):
    assert sum((-1)**i*x[i]**power*ghost(x[:i]+x[i+1:]) for i in range(4)) == ZN
assert sum((-1)**i*x[i]**3*ghost(x[:i]+x[i+1:]) for i in range(4)) != ZN
print('PASS ghost determinant/falloff')

# Local BRST OPE coefficients from Taylor expansions of the ghost pairs.
# Odd products c^(i)c^(j) are antisymmetric; repeated factors vanish.
def term(i,j,p,coef):
    if i == j:
        return {}
    if i>j:
        i,j,coef=j,i,-coef
    return {(i,j,p):F(coef)}
def add(*maps):
    out={}
    for m in maps:
        for k,v in m.items(): out[k]=out.get(k,F(ZN))+v
    return {k:v for k,v in out.items() if v}
def expand(i,j,p,coef):
    return add(*(term(i+n,j,p-n,F(coef,math.factorial(n))) for n in range(p)))
BB=add(expand(1,1,2,1),expand(ZN,1,3,1),expand(1,ZN,3,-1),expand(ZN,ZN,4,-1))
assert BB == {(ZN,1,3):F(3),(ZN,2,2):F(3,2),(ZN,3,1):F(2,3),(1,2,1):F(-3,2)}
BC=add(*(term(i,1+j,3-i-j,F(2,math.factorial(i)*math.factorial(j))) for i in range(3) for j in range(3-i)))
CB=term(ZN,1,3,2)
assert BC == {(ZN,1,3):F(2),(ZN,2,2):F(2),(ZN,3,1):F(1),(1,2,1):F(1)}
AA=expand(ZN,ZN,4,13)
crit=add(AA,BB,{k:v*F(3,2) for k,v in BC.items()},{k:v*F(3,2) for k,v in CB.items()})
assert crit == {(ZN,1,3):F(-4),(ZN,2,2):F(-2)}
print('PASS finite local BRST Taylor bookkeeping (given Wick inputs)')

pref=(2*w+t)/(2*S.sqrt(w*(w+t)))
# use analytic square-root branch around t=ZN; set w=1 for exact series.
assert S.series(pref.subs(w,1),t,ZN,3).removeO() == 1+t*t/8
bern=lambda a: a*a-a+F(1,6)
assert -(bern(F(1,2))-bern(F(1)))/4 == F(1,16)
print('PASS ND twist weight')

# Exact exponent bookkeeping in two positive spatial coordinates.
dot=lambda u,v:sum(x*y for x,y in zip(u,v))
R=lambda p:(p[ZN],-p[1])
p=(1,2); q=(-1,3); total=tuple(x+y for x,y in zip(p,q))
assert F(dot(p,R(p)),2)+F(dot(q,R(q)),2)+dot(p,R(q)) == F(dot(total,R(total)),2)
assert dot(p,q)+dot(p,R(q)) == -2*p[ZN]**2
assert F(dot(p,R(p)),2) == p[ZN]**2-F(dot(p,p),2)
for m,n in it.product(range(5),repeat=2):
    assert math.comb(2*m+n,2) == m+4*math.comb(m,2)+2*m*n+math.comb(n,2)
assert F(2)**(-2)==F(1,4)
print('PASS disk fusion and image exponents')

# At gamma=-1, u=1/3 the function is exactly 3/4.
gamma,u,N=F(-1),F(1,3),8
coeff=[F(1)]
for n in range(N+1):
    coeff.append(coeff[-1]*(gamma-n)/(n+1))
partial=sum(coeff[n]*u**n for n in range(N+1))
rho=abs(u)*(1+abs(gamma)/F(N+2))
bound=abs(coeff[N+1])*abs(u)**(N+1)/(1-rho)
assert rho<1 and abs(F(3,4)-partial)<=bound
print('PASS certified descendant tail',bound)
```

**Recorded result.** All ten groups in the included script completed successfully in the included verification run. The exact tail bound in the final test is $A/124659$. The tests of ghost double contractions use their displayed Wick-pair formulas and then independently verify the Taylor expansions and cancellations; they do not claim an exhaustive automated derivation of all CFT operator identities. The finite Ward example uses a two-dimensional external/intermediate block, not the entire Virasoro module.

## 4.12.1 Release conformance and contract concordance

| Profile | Evidence in this chapter |
|---|---|
| [C1] Four pillars | Typed carrier (4.1), domain checks, replay maps, non-collapse predicates |
| [C2] Mathematical canon | Schwarzian composition, Gram congruence, block pairing, bridge (4.62) |
| [C3] Non-collapse | Local versus integrated BRST tests; absence versus neutral coefficients |
| [C4] Positive-baseline computation | Signed bijective grade encoding and transported complex operations (4.2) |
| [C5] Witness integration | Decoded payload consumption, contraction ledger and signed central sums |
| [C6] Temporal profile | Radial chart, origin, measurement uncertainty, separate replay address |
| [C7] Research alignment | Canonical object, recurrence and evidence kept separate in (4.63) |

A valid finite contour certificate states the carrier, finite block or grade-shift inventory, exact coefficient operations, branch and orientation, source and target local coordinates, retained intermediate paths, and the actual evaluated result. A valid continuum certificate additionally supplies the analytic domain, allowed singularities and convergence or distributional argument. A valid physical certificate adds the gauge quotient, required pairings and, for amplitudes, the integration measure and degeneration conditions. No amount of repetition at one level can replace a missing proof at another level. The source contract itself is a computational and semantic specification; this chapter adapts its obligations into mathematics without treating its software governance as physical evidence.

# References





**Contract sources.** All paths below refer to the supplied pinned archive, v1.6 Draft 5.3.18. The individual documents have their own version labels.

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`; Syntax of Evidence, Pragmatics of Authority and Semiotics of Replay contracts, `authority/`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

**Scientific bibliography.** The references identify background and lecture organization; the external texts have not been independently audited in full.

[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>.

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, supplied project manuscript.

[3] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[4] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[5] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, supplied project paper, 2026.

[6] J. Cardy, *Boundary Conformal Field Theory*, arXiv:hep-th/0411189v2. <https://arxiv.org/abs/hep-th/0411189v2>.

[7] A. A. Belavin, A. M. Polyakov and A. B. Zamolodchikov, *Infinite conformal symmetry in two-dimensional quantum field theory*, Nucl. Phys. B 241 (1984), 333–380.

[8] A. Recknagel and V. Schomerus, *Boundary Conformal Field Theory and the Worldsheet Approach to D-Branes*, Cambridge University Press, 2013.

**Transition to Chapter 5.** Local matter and ghost correlators are now typed by the geometry, conformal chart, paired sectors and admissible BRST representatives. Perturbation theory must preserve those witnesses when summing over worldsheets, gauge fixing punctures, integrating moduli and sewing propagating physical intermediate states. The next chapter will extend the finite and analytic certificates to amplitude integration and regulator-dependent degenerations.
