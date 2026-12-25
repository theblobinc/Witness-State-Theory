---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 5: String perturbation theory"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Amplitude witnesses.** Topology, gauge-fixed integration, open and closed channel factorization, renormalized background equations, modular geometry, boundary states and certified spectral reduction.

**Scope.** Chapters 1–4 establish the witness framework used here. We work in critical flat bosonic string theory for explicit scattering and loop examples, and with the bosonic nonlinear sigma model for curved backgrounds. The reference vacuum is unstable; nothing in the witness notation removes that instability. The mostly-plus target metric, incoming momenta, ordinary complex area $d^2z=dx\,dy$, and natural units $\hbar=c_{\rm light}=1$ are used throughout. The external lecture concordance provides navigation, not an independent equation-by-equation audit. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

**Notation and scope.** Chapter 1, §1.1.3 supplies the normative carrier-indexed neutral vocabulary. $\mathsf Z_X$ is the additive identity in declared carrier $X$; $\mathsf Z_{\mathrm{Op}}$ is the zero map on the declared source, target and grade, $\mathsf Z_V$ the zero vector in the declared state or component space, and $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$ and $\mathsf Z_{\mathrm{Dist}}$ identify their respective field, tensor, form and distribution spaces. Decoded constants and external equation identifiers are not serialized witness tokens. The compatibility theorems and physical hypotheses have distinct evidential status.

# 5.0 The amplitude witness

A local conformal field theory determines operator correlations on a given surface. A string amplitude requires additional operations: dividing by gauge transformations, selecting puncture data, integrating over moduli, choosing a continuation of singular integrals, and summing over topology at a declared perturbative order. The same numerical correlation can appear on different integration cycles. The same intermediate mass can occur with different couplings. Neither equality of numbers nor an agreement of a finite set of coefficients establishes equality of amplitudes. This chapter develops the mathematical witnesses that connect those operations without silently changing the underlying theory.

## 5.0.1 The four pillars and the carrier

Extend the Chapter 1 object $W=(\mathcal D,x,A,\sim,O,\Pi)$ to an amplitude carrier. Write

$$\begin{aligned}
x&=(\Sigma,\mathbf P,\mathbf B,\mathcal H,\mathbf V,\mathcal G,\Gamma,\mathcal N,\mathcal R),\\
\mathfrak W&=(W,\widetilde W,\mathcal E).
\end{aligned}\tag{5.14}$$

Here $\Sigma$ is the compact oriented marked surface, including its handle and boundary data; $\mathbf P$ its punctures, local coordinates and ordering; $\mathbf B$ its boundary conditions, Chan–Paton sectors and boundary orientations; $\mathcal H$ its matter–ghost carrier, grading, differential and pairing; $\mathbf V$ the external representatives and permissible primitives; $\mathcal G$ the gauge slice, stabilizers, Jacobian and moduli charts; $\Gamma$ the oriented integration chain, continuation and boundary identifications; $\mathcal N$ the coupling, measure, normal ordering and normalization conventions; $\mathcal R$ the regulator and subtraction profile. $A$ declares admissibility, including momentum support and the domain of the integral. $O$ specifies whether the claim concerns a complete amplitude, a residue, a finite regulated integral, a beta coefficient, a projected force or another observable. $\Pi$ records the derivation. The recurrent state $\widetilde W$ may store a sequence of refinements, and $\mathcal E$ records evidence independently of that sequence.

| Contract pillar | Physical-mathematical application |
|---|---|
| Syntax of Evidence | Distinct types for local fields, forms, gauge orbits, topology, sewn states and observables. |
| Pragmatics of Authority | Check carrier, branch, momentum support, moduli domain, convergence and scheme before asserting an equality. |
| Semiotics of Replay | Retain coordinate maps, determinant, pairing inverse, intermediate-state paths and regulator transport. |
| Metaphysics of Non-Collapse | Distinguish a vanishing residue, an absent sector, an exact state, an invalid integral, an unresolved limit and a genuine anomaly. |

The three axioms in [C3] become proof obligations here. Distinct semantic categories may not be identified without an explicitly justified relationship. Repeated agreement of truncated numerical amplitudes cannot establish an exact continuum theorem. A valid comparison independently checks the expression, its admissible domain, its replay construction and the semantics of its result. A mathematical quotient is permitted when the equivalence relation and its kernel are established. Cryptographic authority and software approval do not enter the physical Lagrangian.

## 5.0.2 Arithmetic and analytic transport

Use the signed bijective profile of Chapters 1–4. For a positive integer $n$ the digit word is uniquely valued in the ordered alphabet $\{\sigma_1,\ldots,\sigma_B\}$ by $\sum_j d(\sigma_j)B^{m-j}$, with $d(\sigma_j)=j$. The signed grade is `REF` at the neutral element, otherwise a sign and a positive magnitude word. Positive addresses may assign the reference grade address $1$, positive magnitude $n$ address $2n$, and negative magnitude $n$ address $2n+1$. A topology with no handles is a realized sphere-type surface, not an absent surface. Its genus count has a typed neutral value, `REF` is reserved for a stationary grade, and `VAC` denotes an occupied vacuum state. A momentum-conservation delta is a distribution, not an ordinary scalar or a missing field.

For any declared carrier $K$, $E_K$ and $D_K$ are mutually inverse between the decoded mathematical value and its witness representation. For $u,v\in K$ define $\widehat u\oplus\widehat v=E_K(u+v)$, $\widehat u\otimes\widehat v=E_K(uv)$. For a nonnegative counting payload the positive-baseline encoding can be $P=n+1$; addition and multiplication are $P+Q-1$ and $(P-1)(Q-1)+1$. This offset cannot make every signed real value positive. For general real values use the typed sign/magnitude or exact analytic carrier of Chapter 1. Rationals use a reduced signed numerator and positive denominator; complex values encode both real components; differential forms transport coefficient operations and the exterior grading, not just a scalar payload. A finite precision enclosure is a different carrier from an exact complex number. In particular the coupling exponent $2g-2+b+n_c+n_o/2$ uses the rational profile and is not a bijective numeral interpreted as ordinary positional decimal.

Denote neutral values by $\mathsf Z_K$, $\mathsf Z_V$, $\mathsf Z_{\mathrm{Op}}$ or $\mathsf Z_{\mathrm{Form}}$ according to carrier. Conventional decoded expressions and source equation labels are retained where necessary for interoperability. No mathematical requirement of an additive identity is abolished. For any integrable top form $\omega$ on an oriented chain $\Gamma$, and boundary-compatible form $\lambda$,

$$\widehat{\int}_{\widehat\Gamma}\widehat\omega
=E_{\mathbb C}\left(\int_\Gamma D\widehat\omega\right),\qquad
\widehat{d\lambda}=E(dD\widehat\lambda),\qquad
\widehat{\int}_{\widehat\Gamma}\widehat{d\lambda}=\widehat{\int}_{\widehat{\partial\Gamma}}\widehat\lambda .\tag{5.15}$$

This is a transport of integration and Stokes' theorem, not integration of digit strings. It preserves the specified orientation, linearity, wedge sign and distributions on transported tests. For an improper integral, decoding commutes with a limit only in the transported topology on an existing limit; failure of convergence is recorded separately rather than encoded as a number. For example, $E(1/3)\otimes E(3)=E(1)$ is a finite arithmetic check, whereas $E(\int_1^\infty e^t\,dt)$ is undefined as a finite complex value. A pole may instead be an admissible meromorphic germ. Its residue is a distinct observable on that carrier.

**Proposition 5.1 (amplitude bridge).** Suppose two moduli charts represent the same oriented chain up to boundary identifications, $f$ is an orientation-preserving change of coordinates on the interiors and $\omega_1=f^*\omega_2$. Assume either absolute convergence or identical transported compact regulators. Then their integrated amplitudes agree. If the forms differ by $d\lambda$, equality additionally requires the integral of $\lambda$ on the remaining oriented boundary to vanish, or a matched cancellation in the continuation.

*Proof.* Apply the change-of-variables theorem on compact subchains. Internal faces cancel by opposing orientation when their induced forms and sector labels agree. Absolute convergence permits exhaustion of the chain. For a fixed regulator no exchange of limit is needed. Stokes' theorem gives the additional boundary term. The encoded statement follows from (5.15). A reversed orientation requires its sign; a chart with missing cells is not the same chain. $\square$

This is a `MathBridgeRecord` in the sense of [C2], with source/target chains, Jacobian and pullback map, preservation of the specified integral, and proof status conditional on the hypotheses. An equality of residues is a weaker bridge whose expected loss includes the analytic part of the amplitude. Neither is an unconditional claim of equivalence of complete physical theories.

# 5.1 Closed-string amplitudes

Lecture locus [1], section 5.1, pp. 157–168.

## 5.1.1 Surfaces, asymptotic ends, and coupling order

An external closed state is represented by a cylindrical end with a state inserted on a cut. The state–operator correspondence of Chapter 4 replaces the cut by a puncture with an assigned local coordinate. The Polyakov path integral integrates over embeddings and metrics modulo diffeomorphisms and Weyl transformations. Gauge fixing produces matter, ghost and moduli factors. The integration on the quotient is not an unconstrained matter correlation.

For a cell decomposition $\chi=V-E+F$. Splitting an edge adds one vertex and one edge; cutting a face by an edge adds one face and one edge. Thus subdivision preserves $\chi$. The torus side-paired square has one vertex, two edges and one face, so $\chi=\mathsf Z_{\mathbb Z}$. The sphere has $\chi=2$. Removing a disk lowers $\chi$ by one; gluing circles subtracts the Euler characteristic of their intersection, which is neutral. Hence the connected sum has $\chi_1+\chi_2-2$. Each handle lowers the characteristic by two, each actual boundary by one. A marked point on the compactification does not remove a cell; an excised puncture does. These operations are distinct topology witnesses.

With $R^{(2)}$ twice the Gaussian curvature and outward-normal convention for $k_g$, the constant dilaton contribution, including smooth boundaries, is

$$ S_{\Phi_*}=\Phi_*\left(\frac{1}{4\pi}\int_\Sigma \sqrt g R^{(2)}+\frac{1}{2\pi}\int_{\partial\Sigma}k_g ds\right)=\Phi_*\chi.\tag{5.1}$$

This is Gauss–Bonnet in the chosen convention. With $g_s=e^{\Phi_*}$ the compact genus-$g$ closed surface carries $g_s^{2g-2}$; each canonically normalized closed external state supplies $g_s$. Thus the weight is $g_s^{2g-2+n_c}$. A genus increase at fixed states costs $g_s^2$. A sphere vacuum is order $g_s^{-2}$ and a four-point sphere order $g_s^2$. The unrescaled geometric closed kinetic term is order $g_s^{-2}$, so canonical normalization writes a geometric fluctuation as $g_sh$ up to dimensionful factors. The coupling exponent is a signed rational value in the witness arithmetic. For $g=1,n_c=\mathsf Z_{\mathbb N}$ its value is the additive identity, not a missing coupling: $g_s^{\mathsf Z_{\mathbb Q}}=1$.

For separating sewing, take surfaces with genera $g_1,g_2$ and $n_1,n_2$ external states after removal of their internal node marks. Each original component has one additional closed insertion. The total exponent is $(2g_1-2+n_1+1)+(2g_2-2+n_2+1)=2(g_1+g_2)-2+n_1+n_2$. For nonseparating sewing the starting genus is $g-1$ with $n_c+2$ insertions, giving the same exponent $2g-2+n_c$. This verifies consistency of the perturbative topology ledger. Counting the excised punctures in $\chi$ and also including the same external normalization would double count them. The sewing checks require matched normalization of the internal pairing, not just the combinatorial exponent.

## 5.1.2 Tree gauge slice and BRST descent

On the sphere, a holomorphic conformal Killing field regular at every point is $v(z)=\epsilon_{\mathsf Z_{\mathbb N}}+\epsilon_1z+\epsilon_2z^2$. In the chart $u=1/z$, the vector transforms with $du/dz=-z^{-2}$; terms of degree above two would have a pole at $u=\mathsf Z_{\mathbb C}$. There are three complex Killing directions, and the global group is $PSL(2,\mathbb C)$. Fix three distinct punctures. Their evaluation matrix and real determinant are

$$ M=\begin{pmatrix}1&z_1&z_1^2\\1&z_2&z_2^2\\1&z_3&z_3^2\end{pmatrix},\qquad
|\det M|^2=|z_{12}z_{13}z_{23}|^2.\tag{5.16}$$

Subtract the first row and factor the two differences; the remaining minor is $z_3-z_2$. The absolute square is the real Jacobian. The six real ghost Killing directions are saturated by $c\bar c V$ at the fixed punctures, where each matter $V$ has weights $(1,1)$. Remaining punctures are integrated. With a common sphere normalization suppressed, for $n\ge3$,

$$\begin{aligned}
\mathcal A_{\mathsf Z_{\mathbb N},n}={}&g_s^{n-2}\int_{\Gamma_{\mathsf Z_{\mathbb N},n}}\prod_{i=4}^{n}d^2z_i\\
&\times\left\langle (c\bar c V_1)(z_1)(c\bar c V_2)(z_2)(c\bar c V_3)(z_3)\prod_{i=4}^n V_i(z_i)\right\rangle .
\end{aligned}\tag{5.17}$$

The product is in the fixed ghost orientation; coincidence loci are excluded until the chosen continuation is specified. A matter primary transforms with $|f'|^2$; its area density is the pullback of the same form. The ghost weights cancel its weight in an unintegrated insertion. Thus gauge-frame invariance is the amplitude bridge of Proposition 5.1. 

**Remark 5.1a (unsaturated ghosts and orbit volume; not a second proposition).** A formal product of an unsaturated ghost integral and an infinite orbit volume is not a justified numerical product. With fewer than three distinct sphere punctures the action has a stabilizer, so the expression does not define a two-point scattering integral. A two-point BPZ pairing is instead valid kinetic data. The projective group quotient and discrete automorphism multiplicities must be counted once.

From Chapter 4, $sV_h=c\partial V_h+h\partial c\,V_h$ and $s(cV_h)=(1-h)c\partial c\,V_h$. In particular $sV_1=\partial(cV_1)$. On an ordered interval $[a,b]$ the BRST commutator with its integrated vertex is $(cV)(b)-(cV)(a)$. Choose consistent signs of the bulk descent forms $U^{(\mathsf Z_{\mathbb N})},U^{(1)},U^{(2)}$ so that $sU^{(1)}=dU^{(\mathsf Z_{\mathbb N})}$ and $sU^{(2)}=dU^{(1)}$, with $U^{(\mathsf Z_{\mathbb N})}=c\bar c V$ and the top form proportional to $d^2zV$. A primitive in the admissible ghost carrier gives an exact moduli form after commuting the BRST charge through antighost insertions. For a regulated chain $\Gamma_\epsilon$,

$$\delta_Q\mathcal A_{\Gamma_\epsilon}=\int_{\Gamma_\epsilon}d\lambda=\int_{\partial\Gamma_\epsilon}\lambda.\tag{5.18}$$

There are induced faces around deleted collisions and long cylinders. A local exact state is not thereby proven to decouple from the full integral. The contract distinguishes a closed representative, a primitive in the correct space, and the integrated boundary test. Continuation must preserve the physical prescription [8]; cancellation of boundaries is a separate physical-mathematical obligation.

## 5.1.3 Sewing factors and physical poles

At two punctures choose local coordinates $u,v$ vanishing at the node. Sew $uv=q$, where $q=e^{-T+i\theta}$, $T>\mathsf Z_{\mathbb R}$, and $\theta$ runs through a full $2\pi$ period in the specified orientation. The measure $d^2q/|q|^2=dT\,d\theta$ is a positive density; orientations at the cut are recorded separately. The matter-level evolution, including intercepts, is

$$K(T,\theta)=e^{-T(h+\bar h-2)+i\theta(h-\bar h)}.\tag{5.19}$$

On an integer-spin lattice the angular integral is $2\pi\delta_{h-\bar h,\mathsf Z_{\mathbb Z}}$. If $\Re L^+>\mathsf Z_{\mathbb R}$, with $L^+=h+\bar h-2$, the remaining integral from $T_{\mathsf Z_{\mathbb N}}$ to infinity is $e^{-T_{\mathsf Z_{\mathbb N}} L^+}/L^+$. The pole at $L^+=\mathsf Z_{\mathbb C}$ has residue one in this length coordinate; changing $T_{\mathsf Z_{\mathbb N}}$ changes the analytic part, not the residue. The full total-weight description uses ghost contributions and antighost zero modes rather than subtracting the intercept a second time. For a physical Lorentzian process the choice of Feynman contour is additional data, not inferred by formally dividing by the neutral constraint.

Let $G_{IJ}$ be the nondegenerate sewn BPZ pairing after insertion of the required ghost zero modes. The identity is $\sum_{I,J}|I\rangle(G^{-1})^{IJ}\langle J|$. With node covectors $V_L,V_R$ the contraction is $V_LG^{-1}V_R^t$ when the evolution is the identity on the selected degenerate shell. With a general evolution matrix insert it between the appropriate node map and pairing. Grade, endpoint and momentum selection must all be checked. A null radical must be handled before inversion; a nonorthogonal basis requires the inverse Gram matrix rather than the squared entries of each covector.

At a physical pole, BRST-exact states decouple under the admissible primitive and boundary hypotheses. The physical cohomology with its pairing can then replace the full intermediate block. Equality of the resulting residue is not equality of the analytic part away from the pole. A finite reduction must preserve the complete relevant shell, its pairings and the node maps. Chapter 5.7 gives a counterexample to deleting states with vanishing individual covector entries.

## 5.1.4 Four closed tachyons

Use the projective frame $(z_1,z_2,z_3,z_4)=(\mathsf Z_{\mathbb C},z,1,\infty)$. All momenta incoming; closed tachyons have $p_i^2=4/\alpha'$. Define $s=-(p_1+p_2)^2$, $t=-(p_2+p_3)^2$, $u=-(p_1+p_3)^2$. Momentum conservation gives $s+t+u=-16/\alpha'$. Consequently $\alpha'p_1\cdot p_2=-4-\alpha's/2$, and similarly for the $t$ channel. The fourth insertion is a weighted BPZ limit: all matter factors involving $p_4$ scale as $|z_4|^{-4}$; the ghost factor contributes $|z_4|^4$, leaving a finite quantity.

Set $a=-1-\alpha's/4$, $b=-1-\alpha't/4$ and $d=1-a-b=-1-\alpha'u/4$. Then

$$ I(a,b)=\int_{\mathbb C}d^2z\,|z|^{2a-2}|1-z|^{2b-2}
=\pi\frac{\Gamma(a)\Gamma(b)\Gamma(1-a-b)}{\Gamma(1-a)\Gamma(1-b)\Gamma(a+b)}.\tag{5.2}$$

At the origin, the radial exponent is $2\Re a-1$, and at one the corresponding exponent is $2\Re b-1$. At infinity the exponent is $2\Re(a+b)-3$. The common domain is $\Re a,\Re b>\mathsf Z_{\mathbb R}$ and $\Re(a+b)<1$. The complex powers here are powers of positive real moduli; when the parameters are complex the coefficients in the two analytic factors are not conjugates.

For a direct derivation in the real subdomain, represent $|z|^{-2(1-a)}$ and $|1-z|^{-2(1-b)}$ by Gamma integrals with positive parameters $u,v$. The Gaussian integral over $z$ equals $\pi/(u+v)\exp[-uv/(u+v)]$. Put $u=\lambda x$, $v=\lambda(1-x)$, with Jacobian $\lambda$. The $\lambda$ integral gives $\Gamma(1-a-b)[x(1-x)]^{a+b-1}$. The remaining powers of $x$ and $1-x$ become $x^{b-1}(1-x)^{a-1}$, giving $B(b,a)$. Dividing by $\Gamma(1-a)\Gamma(1-b)$ yields (5.2). Holomorphy on the convergence domain and meromorphic continuation extend the identity. With canonical fields the remaining factors are $g_s^2(2\pi)^D\delta^{(D)}(\sum p_i)$ and the common sphere normalization. A different complex area convention changes that normalization, not the invariant pole locations.

Near the first collision, take $|z|<r_{\mathsf Z_{\mathbb N}}<1$. Define $C_N(b)=(1-b)_N/N!$, including $C_{\rm REF}=1$. The product of the analytic expansions is $\sum_{m,n\ge \mathsf Z_{\mathbb N}}C_mC_n z^m\bar z^n$. Full angle integration retains $m=n=N$; the resulting radial contribution is $\pi C_N(b)^2r_{\mathsf Z_{\mathbb N}}^{2(a+N)}/(a+N)$. Therefore

$$\operatorname{Res}_{a=-N}I=\pi C_N(b)^2,\qquad \alpha's=4(N-1),\qquad \operatorname{Res}_s I=-\frac4{\alpha'}\operatorname{Res}_a I.\tag{5.20}$$

The reference level coefficient equals one; at level one it is $(1-b)^2$ times $\pi$. At special kinematics the polynomial vanishes. This is a verified cancellation of the residue of this process, not evidence that the physical level is absent. Other simultaneous singularities need a specified local multivariable limit. The three collision points are related by projective coordinate changes and permutation of external states. The Gamma quotient is manifestly symmetric in $a,b,d$; this provides a check but the symmetry alone does not establish the physical sewing data.

# 5.2 Amplitudes involving open strings

Lecture locus [1], section 5.2, pp. 168–16A.

## 5.2.1 Boundary curvature and topology

**Exercise 5.2.1 (geodesic curvature of a disk).** For a disk of radius $R$, the outward normal is $n=(\cos\theta,\sin\theta)$ and the counterclockwise tangent is $t=(-\sin\theta,\cos\theta)$. With $ds=R\,d\theta$, $\nabla_t n=t/R$, so $k_g=t\cdot\nabla_t n=1/R$. There is no factor of one half. The flat disk has neutral bulk curvature and boundary integral $2\pi$, hence $\chi=1$. On an annulus the outward normal on the inner boundary points radially inward and gives $-2\pi$, while the outer circle gives $2\pi$. The sum has neutral value without either contribution being absent. Removing $b$ disks from a genus-$g$ orientable surface gives $\chi=2-2g-b$. Corners, if used in an intermediate representative, require their own Gauss–Bonnet angle contributions or a smooth limiting chart.

Choose $g_o^2=g_s$ with dimensionful normalization absorbed into the external states. For $n_c$ closed and $n_o$ open insertions, the compact-topology convention gives

$$ g_s^{-\chi}g_s^{n_c}g_o^{n_o}=g_s^{2g-2+b+n_c+n_o/2}.\tag{5.3}$$

A disk with two open vertices is order one; three cost $g_o$; an annulus vacuum is order one. A separating open sewing identifies one interval, of Euler characteristic one, giving $\chi=\chi_1+\chi_2-1$. The two additional external open fields supply $g_o^2=g_s$, precisely the required power. Adding a handle at fixed boundary data costs $g_s^2$; a new boundary at fixed genus costs $g_s$. A boundary puncture marking a strip is not an additional hole. The signed rational exponent profile preserves each of these distinctions and rejects an exponent operation that treats the numerator's positive address as its value.

## 5.2.2 Distribution of punctures and the disk gauge group

A disk is conformally represented by the upper half-plane with a real projective boundary. Allocate labeled insertions to boundaries, keeping each boundary's cyclic order. For an oriented theory reversal is a separate cell; it can be related to the original only after checking its matter/ghost sign and Chan–Paton trace. For distinct branes a boundary-changing operator with labels $AB$ can compose with $BC$ to an $AC$ sector. Matrix units obey $e_{AB}e_{CD}=\delta_{BC}e_{AD}$, but a forbidden intermediate boundary label is not a physical zero field inserted in an allowed sector. Trace closure requires the boundary cycle to return to its starting label. Reordering odd fields contributes their parity sign. Hence an unordered multiset of endpoints is insufficient to replay an amplitude.

The disk group $PSL(2,\mathbb R)$ has three real conformal Killing generators. Three distinct boundary positions in a fixed cyclic cell can fix the group; alternatively one bulk position $z$ and one boundary point $x$ supply three conditions. A frame $z=i,x=\mathsf Z_{\mathbb R}$ is convenient. Doubling turns the mixed ghost determinant into $c(z)c(\bar z)c(x)$, with phase determined by the real slice orientation. On a freely acted-on component, $\dim_{\mathbb R}\mathcal M_{\mathsf Z_{\mathbb N},1;n_c,n_o}=2n_c+n_o-3$. A disk with too few independent conditions has a stabilizer; a negative expression from this dimension formula is not the number of actual moduli. Boundary labels, bulk punctures and the residual group all belong to the gauge witness.

# 5.3 Open-string tree amplitudes

Lecture locus [1], section 5.3, pp. 16A–178.

## 5.3.1 Ordered gauge fixing

Fix three distinct boundary positions $x_a,x_b,x_c$; the ghost correlator is $(x_a-x_b)(x_a-x_c)(x_b-x_c)$ with the chosen sign. Remaining matter vertices have weight one and are integrated over the ordered real intervals. Unintegrated $cV$ is weight neutral. At infinity use the weighted outgoing state. For $n$ distinct external labels there are $(n-1)!$ cyclic orders before further symmetries of the data; orientation reversal is not divided out unless the theory and normalization specify that quotient. The orientation sign and the integration Jacobian are carried together. Taking the absolute value at a stage where odd operators still require oriented products can lose information.

## 5.3.2 Three tachyons

The open tachyon has $p_i^2=1/\alpha'$. With $\sum p_i=\mathsf Z_V$, each pair satisfies $2\alpha'p_i\cdot p_j=-1$. The matter kernel on the boundary is $\prod_{i<j}|x_i-x_j|^{-1}$. It cancels the ghost determinant magnitude. In the frame $(L,1,\mathsf Z_{\mathbb R})$, $L>1$, the determinant is $L(L-1)$ and the matter kernel its inverse before taking $L\to\infty$. The two cyclic orders then give

$$\mathcal A_{3o}=g_o\mathcal N(2\pi)^r\delta^{(r)}\left(\sum_i p_i\right)
\left[\operatorname{Tr}(\lambda_1\lambda_2\lambda_3)+\operatorname{Tr}(\lambda_1\lambda_3\lambda_2)\right].\tag{5.21}$$

Here $r=p+1$ is the worldvolume dimension, $p$ in this expression labels the brane, and $\mathcal N$ is the common normalization. For one brane and unit Chan–Paton generators the trace sum is two. A coupling $g_s^2$ would disagree with the disk weight $g_s^{-1+3/2}$. The conservation delta has support on tangent momenta; transverse momentum is not integrated in the fixed-brane boundary condition. This distinguishes a broken translation symmetry from an absent normal coordinate.

## 5.3.3 Four tachyons and the Veneziano integral

On an ordered cell take $(x_1,x_2,x_3,x_4)=(\mathsf Z_{\mathbb R},x,1,\infty)$ with $\mathsf Z_{\mathbb R}<x<1$. The open shell gives $s+t+u=-4/\alpha'$. The Koba–Nielsen factors reduce to $x^{-\alpha's-2}(1-x)^{-\alpha't-2}$ after the ghost determinant and outgoing limit. With $a=-1-\alpha's$, $b=-1-\alpha't$,

$$ B(a,b)=\int_{\mathsf Z_{\mathbb R}}^1 dx\,x^{a-1}(1-x)^{b-1}=\frac{\Gamma(a)\Gamma(b)}{\Gamma(a+b)}.\tag{5.4}$$

In the convergent region $\Re a,\Re b>\mathsf Z_{\mathbb R}$, the product of Gamma integrals with $u=\lambda x,v=\lambda(1-x)$ has Jacobian $\lambda$ and separates into $\Gamma(a+b)B(a,b)$. The full oriented amplitude is a sum of six cyclic orders, each with the corresponding ordered Chan–Paton trace, $g_o^2$ and the tangent momentum delta. For a single brane the pairs of reversed orders give twice the sum of the three adjacent channel Beta functions. Interchanging the adjacent invariants within one cell uses $x\mapsto1-x$; other permutations change the cells or their labels. Integrating the entire cell twice under different channel descriptions is not crossing symmetry.

Let $r_{\mathsf Z_{\mathbb N}}\in(\mathsf Z_{\mathbb R},1)$. The expansion on $[\mathsf Z_{\mathbb R},r_{\mathsf Z_{\mathbb N}}]$ is $(1-x)^{b-1}=\sum_{N\ge \mathsf Z_{\mathbb N}}C_N(b)x^N$. Termwise integration in the convergence region followed by meromorphic continuation gives

$$\begin{aligned}
B_{[\mathsf Z_{\mathbb R},r_{\mathsf Z_{\mathbb N}}]}&=\sum_{N\ge \mathsf Z_{\mathbb N}}\frac{C_N(b)r_{\mathsf Z_{\mathbb N}}^{a+N}}{a+N},\\
\operatorname{Res}_{a=-N}B&=C_N(b),\qquad s=(N-1)/\alpha',\qquad \operatorname{Res}_s B=-C_N(b)/\alpha'.
\end{aligned}\tag{5.22}$$

The remainder of the integration interval has no pole in this variable near an isolated pole, subject to the other endpoint continuation. The first three coefficients are $1$, $1-b$, $(1-b)(2-b)/2$. The massless level contributes a momentum-linear polynomial before the color sum. In the abelian amplitude adjacent-channel residues can cancel because reversing two charged ordered contributions gives the opposite sign while the traces agree. Such a cancellation is a relation among occupied channel witnesses. The open vector state itself remains in the spectrum.

Under $x=e^{-T}$ the endpoint integrand becomes $C_Ne^{-T(a+N)}dT$, with the integration bounds reversed by the coordinate derivative. Its denominator is the open length generator $L_{\mathsf Z_{\mathbb N}}-1=a+N$. In the closed case the angle imposes equal left/right grades and the generator is $2(a+N)$, producing the squared coefficient and factor $\pi$. The two integrals share a scalar structure but do not identify the open and closed Hilbert spaces or their physical mass slopes.

**Proposition 5.2 (certified collision series).** For real $b>\mathsf Z_{\mathbb R}$, integer $M\ge \mathsf Z_{\mathbb N}$, and $\mathsf Z_{\mathbb R}<r_{\mathsf Z_{\mathbb N}}<1$, take $\rho=r_{\mathsf Z_{\mathbb N}}(1+|b|/(M+2))<1$. The tail of the analytic power series after grade $M$, uniformly for $|x|\le r_{\mathsf Z_{\mathbb N}}$, satisfies

$$ \left|\sum_{n=M+1}^{\infty}C_n(b)x^n\right|
\le \frac{|C_{M+1}(b)|r_{\mathsf Z_{\mathbb N}}^{M+1}}{1-\rho}.\tag{5.23}$$

*Proof.* For $n\ge M+1$, $|C_{n+1}|/|C_n|=|1-b+n|/(n+1)\le 1+|b|/(n+1)$ whenever $C_n\ne \mathsf Z_{\mathbb R}$. Multiply by $r_{\mathsf Z_{\mathbb N}}$. If a coefficient vanishes and the series terminates, the remaining tail is neutral. Otherwise each successive term is bounded by a geometric ratio $\rho$. Sum the geometric bound. The same argument with $|b|$ works for complex $b$ for the analytic series. For real $a>\mathsf Z_{\mathbb R}$ the bound can be integrated with the positive weight $x^{a-1}$; a sharper bound integrates the first omitted power and divides by $a+M+1$. For the closed angular series, the ratio bound is squared and the integrated denominator uses $2(a+M+1)$. These are explicit convergence-domain certificates, not uniform estimates across a pole. $\square$

As a rational test use $b=1/2$, $r_{\mathsf Z_{\mathbb N}}=1/2$ and $M=8$. All coefficients are positive and the actual ratio is below $1/2$. The bound in (5.23) uses the looser declared $\rho$. The verification code below evaluates the exact bound and checks a finite omitted block. The inequality follows from the proof, not from the number of sampled terms.

## 5.3.4 Three gluons and the effective gauge operator

In the doubled Neumann description take $j^\mu=i\sqrt{2/\alpha'}\partial Y^\mu$ with $jj\sim\eta/(x-y)^2$, and $k_i=\sqrt{2\alpha'}p_i$. The contraction with $:e^{ip_iX}:$ is $k_i^\mu/(x-x_i)$. For the vertex $\epsilon_i\cdot j\,e^{ip_iX}$, define $E_i=\sum_{j\ne i}\epsilon_i\cdot k_j/(x_i-x_j)$. Wick expansion gives the product $E_1E_2E_3$ plus three terms $\epsilon_i\cdot\epsilon_j E_k/(x_i-x_j)^2$. The exponent correlator is constant on the massless three-point shell, where $p_i^2=p_i\cdot p_j=\mathsf Z_{\mathbb R}$. In the frame $(L,1,\mathsf Z_{\mathbb R})$ and with $p_i\cdot\epsilon_i=\mathsf Z_{\mathbb R}$, the first factor satisfies $L(L-1)E_1=\epsilon_1\cdot k_2$, while $E_2\to\epsilon_2\cdot k_3$, $E_3\to\epsilon_3\cdot k_1$. Multiplying the terms by the ghost determinant and taking the outgoing limit yields, up to common normalization,

$$ K_{123}=\sum_{\rm cyc}(\epsilon_1\cdot\epsilon_2)(\epsilon_3\cdot p_1)
+2\alpha'(\epsilon_1\cdot p_2)(\epsilon_2\cdot p_3)(\epsilon_3\cdot p_1).\tag{5.24}$$

The cyclic linear expression is half the standard sum with momentum differences. Reversal changes its sign by momentum conservation and transversality; the cubic product changes sign by three such replacements. Thus the color structure is $g_oK_{123}\operatorname{Tr}(\lambda_1[\lambda_2,\lambda_3])$. It vanishes for commuting generators. The Ward test $\epsilon_1=p_1$ kills the cubic product by $p_1\cdot p_2=\mathsf Z_{\mathbb R}$; the second linear term vanishes by the same shell property and the first and third cancel by $p_1\cdot\epsilon_2=-p_3\cdot\epsilon_2$. Cyclic symmetry yields the other tests. This derivation is analytic in momenta: strictly real three-point massless momenta may be collinear, obscuring the nontrivial tensor structure. The witness carries that continuation rather than inferring a missing cubic interaction.

For Hermitian generators the leading effective action uses $-\tfrac14\operatorname{Tr}F_{\mu\nu}F^{\mu\nu}$ with $F=dA+ig_{YM}A\wedge A$. The cubic cross term produces the linear tensor and the quartic square is required by gauge invariance; it can be checked against four-point amplitudes after subtracting exchange contributions. The bosonic cubic momentum structure is consistent with a term proportional to $\alpha'\operatorname{Tr}(F_\mu{}^\nu F_\nu{}^\rho F_\rho{}^\mu)$, with the phase and overall coefficient depending on the convention. The linearized field strength is unchanged by $\epsilon\mapsto\epsilon+\lambda p$. On-shell amplitudes do not uniquely determine off-shell actions: invertible local field redefinitions and equation-of-motion terms can change their expression. The bridge must identify the on-shell observable, not assert literal equality of Lagrangian densities.

# 5.4 Strings in curved backgrounds

Lecture locus [1], section 5.4, pp. 178–185.

## 5.4.1 The metric as a worldsheet deformation

The Euclidean worldsheet metric action for a target metric $G$ is

$$ S_G=\frac1{4\pi\alpha'}\int d^2\sigma\sqrt g\,g^{ab}G_{\mu\nu}(X)\partial_aX^\mu\partial_bX^\nu.\tag{5.25}$$

The conformal chart with ordinary area has the coefficient $1/(\pi\alpha')$ multiplying $G_{\mu\nu}\partial X^\mu\bar\partial X^\nu$. Perturbing $G=\eta+h$ gives an integrated graviton vertex when $h$ is Fourier expanded. The weights and higher OPE poles impose the massless shell and primary conditions of Chapter 4. An infinitesimal target diffeomorphism shifts $h_{\mu\nu}$ by $\partial_\mu\xi_\nu+\partial_\nu\xi_\mu$ in the linearized metric description, matching the longitudinal BRST direction. The target diffeomorphism acts on the image of the embedding, not on the worldsheet coordinate labels. The distinction belongs to the equivalence slot of the witness. In Euclidean perturbation theory $e^{-\delta S}=1-\delta S+(\delta S)^2/2+\cdots$, with $\delta S=\int d^2z\,V_h$. Contact singularities in the second term of positive order two require an integration and subtraction convention; normal ordering of individual vertices alone is not a renormalization prescription for their collision.

Raising and lowering indices with $\eta$ at this order gives

$$\begin{aligned}
\Gamma^{(1)\rho}_{\mu\nu}&=\tfrac12(\partial_\mu h_\nu{}^\rho+\partial_\nu h_\mu{}^\rho-\partial^\rho h_{\mu\nu}),\\
R^{(1)}_{\mu\nu}&=\tfrac12(\partial_\mu\partial^\rho h_{\rho\nu}+\partial_\nu\partial^\rho h_{\rho\mu}-\Box h_{\mu\nu}-\partial_\mu\partial_\nu h^\rho{}_\rho).
\end{aligned}\tag{5.26}$$

The second line follows by subtracting $\partial_\nu\Gamma^{(1)\rho}_{\mu\rho}$ from $\partial_\rho\Gamma^{(1)\rho}_{\mu\nu}$. In de Donder gauge, $\partial^\rho h_{\rho\mu}=\partial_\mu h^\rho{}_\rho/2$, so $R^{(1)}_{\mu\nu}=-\Box h_{\mu\nu}/2$. In transverse traceless gauge a plane wave with neutral $p^2$ gives the physical spin-two polarizations. The dilaton and trace combination depend on the frame. Ricci-flatness is a tensor equation, not the absence of curvature or a requirement of a vanishing Riemann tensor. The encoded linearized curvature is $E_{T^*\otimes T^*}(R^{(1)})$, so a certified neutral curvature contraction does not delete the geometric carrier.

## 5.4.2 Covariant fluctuations and the leading beta function

Use the exponential map $X=\exp_{\bar X}\xi$, where $\xi$ is a section of the pullback tangent bundle over the reference map. The Levi-Civita covariant derivative $D_a\xi^\mu=\partial_a\xi^\mu+\Gamma^\mu_{\rho\lambda}(\bar X)\partial_a\bar X^\rho\xi^\lambda$ is required even when the target metric is locally normal at one point. In normal coordinates $Y$ at a fixed target point the metric expansion begins $G_{\mu\nu}(Y)=\eta_{\mu\nu}-R_{\mu\rho\nu\sigma}Y^\rho Y^\sigma/3+O(Y^3)$. An expansion along an entire varying background cannot use that single Taylor vertex in isolation.

To obtain the second variation, vary along target geodesics $X_s=\exp_{\bar X}(s\xi)$ with $D_s\partial_s X_s=\mathsf Z_V$. Torsion-freedom gives $D_s\partial_aX_s=D_a\partial_sX_s$. Commuting these derivatives produces the curvature, with convention $R(U,V)=[\nabla_U,\nabla_V]-\nabla_{[U,V]}$. For a sphere $G(R(U,V)V,U)>\mathsf Z_{\mathbb R}$ on an orthonormal spacelike pair. The quadratic action is

$$ S^{(2)}=\frac1{4\pi\alpha'}\int \sqrt g\left[G(D_a\xi,D^a\xi)-G(R(\xi,\partial_a\bar X)\partial^a\bar X,\xi)\right].\tag{5.27}$$

Indeed the first derivative of $G(\partial_aX_s,\partial^aX_s)$ is $2G(D_a\xi,\partial^a X_s)$; differentiating once more yields the derivative square and the curvature term, with the sign following from the curvature symmetries. The factor $1/2$ in the Taylor expansion cancels the derivative factor two. This derives the relevant coefficient from a covariant Hessian rather than identifying a local coordinate Taylor coefficient with the entire counterterm.

In a target orthonormal frame the free momentum-space inverse is $2\pi\alpha'\delta^{AB}/k^2$ in the Euclidean calculation. On the shell $\mu<|k|<\Lambda$ the coincident contraction is

$$ 2\pi\alpha'\int_{\mu<|k|<\Lambda}\frac{d^2k}{(2\pi)^2 k^2}=\alpha'\log(\Lambda/\mu).\tag{5.28}$$

Tracing the curvature insertion in (5.27) gives the Ricci contraction. The effective metric at scale $\mu$ is $G_{\rm bare}-\alpha'\log(\Lambda/\mu)R+\cdots$, so at fixed bare data its logarithmic scale derivative begins $+\alpha'R$. In the covariant pure-metric bosonic scheme used in the source,

$$ \beta^G_{\mu\nu}=\alpha'R_{\mu\nu}+\frac{(\alpha')^2}{2}R_{\mu\rho\sigma\lambda}R_\nu{}^{\rho\sigma\lambda}+O((\alpha')^3).\tag{5.5}$$

Only the first coefficient was derived by (5.27)–(5.28). The second is the established two-loop result quoted in [3,7] and is not independently derived by the one-loop calculation. A positive-definite Ricci-flat metric with nonzero Riemann tensor has positive trace of the quadratic Riemann contraction at that point. Thus a proposed replacement of the second term by a Ricci square would fail this test. In Lorentzian signature the analogous curvature square need not be positive, so the diagnostic must retain its signature hypothesis. The expansion is in small dimensionless curvature in string units and its derivatives, not in $g_s$; changing genus order does not implement a sigma-model loop correction.

**Proposition 5.3 (scheme bridge).** For an invertible, differentiable field redefinition $F$ on a chosen space of background couplings $g^I$, independent of renormalization scale explicitly, the beta vector transforms as

$$ \beta'{}^I(F(g))=\frac{\partial F^I}{\partial g^J}\beta^J(g).\tag{5.29}$$

Here the derivative can be a functional derivative on local field spaces. In a common domain where this derivative is invertible, neutral beta vectors correspond under the transformation. Proof is the chain rule along the renormalization group flow. At finite order the transformation and equations must be truncated consistently; field redefinitions at order $\alpha'$ can change higher coefficients. In the exact case a scheme change of this kind is an isomorphism of the declared flow description, not an additional physical beta function. An explicitly scale-dependent redefinition contributes an additional scale derivative, which must be included. The result does not establish equivalence of arbitrary backgrounds without global and conformal consistency. $\square$

For the witness, keep the metric, two-form, dilaton, field redefinition, scale, regulator, subtraction convention, expansion order and residual estimate in distinct fields. A neutral residual at a stated order is not a proof of exact Weyl invariance. Repeating a numerical beta calculation at the same cutoff cannot certify the uncomputed higher terms. This is the evidence-gap axiom applied to renormalization.

## 5.4.3 Weyl variation, the two-form and the dilaton

In $d_{\rm ws}=2+\epsilon$, $g_{ab}\mapsto e^{2\omega}g_{ab}$ gives $\sqrt g\mapsto e^{d_{\rm ws}\omega}\sqrt g$ and $g^{ab}\mapsto e^{-2\omega}g^{ab}$. Thus $\sqrt g g^{ab}$ scales by $e^{\epsilon\omega}$. Multiplying the first-order term $\epsilon\omega$ by a counterterm proportional to $1/\epsilon$ produces a finite Weyl variation. Setting the dimension to two prematurely would erase the trace contribution. The Weyl coefficients include improvements and the central anomaly, not solely the bare metric beta vector. The worldsheet renormalization scale, worldsheet time, physical target time and genus expansion parameters are separate witness types.

For $B=\tfrac12B_{\mu\nu}dX^\mu\wedge dX^\nu$, the Euclidean antisymmetric coupling is $i/(2\pi\alpha')\int X^*B$ in the declared orientation. Its gauge shift $B\mapsto B+d\Lambda$ changes the integral by a boundary term; an open-string boundary gauge field can compensate it. For a variation $\xi$ of the embedding, Cartan's identity gives $\delta X^*B=X^*(\iota_\xi H)+dX^*(\iota_\xi B)$ with $H=dB$. A closed two-form can give nontrivial global holonomies, and a nonclosed two-form couples to the local map through $H$. Neither a lack of worldsheet metric dependence nor a neutral local $H$ makes every global $B$ coupling trivial. The dilaton term is $(4\pi)^{-1}\int\sqrt g R^{(2)}\Phi(X)$ plus its boundary completion.

With $H^2=H_{\mu\nu\rho}H^{\mu\nu\rho}$, a leading convention for Weyl anomaly coefficients is

$$ \bar\beta^G_{\mu\nu}=\alpha'\left(R_{\mu\nu}-\tfrac14 H_{\mu\rho\sigma}H_\nu{}^{\rho\sigma}+2\nabla_\mu\nabla_\nu\Phi\right)+O((\alpha')^2).\tag{5.6}$$

$$ \bar\beta^B_{\mu\nu}=\alpha'\left(-\tfrac12\nabla^\rho H_{\rho\mu\nu}+\nabla^\rho\Phi H_{\rho\mu\nu}\right)+O((\alpha')^2).\tag{5.7}$$

$$ \bar\beta^\Phi=\frac{D-26}{6}+\alpha'\left((\nabla\Phi)^2-\tfrac12\nabla^2\Phi-\tfrac1{24}H^2\right)+O((\alpha')^2).\tag{5.8}$$

The improvement produces the dilaton Hessian in (5.6). The divergence of the three-form can be written with the factor $e^{-2\Phi}$ inside the derivative; expanding it yields precisely the two terms of (5.7). The scalar coefficient is one convention; a combination with the metric trace gives the same joint neutral locus when the other equations hold. The witness uses $\widehat{\bar\beta^G}=\widehat{\mathsf Z}_{T^*\otimes T^*}$, $\widehat{\bar\beta^B}=\widehat{\mathsf Z}_{\Lambda^2}$ and $\widehat{\bar\beta^\Phi}=\widehat{\mathsf Z}_{\mathbb R}$ as distinct conditions. The cancellation of a scalar trace does not imply all tensor equations. For a consistent perturbative background these equations must hold to the relevant order, together with global and quantum requirements. The displayed coefficients are not a proof of all-order consistency.

## 5.4.4 String frame and the linear-dilaton check

The leading target action in string frame, up to an overall constant and boundary terms, is

$$ S_{\rm eff}\propto\int d^DX\sqrt{-G}\,e^{-2\Phi}\left[R+4(\nabla\Phi)^2-\tfrac1{12}H^2-\frac{2(D-26)}{3\alpha'}\right].\tag{5.30}$$

Let $C=2(D-26)/(3\alpha')$. Vary $B$ with $\delta H=d\delta B$ and integrate by parts, keeping boundary terms controlled: the equation is $d(e^{-2\Phi}*H)=\mathsf Z_{\mathrm{Form}}$. Expanding it in components gives (5.7) after multiplying by $-\alpha'/2$. For the dilaton, variation of the prefactor gives $-2\delta\Phi[R+4(\nabla\Phi)^2-H^2/12-C]$. Variation of its kinetic term gives $8\nabla\Phi\cdot\nabla\delta\Phi$; integration by parts with the weighted measure adds $-8(\nabla^2\Phi-2(\nabla\Phi)^2)\delta\Phi$. Dividing the combined variation by $-2$ gives

$$ E_\Phi=R+4\nabla^2\Phi-4(\nabla\Phi)^2-\tfrac1{12}H^2-C.\tag{5.31}$$

For the metric variation at fixed dilaton, the tensor equation is $R_{\mu\nu}+2\nabla_\mu\nabla_\nu\Phi-H_{\mu\rho\sigma}H_\nu{}^{\rho\sigma}/4-G_{\mu\nu}E_\Phi/2=\mathsf Z_{\mathrm{Ten}}$. This follows by varying the weighted Ricci action, whose second derivative of the prefactor cancels the extra dilaton-gradient tensor from the kinetic term. On the joint locus $E_\Phi=\mathsf Z_{\mathbb R}$ it becomes (5.6). In particular the exact leading-order coefficient relationship, with the parentheses made explicit, is

$$\bar\beta^\Phi=-\frac{\alpha'}4 E_\Phi+\frac14 G^{\mu\nu}\bar\beta^G_{\mu\nu}+O((\alpha')^2).\tag{5.32}$$

Expanding the right side cancels the Ricci scalar, leaves $-\alpha'\nabla^2\Phi/2$, produces $-\alpha'H^2/24$, and yields $(D-26)/6$. This tests the normalizations of the entire equation system. For $D>2$, $G_E=e^{-4\Phi/(D-2)}G$ removes the string-frame prefactor of the curvature term. Indeed $G=e^{4\Phi/(D-2)}G_E$ gives the volume factor $e^{2D\Phi/(D-2)}$ and scalar curvature factor $e^{-4\Phi/(D-2)}$, whose product cancels $e^{-2\Phi}$. The scalar derivative terms then remain in a new form. The frame bridge is invertible on a nondegenerate metric with finite dilaton and does not remove the dilaton field.

For $G=\eta$, $B=\mathsf Z_{\mathrm{Form}}$, $\Phi=\Phi_*+v\cdot X$ the leading background equations give $v^2=(26-D)/(6\alpha')$. Independently the matter stress tensor is $T=-:\partial X\cdot\partial X:/\alpha'+v\cdot\partial^2X$. Differentiating the free logarithm twice at each argument gives $\partial^2X^\mu(z)\partial^2X^\nu(w)\sim3\alpha'\eta^{\mu\nu}/(z-w)^4$. The fourth-order pole in $TT$ is therefore $D/2+3\alpha'v^2$. The cross terms organize the improved stress tensor; the resulting Gaussian matter CFT has

$$ c_X=D+6\alpha'v^2,\qquad c_{\rm total}=D+6\alpha'v^2-26.\tag{5.33}$$

At the locus the ghost anomaly cancels; if $D<26$ the required gradient is spacelike in the declared Lorentzian target signature. If $D>26$ it is timelike. The agreement of the leading beta equations with the exact stress central charge is an independent structural check. A nonconstant dilaton means the local coupling grows in some direction and a weak genus expansion need not be uniform. Exact conformal symmetry of the worldsheet and convergence of a spacetime scattering problem remain distinct claims. The constant expectation value controls the genus weight (5.1), rather than serving as another independent coupling once $\Phi_*$ has been specified.

## 5.4.5 Independent linearized two-form worldsheet calculation

The full curved-background two-form coefficient in (5.7) is not derived by the target action alone. A direct check of its normalization is available at first order in a weak two-form on flat target space with constant dilaton. Use free matter with $X^\mu(z,\bar z)X^\nu(\mathsf Z_{\mathbb C})\sim-(\alpha'/2)\eta^{\mu\nu}\log|z|^2$ and the antisymmetric perturbing operator $V=b_{\mu\nu}:\partial X^\mu\bar\partial X^\nu e^{ikX}:$, $b_{\mu\nu}=-b_{\nu\mu}$. At this linear order, different Fourier modes decouple. The holomorphic stress tensor $T=-:\partial X\cdot\partial X:/\alpha'$ yields the double-pole weight $1+\alpha' k^2/4$ by one contraction with the derivative and two contractions with the exponential. A contraction with the derivative and one with the exponential yields the cubic pole $-i\alpha' k^\mu b_{\mu\nu}:\bar\partial X^\nu e^{ikX}:/2$, using $\partial X(z)\partial X(w)\sim-\alpha'/[2(z-w)^2]$ and $\partial X(z)e^{ikX(w)}\sim-i\alpha' k e^{ikX(w)}/[2(z-w)]$. The antiholomorphic result is the corresponding right-index condition. The simple pole is the appropriate derivative of $V$. Thus in transverse gauge $k^\mu b_{\mu\nu}=\mathsf Z_V$ the operator has weights $(1+\alpha'k^2/4,1+\alpha'k^2/4)$.

For the dimensionless coefficient with renormalization scale chosen as inverse worldsheet length, the linear beta coefficient is $(\Delta-2)b=\alpha'k^2 b/2$. Equivalently, contracting the free short-distance fluctuations of $B(X+\xi)$ in a logarithmic momentum shell gives the Taylor contribution proportional to $\alpha'\partial^2 B/2$ to the coarse-grained coupling; differentiating with respect to the inverse-length scale reverses that sign. These two statements use the same scale convention. In position space the beta coefficient on the transverse representative is $-\alpha'\partial^2 B_{\mu\nu}/2$. For a generic polarization the gauge-invariant completion is obtained directly from $H=dB$:

$$\partial^\rho H_{\rho\mu\nu}=\partial^2 B_{\mu\nu}-\partial_\mu\partial^\rho B_{\rho\nu}+\partial_\nu\partial^\rho B_{\rho\mu}.$$

This combination vanishes for a pure gauge $B=d\Lambda$. At non-null momentum one can use the gauge freedom to reach the transverse representative; at null momentum use the cubic-pole closure conditions rather than dividing by $k^2$. The linear gauge-invariant two-derivative coefficient $-\alpha'\partial^\rho H_{\rho\mu\nu}/2$ therefore reproduces (5.7) for flat constant-dilaton backgrounds at first order in $B$. It is an independent free-worldsheet perturbation calculation, not the full nonlinear curved sigma-model loop computation. Terms involving curvature, nonconstant dilaton, higher powers of background fields and higher orders in $\alpha'$ are not derived here.

# 5.5 One-loop amplitudes

Lecture locus [1], section 5.5, pp. 185–1A9.

## 5.5.1 The metric quotient, moduli, and zero modes

After Wick rotation, split a metric variation into its trace, an infinitesimal diffeomorphism, and a representative of the conformal moduli. In two dimensions the trace-free diffeomorphism operator is $(P_1v)_{ab}=\nabla_av_b+\nabla_bv_a-g_{ab}\nabla\cdot v$. For a symmetric traceless field $B^{ab}$ integrate the two symmetric terms by parts:

$$\int_\Sigma\sqrt g\,B^{ab}(P_1v)_{ab}=-2\int_\Sigma\sqrt g\,(\nabla_aB^{ab})v_b+2\int_{\partial\Sigma}B^{ab}n_av_b\,ds.\tag{5.34}$$

The boundary term is absent on a closed surface and vanishes for tangent $v$ with $B^{nt}=\mathsf Z_{\mathrm{Ten}}$ in the specified open ghost carrier. Only with such a domain does $P_1^\dagger B=-2\nabla_aB^{ab}$ follow as the adjoint. The kernel of $P_1$ consists of conformal Killing directions; the kernel of its adjoint pairs with changes of complex structure. They are not the same stationary modes. The former needs $c$ saturation or residual gauge division; the latter needs $b$ insertions. At each moduli coordinate $m^i$, a Beltrami representative $\mu_i$ of the tangent variation defines $B_i=(b,\mu_i)$. Its change under a gauge vector pairs to a neutral contribution by the adjoint relation. The graded product of these insertions supplies the moduli top form. More explicitly, when $m=m(m')$, $B'_j=\sum_i B_i\partial m^i/\partial m'^j$, so the top product acquires the determinant; the corresponding top form is the same geometric object under pullback. Integrate it over the correctly oriented chart. A discrete stabilizer still requires the appropriate quotient multiplicity. This is the local differential form version of Proposition 5.1, with the boundary condition on the adjoint a required witness.

For stable closed surfaces the complex dimension is $3g-3+n_c$ by the quadratic-differential Riemann–Roch count allowing simple poles at marked points. On the unpunctured sphere, three complex conformal Killing fields remain and no quadratic differential of the required regular type exists. On the unpunctured torus there is one complex conformal Killing field and one complex quadratic differential. On the annulus there is one real modulus and one real rotation automorphism. These exceptional cases cannot be obtained by applying the stable dimension formula without checking its assumptions. In witness arithmetic a kernel can be an occupied subspace with nontrivial dimension, whereas an absent kernel report is epistemically unresolved. A vacuum trace of oscillator eigenvalues alone does not supply the ghost zero-mode measure.

## 5.5.2 Closed-string vacuum bubble

### 5.5.2.1 The torus chart and fundamental domain

Take the complex coordinate $z=\sigma^1+\tau\sigma^2$ with $\mathsf Z_{\mathbb R}\le\sigma^i<1$ and $\tau=x+iy$, $y>\mathsf Z_{\mathbb R}$. The oriented lattice is generated by $1,\tau$; the metric $ds^2=|d\sigma^1+\tau d\sigma^2|^2$ has area $y$. Weyl rescaling to unit area yields

$$ g_\tau=\frac1y\begin{pmatrix}1&x\\x&x^2+y^2\end{pmatrix},\qquad \det g_\tau=1.\tag{5.35}$$

For $\gamma=\begin{psmallmatrix}a&b\\c&d\end{psmallmatrix}\in SL(2,\mathbb Z)$, changing the oriented basis and rescaling the coordinate gives $\tau'=(a\tau+b)/(c\tau+d)$. The induced action is $PSL(2,\mathbb Z)$, because opposite matrices induce the same fractional linear map. The sign may remain relevant to stabilizers of marked structures. A generic unpunctured torus has the inversion automorphism $z\mapsto-z$, and special lattices have larger discrete stabilizers. The stationary lattice point $(m,n)=(\mathsf Z_{\mathbb Z},\mathsf Z_{\mathbb Z})$ is recorded as the pair of reference grades, not as an absent point. The group matrix uses signed integer values (including their typed neutral entry); its determinant equal to the multiplicative identity is a separate predicate.

A representative may be selected in $\mathcal F=\{y>\mathsf Z_{\mathbb R}, |x|\le1/2,|\tau|\ge1\}$ with paired boundary edges. To see existence, minimize $|c\tau+d|$ over primitive integer pairs. There are finitely many pairs below each fixed bound since $|c|y$ is bounded there and then $d$ is bounded; thus a minimum exists. Complete the pair to a unimodular matrix, which maximizes $\Im(\gamma\tau)=y/|c\tau+d|^2$. Translate the result into the unit strip. If its modulus were less than one, inversion would raise the imaginary part, contradicting maximality. For interior uniqueness, when $|c|\ge2$ the factor $|c|y$ exceeds one since $y\ge\sqrt3/2$. If $|c|=1$ then the closest integer shift of $x$ is the unshifted one, so $|c\tau+d|\ge|\tau|>1$. Only translations and the trivial projective action preserve the interior representative. The vertical sides are paired by $T:\tau\mapsto\tau+1$, and the circular arcs by $S:\tau\mapsto-1/\tau$. The proof is a replay of the domain selection, not a claim of one unique representative on the identified boundary.

The invariant density follows from the Jacobian $d\tau'=d\tau/(c\tau+d)^2$ and $y'=y/|c\tau+d|^2$. Thus

$$ \frac{d^2\tau'}{(\Im\tau')^2}=\frac{d^2\tau}{y^2}.\tag{5.36}$$

This is the quotient area on moduli space. In a covariant trace convention one may instead keep all target momenta and use $d^2\tau/y$ with a trace of the compensating modular weight; the longitudinal zero modes and ghost factors must be accounted for in translating conventions. The long-tube end is the cusp $y\to\infty$. The entire short-time part of the infinite strip is not an additional independent modular integration domain.

### 5.5.2.2 Cylinder evolution, momentum, and modular invariance

Cut the torus along the spatial period. In circumference-$2\pi$ conventions the cut propagates for $2\pi y$ with twist $2\pi x$. This is worldsheet Euclidean cylinder evolution, not directly target proper time or the clock of a recurrent implementation. From the plane-to-cylinder Schwarzian, $H=L_{\mathsf Z_{\mathbb N}}+\bar L_{\mathsf Z_{\mathbb N}}-(c+\bar c)/24$ and $P_\sigma=(L_{\mathsf Z_{\mathbb N}}-c/24)-(\bar L_{\mathsf Z_{\mathbb N}}-\bar c/24)$. Let $q=e^{2\pi i\tau}$, $\bar q=e^{-2\pi i\bar\tau}$. The trace is $\operatorname{Tr}(q^{L_{\mathsf Z_{\mathbb N}}-c/24}\bar q^{\bar L_{\mathsf Z_{\mathbb N}}-\bar c/24})$. In the transverse bosonic theory there are 24 oscillators each way; the stationary momentum weight is $\alpha'p^2/4$ in each chiral sector. The Euclidean-continued momentum integral is

$$ \int\frac{d^{26}p}{(2\pi)^{26}}e^{-\pi\alpha'yp^2}=(4\pi^2\alpha'y)^{-13}.\tag{5.37}$$

The trace of occupation $m$ in each frequency $n\ge1$ is $\sum_{m\ge \mathsf Z_{\mathbb N}}q^{nm}=1/(1-q^n)$. Occupation count neutral means an occupied oscillator vacuum, with weight one. It is not an absent oscillator direction. With $\eta(\tau)=q^{1/24}\prod_{n\ge1}(1-q^n)$, the vacuum powers and oscillator products combine into $|\eta(\tau)|^{-48}$. In the covariant formulation the nonzero ghosts cancel two oscillator towers and their zero-mode insertions supply the remaining modulus-measure power. Up to a common discrete normalization and per target volume, the result is

$$ Z_{\rm torus}\propto (4\pi^2\alpha')^{-13}\int_{\mathcal F}\frac{d^2\tau}{2y^2}\,y^{-12}|\eta(\tau)|^{-48}.\tag{5.9}$$

For $T$, $\eta(\tau+1)=e^{i\pi/12}\eta(\tau)$ leaves the modulus unchanged. For $S$, $\eta(-1/\tau)=(-i\tau)^{1/2}\eta(\tau)$ with the branch positive at $\tau=i$. The inverse modulus power transforms by $|\tau|^{-24}$, compensating the $|\tau|^{24}$ factor from $(\Im(-1/\tau))^{-12}$. Together with (5.36) this proves density invariance, conditional on the exact eta transformation. Section 5.8 supplies an independent derivation on the imaginary axis. A finite product need not satisfy the same identity because modular transformations can mix all oscillator levels. The witness certifies the domain and full integrand or a covariantly controlled approximation, not solely a partial character polynomial. An invariant cusp cutoff is naturally imposed on the quotient (using the chosen fundamental representative); a rectangular truncation in another chart is equivalent only if it is the transported chain.

### 5.5.2.3 Degeneration, level matching, and the particle comparison

For $y>1$ the entire twist interval $-1/2\le x\le1/2$ lies in $\mathcal F$. Integrating $e^{2\pi i(N-\bar N)x}$ over this interval retains precisely the matched levels. For $\sqrt3/2<y<1$, the circle $|\tau|\ge1$ removes the central portion. The angular projection cannot be moved into the integral globally. A direct counterexample is derived in Section 5.6.3. In the cusp the leading tachyon term is $e^{4\pi y}y^{-14}d^2\tau$, divergent at large $y$. The projected massless term has coefficient $24^2$ and power $y^{-14}$, integrable at this endpoint per target volume in the noncompact reference case. The two terms have different spectral and convergence witnesses. A modularly invariant density does not by itself have a convergent integral. Removing a tachyon from a superstring spectrum is likewise not a general all-loop infrared finiteness proof; the spin-structure sum, massless channels and global integration data need to be checked.

For comparison a real Euclidean particle contributes $\frac12\operatorname{Tr}\log(-\partial^2+M^2)$ to its Gaussian effective action. Up to an additive normalization, use $\log A=-\int_{\mathsf Z_{\mathbb R}}^\infty du\,e^{-uA}/u$ in the regularized sense. The vacuum term per volume is

$$ -\frac12\int_{\mathsf Z_{\mathbb R}}^\infty\frac{du}{u}(4\pi u)^{-D/2}e^{-uM^2}.\tag{5.38}$$

The connected vacuum sign can be reversed by the amplitude convention. The upper endpoint for $M^2=\mathsf Z_{\mathbb R}$ is integrable for $D>\mathsf Z_{\mathbb R}$ in this noncompact Gaussian calculation; discrete stationary modes and insertions may change it. The lower endpoint is the particle ultraviolet divergence. Unlike the string torus, a particle loop has no modular identification converting its short proper-time domain into a long tube. The $1/u$ measure and Gaussian momentum power also provide a check of the annulus measure. A vanishing mass, absence of the state and a singular proper-time integral are three different semantic objects.

## 5.5.3 Open-string vacuum bubble

### 5.5.3.1 Open trace and separated endpoints

Represent the annulus as a strip of spatial width $\pi$ and Euclidean time period $2\pi t$ with $t>\mathsf Z_{\mathbb R}$. Take identical parallel D$p$-brane boundary conditions separated by a constant Dirichlet displacement vector $Y$; $r=p+1$ is the worldvolume dimension and $k=26-r$ the codimension. The classical slope $Y/\pi$ contributes to $L_{\mathsf Z_{\mathbb N}}$. From Chapter 3 the matter weight is

$$ L_{\mathsf Z_{\mathbb N}}=\alpha'k_\parallel^2+\frac{|Y|^2}{4\pi^2\alpha'}+N,\qquad M_{\rm ground}^2=\frac{|Y|^2}{4\pi^2(\alpha')^2}-\frac1{\alpha'}.\tag{5.39}$$

Here $k_\parallel$ is the momentum vector and should not be confused with codimension $k$. Each allowed ordered endpoint species has its own trace. In the convention $dt/(2t)$ for one oriented trace, integrating tangent momenta gives $(8\pi^2\alpha't)^{-r/2}$. With the oscillator vacuum factor included in eta, per brane volume,

$$ \frac{Z_{ab}}{V_r}=\int_{\mathsf Z_{\mathbb R}}^\infty\frac{dt}{2t}(8\pi^2\alpha't)^{-r/2}e^{-t|Y|^2/(2\pi\alpha')}\eta(it)^{-24}.\tag{5.10}$$

The one real annulus modulus and real rotation automorphism are handled by the measure. Endpoint multiplicities are outside this single-sector formula, and different boundary moding requires its actual partition function. In particular an ND sector cannot use the same integral without replacing the relevant intercept and product. For $t\to\infty$ the ground factor is $e^{2\pi t(1-|Y|^2/(4\pi^2\alpha'))}$. It grows when $|Y|<2\pi\sqrt{\alpha'}$ and decays when larger. At equality the power $t^{-1-r/2}$ is integrable when $r>\mathsf Z_{\mathbb R}$ is noncompact and no insertion changes the trace. Compact momenta may alter that criterion. The absence of this endpoint divergence does not determine the opposite endpoint.

### 5.5.3.2 Closed channel and boundary state

Exchange the roles of the periodic and propagation directions. After rescaling by $1/t$ the closed circumference is $2\pi$, propagation length $\pi/t$ and there is no independent twist for this annulus. Set $\ell=1/t$; the matter propagation is $e^{-\pi\ell(L_{\mathsf Z_{\mathbb N}}+\bar L_{\mathsf Z_{\mathbb N}}-2)}$. With $\eta(it)^{-24}=t^{12}\eta(i\ell)^{-24}$ and $dt/t=-d\ell/\ell$, reverse the interval bounds to obtain

$$ \frac{Z_{ab}}{V_r}=\frac{(8\pi^2\alpha')^{-r/2}}{2}\int_{\mathsf Z_{\mathbb R}}^\infty d\ell\,\ell^{-k/2}e^{-|Y|^2/(2\pi\alpha'\ell)}\eta(i\ell)^{-24}.\tag{5.11}$$

The exponent $r/2-12-1=-k/2$ contains the Jacobian, not just the eta weight. The transverse Gaussian $\int d^kp/(2\pi)^k\,e^{-\pi\ell\alpha'p^2/2+ip\cdot Y}=(2\pi^2\alpha'\ell)^{-k/2}e^{-|Y|^2/(2\pi\alpha'\ell)}$ independently verifies the zero-mode measure. The channel bridge requires both oscillator and zero-mode parts as well as the endpoint labels.

For the boundary state use the reflection $R=P_N-P_D$ on tangent and transverse directions and impose $(\alpha_n+R\widetilde\alpha_{-n})|B\rangle=\mathsf Z_V$. Its normalization is related to disk one-point functions through BPZ and a chosen disk coordinate. In the upper half-plane-to-disk map $w=(z-i)/(z+i)$, $z=i(1+w)/(1-w)$, the derivatives at the center are $2i$ and $-2i$ in the two chiral directions. From Chapter 4 the reflected contraction of $j^\mu\bar j^\nu$ is $R^{\mu\nu}/(z-\bar z)^2$. Multiplying by the weight factors gives the center coefficient $-R^{\mu\nu}$ in this pairing convention. For a spacelike Neumann direction it is $-1$, for a Dirichlet direction $+1$. This checks both the sign and the coordinate convention rather than treating the reflected oscillator as absent.

The formal state in oscillator notation is

$$ |B_y\rangle=\mathcal N_B\exp\left(-\sum_{n\ge1}\frac{\alpha_{-n}\cdot R\widetilde\alpha_{-n}}{n}\right)|p_N=\mathsf Z_{\mathbb R},x_D=y\rangle,\tag{5.40}$$

with the required ghost boundary state understood. The displayed stationary state is distributional; it is not an ordinary finite-norm Hilbert vector. Acting with $\alpha_n$ on the exponential pulls down $-R\widetilde\alpha_{-n}$ by the oscillator commutator, verifying the gluing. For each normalized spacelike oscillator pair, the exponential coefficient of the normalized occupation pair $|m,m\rangle$ is $(-R)^m$. Identical boundaries give two factors, so the signs cancel. Their propagation is $e^{-2\pi\ell nm}$ and the sum is $1/(1-e^{-2\pi\ell n})$ per physical transverse direction. Together with ghosts and intercept this is $\eta(i\ell)^{-24}$. The two chiral occupation labels are tied by the boundary condition, rather than independently summed. Matching with the open trace fixes the product of boundary normalizations once the zero-mode and endpoint conventions are declared. For general boundary CFTs the required consistency is the equality of the actual open spectrum and the closed boundary overlaps (Cardy consistency), not the algebraic equality of two arbitrary functions of reciprocal lengths.

**Proposition 5.4 (regulated annulus equivalence).** For $\mathsf Z_{\mathbb R}<\delta<L<\infty$, replacing the open integral by the interval $[\delta,L]$ and the closed integral by $[1/L,1/\delta]$ gives exact equality of (5.10) and (5.11), for matching sectors and normalization. Proof is eta inversion and the positive oriented change of variable with reversed bounds. This holds even when the infinite integrals diverge, because the regulated integrands are finite on those compact intervals. It does not certify any renormalized value unless subtractions, projections and limits are also transported. $\square$

A bridge record stores the map $t\mapsto1/t$, its inverse, the cutoff pair, the transformed density, the boundary pairing and the equivalence claim of finite regulated integrals. The open large-time endpoint maps to the closed short-time endpoint and vice versa. Removing the cutoffs is a new limit witness. At a fixed $Y$ the closed tachyon persists in the source bosonic model. A claim that open-closed duality removes it would silently change the meaning of the integral.

## 5.5.4 Forces between D-branes

### 5.5.4.1 Tachyon, massless exchange, and codimension

Write $q_\ell=e^{-2\pi\ell}$. The first levels of the boundary overlap are

$$ \eta(i\ell)^{-24}=q_\ell^{-1}+24+324q_\ell+O(q_\ell^2).\tag{5.41}$$

At level two, the single excitation of frequency two contributes 24, and symmetric pairs of frequency one contribute $24\cdot25/2=29A$. The ground term grows as $e^{2\pi\ell}$; the massless level is constant, and the massive tower begins with $e^{-2\pi\ell}$. These are overlaps between boundary-paired left/right states. The coefficient 24 is not the dimension $24^2$ of the full massless tensor space. In the parallel unfluxed case the reflection matrix is symmetric, so the antisymmetric $B$ polarization has a neutral disk one-point coupling. The metric and dilaton couplings survive. A vanishing boundary overlap does not eliminate the antisymmetric state from the closed spectrum.

For every fixed separation $Y$, the Gaussian in (5.11) tends to one as $\ell\to\infty$, so the closed tachyon makes the integral diverge. At the opposite endpoint the small-$\ell$ behavior agrees with the open threshold, not merely the Gaussian factor. A projection onto the massless exchange can give a meaningful long-distance coefficient; it is not a prescription that stabilizes the entire bosonic vacuum. For that projection use $u=\pi\alpha'\ell/2$ to match the transverse heat kernel. The standard Green function for $k>2$ and $Y\ne \mathsf Z_V$ is

$$ G_k(Y)=\int_{\mathsf Z_{\mathbb R}}^\infty du\,(4\pi u)^{-k/2}e^{-|Y|^2/(4u)}=\frac{\Gamma(k/2-1)}{4\pi^{k/2}}|Y|^{2-k}.\tag{5.12}$$

The change $v=|Y|^2/(4u)$ reduces the integral to $\Gamma(k/2-1)$, and the large-$u$ tail requires $k>2$. In Fourier variables the kernel is $\int d^kp/(2\pi)^k\,e^{ip\cdot Y}/p^2$ in the appropriate distributional sense. Its normalization satisfies $-\nabla^2G_k=\delta^{(k)}$ since the outward flux of $\nabla G_k$ on a small sphere is $-1$: use $|S^{k-1}|=2\pi^{k/2}/\Gamma(k/2)$ and $\Gamma(k/2)=(k/2-1)\Gamma(k/2-1)$. The neutral eigenvalue of the Laplacian must not be inverted as an ordinary number. It requires the infrared boundary condition.

For codimension two subtract the kernel at a nonzero reference distance $Y_{\mathsf Z_{\mathbb N}}$ before sending the cutoff to infinity. With radial distances the results are

$$\begin{aligned}G_2(Y)-G_2(Y_{\mathsf Z_{\mathbb N}})&=-\frac1{2\pi}\log\frac{|Y|}{|Y_{\mathsf Z_{\mathbb N}}|},\\G_1(Y)-G_1(Y_{\mathsf Z_{\mathbb N}})&=-\frac{|Y|-|Y_{\mathsf Z_{\mathbb N}}|}{2}.\end{aligned}\tag{5.42}$$

For $k=2$, substituting $v=1/(4u)$ gives the difference of exponentials divided by $v$; integrating by differentiating with respect to $|Y|^2$ gives the logarithm. For $k=1$, differentiate the subtracted heat integral for positive $|Y|$; the derivative is $-1/2$ from a Gamma integral. At $k=\mathsf Z_{\mathbb N}$ there is no transverse separation and the stationary massless mode needs a different background treatment. The subtraction point is a reference datum, not an empty position. A force depends on the derivative with respect to the separation, not the arbitrary additive constant.

For a positive mass $m$, insert $e^{-m^2u}$ in the heat kernel. The exponent is minimized at $u=|Y|/(2m)$, giving decay $e^{-m|Y|}$ times a power. For $k>2$ the projected massless potential of like-tension branes can be written $V=-CG_k$, $C>\mathsf Z_{\mathbb R}$, and its radial force is

$$ F_Y=-\frac{C(k-2)\Gamma(k/2-1)}{4\pi^{k/2}}|Y|^{1-k}.\tag{5.43}$$

This negative radial component is attractive. It is a statement about the indicated exchange contribution, not a stable static force derived from the unregulated tachyonic vacuum. The witness records the massless spectral projection, infrared normalization and whether a derivative or a potential is the observable.

### 5.5.4.2 Sources, normalization and dilaton powers

For a quadratic field action $\frac12\langle\phi,K\phi\rangle+\langle J,\phi\rangle$, a compatible inverse of $K$ completes the square, giving $-\frac12\langle J,K^{-1}J\rangle$ in the effective action. If $J=J_a+J_b$ and the pairing is symmetric, the cross term is $-\langle J_a,K^{-1}J_b\rangle$. Each disk one-point function supplies a closed-channel source. In ordinary electrostatics the source has $J^{\mathsf Z_{\mathbb N}}(\omega,p)=2\pi\delta(\omega)(q_ae^{-ip\cdot y_a}+q_be^{-ip\cdot y_b})$, with neutral spatial components. The static Fourier kernel is the same $1/p^2$ Green function, but the potential for like electric charges is repulsive. The Lorentzian contraction and source convention determine the sign; a scalar heat kernel alone does not determine attraction or repulsion.

For the single-trace convention of (5.10), the massless coefficient multiplying $G_k$ is

$$ C_{\rm tr}=\frac{24}{\pi\alpha'}(8\pi^2\alpha')^{-r/2}(2\pi^2\alpha')^{k/2}.\tag{5.44}$$

Indeed (5.11) contributes $24/2$, $d\ell=2du/(\pi\alpha')$, and the ratio of the closed-channel Gaussian prefactors is $(2\pi^2\alpha')^{k/2}$. This gives (5.44). The $ab$ and $ba$ multiplicities are included only if the open trace contains both. Duplicating them in the boundary overlap as well would change the normalization.

For a flat unfluxed brane the leading string-frame source is $-\tau_p^{(\mathsf Z_{\mathbb N})}\int e^{-\Phi}\sqrt{-\det P[G]}$, where $P$ denotes pullback and $\tau_p^{(\mathsf Z_{\mathbb N})}$ is coupling independent. Write $\Phi=\Phi_*+\varphi$, $\tau_p=\tau_p^{(\mathsf Z_{\mathbb N})}e^{-\Phi_*}$. In the Einstein frame normalized at infinity, $P[G]$ introduces the factor $e^{2r\varphi/(D-2)}$ in its volume density. The resulting scalar factor is $e^{(2r/(D-2)-1)\varphi}$. The linearized metric with $G_E=\eta+2\kappa h$ supplies a source proportional to the flat worldvolume projector. The de Donder graviton numerator contracts the projectors to $r-r^2/(D-2)$. The canonically normalized dilaton $2\varphi/(\kappa\sqrt{D-2})$ gives the corresponding scalar source. Their combined coefficient is

$$\begin{aligned}
C_{G,\Phi}&=\kappa^2\tau_p^2\left[r-\frac{r^2}{D-2}+\frac{D-2}{4}\left(\frac{2r}{D-2}-1\right)^2\right]\\
&=\kappa^2\tau_p^2\frac{D-2}{4}.\end{aligned}\tag{5.45}$$

The cross term $-r$ and the square $r^2/(D-2)$ from the dilaton exactly cancel the worldvolume-dependent graviton terms. This is a useful independent polarization sum test: the massless coefficient is independent of $r$, while the transverse propagation still depends on $k=D-r$. The antisymmetric tensor has no linear unfluxed source here. Changing the flux or brane orientation can change the list of source fields; the symmetric reflection assumption is retained in the certificate.

The disk vacuum is order $g_s^{-1}$, so $\tau_p\propto g_s^{-1}$. The sphere kinetic and interaction terms in geometric fluctuations have the common prefactor $g_s^{-2}$; replacing each geometric fluctuation with $g_sh$ yields the canonical quadratic term and cubic and quartic terms of order $g_s$ and $g_s^2$. A disk source for one canonical closed state has net coupling $g_s^{-1}g_s=1$. Thus $\kappa^2\tau_p^2$ is coupling independent, consistent with the annulus vacuum. A two-state sphere pairing fixes kinetic data with a residual symmetry treatment, not an ordinary stable marked sphere scattering integral.

### 5.5.4.3 Open-closed interpretation and the range of the result

In unrescaled variables a schematic interacting action has a disk term $g_s^{-1}S_o(\Psi_o)$, sphere term $g_s^{-2}S_c(\Psi_c)$ and mixed disk couplings such as $g_s^{-1}\langle B|\Psi_c\rangle$. If an open classical solution changes the boundary condition, the resulting closed one-point functions and their sewing with the open spectrum are independent evidence for that interpretation. The tension scaling alone does not establish a new D-brane. A source in a target action and its exterior geometry can share far-field behavior while differing in their short-distance completion. A closed-sector soliton with action of order $g_s^{-2}$ has a different coupling law (for example the NS5-brane in the superstring context). This chapter does not derive the nonperturbative soliton solution.

Parallel identical Type II BPS branes can have cancellation of NS–NS and Ramond–Ramond exchange. Reversing RR orientation for a brane–antibrane changes the RR contribution. This is a different physical theory with additional sectors, not a subtraction that can be imposed on the bosonic annulus. Chapter 6 introduces those sectors. The witness object must encode the spin structure and RR charge before the cancellation can be claimed.

## 5.5.5 Genus two: a local multi-node sewing calculation

A complete genus-two vacuum amplitude would require a global integration cycle, measure, ghost insertions, modular identifications and a prescription for all boundary strata. Section 10.4 computes a modular lattice block and applies the established supersymmetric reference measure. The following is a local degeneration calculation, not such an amplitude. Take two genus-zero components with three marked points each and glue corresponding marked points by $u_i v_i=q_i$, $i=1,2,3$. The connected dual graph has two vertices and three edges, hence first Betti number two; the smooth surface has genus two. Each three-marked sphere has no complex moduli and the three complex plumbing parameters give the expected $3g-3=3$ local dimensions. Choose local coordinates with disjoint collars and a common cutoff $\mathsf Z_{\mathbb R}<|q_i|<r_i<1$.

For a single term with matched chiral exponents $a_i=\bar a_i>\mathsf Z_{\mathbb R}$ in the sewing measure, the local product integral (ordinary complex area) is

$$\prod_{i=1}^3\int_{|q_i|<r_i}\frac{d^2q_i}{|q_i|^2}|q_i|^{2a_i}=\prod_{i=1}^3\frac{\pi r_i^{2a_i}}{a_i}.\tag{5.61}$$

In polar coordinates the angular integral is $2\pi$ and the radial integral is $r_i^{2a_i}/(2a_i)$. For unequal chiral exponents with integer difference the independent full twist integrations kill the term unless all differences vanish. This assertion is local to these product collars. Replacing the disks by annuli $\delta_i<|q_i|<r_i$ subtracts the same lower-end powers. At $a_i=\mathsf Z_{\mathbb R}$ the corresponding factor is $2\pi\log(r_i/\delta_i)$; negative real exponents produce power divergences. Thus a one-node regulator does not regulate all corners. The degeneration of the critical bosonic vacuum includes tachyonic terms, so unregulated convergence cannot be inferred.

For an absolutely convergent sewn series with termwise absolute coefficients bounded by $C\prod_i(n_i+1)^k$ and exponents $a_i\ge a_*>\mathsf Z_{\mathbb R}$ plus nonnegative integer levels $n_i$, the absolute integrated sum is bounded by $(\pi/a_*)^3 C\prod_i r_i^{2a_*}\sum_{n_1,n_2,n_3\ge \mathsf Z_{\mathbb N}}\prod_i (n_i+1)^k r_i^{2n_i}$. The product of polynomially weighted geometric series converges. Tonelli applied to the majorant justifies termwise integration; the omitted terms with any $n_i>N$ are bounded by the sum of three one-variable tails times the other complete factors. This is a conditional convergence argument, not an assertion that a particular genus-two string integrand meets the coefficient bound. Global modular covariance, overlapping charts, the actual interacting measure, Lorentzian unitarity and all-genus convergence remain separate tasks.

# 5.6 Independent checks of the integration domains

## 5.6.1 Three ways to check a four-point pole

At an isolated $a=-N$, $\Gamma(a)$ has residue $(-1)^N/N!$. For the open Beta quotient, $\Gamma(b)/\Gamma(b-N)=\prod_{j=1}^N(b-j)=(-1)^N(1-b)_N$. Their product is $C_N(b)$, reproducing (5.22). In the closed quotient let $d=1-a-b$. At the pole $d=1+N-b$ and the factors are $\operatorname{Res}\Gamma(a)/\Gamma(1-a)=(-1)^N/(N!)^2$, $\Gamma(d)/\Gamma(1-b)=(1-b)_N$ and $\Gamma(b)/\Gamma(1-d)=(-1)^N(1-b)_N$. Including the area normalization gives $\pi C_N(b)^2$ as in (5.20). These computations are independent of local angular projection, and require the isolated-pole condition before coincident singularities are evaluated.

Euler reflection gives a third exact representation on the same meromorphic carrier:

$$ I(a,b)=\sin(\pi a)B(a,b)B(a,d),\qquad d=1-a-b.\tag{5.13}$$

Indeed the product of Beta functions has denominators $\Gamma(1-d)\Gamma(1-b)$ and numerator $\Gamma(a)^2\Gamma(b)\Gamma(d)$. Multiplying by $\sin(\pi a)$ replaces one $\Gamma(a)$ by $\pi/\Gamma(1-a)$. A double pole in the product at $a=-N$ meets a simple zero of sine with derivative $\pi(-1)^N$; $(1-d)_N=(-1)^N(1-b)_N$ at that pole. The resulting simple residue is the same as before. An observed neutral sine factor at a pole cannot be substituted into the product independently; the meromorphic germ is the correct carrier. This comparison involves the exponent variables, not the same physical spacetime momenta for open and closed amplitudes. Their slopes differ by four.

For the abelian open amplitude set $a=-1$ at the massless pole and $c=-1-\alpha'u$. The on-shell constraint gives $a+b+c=1$, so $b+c=2$. The adjacent-channel residues add to $(1-b)+(1-c)=\mathsf Z_{\mathbb R}$. This is a verified signed cancellation of two terms, while either term alone need not vanish. The two ordered traces agree only in the abelian case or other appropriately symmetric external data. A finite implementation should preserve both contributions and their algebraic relation in its certificate even if it stores only the resulting neutral residue as the scalar output.

## 5.6.2 The mixed disk gauge fixing as a finite example

Take a closed tachyon momentum $p$ and an open tachyon momentum $k$ on the tangent worldvolume. The support is $p_N=-k$, with $\alpha'p^2=4$, $\alpha'k^2=1$. Thus $\alpha'p_D^2=3$ and $\alpha'p\cdot Rp=-2$ for $R=P_N-P_D$; the self-image power is $(2y)^{-1}$. The mixed factor is $|z-x|^{-2}$ from $2\alpha'p_N\cdot k=-2$. The doubled ghost determinant has magnitude $2y|z-x|^2$. Hence the cancellation is pointwise:

$$ (2y)|z-x|^2\,(2y)^{-1}|z-x|^{-2}=1.\tag{5.46}$$

The remaining factor includes the brane-position phase $e^{ip_D\cdot y_D}$, tangent conservation delta, any endpoint trace and the coupling $g_s^{1/2}$ from (5.3). It is not a claim that the amplitude is one in every normalization. Fixing $z=i,x=\mathsf Z_{\mathbb R}$ is a legitimate freely acted-on gauge slice; the absence of residual moduli comes from the three independent real conditions. The normal direction is not removed from the underlying geometry; its momentum phase remains.

For a disk with extra moduli, commuting a BRST charge through $(b,\mu)$ uses $\{Q,(b,\mu)\}=(T^{\rm tot},\mu)$. This stress insertion differentiates the correlation with respect to its moduli representative, including local coordinates. The graded sum is the exact form of (5.18). Adjacent integration cells only cancel their common faces when they carry matching boundary operator order, sectors, orientations and local sewing. A collision or long-tube face that remains requires a decay or continuation argument. This general statement differs from the mixed example, which has no residual integration on its fixed stable cell.

## 5.6.3 Torus metric and a counterexample to global twist projection

The unit-area metric (5.35) has constant trace-free variations. Its invariant quadratic form on the real moduli is

$$\operatorname{tr}\big[(g_\tau^{-1}\delta g_\tau)^2\big]=\frac{2(\delta x^2+\delta y^2)}{y^2}.\tag{5.47}$$

To check it, use a constant shear taking the base point to $x=\mathsf Z_{\mathbb R}$. There $g^{-1}\partial_xg$ has off-diagonal entries $1$ and $1/y^2$ (in the corresponding basis), and $g^{-1}\partial_yg$ has diagonal entries $-1/y,1/y$. Squaring each gives trace $2/y^2$ and the cross trace is neutral. Equivalently direct multiplication at any $x$ gives the same result. Its real moduli volume density is $2dx\,dy/y^2$ up to overall normalization; this independently recovers (5.36). The stationary modes of the metric and the ghost factors are not additional powers of this determinant.

The following example is a precise test of the chain domain. For nonzero integer $n$, full $x$ integration of $e^{2\pi inx}$ vanishes. But for $\sqrt3/2<y<1$ let $a_y=\sqrt{1-y^2}\in(\mathsf Z_{\mathbb R},1/2)$. Then

$$ \int_{[-1/2,-a_y]\cup[a_y,1/2]} e^{2\pi inx}dx=-\frac{\sin(2\pi n a_y)}{\pi n}.\tag{5.48}$$

This follows by subtracting the excluded central interval from the full period. At $y=\sqrt{15}/4$, $a_y=1/4$, and $n=1$ the value is $-1/\pi$, not the neutral number. The reference mode $n=\mathsf Z_{\mathbb Z}$ instead integrates to the width $1-2a_y$. Replacing a torus integral by a global level-matched strip projection is therefore not an equivalent domain operation. Level matching in the long-tube cusp remains correct. This demonstrates how a genuine exact result can be misapplied by dropping its domain witness.

## 5.6.4 A Lorentzian two-particle cut in the neutral scalar subtheory

A pole residue at tree level is not a loop unitarity calculation. As an explicit comparison target for the neutral effective law of Chapter 8, freeze the spacetime metric and shifted dilaton and retain one real canonical scalar of mass $m>\mathsf Z_{\mathbb R}$ with interaction $-\lambda_4\varphi^4/4!$ in nine spacetime dimensions. For D at its local minimum, $m=\mu$ and $\lambda_4=16\mu^2\kappa_9^2$. This is an isolated scalar perturbation calculation: it omits graviton and dilaton exchange, charged string states, higher vertices (which can supply local real terms at this order), and string loop effects. Its coupling has mass dimension minus five. Work at energies within the assumed effective theory and with the usual Feynman boundary prescription.

In a mostly-plus convention let $s=-(p_1+p_2)^2$, with $s>4m^2$ on the physical cut, and $v=\sqrt{1-4m^2/s}$. The tree invariant amplitude is $\mathcal M_{\mathsf Z_{\mathbb N}}=-\lambda_4$. Normalize one-particle states by the measure $d^{d-1}p/[(2\pi)^{d-1}2E_p]$. The labeled two-particle phase space follows by integrating the spatial delta function and then the energy delta function in the center-of-mass frame:

$$\Phi_2^{(d)}(s)=\frac{\Omega_{d-2}}{(2\pi)^{d-2}}\int_{\mathsf Z_{\mathbb R}}^\infty\frac{p^{d-2}\,dp}{4E_p^2}\delta(\sqrt{s}-2E_p)=\frac{\Omega_{d-2}}{(2\pi)^{d-2}}\frac{p_*^{d-3}}{4\sqrt{s}},\quad p_*=\frac{\sqrt{s}}2v.$$

Here $\Omega_j=2\pi^{(j+1)/2}/\Gamma((j+1)/2)$ is the area of the unit $j$-sphere. At $d=9$, $\Omega_7=\pi^4/3$, so $\Phi_2^{(9)}=s^{5/2}v^6/(982A4\pi^3)$. The identical intermediate particles give an additional completeness factor $1/2!$, not a second factor in the labeled measure.

Independently compute the discontinuity of the bubble. With the invariant amplitude convention above and the graph symmetry factor separated, Feynman parameterization, a shift of loop momentum, and the Euclidean radial integral continued from dimensions where it converges give the scalar bubble

$$B_d(s)=\frac{\Gamma(2-d/2)}{(4\pi)^{d/2}}\int_{\mathsf Z_{\mathbb R}}^1 [m^2-sx(1-x)-i\mathsf Z_{\mathbb R}]^{d/2-2}\,dx.$$

For example the radial integral is obtained from $A^{-2}=\int_{\mathsf Z_{\mathbb R}}^\infty t e^{-tA}dt$ and $\int d^dl\,e^{-tl^2}/(2\pi)^d=(4\pi t)^{-d/2}$. In the effective theory real local subtraction terms may change the real part, but not this discontinuity. At $d=9$, $\Gamma(-5/2)=-8\sqrt\pi/15$ and the power of a negative argument on the lower bank is $-i$ times its positive magnitude to power $5/2$. Only $x\in[(1-v)/2,(1+v)/2]$ contributes. With $x=(1+vy)/2$ the integral of this magnitude is

$$\frac v2\left(\frac{sv^2}4\right)^{5/2}\int_{-1}^{1}(1-y^2)^{5/2}dy=\frac{5\pi s^{5/2}v^6}{A24}.$$

Hence $\operatorname{Im}B_9(s)=s^{5/2}v^6/(1965A8\pi^3)=\Phi_2^{(9)}(s)/2$, and it is zero below threshold. In forward elastic kinematics the crossed channels have $t=\mathsf Z_{\mathbb R}$ and $u=4m^2-s\le \mathsf Z_{\mathbb R}$; their bubbles have no physical two-particle cut. The one-loop forward amplitude has absorptive part from $\lambda_4^2 B_9(s)/2$. Consequently

$$2\operatorname{Im}\mathcal M_{1,\rm forward}=\lambda_4^2\operatorname{Im}B_9(s)=\frac{1}{2!}\int d\Phi_2^{(9)}|\mathcal M_{\mathsf Z_{\mathbb N}}|^2.$$

The sign is positive, the dimensions on both sides are mass to power minus five, and the absorptive part vanishes with the correct threshold power. This verifies the order-$\lambda_4^2$ optical theorem for the stated scalar contact contribution, using an actual Lorentzian discontinuity, rather than merely a factorization residue. The relation is the ordinary perturbative consequence of $S^\dagger S=1$, with $S=1+iT$ giving $-i(T-T^\dagger)=T^\dagger T$. No claim of full string unitarity follows. Section 10.1 supplies the algebraic physical-state reduction under cut and Ward hypotheses; Section 10.5 computes one exclusive string cut using the established analytic theorem. Moduli continuation, independent contour proofs and global higher-genus integration remain separate obligations. The fixed-metric scalar result is not the absorptive part of the full dynamical D action.

# 5.7 Gauge fixing and channel factorization in detail

## 5.7.1 What the puncture determinant measures

For $f(z)=(az+b)/(cz+d)$ with $ad-bc=1$, $f(z_i)-f(z_j)=(z_i-z_j)/[(cz_i+d)(cz_j+d)]$. Each point occurs twice in the three-point Vandermonde; thus $\Delta(f(z_i))=\Delta(z_i)\prod_i(cz_i+d)^{-2}$. The derivative is $f'(z_i)=(cz_i+d)^{-2}$. The chiral ghost determinant transforms with the same product as the chiral matter weight factors in the pullback. With the conjugate factors included, the fixed ghost-dressed operators are weight neutral. This is the finite check of the infinitesimal determinant (5.16), not another Jacobian to multiply into the amplitude. For a closed tachyon at $z_4=L\to\infty$ the ghost magnitude grows as $|L|^4$ while the matter exponent sum is $\alpha'p_4\cdot(-p_4)=-4$. For a boundary tachyon at infinity the corresponding powers are $L^2$ and $L^{-2}$. These exact compensations must be performed before taking the limit. A vanishing unweighted correlation does not show that an outgoing state has disappeared.

For a sphere with only two distinct marks at $\mathsf Z_{\mathbb C},\infty$, maps $z\mapsto az$, $a\ne \mathsf Z_{\mathbb C}$, remain. On the ordered real boundary the corresponding positive real scaling is a stabilizer. The two-state BPZ construction and its free propagator can still be defined with the proper ghost insertion, but one cannot apply the three-mark determinant where no third mark exists. This is the non-collapse distinction between an unphysical gauge volume and a physical kinetic pairing.

## 5.7.2 Collision residues and the ghost-compatible intermediate sum

In the finite seam block let the covectors on the two node punctures be $v_L,v_R$. For a nondegenerate symmetric pairing matrix $G$ and a scalar evolution on this block the contraction is $v_LG^{-1}v_R^t$. Under a basis change with new basis columns $S$, the pairing and covectors become $G'=S^tGS$, $v'_L=v_LS$, $v'_R=v_RS$. Hence

$$ v'_L(G')^{-1}(v'_R)^t=v_LG^{-1}v_R^t.\tag{5.49}$$

For graded carriers the same proof uses the appropriate graded transpose and declared ghost insertion. This is a pairing isomorphism, conditional on invertibility. Deleting a basis direction is not such a map. In the example

$$ G=\begin{pmatrix}2&1\\1&2\end{pmatrix},\quad v_L=v_R=(1,\mathsf Z_{\mathbb R}),\quad v_LG^{-1}v_R^t=\tfrac23.\tag{5.50}$$

Keeping only the first state would give $1/2$ instead. The second covector component is neutral, yet the full inverse pairing involves the second basis direction. A Schur complement explains the correction: eliminate the second block with $G_{11}-G_{12}G_{22}^{-1}G_{21}=3/2$, then invert to obtain $2/3$. If the eliminated covectors are nonzero their induced node corrections must also be retained. This finite exact example supplies a test of a candidate witness compression: preserve the actual contraction, not just nonzero entries in each external list.

In the full closed complex take $b_{\mathsf Z_{\mathbb N}}^\pm=b_{\mathsf Z_{\mathbb N}}\pm\bar b_{\mathsf Z_{\mathbb N}}$, $L_{\mathsf Z_{\mathbb N}}^\pm=L_{\mathsf Z_{\mathbb N}}^{\rm tot}\pm\bar L_{\mathsf Z_{\mathbb N}}^{\rm tot}$. The BRST identity $\{Q,b_{\mathsf Z_{\mathbb N}}^\pm\}=L_{\mathsf Z_{\mathbb N}}^\pm$ holds with matched normalization. In a collar the derivatives of $e^{-TL_{\mathsf Z_{\mathbb N}}^++i\theta L_{\mathsf Z_{\mathbb N}}^-}$ give $-\partial_T$ for the $L_{\mathsf Z_{\mathbb N}}^+$ insertion and $(1/i)\partial_\theta$ for $L_{\mathsf Z_{\mathbb N}}^-$. The twist derivative integrates to a neutral result over the full period for single-valued data. The length derivative gives the values at the lower cut and the long-tube end. The cut term cancels its adjoining cell with opposite orientation when their sewing matches. For $\Re L_{\mathsf Z_{\mathbb N}}^+>\mathsf Z_{\mathbb R}$ the long end decays; at a pole a Feynman continuation is required. The BRST proof must retain the permissible primitive at the node, the pairing and the endpoint data. For an open collar only the strip length and one antighost enter. On the open shell the generator is $a+N$; closed level matching gives $2(a+N)$ and a twist period $2\pi$, supplying $\pi$ instead of one in the residue. This is the physical factorization interpretation of the scalar residues, not just their Gamma-function computation.

## 5.7.3 The complex Beta integral in a fixed real test case

At $a=b=d=1/3$ all convergence conditions hold. Formula (5.2) gives $\pi\Gamma(1/3)^3/\Gamma(2/3)^3$ and (5.13) gives $(\sqrt3/2)\Gamma(1/3)^4/\Gamma(2/3)^2$. Equality follows from $\Gamma(1/3)\Gamma(2/3)=2\pi/\sqrt3$. Both are positive in the original real integrand and involve no pole subtraction. At $a\to\mathsf Z_{\mathbb R}^+$ with fixed real $\mathsf Z_{\mathbb R}<b<1$, split the plane into a disk of radius $r_{\mathsf Z_{\mathbb N}}$ around the origin, a disk around one, and the complement. Only the first develops a pole in $a$. The angular average of the analytic factor is $1+O(|z|^2)$ so the leading integral is $2\pi\int_{\mathsf Z_{\mathbb R}}^{r_{\mathsf Z_{\mathbb N}}}dr\,r^{2a-1}=\pi r_{\mathsf Z_{\mathbb N}}^{2a}/a$, giving residue $\pi$. The corresponding open endpoint gives $r_{\mathsf Z_{\mathbb N}}^a/a$ and residue one. These tests separate the area and ghost normalizations from the mass spectrum.

# 5.8 Trace and regulator calculations in detail

## 5.8.1 Determinants, eta transformation and oscillator products

The unit-area torus metric inverse is $y^{-1}\begin{psmallmatrix}x^2+y^2&-x\\-x&1\end{psmallmatrix}$. Acting on $e^{2\pi i(m\sigma^1+n\sigma^2)}$ the positive Laplacian has eigenvalue $(2\pi)^2|n-m\tau|^2/y$. Its stationary grade is $m=n=\mathsf Z_{\mathbb Z}$ and its zero-mode integration produces target volume, not a determinant factor. Under $\tau'=(a\tau+b)/(c\tau+d)$ and $(m',n')=(dm+cn,bm+an)$, one has $n'-m'\tau'=(n-m\tau)/(c\tau+d)$. The integer transformation is bijective with determinant one; $y'$ transforms as above. This provides an exact spectral bridge for the full lattice. A rectangular finite cutoff in $(m,n)$ generally does not map to the same rectangular cutoff. The witness must transport the retained index set or use a spectrally invariant selection; the raw determinant still needs a regularization and the stationary mode treatment. A modularly invariant eigenvalue list by itself does not assign a finite value to its infinite product.

For the eta inversion define $\vartheta_3(\tau)=\sum_{n\in\mathbb Z}e^{\pi i\tau n^2}$, $\vartheta_4(\tau)=\sum_n(-1)^ne^{\pi i\tau n^2}$ and $\vartheta_2(\tau)=\sum_ne^{\pi i\tau(n+1/2)^2}$. The Fourier transform of $e^{-\pi tx^2}$ is $t^{-1/2}e^{-\pi k^2/t}$. Poisson summation yields $\vartheta_3(it)=t^{-1/2}\vartheta_3(i/t)$ and interchanges the shifted and sign-inserted theta sums with the same factor. The Jacobi product $2\eta^3=\vartheta_2\vartheta_3\vartheta_4$ then gives $\eta(i/t)=\sqrt t\eta(it)$ on the positive imaginary axis. The holomorphic identity with the branch fixed at $i$ extends throughout the upper half-plane. This independently fixes the direction of $t^{12}$ in the annulus inversion. For a finite-mode computation, positivity on the imaginary axis can also be used for a rigorous product tail bound.

**Proposition 5.5 (oscillator-product envelope).** Let $q$ be real, $\mathsf Z_{\mathbb R}<q<1$, and $r$ a positive integer. Define $F_r(q)=\prod_{n\ge1}(1-q^n)^{-r}$ and $F_{r,M}$ the product through $n=M$. Then

$$ 1\le \frac{F_r(q)}{F_{r,M}(q)}\le\exp\left(\frac{r q^{M+1}}{(1-q)(1-q^{M+1})}\right).\tag{5.51}$$

*Proof.* The logarithm of the ratio is $r\sum_{n>M}-\log(1-q^n)$. For $\mathsf Z_{\mathbb R}<u<1$, $\mathsf Z_{\mathbb R}<-\log(1-u)=\sum_{j\ge1}u^j/j\le u/(1-u)$. Hence the sum is bounded by $r\sum_{n>M}q^n/(1-q^{M+1})$; summing the geometric series gives the result. For complex $q$ with $|q|<1$ the same expression with $|q|$ bounds the absolute value of the analytic log tail; one may bound the ratio's distance to one by $e^B-1$ for log bound $B$. The product convergence is uniform on compact subsets of the disk. The bound is not uniform as $q\to1$. Therefore finite product certificates at fixed moduli cannot replace the endpoint analysis of the full integral. $\square$

For the exact coefficients of $F_r(q)=\sum_{N\ge \mathsf Z_{\mathbb N}}d_N q^N$, logarithmic differentiation gives $qF_r'/F_r=r\sum_{n\ge1}\sum_{m\ge1}n q^{nm}=r\sum_{j\ge1}\sigma_1(j)q^j$. Comparing coefficients yields the recurrence

$$ d_{\rm REF}=1,\qquad Nd_N=r\sum_{j=1}^N\sigma_1(j)d_{N-j},\qquad N>\mathsf Z_{\mathbb N}.\tag{5.52}$$

The reference coefficient denotes an occupied vacuum and the division uses a positive integer grade, not its storage address. For $r=24$, the first two nontrivial coefficients are $24,324$; the recurrence provides exact higher levels with a finite integer certificate. The torus combines two independent products and the cusp twist; the annulus ties the two occupations. Thus their massless coefficients are $576$ and $24$, respectively. Equal oscillator central counts do not imply equality of the two traces; the sewing relation differs.

## 5.8.2 Spectral tests at the two annulus endpoints

At open large $t$, the leading ground exponent is $2\pi t(1-|Y|^2/(4\pi^2\alpha'))$. At equality and noncompact $r>\mathsf Z_{\mathbb R}$ its power is integrable. At small $t$ the eta transformation gives the leading density

$$ \frac{(8\pi^2\alpha')^{-r/2}}2 t^{11-r/2}\exp\left(\frac{2\pi}{t}-\frac{t|Y|^2}{2\pi\alpha'}\right)dt.\tag{5.53}$$

It diverges for every fixed finite $Y$, equivalently the closed tachyon density $\ell^{-k/2}e^{2\pi\ell-|Y|^2/(2\pi\alpha'\ell)}d\ell$. On a fixed compact interval in $\ell$ the Gaussian can tend to zero as $|Y|\to\infty$; this is not uniform as the upper cutoff tends to infinity. The two limits cannot be exchanged on the unprojected unstable trace. If the massless projection is made first, the scale of propagation contributing at large $Y$ is $u$ of order $|Y|^2$, as seen by rescaling the heat-kernel variable; the region $u\ll |Y|^2$ is exponentially damped. The massless tail at codimension $k\le2$ still requires its independent subtraction. A massive tower can be estimated by its spectral gap only with controlled convergence of its summed couplings. This is not an inference from the first two coefficients alone.

For fixed length $u>\mathsf Z_{\mathbb R}$, let $K_u(Y)=(4\pi u)^{-k/2}e^{-|Y|^2/(4u)}$. Completing the square in the convolution gives

$$\int_{\mathbb R^k}d^kZ\,K_{u_1}(Y-Z)K_{u_2}(Z)=K_{u_1+u_2}(Y).\tag{5.54}$$

In detail, the sum of the quadratic exponents becomes $(u_1+u_2)|Z-u_2Y/(u_1+u_2)|^2/(4u_1u_2)+|Y|^2/[4(u_1+u_2)]$. The Gaussian integral gives the prefactor $(4\pi(u_1+u_2))^{-k/2}$. The Fourier proof multiplies $e^{-u_1p^2}e^{-u_2p^2}=e^{-(u_1+u_2)p^2}$. The intervening integration is necessary. This verifies fixed-length cylinder composition, not equality of two independently modulus-integrated cylinders with a single integrated cylinder. The oscillator factors compose on their full domains in the same manner. For a regulated massless exchange with $k>2$, the omitted large-$u$ tail admits the elementary estimate

$$ \mathsf Z_{\mathbb R}\le\int_U^\infty K_u(Y)du\le \frac{(4\pi)^{-k/2}U^{1-k/2}}{k/2-1}.\tag{5.55}$$

This follows by replacing the Gaussian by its upper bound one. It is uniform in $Y$ for fixed $k>2$ and provides a certificate for that projected endpoint, not for the tachyonic or compact-zero-mode contributions.

# 5.9 Checks on perturbative amplitudes

## 5.9.1 Projected intermediate sums

Let $P$ be an idempotent on a finite declared state block, and $K$ the seam generator. Inserting $P+(I-P)$ between the two factors gives

$$ PK^2P=(PKP)^2+PK(I-P)KP.\tag{5.56}$$

This is the evolution analogue of the cutoff-defect identities in Chapters 3 and 4. A finite grade-preserving selection can omit intermediate states even when external states are both retained. The following stronger result connects all orders of propagation to the omitted paths.

**Proposition 5.6 (finite sewing-path certificate).** On a finite vector space, if $(I-P)KP=\mathsf Z_{\mathrm{Op}}$, then $Pe^{-TK}P=e^{-TPKP}P$ for every finite complex $T$. More generally, if $PK^jP=(PKP)^j$ for all positive $j$ through order $J$, the projected and compressed exponentials agree through that Taylor order, with the norm estimate

$$\left\|Pe^{-TK}P-e^{-TPKP}P\right\|
\le 2\sum_{j>J}\frac{(|T|\,\|K\|)^j}{j!}\tag{5.57}$$

when $P$ is orthogonal for the auxiliary positive norm. *Proof.* Invariance implies $KP=PKP$ on the image, so induction gives equality for every power with the external projector. Expand both entire matrix exponentials. For the estimate use $\|P\|\le1$, $\|PKP\|\le\|K\|$ and the triangle inequality term by term. A nonorthogonal idempotent requires its actual norm factors. No positive auxiliary norm is substituted for the physical BPZ pairing. $\square$

For example on a two-dimensional block let $K=\begin{psmallmatrix}\mathsf Z_{\mathbb R}&1\\1&\mathsf Z_{\mathbb R}\end{psmallmatrix}$, $P=\operatorname{diag}(1,\mathsf Z_{\mathbb R})$. Then $PKP=\mathsf Z_{\mathrm{Op}}$ while $PK^2P=P$. The exact retained matrix element is $\cosh T$, not one. The missing path leaves and returns to the retained direction. This is a counterexample to checking only the diagonal generator. In a finite oscillator calculation a complete invariant block of $K$ is sufficient for propagation, but physical factorization also requires the correct pairing and node maps. If a fixed shell is fully included and the omitted sum converges uniformly to an analytic function near the selected pole, discarding those analytic terms preserves that residue without preserving the entire amplitude. Proof uses the Cauchy residue integral on a small contour and uniform convergence of the omitted analytic series. The residue bridge declares its expected loss explicitly. Finite character cutoffs usually do not certify global modular covariance.

The open residue $C_N(b)$ and closed residue $\pi C_N(b)^2$ illustrate the difference between a matched scalar coefficient relation and a physical identity of Hilbert spaces. The on-shell slopes differ by four and the ghost pairings and color data differ. A witness cannot promote this numerical relation to a full duality without an appropriate bridge theorem.

## 5.9.2 Matched regulation in the two annulus channels

The finite regulator pair $(\delta,L)\mapsto(1/L,1/\delta)$ of Proposition 5.4 reverses the two endpoints. If the closed representation applies a spectral projector, the open representation must implement its transported observable; it is not generally a simple removal of the corresponding lowest open level. For both representations a compact interval identity is exact, but a claim about renormalized values requires a compatible subtraction. For example subtracting a $Y$-independent massless infrared constant can be justified for the force in codimension one or two; subtracting the bosonic tachyon growth is a different modification. Matching the endpoint cutoff alone does not identify these modifications. No equality of two divergent integrals as finite numbers is asserted.

## 5.9.3 Convention notes and scope

| Source lecture identifiers | Reconstructed result |
|---|---|
| 5.9–5.13 | Compact genus weight and canonical external factors counted once. |
| 5.14–5.33 | Conformal Killing saturation distinct from stable moduli and the BRST boundary test. |
| 5.34–5.45 | Ordinary complex area, common convergence domain, angular residue. |
| 5.46–5.51 | Outward-normal curvature without extra half; inner annulus sign negative. |
| 5.60–5.66 | Canonical disk three-open amplitude order $g_o=g_s^{1/2}$. |
| 5.96–5.122 | Covariant Hessian and full Riemann-squared two-loop term. |
| 5.123–5.142 | Correct Weyl density, dilaton Hessian, divergence and scalar trace relation. |
| 5.157–5.197 | Modular quotient and trace measure; full twist projection only in cusp. |
| 5.198–5.233 | Transformed annulus measure, matched endpoints, codimension and spectral projection. |
| 5.234–5.243 | Canonical and geometric fields distinguished; source and soliton equivalence requires closed couplings. |

The indicated derivations establish the stated qualifications. These are conventions and results used here, not assertions of errors in the cited lectures; the external lecture text has not been separately checked line by line. The two-loop beta coefficient is used as an established result, not independently derived here. Equation (5.32) specifies the scalar trace relation; bounds and propositions certify only their stated domains.

# 5.10 Worldsheet diagrams

The four plates contain 22 diagrams covering topology, ordered ends, projective fixing, open degeneration, torus geometry, proper time, annulus exchange and boundary sources. They are reference illustrations, not proofs of the associated identities.

![Plate 1. Figures 5.1–5.3: closed ends, handles and connected sums.](Witness_State_Theory_Chapter_5_assets/plate_1.png){ width=8A% }

![Plate 2. Figures 5.4–5.10: topology, punctures, ordered open cells and sewing.](Witness_State_Theory_Chapter_5_assets/plate_2.png){ width=8A% }

![Plate 3. Figures 5.11–5.17: lattice, modular domain, trace and annulus.](Witness_State_Theory_Chapter_5_assets/plate_3.png){ width=8A% }

![Plate 4. Figures 5.18–5.22: disk coordinate, boundary states and sources.](Witness_State_Theory_Chapter_5_assets/plate_4.png){ width=8A% }

# 5.11 Printed equation index

The following inventory maps external lecture identifiers and printed pages to local results. It is a coverage and navigation witness, not an independent audit of the external equations.

| Source | Page | Here | Source | Page | Here |
|---|---:|---|---|---:|---|
| 5.1 | 158 | Sec. 5.1.1 | 5.2 | 158 | Sec. 5.1.1 |
| 5.3 | 158 | Sec. 5.1.1 | 5.4 | 159 | Sec. 5.1.1 |
| 5.5 | 159 | Sec. 5.1.1 | 5.6 | 159 | Sec. 5.1.1 |
| 5.7 | 159 | Sec. 5.1.1 | 5.8 | 159 | Sec. 5.1.1 |
| 5.9 | 15A | Eq. (5.1) | 5.10 | 15A | Eq. (5.1) |
| 5.11 | 161 | Eq. (5.1) | 5.12 | 161 | Eq. (5.1) |
| 5.13 | 161 | Eq. (5.1) | 5.14 | 162 | Sec. 5.1.2 |
| 5.15 | 162 | Sec. 5.1.2 | 5.16 | 163 | Sec. 5.1.2 |
| 5.17 | 163 | Sec. 5.1.2 | 5.18 | 163 | Sec. 5.1.2 |
| 5.19 | 163 | Sec. 5.1.2 | 5.20 | 163 | Sec. 5.1.2 |
| 5.21 | 164 | Sec. 5.1.2 | 5.22 | 164 | Sec. 5.1.2 |
| 5.23 | 164 | Sec. 5.1.2 | 5.24 | 164 | Sec. 5.1.2 |
| 5.25 | 164 | Sec. 5.1.2 | 5.26 | 164 | Sec. 5.1.2 |
| 5.27 | 165 | Sec. 5.1.2 | 5.28 | 165 | Sec. 5.1.2 |
| 5.29a | 165 | Sec. 5.1.2 | 5.29b | 165 | Sec. 5.1.2 |
| 5.30 | 165 | Sec. 5.1.2 | 5.31 | 165 | Sec. 5.1.2 |
| 5.32 | 165 | Sec. 5.1.2 | 5.33 | 165 | Sec. 5.1.2 |
| 5.34 | 166 | Sec. 5.1.4 | 5.35 | 166 | Sec. 5.1.4 |
| 5.36 | 166 | Sec. 5.1.4 | 5.37 | 166 | Sec. 5.1.4 |
| 5.38 | 166 | Sec. 5.1.4 | 5.39 | 167 | Eq. (5.2) |
| 5.40 | 167 | Eq. (5.2) | 5.41 | 167 | Eq. (5.2) |
| 5.42 | 167 | Eq. (5.2) | 5.43 | 167 | Eq. (5.2) |
| 5.44 | 167 | Eq. (5.2) | 5.45 | 167 | Eq. (5.2) |
| 5.46 | 168 | Sec. 5.2.1 | 5.47 | 168 | Sec. 5.2.1 |
| 5.48 | 168 | Sec. 5.2.1 | 5.49 | 168 | Sec. 5.2.1 |
| 5.50 | 168 | Sec. 5.2.1 | 5.51 | 168 | Sec. 5.2.1 |
| 5.52 | 168 | Sec. 5.2.1 | 5.53 | 169 | Eq. (5.3) |
| 5.54 | 169 | Eq. (5.3) | 5.55 | 16A | Sec. 5.2.2 |
| 5.56 | 16A | Sec. 5.2.2 | 5.57 | 16A | Sec. 5.3.1 |
| 5.58 | 16A | Sec. 5.3.1 | 5.59 | 171 | Sec. 5.3.1 |
| 5.60 | 171 | Sec. 5.3.2 | 5.61 | 171 | Sec. 5.3.2 |
| 5.62 | 171 | Sec. 5.3.2 | 5.63 | 172 | Sec. 5.3.2 |
| 5.64 | 172 | Sec. 5.3.2 | 5.65 | 172 | Sec. 5.3.2 |
| 5.66 | 172 | Sec. 5.3.2 | 5.67 | 172 | Sec. 5.3.3 |
| 5.68 | 172 | Sec. 5.3.3 | 5.69 | 172 | Sec. 5.3.3 |
| 5.70 | 172 | Sec. 5.3.3 | 5.71 | 173 | Sec. 5.3.3 |
| 5.72 | 173 | Sec. 5.3.3 | 5.73a | 173 | Sec. 5.3.3 |
| 5.73b | 173 | Sec. 5.3.3 | 5.73c | 173 | Sec. 5.3.3 |
| 5.74 | 173 | Sec. 5.3.3 | 5.75 | 173 | Sec. 5.3.3 |
| 5.76 | 173 | Sec. 5.3.3 | 5.77 | 174 | Sec. 5.3.3 |
| 5.78 | 174 | Sec. 5.3.3 | 5.79 | 174 | Sec. 5.3.3 |
| 5.80 | 174 | Eq. (5.4) | 5.81 | 175 | Sec. 5.3.3 |
| 5.82 | 175 | Sec. 5.3.3 | 5.83 | 175 | Sec. 5.3.3 |
| 5.84 | 175 | Sec. 5.3.3 | 5.85 | 175 | Sec. 5.3.3 |
| 5.86 | 176 | Sec. 5.3.4 | 5.87 | 176 | Sec. 5.3.4 |
| 5.88 | 176 | Sec. 5.3.4 | 5.89a | 176 | Sec. 5.3.4 |
| 5.89b | 176 | Sec. 5.3.4 | 5.90 | 176 | Sec. 5.3.4 |
| 5.91 | 177 | Sec. 5.3.4 | 5.92 | 177 | Sec. 5.3.4 |
| 5.93 | 177 | Sec. 5.3.4 | 5.94 | 177 | Sec. 5.3.4 |
| 5.95 | 177 | Sec. 5.3.4 | 5.96 | 178 | Sec. 5.4.1 |
| 5.97 | 178 | Sec. 5.4.1 | 5.98 | 178 | Sec. 5.4.1 |
| 5.99 | 178 | Sec. 5.4.1 | 5.100 | 178 | Sec. 5.4.1 |
| 5.101 | 178 | Sec. 5.4.1 | 5.102 | 178 | Sec. 5.4.1 |
| 5.103 | 178 | Sec. 5.4.1 | 5.104 | 179 | Sec. 5.4.2 |
| 5.105 | 179 | Sec. 5.4.2 | 5.106 | 179 | Sec. 5.4.2 |
| 5.107 | 179 | Sec. 5.4.2 | 5.108 | 179 | Sec. 5.4.2 |
| 5.109 | 179 | Sec. 5.4.2 | 5.110 | 17A | Sec. 5.4.2 |
| 5.111 | 17A | Sec. 5.4.2 | 5.112 | 17A | Sec. 5.4.2 |
| 5.113 | 17A | Sec. 5.4.2 | 5.114 | 17A | Sec. 5.4.2 |
| 5.115 | 17A | Sec. 5.4.2 | 5.116 | 17A | Sec. 5.4.2 |
| 5.117 | 181 | Sec. 5.4.2 | 5.118 | 181 | Eq. (5.5) |
| 5.119 | 181 | Eq. (5.5) | 5.120 | 181 | Eq. (5.5) |
| 5.121 | 181 | Eq. (5.5) | 5.122 | 181 | Eq. (5.5) |
| 5.123 | 181 | Sec. 5.4.3 | 5.124a | 181 | Sec. 5.4.3 |
| 5.124b | 181 | Sec. 5.4.3 | 5.125 | 182 | Sec. 5.4.3 |
| 5.126 | 182 | Sec. 5.4.3 | 5.127 | 182 | Sec. 5.4.3 |
| 5.128 | 182 | Sec. 5.4.3 | 5.129 | 182 | Sec. 5.4.3 |
| 5.130 | 182 | Sec. 5.4.3 | 5.131 | 182 | Sec. 5.4.3 |
| 5.132 | 182 | Sec. 5.4.3 | 5.133 | 182 | Sec. 5.4.3 |
| 5.134 | 182 | Sec. 5.4.3 | 5.135 | 183 | Sec. 5.4.3 |
| 5.136a | 183 | Sec. 5.4.3 | 5.136b | 183 | Sec. 5.4.3 |
| 5.136c | 183 | Sec. 5.4.3 | 5.137 | 183 | Sec. 5.4.4 |
| 5.138 | 183 | Sec. 5.4.4 | 5.139 | 184 | Sec. 5.4.4 |
| 5.140 | 184 | Sec. 5.4.4 | 5.141 | 184 | Sec. 5.4.4 |
| 5.142 | 184 | Sec. 5.4.4 | 5.143 | 185 | Sec. 5.5.1 |
| 5.144 | 185 | Sec. 5.5.1 | 5.145 | 185 | Sec. 5.5.1 |
| 5.146 | 185 | Sec. 5.5.1 | 5.147 | 185 | Sec. 5.5.1 |
| 5.148 | 185 | Sec. 5.5.1 | 5.149 | 186 | Sec. 5.5.1 |
| 5.150 | 186 | Sec. 5.5.1 | 5.151 | 186 | Sec. 5.5.1 |
| 5.152 | 186 | Sec. 5.5.1 | 5.153 | 186 | Sec. 5.5.1 |
| 5.154 | 186 | Sec. 5.5.1 | 5.155 | 186 | Sec. 5.5.1 |
| 5.156 | 187 | Sec. 5.5.1 | 5.157 | 187 | Sec. 5.5.2.1 |
| 5.158 | 187 | Sec. 5.5.2.1 | 5.159 | 188 | Sec. 5.5.2.1 |
| 5.160 | 188 | Sec. 5.5.2.1 | 5.161 | 188 | Sec. 5.5.2.1 |
| 5.162 | 188 | Sec. 5.5.2.1 | 5.163 | 188 | Sec. 5.5.2.1 |
| 5.164 | 189 | Sec. 5.5.2.1 | 5.165a | 189 | Sec. 5.5.2.1 |
| 5.165b | 189 | Sec. 5.5.2.1 | 5.166 | 189 | Sec. 5.5.2.1 |
| 5.167 | 189 | Sec. 5.5.2.1 | 5.168 | 189 | Sec. 5.5.2.1 |
| 5.169 | 191 | Sec. 5.5.2.1 | 5.170 | 191 | Sec. 5.5.2.1 |
| 5.171 | 191 | Sec. 5.5.2.1 | 5.172 | 191 | Sec. 5.5.2.1 |
| 5.173 | 191 | Sec. 5.5.2.1 | 5.174 | 192 | Sec. 5.5.1 |
| 5.175 | 192 | Sec. 5.5.1 | 5.176 | 192 | Sec. 5.5.1 |
| 5.177 | 192 | Sec. 5.5.1 | 5.178 | 193 | Sec. 5.5.2.2 |
| 5.179 | 193 | Sec. 5.5.2.2 | 5.180 | 193 | Sec. 5.5.2.2 |
| 5.181 | 193 | Sec. 5.5.2.2 | 5.182 | 193 | Sec. 5.5.2.2 |
| 5.183 | 193 | Sec. 5.5.2.2 | 5.184 | 193 | Sec. 5.5.2.2 |
| 5.185 | 194 | Sec. 5.5.2.2 | 5.186 | 194 | Eq. (5.9) |
| 5.187 | 194 | Eq. (5.9) | 5.188 | 194 | Eq. (5.9) |
| 5.189 | 195 | Eq. (5.9) | 5.190 | 195 | Eq. (5.9) |
| 5.191 | 195 | Eq. (5.9) | 5.192 | 195 | Eq. (5.9) |
| 5.193 | 195 | Eq. (5.9) | 5.194 | 195 | Eq. (5.9) |
| 5.195 | 195 | Eq. (5.9) | 5.196 | 196 | Sec. 5.5.2.3 |
| 5.197 | 196 | Sec. 5.5.2.3 | 5.198 | 197 | Sec. 5.5.3.1 |
| 5.199 | 198 | Sec. 5.5.3.1 | 5.200 | 198 | Sec. 5.5.3.1 |
| 5.201 | 198 | Sec. 5.5.3.1 | 5.202 | 198 | Sec. 5.5.3.2 |
| 5.203 | 198 | Sec. 5.5.3.2 | 5.204 | 199 | Sec. 5.5.3.2 |
| 5.205 | 199 | Sec. 5.5.3.2 | 5.206 | 199 | Sec. 5.5.3.2 |
| 5.207 | 199 | Sec. 5.5.3.2 | 5.208 | 199 | Sec. 5.5.3.2 |
| 5.209 | 199 | Sec. 5.5.3.2 | 5.210 | 19A | Sec. 5.5.3.2 |
| 5.211 | 19A | Sec. 5.5.3.2 | 5.212 | 19A | Sec. 5.5.3.2 |
| 5.213 | 19A | Sec. 5.5.3.2 | 5.214 | 1A1 | Sec. 5.5.4.2 |
| 5.215 | 1A1 | Sec. 5.5.4.2 | 5.216 | 1A2 | Eq. (5.11) |
| 5.217 | 1A2 | Eq. (5.11) | 5.218 | 1A3 | Eq. (5.11) |
| 5.219 | 1A3 | Eq. (5.11) | 5.220 | 1A3 | Eq. (5.11) |
| 5.221 | 1A3 | Eq. (5.11) | 5.222 | 1A3 | Eq. (5.11) |
| 5.223 | 1A4 | Sec. 5.5.4.1 | 5.224 | 1A4 | Sec. 5.5.4.1 |
| 5.225 | 1A4 | Sec. 5.5.4.1 | 5.226 | 1A5 | Sec. 5.5.4.1 |
| 5.227 | 1A5 | Eq. (5.12) | 5.228 | 1A5 | Eq. (5.12) |
| 5.229 | 1A5 | Eq. (5.12) | 5.230 | 1A5 | Eq. (5.12) |
| 5.231 | 1A5 | Eq. (5.12) | 5.232 | 1A5 | Eq. (5.12) |
| 5.233 | 1A5 | Eq. (5.12) | 5.234 | 1A6 | Sec. 5.5.4.2 |
| 5.235 | 1A6 | Sec. 5.5.4.2 | 5.236 | 1A6 | Sec. 5.5.4.2 |
| 5.237 | 1A6 | Sec. 5.5.4.2 | 5.238 | 1A7 | Sec. 5.5.4.2 |
| 5.239 | 1A7 | Sec. 5.5.4.2 | 5.240 | 1A7 | Sec. 5.5.4.2 |
| 5.241 | 1A8 | Sec. 5.5.4.3 | 5.242 | 1A8 | Sec. 5.5.4.3 |
| 5.243 | 1A8 | Sec. 5.5.4.3 |  |  |  |

# 5.12 Witness recurrence and perturbative dynamics

## 5.12.1 Compound amplitude witnesses and replay

A compound amplitude calculation has elementary local vertices, chart transformations, integrations, spectral sums and sewn propagators. Represent it by a directed graph of typed mathematical operations, with edges carrying the decoded objects and their admissibility conditions. An integration operation has its chain and measure attached; a contraction operation has a pairing and its inverse attached; a sum over cells has an orientation and disjoint-interior certificate. This is the mathematical adaptation of the Syntax of Evidence and Semiotics of Replay pillars [C1]. It does not require the graph itself to be a new physical spacetime. The following recursion illustrates a finite partial evaluation:

$$\begin{aligned}
A_{\rm node}&=\mathcal C(V_L,K_T,G^{-1},V_R),\\
\widehat A_{\rm node}&=E_{\mathbb C}\big(\mathcal C(D\widehat V_L,D\widehat K_T,D\widehat G^{-1},D\widehat V_R)\big),\\
A_{\rm cells}&=\sum_{i\in I}\int_{\Gamma_i}\omega_i .
\end{aligned}\tag{5.58}$$

Here $\mathcal C$ is the correctly graded contraction on the chosen carrier, not a multiplication of storage addresses. A cell's positive baseline is removed by decoding before it enters another cell, as in [C4,C5]. This prevents a local representation offset from being added as a physical coupling or constant to the amplitude. For example two residue contributions $1-b$ and $b-1$ have an occupied neutral sum. An unknown contribution cannot be assigned a neutral payload so as to produce the same encoded sum. If a cell is not evaluated, the incomplete graph is a partial amplitude witness, not the full amplitude with a neutral term inserted.

If $K_T=e^{-TK}$ on a common finite invariant block, the semigroup $K_{T_1}K_{T_2}=K_{T_1+T_2}$ composes fixed-length evolutions. In a continuous representation the identity also requires the intermediate measure, as shown by (5.54). The recurrent implementation can replay these compositions, but recurrence of a stored record does not imply recurrence of the target physical state. Let the canonical object be $W_j$, the recurrent reconstruction record $\widetilde W_j$, and the evidence state $\mathcal E_j$. For refinements by cutoff, coordinate change or additional levels write

$$ \widetilde W_{j+1}=\mathcal R(\widetilde W_j,W_{j+1},\mathcal E_{j+1}),\qquad
W_{j+1}=\mathcal B_j(W_j)\quad\text{when a declared bridge exists}.\tag{5.59}$$

The bridge $\mathcal B_j$ may be a reduction rather than an isomorphism; an observable change must be recorded. For example switching from the full annulus to its massless projected coefficient changes $O$ and cannot be described as the same amplitude. An exact scalar cancellation may be stored compactly if the witness retains enough provenance to reconstruct its contributing terms and domain. A sequence of compact regulated integrals can certify a continuum limit only with an appropriate convergence argument. A computational checkpoint is not a physical event. This preserves the separation in [C7] and the origin, resolution and clock-binding distinctions in [C6]. The scale $T$, angle $\theta$, target proper time, renormalization scale $\mu$ and replay address $j$ need not measure the same parameter.

## 5.12.2 Candidate changes to physical dynamics

The transport of established string theory does not modify its predictions. A proposed new physical witness degree of freedom would have to enter the matter action, the BRST structure or the physical boundary states, rather than only the representation of their values. For example consider a candidate family of matter theories with a local deformation $S_\lambda=S_{\mathsf Z_{\mathbb N}}+\lambda\int_\Sigma d^2z\,\mathcal V(z,\bar z)$, where $\mathcal V$ is an admissible scalar operator of weights $(h,\bar h)$ and $\lambda$ is a dimensionless renormalized coupling in a stated convention. The linearized beta coefficient with respect to increasing length scale is $(2-h-\bar h)\lambda$, with higher coefficients determined by collisions of the deformation vertices and the subtraction prescription. With respect to increasing energy scale the sign reverses. A weight $(1,1)$ operator is only marginal to first order; its higher collision coefficients may obstruct exact marginality. Introduce separate candidate variations $Q_\lambda=Q+\lambda Q_1+O(\lambda^2)$ and $K_\lambda=K+\lambda K_1+O(\lambda^2)$ on a common perturbative carrier. Requiring nilpotency and the antighost identity at first order gives

$$ \{Q,Q_1\}=\mathsf Z_{\mathrm{Op}},\qquad
\{Q_1,b\}+\{Q,b_1\}=K_1,\tag{5.60}$$

where $b_\lambda=b+\lambda b_1+\cdots$ and $K=\{Q,b\}$. These are necessary conditions for the candidate, not a sufficient construction of a new string theory. At second order nilpotency requires $\{Q,Q_2\}+Q_1^2=\mathsf Z_{\mathrm{Op}}$; the obstruction may be nontrivial. The sewing algebra, Weyl and global anomalies, Lorentzian unitarity and boundary consistency must also be tested. If $Q_1=[S,Q]$ for an even infinitesimal invertible change of basis $I+\lambda S$, with all pairings and operators transported, this is only a coordinate change of the complex. A nontrivial variation must survive the declared equivalence and affect an observable.

For an explicit control case from established physics, replace one of the critical free spatial coordinates by a compact boson on a circle of radius $R$. The locally free kinetic term for a period-$2\pi$ angle $\vartheta$ is proportional to $R^2\int\partial\vartheta\bar\partial\vartheta$. A radius variation changes its coefficient but preserves the local central charge one. It changes the momentum and winding tower: $p_L=n/R+wR/\alpha'$, $p_R=n/R-wR/\alpha'$. The lower-dimensional closed-string mass is $M^2=(n/R)^2+(wR/\alpha')^2+2(N+\bar N-2)/\alpha'$ with $N-\bar N+nw=\mathsf Z_{\mathbb Z}$ in the indicated chiral convention. Changing radius can shift a pole without changing the local central charge; a duality can identify certain distinct radii with their momentum/winding labels exchanged. This is an example of an existing conformal deformation, not evidence for an independent new witness field. It shows the kind of spectrum and amplitude test a genuine proposed physical extension must pass. Chapter 7 develops this compactification and its equivalence more fully.

A further caution concerns residue-based reconstruction: adding a symmetric entire function of the independent invariants to a crossing-symmetric meromorphic amplitude does not change any isolated residues. For example a constant contact term changes its value in the convergent region without changing the pole residues. This is a mathematical counterexample to reconstructing an amplitude solely from its residues and crossing. Whether such a deformation is admissible in string theory requires additional constraints such as high-energy behavior, gauge decoupling, factorization at higher multiplicity and a consistent worldsheet action. Thus a residue witness is valuable but has a declared expected loss. No independent physical theory follows simply from choosing a recurrence or an additional analytic term.

# 5.13 Finite computational checks and conformance scope

## 5.13.1 Worked certificate inventory

**Finite test parameters.** The encoding check uses 4A1 signed integers (-24A through 24A). The topology loop covers 256 ordered tuples of four genera/puncture-count variables in the range $\mathsf Z_{\mathbb N}$–$3$, applying three coupling identities to each. The pole-polynomial test covers levels $\mathsf Z_{\mathbb N}$–$8$; the collision-tail example uses $M=8$, $b=r=1/2$ and compares terms 9–48 against the proved infinite bound. The gauge and pairing test uses a symbolic three-puncture Vandermonde and one $2\times2$ pairing. The lattice test uses one rational complex modulus, three determinant-one matrices and four ordered lattice pairs (12 comparisons). The 24-colour partition recurrence and product are compared through level 12 (13 coefficients); the omitted-path example uses a $2\times2$ generator. The numerical eta test uses 13A oscillator factors, four specified moduli, 5A decimal working digits and a relative tolerance of $A^{-4A}$; its annulus interval is $[1/2,3/2]$ at separation $Y=3$ with the inverse transported interval and tolerance $A^{-45}$. The Gaussian composition uses two fixed positive times and one displacement, and the Green integral uses codimension five and upper cutoff 1A. The last two groups are finite numerical checks, not interval-certified integrations or continuum proofs.


The inherited exercise 5.2.1 is solved in Section 5.2.1. The following additional finite checks are provided to make the derived constraints reproducible. The first seven groups use exact integer, rational or symbolic calculations; the last two use high-precision numerical cross-checks explicitly separated from mathematical proofs. They do not claim a machine proof of the complete continuum worldsheet theory.

| Test group | Expected observable and independent check |
|---|---|
| Arithmetic and topology | Signed bijective round trips; separating and nonseparating coupling exponents. |
| Collision poles | Exact Pochhammer recurrence, Gamma residue sign factors and abelian cancellation. |
| Collision remainder | Exact rational bound on a finite part of the tail, with infinite-tail proof in Proposition 5.2. |
| Gauge and pairing | Vandermonde determinant; nonorthogonal seam contraction and Schur complement. |
| Background equations | Scalar trace relation (5.32), linear-dilaton coefficient and graviton–dilaton contraction. |
| Modular geometry | Unit determinant, trace metric, lattice transformation and partial twist example. |
| Spectral reduction | Exact partition coefficients via two independent finite procedures; projected evolution defect. |
| Eta and annulus | Numerical eta inversion and compact matched-density integration. |
| Green kernels | Numerical convolution and projected massless kernel with proved tail inequality. |

The Python script in the source bundle, also included below, requires Python 3, SymPy and mpmath. It uses exact arithmetic in the finite groups and numerical quadrature only for the last two. Assertions check the displayed tests; they do not certify every equation in the chapter.

```python
from fractions import Fraction as F
from math import factorial, comb
from itertools import product
import sympy as S
import mpmath as mp
ZN = len('')
ZQ = F()
BASE = len('123456789A')

# 1. Signed bijective grade and topology ledger
alphabet='123456789A'
def encode(n):
    if n==ZN: return ('REF','')
    sign='+' if n>ZN else '-'; n=abs(n); s=''
    while n:
        n,r=divmod(n-1,BASE); s=alphabet[r]+s
    return sign,s
def decode(e):
    sign,s=e
    if sign=='REF': return ZN
    v=ZN
    for c in s: v=BASE*v+alphabet.index(c)+1
    return v if sign=='+' else -v
assert all(decode(encode(n))==n for n in range(-(2*BASE**2+5*BASE),2*BASE**2+5*BASE+1))
assert len({encode(n) for n in range(-(2*BASE**2+5*BASE),2*BASE**2+5*BASE+1)})==5*BASE**2+1
def exponent(g,b,nc,no): return F(2*g-2+b+nc)+F(no,2)
for g,h,n,m in product(range(4),repeat=4):
    assert exponent(g,ZN,n+1,ZN)+exponent(h,ZN,m+1,ZN)==exponent(g+h,ZN,n+m,ZN)
    assert exponent(g,ZN,n+2,ZN)==exponent(g+1,ZN,n,ZN)
    assert exponent(g,1,ZN,n+1)+exponent(h,1,ZN,m+1)==exponent(g+h,1,ZN,n+m)
print('PASS 1: bijective grade and topology')

# 2. Exact polynomial residues and abelian cancellation
b=S.symbols('b'); C=S.Integer(1)
for n in range(9):
    prod=S.prod(b-j for j in range(1,n+1))
    assert S.expand(C-(-1)**n*prod/factorial(n))==ZN
    assert S.expand(C**2-prod**2/factorial(n)**2)==ZN
    C=S.expand(C*(1-b+n)/(n+1))
assert S.expand((1-b)+(1-(2-b)))==ZN
print('PASS 2: pole polynomials and abelian cancellation')

# 3. Rational collision tail; proof in text controls infinite tail
M=8; bq=F(1,2); r=F(1,2); rho=r*(1+abs(bq)/F(M+2))
coeff=[F(1)]
for n in range(48): coeff.append(coeff[-1]*(1-bq+n)/(n+1))
bound=abs(coeff[M+1])*r**(M+1)/(1-rho)
assert rho<1 and sum(abs(coeff[n])*r**n for n in range(M+1,49))<=bound
print('PASS 3: rational tail bound',bound)

# 4. Gauge determinant and full pairing
x1,x2,x3=S.symbols('x1 x2 x3')
V=S.Matrix([[1,x,x*x] for x in (x1,x2,x3)])
assert S.expand(V.det()-(x2-x1)*(x3-x1)*(x3-x2))==ZN
G=S.Matrix([[2,1],[1,2]]); v=S.Matrix([[1,ZN]]); U=S.Matrix([[1,2],[ZN,1]])
full=(v*G.inv()*v.T)[ZN]; reduced=1/G[ZN,ZN]
assert full==S.Rational(2,3) and reduced==S.Rational(1,2)
assert (v*U*(U.T*G*U).inv()*(v*U).T)[ZN]==full
assert 1/(G[ZN,ZN]-G[ZN,1]/G[1,1]*G[1,ZN])==full
print('PASS 4: determinant and inverse pairing')

# 5. Background coefficients and independent source contraction
D,r,ap,R,L,V,H=S.symbols('D r ap R L V H', nonzero=True)
E=R+4*L-4*V-H/12-2*(D-26)/(3*ap)
trace=ap*(R-H/4+2*L)
phi=(D-26)/6+ap*(V-L/2-H/24)
assert S.simplify(-ap*E/4+trace/4-phi)==ZN
assert S.simplify(D+6*ap*((26-D)/(6*ap))-26)==ZN
assert S.simplify(r-r*r/(D-2)+(D-2)*(2*r/(D-2)-1)**2/4-(D-2)/4)==ZN
print('PASS 5: background and source coefficients')

# 6. Torus metric, eigenvalue reindexing and partial twist
x,y=S.symbols('x y', real=True); g=S.Matrix([[1,x],[x,x*x+y*y]])/y
assert S.simplify(g.det()-1)==ZN
A=g.inv()*g.diff(x); B=g.inv()*g.diff(y)
assert S.simplify(S.trace(A*A)-2/y**2)==ZN
assert S.simplify(S.trace(B*B)-2/y**2)==ZN
assert S.simplify(S.trace(A*B))==ZN
# Exact lattice test under S and T, rational complex modulus.
tau=S.Rational(2,5)+S.I*S.Rational(7,6)
def norm2(z): return S.simplify(z*S.conjugate(z))
for a,bb,c,d in [(ZN,-1,1,ZN),(1,1,ZN,1),(2,1,1,1)]:
    assert a*d-bb*c==1
    tau1=S.simplify((a*tau+bb)/(c*tau+d))
    for m,n in [(ZN,ZN),(1,-2),(2,3),(-3,1)]:
        m1=d*m+c*n; n1=bb*m+a*n
        old=norm2(n-m*tau)/S.im(tau)
        new=norm2(n1-m1*tau1)/S.im(tau1)
        assert S.simplify(new-old)==ZN
assert S.sin(S.pi/2)==1
print('PASS 6: torus geometry and partial-twist coefficient -1/pi')

# 7. Partition recurrence vs direct finite product; evolution projection
r=24; limit=12; ds=[1]
for n in range(1,limit+1):
    q=r*sum(sum(j for j in range(1,k+1) if k%j==ZN)*ds[n-k] for k in range(1,n+1))
    assert q%n==ZN; ds.append(q//n)
cs=[1]+[ZN]*limit
for k in range(1,limit+1):
    ns=[ZN]*(limit+1)
    for n in range(limit+1):
        ns[n]=sum(cs[n-k*m]*comb(r+m-1,m) for m in range(n//k+1))
    cs=ns
assert ds==cs and ds[:3]==[1,24,324]
K=S.Matrix([[ZN,1],[1,ZN]]); P=S.diag(1,ZN)
assert P*K*P==S.zeros(2) and P*K*K*P==P
assert P*K*K*P-(P*K*P)**2==P*K*(S.eye(2)-P)*K*P
print('PASS 7: partition through level 12 and missed path')

# 8. High precision eta and regulated annulus (not exact arithmetic)
mp.mp.dps=6*BASE
def eta(t):
    q=mp.exp(-2*mp.pi*t); M=14*BASE
    # Oscillator log-tail bound for exponent 24 in (5.51)
    B=24*q**(M+1)/((1-q)*(1-q**(M+1)))
    assert B<(mp.mpf(1)/BASE**(6*BASE+5))
    return mp.exp(-mp.pi*t/12)*mp.fprod(1-q**n for n in range(1,M+1))
for t in [(mp.mpf(1)/2),(mp.mpf(4)/5),(mp.mpf(13)/BASE),mp.mpf('2')]:
    assert abs(eta(1/t)/(mp.sqrt(t)*eta(t))-1)<(mp.mpf(1)/BASE**(5*BASE))
delta=(mp.mpf(1)/2); upper=(mp.mpf(3)/2); Y=mp.mpf('3'); r=6; k=26-r
constant=(8*mp.pi**2)**(-mp.mpf(r)/2)/2
op=lambda t: constant*t**(-1-mp.mpf(r)/2)*mp.exp(-t*Y**2/(2*mp.pi))*eta(t)**(-24)
cl=lambda l: constant*l**(-mp.mpf(k)/2)*mp.exp(-Y**2/(2*mp.pi*l))*eta(l)**(-24)
A=mp.quad(op,[delta,1,upper]); B=mp.quad(cl,[1/upper,1,1/delta])
assert abs(A/B-1)<(mp.mpf(1)/BASE**(4*BASE+5))
print('PASS 8: numerical eta and matched annulus')

# 9. Gaussian composition and massless Green integral
K1=lambda u,z: mp.exp(-z*z/(4*u))/mp.sqrt(4*mp.pi*u)
u1=(mp.mpf(7)/BASE); u2=(mp.mpf(13)/BASE); Y=(mp.mpf(11)/BASE)
conv=mp.quad(lambda z:K1(u1,Y-z)*K1(u2,z),[-mp.inf,ZN,mp.inf])
assert abs(conv/K1(u1+u2,Y)-1)<(mp.mpf(1)/BASE**(5*BASE))
k=5; kernel=lambda u:(4*mp.pi*u)**(-mp.mpf(k)/2)*mp.exp(-Y**2/(4*u))
exact=mp.gamma(mp.mpf(k)/2-1)*Y**(2-k)/(4*mp.pi**(mp.mpf(k)/2))
U=mp.mpf(2*BASE); partial=mp.quad(kernel,[ZN,1,U]); tail=exact-partial
bound=(4*mp.pi)**(-mp.mpf(k)/2)*U**(1-mp.mpf(k)/2)/(mp.mpf(k)/2-1)
assert ZN<tail<bound
print('PASS 9: Gaussian convolution and Green tail')
```

**Recorded execution.** All nine groups passed in the included verification run. The exact rational collision-tail bound was $5A775/79691776$. The inverse seam test gave $2/3$ rather than the incorrectly reduced $1/2$. The spectral checks matched all coefficients through level 12. The annulus and Gaussian checks are numerical cross-checks at 5A decimal working precision, not interval-certified quadrature; Propositions 5.4 and 5.5 and the analytic heat-kernel calculation separately establish the identities and applicable bounds.

## 5.13.2 Contract concordance and release conformance

| Contract profile | Application in the chapter |
|---|---|
| [C1] Four pillars | Compound amplitude carrier (5.14), oriented integration, replay graph and non-collapse checks. |
| [C2] Mathematical canon | Isomorphism, reduction and observable-specific bridges; Propositions 5.1, 5.3 and 5.4; pairing congruence (5.49). |
| [C3] Non-collapse | Neutral coupling exponent versus absence; cancellation versus missing spectrum; divergent integral versus finite regulated observable. |
| [C4] Positive-baseline computation | Signed bijective grades, decoded rational exponents and transported integrals (5.15). |
| [C5] Witness integration | Decode child contributions before sewing or summing; compound contractions (5.58). |
| [C6] Temporal profile | Distinguish worldsheet cylinder time, Schwinger parameter, renormalization scale and computational replay. |
| [C7] Research alignment | Canonical amplitude witness, recurrent record and evidence separated in (5.59). |

A finite amplitude certificate includes the chosen carrier and norm or pairing, external and intermediate state inventory, explicit coefficients, orientation, cutoffs, exact algebraic calculations and any numerical tolerance with its error model. For an analytic amplitude certificate add the common convergence domain or meromorphic germ, branch prescription, full integration cycle, continuation and the justification for termwise integration, sum rearrangement or limit exchange. For a physical certificate also require the ghost constraints, admissible primitives, factorization, background consistency, unitarity conditions and declared observable. Evidence of a finite identity is not promoted into a physical theorem by repeating it. If an unknown contribution remains, the corresponding stronger claim remains unresolved.

The chapter develops 5A numbered equations, six proved propositions, 22 figures, an exercise, a source identifier inventory, an explicit candidate-dynamics discussion and a finite verification suite. The source contract is adapted as a computational and semantic framework; its software conformance checks do not establish new laws of fundamental physics. The external lecture corpus has not been independently audited, nor has the complete continuum path integral or the candidate physical extension been proved consistent. The reference bosonic vacuum remains tachyonic.

# References






**Contract sources.** The following identifiers refer to the supplied pinned archive, v1.6 Draft 5.3.18. Individual documents retain their internal version labels.

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`; associated Syntax of Evidence, Pragmatics of Authority and Semiotics of Replay contracts, under `authority/`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

**Scientific bibliography.** These references identify the lecture organization and background; the external texts have not been independently audited in full.

[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>.

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, supplied project manuscript.

[3] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[4] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[5] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, supplied project paper, 2026.

[6] J. Cardy, *Boundary Conformal Field Theory*, arXiv:hep-th/0411189v2. <https://arxiv.org/abs/hep-th/0411189v2>.

[7] D. Friedan, *Nonlinear models in $2+\epsilon$ dimensions*, Annals of Physics 163 (1985), 318–419.

[8] E. Witten, *The Feynman $i\epsilon$ in string theory*, JHEP 04 (2015), 055. <https://arxiv.org/abs/1307.5124>.

[9] J. Polchinski, *Dirichlet-branes and Ramond–Ramond charges*, Phys. Rev. Lett. 75 (1995), 4724–4727.

**Transition to Chapter 6.** The amplitude witness now carries the gauge quotient, coupling order, oriented integration chain, branch and degeneration data, physical intermediate-state pairing and spectral projection. Superstrings introduce worldsheet fermions, spin structures, superghost pictures and a GSO projection. Their cancellations must be checked with the new degrees of freedom and their complete global spin-structure sum, not inferred from a vanishing local residue or imposed as a subtraction of the bosonic vacuum.
