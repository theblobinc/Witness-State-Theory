---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 7: Introduction to string dualities"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Duality witnesses.** Compactification, momentum and winding, chiral reflection, quantized electric and magnetic charges, and the eleven-dimensional limit. Certified mathematical bridges, reversible arithmetic, finite lattice reconstruction and a duality constraint on candidate witness dynamics.

**Scope.** Chapters 1–6 supply the foundations. This chapter develops circle compactification, T-duality, S-duality and the eleven-dimensional limit, with independent checks and a source equation index. Conventional decoded formulas accompany typed arithmetic. The proofs and finite tests of mathematical bridges are distinct from evidence for nonperturbative string duality. The source lecture index provides navigation, not an independent audit. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

**Notation and scope.** Chapter 1, §1.1.3 supplies the normative carrier-indexed neutral vocabulary. $\mathsf Z_X$ is the additive identity in declared carrier $X$; $\mathsf Z_{\mathrm{Op}}$ is the zero map on the declared source, target and grade, $\mathsf Z_V$ the zero vector in the declared state or component space, and $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$ and $\mathsf Z_{\mathrm{Dist}}$ identify their respective field, tensor, form and distribution spaces. Decoded constants and external equation identifiers are not serialized witness tokens. The compatibility theorems and physical hypotheses have distinct evidential status.

# 7.0 Duality as a relation between physical witnesses

The previous chapter distinguished chirality from equality of unrefined characters, and physical projection from computational restriction. Compactification supplies a stronger example. A field on a circle has quantized momenta; a string additionally has topologically distinct winding histories. Two backgrounds of different radii can support exactly the same compact boson conformal theory after a suitable exchange of these data. The numerical masses alone do not identify this relation. It also concerns operator products, the pairing of states, conserved charges, the worldsheet constraints and the way local descriptions are assembled into amplitudes. A duality may act on background parameters rather than preserve each parameter separately.

We use mostly-plus target signature, time-first target indices, and $\ell_s=\sqrt{\alpha'}$. A circle reduces a target of total dimension $d+1$ to one of dimension $d$, including time in both counts. The worldsheet time, target time, compact spatial coordinate and replay order are independent roles. No extra target dimension is introduced by a second numerical address for a given coordinate. The physical radius is positive; a zero-radius limit is a limiting family, not a regular point on which one may divide by radius. Unless indicated otherwise the compactification is a flat spacelike product with periodic spin structure appropriate to the supersymmetric theory when discussing Type II.

## 7.0.1 Canonical object, bridge and scope

Use the Chapter 1 witness $W=(\mathcal D,x,A,\sim,O,\Pi)$ with the following specialization:

$$\mathcal D=(\Sigma,\mathcal M,G,B,\Phi,\Lambda,\mathcal H,Q,\mathcal B,\mathcal N,\Gamma),\qquad x=(k,\nu_L,\nu_R,\psi).\tag{7.8}$$

Here $\Sigma$ is the worldsheet with its topology, orientation, spin structure and punctures. $\mathcal M$ is the target with compactification, transition functions and periods. $G,B,\Phi$ are metric, two-form and dilaton data; RR fields and their charge normalizations supplement these when needed. $\Lambda$ is the quantized charge lattice with its bilinear forms and orientation. $\mathcal H$ is the matter–ghost carrier, including all relevant sectors and pairings. $Q$ is the BRST differential; $\mathcal B$ is boundary gluing, endpoint and source data; $\mathcal N$ is the unit, coordinate and frame normalization; $\Gamma$ is the integration chain, measure and regulator. The state contains lattice label $k$, left and right occupations $\nu_L,\nu_R$ and the remaining representative $\psi$. A representative may instead be a background solution or a brane configuration. $A$ specifies admissibility, $\sim$ the relevant relation, $O$ the requested invariant, and $\Pi$ the proof, computation or evidence. The recurrent witness $\widetilde W$ and the independent evidence record $\mathcal E$ are not additional string oscillators.

The Mathematical Canon Contract [C2] distinguishes canonical mathematical identity from notation and provides a `MathBridgeRecord` with a declared equality mode, source and target domains, preservation claims, expected loss, proof status and replay witnesses. The following are physics specializations, not assertions that the software schema is itself a law of nature.

| Pillar [C1] | Application to duality |
|---|---|
| Syntax of Evidence | Typed charges, lattice forms, cocycles, chiral actions, geometry and oriented cycles. |
| Pragmatics of Authority | Require admissible backgrounds, sectors, metric frames, gauge constraints and declared perturbative order. |
| Semiotics of Replay | Record the inverse, transition maps, spin lift, regulator and preserved pairings. |
| Metaphysics of Non-Collapse | Do not identify equal tensions with equal states, neutral charge with absence, or a conjecture with a theorem. |

The non-collapse, evidence-gap and layered-verification axioms [C3] guide each comparison. Distinct primitive statuses cannot be silently merged; repeated computation cannot promote a claim to theorem; the syntactic, contextual, replay and non-collapse obligations must each be checked. A declared physical equivalence is permitted when it is justified by the specified relation. This is not a prohibition of gauge quotients, a statement about quantum measurement collapse, or a demand that two equivalent representatives have the same coordinates.

| Comparison | Declared status in this chapter |
|---|---|
| Free product-circle compact boson at dual radii | Exact CFT isomorphism, with cocycle lift and appropriate pairing. |
| BRST cohomology under an intertwining CFT map | Conditional theorem on the declared carriers. |
| Local Buscher transformation | Local sigma-model transformation in stated conventions and scheme; global patching separate. |
| IIB classical scalar and form equations | Exact transformation of the two-derivative equations with self-duality imposed. |
| Integral charge and protected tension maps | Exact lattice identities and checks of protected quantities, conditional on the spectrum. |
| Full IIB S-duality and IIA/M-theory relation | Nonperturbative correspondences supported by established duality evidence; not proved by the finite checks. |
| KK zero-mode restriction | Reduction with expected loss of massive modes; not generally an invertible duality. |
| Orientifold projection | Construction with projection and additional sectors, not an isomorphism of the unprojected carrier. |

## 7.0.2 Signed bijective charge arithmetic

Chapter 1 provides the positive digit alphabet $\Sigma_B=\{\sigma_1,\ldots,\sigma_B\}$, with $B\ge2$ and digit values $d(\sigma_i)=i$. A word $s_1\cdots s_m$ represents $\sum_{i=1}^m d(s_i)B^{m-i}$. Repeated division of $N-1$ by $B$ gives quotient and remainder, with the remainder plus one selecting the last digit. Repetition on the quotient terminates and yields the unique representation of every positive magnitude. The signed lattice uses a reference tag and signed nonempty magnitude words. For a machine address use the same profile as Chapters 3 and 6:

$$a(k)=\begin{cases}1&k=\mathsf Z_{\mathbb Z},\\2k&k>\mathsf Z_{\mathbb R},\\2|k|+1&k<\mathsf Z_{\mathbb R}.\end{cases}\qquad k\in\mathbb Z.\tag{7.9}$$

The inverse reads address one as the stationary reference; the even addresses decode to $a/2$ and odd addresses above one to $-(a-1)/2$. A lattice element $(n,w)$ is encoded as an ordered pair of positive addresses with distinct momentum and winding type labels. For example $(2,-1)$ is encoded as $(4,3)$, and its exchanged partner $(-1,2)$ as $(3,4)$. The pair $(1,1)$ of addresses is the neutral charge vector, not an empty tuple. A positive address is not a physical charge, nor is a signed charge a negative storage location.

Nonnegative oscillator occupancies may use $E_+(N)=N+1$. Their sum and product are $P\oplus Q=P+Q-1$ and $P\otimes Q=(P-1)(Q-1)+1$. For signed charges, rational values, real moduli, complex amplitudes and matrices use the transported operations of the earlier chapters. Specifically, for any declared reversible encoder $E_K$ with inverse $D_K$ on a carrier $K$ define $\widehat u\widehat+\widehat v=E_K(D_K\widehat u+D_K\widehat v)$ and $\widehat u\widehat\cdot\widehat v=E_K(D_K\widehat u\,D_K\widehat v)$. Positive-baseline arithmetic for nonnegative payloads is not a fixed positive offset for all signed real values. Exact rationals use a signed numerator and a positive denominator in reduced form; real and complex analytic carriers use the topology transported by the encoding. Finite rational addresses do not enumerate all real numbers. A continuous modulus must not be replaced by its finite approximation without error and domain witnesses.

In particular, the additive identity $\mathsf Z_K$, multiplicative identity $\mathsf U_K$, reference mode `REF`, realized vacuum `VAC`, `Absent`, `Unknown` and `Invalid` are separate typed meanings. Conventional decoded zeroes in displayed physics equations specify algebraic identities in their respective carriers. The encoded counterpart of $n+w=\mathsf Z_{\mathbb Z}$ is $\widehat n\widehat+\widehat w=E_{\mathbb Z}(\mathsf Z_{\mathbb Z})$, not absence of either charge. For a complex charge $p+q\lambda$ the complex modulus, imaginary part and norm are transported operations, not arithmetic on the digit strings. This provides the actual reversible implementation of the zero-free label profile and its semantics.

**Proposition 7.1 (transport of a bridge).** Let $E_A,E_B$ be invertible encodings on the source and target carriers. If $F:A\to B$ is a specified map, then $\widehat F=E_BFD_A$ has inverse $E_AF^{-1}D_B$ whenever $F$ is invertible. Composable maps satisfy $\widehat{GF}=\widehat G\widehat F$; scalar, lattice, graded and pairing identities transport when all the operations and domains are transported.

*Proof.* The two inverse identities follow by cancellation of $D_BE_B$ and $D_AE_A$. For composition the intermediate encoding cancels in exactly the same manner. Induction on an expression tree proves the identity for polynomial operations. For integrals and limits use the transported topology, measure and specified analytic domains. Mere agreement of encodings does not supply the missing analytic hypotheses. $\square$

## 7.0.3 Chain equivalence and the strength of a bridge

Let $U$ map two matter–ghost complexes, with different backgrounds but matching conditions. To establish a physical-state isomorphism it is sufficient that $U$ and its inverse preserve the declared relative or semirelative carriers, and satisfy

$$Q' U=U Q,\qquad \langle Ux,Uy\rangle'=\langle x,y\rangle,\qquad O'(Ux)=O(x).\tag{7.10}$$

The pairing condition is understood with the appropriate BPZ insertions and normalization, and the observable equation is for observables claimed to be invariant, not every coordinate component. The constraints that specify the carrier are part of the first condition. If $Qx=\mathsf Z_{\operatorname{Vec}}$, then $Q'Ux=\mathsf Z_{\operatorname{Vec}}$; if $x=Q\lambda$ with an admissible primitive, then $Ux=Q'U\lambda$. The inverse proves the converse. Thus cohomology classes, their specified pairing and invariants are preserved. A noninvertible map can also induce a cohomology equivalence if certified chain homotopies exist, but equality of kernel dimensions alone does not suffice. The spectrum witness and the OPE witness need not be the same record. A sewing witness of Chapter 5 additionally transports the internal-state pairing and measure, with a matched regulator for divergent integrals. This hierarchy is the reason the strong-coupling claims below do not inherit theorem status just by composition with an exact lattice map.

# 7.1 Circle compactification and T-duality

Lecture locus [1], Section 7.1, pp. 274–285.

## 7.1.1 The circle and the scalar tower

On $\mathbb R^{1,d-1}\times S^1_R$, write $y\sim y+2\pi R$, with $R>\mathsf Z_{\mathbb R}$. Orthogonality of the periodic harmonics follows by integrating $e^{i(n-m)y/R}$ over a period: it yields $2\pi R$ for equal labels and the null scalar otherwise. The normalized basis and a real scalar expansion are

$$u_n(y)=\frac{e^{iny/R}}{\sqrt{2\pi R}},\qquad \phi(x,y)=\sum_{n\in\mathbb Z}\phi_n(x)u_n(y),\qquad \phi_{-n}=\phi_n^*.\tag{7.11}$$

The higher-dimensional Klein–Gordon action has kinetic term $-\tfrac12\partial_M\phi\partial^M\phi$ and mass term $-\tfrac12 M_{\mathsf Z_{\mathbb N}}^2\phi^2$. Inserting the harmonics and integrating over $y$ pairs $n$ with $-n$. The derivatives $\partial_y u_n=(in/R)u_n$ give an additional positive mass squared. Equivalently $(\Box_{d+1}-M_{\mathsf Z_{\mathbb N}}^2)\phi=\mathsf Z_{\mathbb R}$ implies

$$(\Box_d-M_{\mathsf Z_{\mathbb N}}^2-n^2/R^2)\phi_n=\mathsf Z_{\mathbb R},\qquad M_n^2=M_{\mathsf Z_{\mathbb N}}^2+n^2/R^2.\tag{7.12}$$

The stationary coefficient is a real field; each positive integer contributes one complex field whose conjugate has the opposite KK charge. In a massless parent the stationary field is massless and the tower spacing is set by $1/R$. The reference harmonic is the occupied constant function $1/\sqrt{2\pi R}$; its derivative is zero, not the harmonic itself. For a compact circle, translations act by the characters of $U(1)$, which are all signed integer weights. The Fourier inversion $\phi_n=\int dy\,u_n^*\phi$ reconstructs the original field in the declared function space. A finite cutoff is a projection, not a Fourier isomorphism. Parseval's identity gives the exact omitted norm squared $\sum_{|n|>N}|\phi_n|^2$ in $L^2$. If $\partial_y\phi$ is square-integrable, this is at most $(R/(N+1))^2\|\partial_y\phi\|^2$, because each omitted derivative eigenvalue has magnitude at least $(N+1)/R$. The same estimate applies after an additional positive spatial norm is integrated. This gives a quantitative witness of what a finite reconstruction loses, without claiming a uniform pointwise bound. Restricting to the neutral mode at energies far below $1/R$ is a low-energy approximation unless nonlinear dynamics admits a consistent truncation; a consistent truncation still does not reconstruct excited states.

## 7.1.2 Gauge fields and p-forms

For an abelian connection $A_M$ and gauge parameter $\lambda$, take the same Fourier normalization. The field strength and transformation at grade $n$ are

$$F_{\mu y,n}=\partial_\mu A_{y,n}-\frac{in}{R}A_{\mu,n},\qquad \delta A_{\mu,n}=\partial_\mu\lambda_n,\quad \delta A_{y,n}=\frac{in}{R}\lambda_n.\tag{7.13}$$

At the reference grade the term $-F_{MN}F^{MN}/4$ becomes $-F_{\mu\nu}F^{\mu\nu}/4-\partial_\mu A_{y,\mathsf Z_{\mathbb N}}\partial^\mu A_{y,\mathsf Z_{\mathbb N}}/2$. The factor two in the mixed contraction is required. If the harmonics are not normalized, the lower-dimensional action carries a factor $2\pi R$. For nonzero $n$, the field $A_{\mu,n}-(R/in)\partial_\mu A_{y,n}$ is invariant. Indeed the two terms in its gauge variation cancel. The scalar is a Stückelberg mode supplying a massive vector's longitudinal polarization, not an independent massive scalar. A massless vector in $d+1$ dimensions has $d-1$ physical polarizations. In $d$ dimensions the reference vector has $d-2$ and the scalar one; at nonzero charge the massive vector has $d-1$. These counts match without erasing the gauge transformation. Division by $n$ is allowed only on a nonreference fiber. A compact gauge group also identifies large gauge shifts of the reference component; the invariant global datum is the holonomy $\exp(iq\oint A)$ at the chosen charge normalization, not an unrestricted real scalar coordinate.

For a $p$-form potential write $C_p=A_p+B_{p-1}\wedge dy$, with lower-dimensional differential $d_x$. The horizontal exterior derivative is $d_x A_p$, while the component with $dy$ on the right is $d_x B_{p-1}+(-1)^p\partial_y A_p$. The sign arises by moving $dy$ past the $p$ horizontal basis forms. A gauge parameter decomposes into a $(p-1)$-form and $(p-2)$-form. Thus the reference mode yields separate lower-rank potentials with ordinary differential gauge transformations; a nonzero Fourier label supplies the algebraic derivative that combines them into a massive gauge-invariant form. For an unrestricted massless $p$-form the equality of counts follows from $\binom{d-1}{p}=\binom{d-2}{p}+\binom{d-2}{p-1}$. For self-dual forms and democratic RR fields impose the Hodge constraints first or explicitly transport them. The split alone doubles the apparent data in those cases. Globally nontrivial fluxes require patch and charge witnesses, not just local potentials.

## 7.1.3 Gravity, radius and choice of metric frame

For a spacelike isometry and fields independent of $y$, use a reference coordinate period $2\pi R_{\mathsf Z_{\mathbb N}}$ and the ansatz

$$ds_{d+1}^2=g_{\mu\nu}dx^\mu dx^\nu+e^{2\sigma}(dy+A_\mu dx^\mu)^2,\qquad R(x)=R_{\mathsf Z_{\mathbb N}}e^\sigma.\tag{7.14}$$

Expanding the square gives the positive $e^{2\sigma}A_\mu A_\nu$ contribution in $G_{\mu\nu}$ and off-diagonal term $G_{\mu y}=e^{2\sigma}A_\mu$. The triangular coframe matrix has determinant one, so $\sqrt{-G}=e^\sigma\sqrt{-g}$. The passive transformation $y'=y-\lambda(x)$ gives $A'=A+d\lambda$ and the Fourier coefficient transforms by $e^{in\lambda/R_{\mathsf Z_{\mathbb N}}}$. Substituting this in $D_\mu=\partial_\mu-inA_\mu/R_{\mathsf Z_{\mathbb N}}$ gives $D_\mu'\phi_n'=e^{in\lambda/R_{\mathsf Z_{\mathbb N}}}D_\mu\phi_n$. The geometric radius and graviphoton are different objects, even if their background values are constant or neutral.

For an orthonormal fiber form $e^y=e^\sigma(dy+A)$, $de^y=d\sigma\wedge e^y+e^\sigma F$ with $F=dA$. The torsion-free connection has $\omega^y{}_a=(\partial_a\sigma)e^y+\tfrac12 e^\sigma F_{ab}e^b$ and $\omega^a{}_b=\omega^a{}_b(g)-\tfrac12 e^\sigma F^a{}_b e^y$. Contracting $d\omega+\omega\wedge\omega$ gives the inherited curvature identity

$$\mathcal R_{d+1}=\mathcal R_d-\frac14e^{2\sigma}F_{\mu\nu}F^{\mu\nu}-2e^{-\sigma}\Box_g e^\sigma.\tag{7.1}$$

At $F=\mathsf Z_{\mathbb R}$ the mixed Christoffel symbols are $\Gamma^y_{\mu y}=\partial_\mu\sigma$ and $\Gamma^\mu_{yy}=-e^{2\sigma}\partial^\mu\sigma$, giving the two terms $-2\Box\sigma-2(\nabla\sigma)^2$. The measure-weighted last term in (7.1) is a divergence. Its removal from the bulk action assumes the corresponding gravitational boundary term or boundary conditions. After the fiber integral and a Weyl rescaling $g=e^{-2\sigma/(d-2)}g_E$ for $d>2$, one finds

$$S_d=\frac{2\pi R_{\mathsf Z_{\mathbb N}}}{2\kappa_{d+1}^2}\int d^dx\sqrt{-g_E}\left[\mathcal R_E-\frac{d-1}{d-2}(\nabla_E\sigma)^2-\frac14 e^{2(d-1)\sigma/(d-2)}F_E^2\right].\tag{7.15}$$

To check the Weyl factor, put $\omega=-\sigma/(d-2)$ in $\mathcal R(e^{2\omega}g_E)=e^{-2\omega}[\mathcal R_E-2(d-1)\Box_E\omega-(d-1)(d-2)(\partial\omega)^2]$. Multiplying by $e^\sigma e^{d\omega}$ cancels the curvature prefactor, leaving the displayed kinetic term and a divergence. The two inverse metrics in the flux norm add $e^{-4\omega}$; combining with the fiber factor yields the stated exponent. The Einstein-frame formula is not valid by division at $d=2$.

For a constant physical radius in matched units, $2\kappa_d^2=2\kappa_{d+1}^2/(2\pi R)$. The string-frame NS–NS action has an additional measure factor $e^{-2\Phi}$; with reference length $\ell_s$ define

$$\Phi_d=\Phi-\tfrac12\log(R/\ell_s),\qquad e^{-2\Phi_d}=(R/\ell_s)e^{-2\Phi}.\tag{7.16}$$

The scalar $\Phi_d$ is not the original dilaton or the radius. It is a particular lower-dimensional coupling. A frame bridge records the Weyl factor, length units and the field used in defining a physical mass or tension. Comparing an Einstein-frame quantity against a string-frame quantity without that bridge is not a duality test.

## 7.1.4 Closed string momentum and winding

Let the worldsheet spatial period be $2\pi$. A lift of the compact map to the real line satisfies $Y(\tau,\sigma+2\pi)=Y(\tau,\sigma)+2\pi Rw$. The integer $w$ is the oriented winding class. The target translation generator has eigenvalue $n/R$ from periodicity of the center coordinate. With $Y=y_{\mathsf Z_{\mathbb N}}+\alpha' (n/R)\tau+Rw\sigma+$ periodic oscillators, define the left and right chiral data

$$p_L=\frac nR+\frac{wR}{\alpha'},\qquad p_R=\frac nR-\frac{wR}{\alpha'},\qquad \alpha_{\mathsf Z_{\mathbb N}}^y=\sqrt{\alpha'/2}\,p_L,\quad \widetilde\alpha_{\mathsf Z_{\mathbb N}}^y=\sqrt{\alpha'/2}\,p_R.\tag{7.2}$$

On the Euclidean cylinder, using $z=e^{t+i\sigma}$ and the conventions of Chapter 4, the fields are

$$\begin{aligned}Y_L(z)&=\tfrac12(y_{\mathsf Z_{\mathbb N}}+\widetilde y_{\mathsf Z_{\mathbb N}})-\tfrac{i\alpha'}2 p_L\log z+i\sqrt{\alpha'/2}\sum_{m\ne\mathsf Z_{\mathbb Z}}\frac{\alpha_m^y}{m}z^{-m},\\Y_R(\bar z)&=\tfrac12(y_{\mathsf Z_{\mathbb N}}-\widetilde y_{\mathsf Z_{\mathbb N}})-\tfrac{i\alpha'}2p_R\log\bar z+i\sqrt{\alpha'/2}\sum_{m\ne\mathsf Z_{\mathbb Z}}\frac{\widetilde\alpha_m^y}{m}\bar z^{-m}.\end{aligned}\tag{7.17}$$

Here the split constants are useful for compact vertex operators and cocycles, not two independent propagating spacetime coordinates. One circuit shifts the total by $\pi\alpha'(p_L-p_R)=2\pi Rw$. The reference modes are excluded from the reciprocal-mode sum precisely because division by the reference grade is undefined; they remain as the separately realized logarithms. The currents $j=i\sqrt{2/\alpha'}\partial Y_L$ and $\bar j=i\sqrt{2/\alpha'}\bar\partial Y_R$ have the usual free chiral OPE, with the stationary eigenvalues given in (7.2).

The compact primary is $V_K=C_K:e^{ip_L Y_L+ip_R Y_R}:$ for $K=(n,w)$, including its cocycle. From $Y_L(z)Y_L(\mathsf Z_{\mathbb R})\sim-\alpha'\log z/2$, the stress-tensor OPE gives $h=\alpha'p_L^2/4$, $\bar h=\alpha'p_R^2/4$. The momentum and winding charges are $p_y=(p_L+p_R)/2$ and $w=\alpha'(p_L-p_R)/(2R)$. Their two integer labels are independent in the product-circle spectrum but are not two arbitrary continuous momenta. Pure momentum couples to the sum of chiral fields, pure winding to their difference. Translation invariance supplies momentum conservation in compact correlators; the sum of oriented winding around the punctures supplies winding conservation in the free product-circle theory. A charge-neutral intermediate state still carries the oscillator and ghost data needed for a physical-state witness.

## 7.1.5 Mass shell, level matching and ordinary compact fields

For the closed bosonic string, let $M^2=-p_{\rm nc}^2$ be the mass squared measured in the noncompact spacetime. The two physical chiral constraints are $\alpha'(-M^2+p_L^2)/4+N_L=1$ and the corresponding right equation. Their difference is $N_L-N_R+nw$ because $\alpha'(p_L^2-p_R^2)/4=nw$. Adding them and solving gives the inherited result

$$M^2=\frac{n^2}{R^2}+\frac{w^2R^2}{(\alpha')^2}+\frac2{\alpha'}(N_L+N_R-2),\qquad N_L-N_R+nw=\mathsf Z_{\mathbb Z}.\tag{7.3}$$

An encoded mass witness uses $E_{\mathbb R}(M^2)$ with transported operations and a separate shell predicate. In the grade carrier the encoded matching identity reads $\widehat N_L\widehat-\widehat N_R\widehat+\widehat n\widehat\cdot\widehat w=\mathsf Z_{\mathbb Z}^{E}$, with an explicit inclusion of the nonnegative occupation sum into the signed grade algebra. The equality of that residual to its additive identity is distinct from a missing oscillator level. At neutral charge the oscillator ground is the tachyon $M^2=-4/\alpha'$, and $(N_L,N_R)=(1,1)$ produces the usual massless bosonic fields. The duality does not remove that instability.

The neutral-charge graviton decomposes into a lower-dimensional metric, graviphoton and radius scalar. The antisymmetric tensor gives a two-form and $B_{\mu y}$ with $B_{y\mu}=-B_{\mu y}$. The original dilaton mixes with the radius only through the specified lower-dimensional combinations. The vertices $j^\mu\bar j^y$ and $j^y\bar j^\mu$ give the two vectors whose sum and difference couple, in the appropriate normalization, to momentum and winding. Their equality of masses does not make their currents or gauge charges identical.

The spectrum formula contains a useful elementary lower bound. Since $N_L+N_R\ge |N_L-N_R|=|nw|$ and the positive quadratic terms satisfy $n^2/R^2+w^2R^2/(\alpha')^2\ge 2|nw|/\alpha'$, a fixed charge sector's minimum mass squared is bounded below by $(4|nw|-4)/\alpha'$. A sector with $|nw|>1$ cannot be massless in the bosonic theory at any radius. This bound checks a spectral selection without confusing it with the existence of a particular allowed oscillator polarization.

## 7.1.6 The self-dual radius

At $R=\ell_s$ the massless condition becomes $n^2+w^2+2(N_L+N_R)=4$. The matching constraint also fixes the difference of the levels. The complete list of integer label solutions is shown below; degeneracies within oscillator blocks are counted separately.

| Charges $(n,w)$ | Levels $(N_L,N_R)$ | Compact contribution |
|---|---|---|
| $(\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N})$ | $(1,1)$ | Reference-charge oscillator states |
| $(1,1),(-1,-1)$ | $(\mathsf Z_{\mathbb N},1)$ | Left charged currents |
| $(1,-1),(-1,1)$ | $(1,\mathsf Z_{\mathbb N})$ | Right charged currents |
| $(2,\mathsf Z_{\mathbb N}),(-2,\mathsf Z_{\mathbb N}),(\mathsf Z_{\mathbb N},2),(\mathsf Z_{\mathbb N},-2)$ | $(\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N})$ | Products of charged currents |

There are no integer pairs with $n^2+w^2>4$ in this massless list, and $n^2+w^2=1$ forces $N_L+N_R=3/2$, which is impossible for integer bosonic oscillator levels. Such charges have $nw=\mathsf Z_{\mathbb Z}$ and admit equal levels in the matching equation alone; it is the mass shell together with integrality that excludes them. This is a finite enumeration of label solutions, not a count of all polarizations. The chiral operators

$$J^\pm=:e^{\pm2iY_L/\ell_s}:,\qquad J^3=\frac{i}{\ell_s}\partial Y_L\tag{7.18}$$

have weight one. Their OPEs, with $t=z-w$ and a compatible cocycle convention, are

$$\begin{aligned}J^3(z)J^3(w)&\sim\frac1{2t^2},\\J^3(z)J^\pm(w)&\sim\frac{\pm J^\pm(w)}t,\\J^+(z)J^-(w)&\sim\frac1{t^2}+\frac{2J^3(w)}t.\end{aligned}\tag{7.19}$$

The derivative contraction yields the first double pole. The derivative–exponential contraction gives the signed simple pole. Opposite exponential charges give $t^{-2}$ and the first Taylor coefficient of their normal product is $2i\partial Y_L/\ell_s$. Thus this is the level-one affine $\mathfrak{su}(2)$ algebra, not merely three equal-weight states. The right currents form a commuting copy. Pairing an internal current with a noncompact vector on the other side gives the enhanced gauge algebra $\mathfrak{su}(2)_L\oplus\mathfrak{su}(2)_R$. Products of two internal currents give nine scalar vertices of weight $(1,1)$, including the radius deformation. Their infinitesimal weights do not prove nine exactly marginal finite deformations: higher operator products and beta functions are required. At generic radius the additional vectors have $M^2=(1/R-R/\alpha')^2$. For $R=\ell_s e^\sigma$ this equals $4\sinh^2\sigma/\ell_s^2$, so both signs of the radius perturbation lift the extra vectors in the same way.

## 7.1.7 T-duality as a chiral reflection

Define the map

$$R'=\frac{\alpha'}R,\qquad (n',w')=(w,n),\qquad p_L'=p_L,\quad p_R'=-p_R.\tag{7.4}$$

It acts on the free fields by $Y_L'=Y_L$, $Y_R'=-Y_R$; the right oscillator in the compact direction changes sign and all noncompact fields remain fixed. Both chiral levels and their matching residual are unchanged. Applying the map twice restores the radius and charges. At the fixed radius it acts on the right current algebra by a Weyl reflection: $J^3_R$ changes sign, and $J_R^\pm$ are interchanged up to compatible phases. A small radius's winding tower becomes a large radius's KK tower. Ordinary field theory without winding cannot implement this exchange on its full spectrum.

The lattice bilinear and the dimensionless positive quadratic form are

$$\eta_\Lambda=\begin{pmatrix}\mathsf Z_{\mathbb R}&1\\1&\mathsf Z_{\mathbb R}\end{pmatrix},\quad \mathcal H(r)=\begin{pmatrix}r^{-2}&\mathsf Z_{\mathbb R}\\\mathsf Z_{\mathbb R}&r^2\end{pmatrix},\quad r=R/\ell_s,\quad T=\begin{pmatrix}\mathsf Z_{\mathbb R}&1\\1&\mathsf Z_{\mathbb R}\end{pmatrix}.\tag{7.20}$$

For $K=(n,w)^t$, $L=(m,v)^t$, the monodromy integer is $K^t\eta_\Lambda L=nv+wm=\alpha'(p_L(K)p_L(L)-p_R(K)p_R(L))/2$. The norm $K^t\eta_\Lambda K=2nw$ is even, and $\det\eta_\Lambda=-1$ ensures the integral lattice is unimodular. The quadratic energy is $K^t\mathcal H(r)K$. Direct multiplication gives

$$T^t\eta_\Lambda T=\eta_\Lambda,\qquad T^t\mathcal H(r^{-1})T=\mathcal H(r),\qquad T^2=I.\tag{7.21}$$

This checks two independent invariants. A sign flip of just one charge preserves the quadratic energy at fixed radius, but reverses the bilinear and therefore the matching spin. With the right and left roles unchanged it is not this duality. In the positive-address carrier the exchange acts by permuting the two typed decoded slots; the lattice form is evaluated by transported multiplication, not by taking the dot product of positive addresses.

**Proposition 7.2 (cocycle-preserving circle bridge).** In the free product-circle compact boson, the exchange (7.4) lifts to the compact vertex algebra, with the appropriate cocycle phases, not only to the spectrum.

*Proof.* Choose $\epsilon(K,L)=(-1)^{wm}$ for $K=(n,w)$, $L=(m,v)$. Bilinearity gives $\epsilon(K,L)\epsilon(K+L,M)=\epsilon(L,M)\epsilon(K,L+M)$, the associativity condition. The exchange ratio is $(-1)^{nv+wm}$, which compensates the half-turn monodromy of the vertex powers. Under $T$,

$$\frac{\epsilon(TK,TL)}{\epsilon(K,L)}=(-1)^{nv+wm}=\frac{\rho(K)\rho(L)}{\rho(K+L)},\qquad \rho(K)=(-1)^{nw}.\tag{7.22}$$

The map of a primary includes $\rho(K)$; hence the leading OPE coefficient and the chiral powers are preserved. Its lift on descendants is the orthogonal reflection of the right oscillator, preserving their contractions and stress tensors. It preserves the charge pairing $K+L=\mathsf Z_{\mathbb Z}$ and the free-theory normal ordering. Because $\rho(TK)=\rho(K)$, this lift squares to unity on the compact boson primaries and oscillators. The inverse reconstructs the full free compact field algebra. Other cocycle conventions are related by specified rephasings; they must not be dropped without proof. Extending to the full string uses the matter–ghost BRST intertwining of (7.10), and the fermionic lift and boundary conditions when present. $\square$

The compact boson lift just exhibited is a chosen realization. A lift on additional spin modules can differ by a phase or symmetry acting trivially on the lattice, so a square on the charge labels does not automatically prove the square of every possible lift on the full theory. The identity is a property of the declared bridge, not all realizations of that bridge.

## 7.1.8 The compact torus and the path-integral derivation

Let $\tau=\tau_1+i\tau_2$ with $\tau_2>\mathsf Z_{\mathbb R}$ be the worldsheet torus modulus; here it is not the Lorentzian worldsheet time. In the compact boson trace, set $q=e^{2\pi i\tau}$. The two compact weights and oscillator products give

$$Z_R(\tau)=\frac{1}{|\eta(\tau)|^2}\sum_{n,w\in\mathbb Z}\exp\left[-\pi\tau_2(\alpha'n^2/R^2+R^2w^2/\alpha')+2\pi i\tau_1nw\right].\tag{7.23}$$

Here $\eta(\tau)=q^{1/24}\prod_{k\ge1}(1-q^k)$; the prefactor records both oscillator copies and their vacuum shifts. The summand follows by multiplying $q^{\alpha'p_L^2/4}\bar q^{\alpha'p_R^2/4}$, where the antiholomorphic nome is $e^{-2\pi i\bar\tau}$. The integer $nw$ makes the trace invariant under $\tau\mapsto\tau+1$. Under target T-duality the entire sum is unchanged term by term after interchanging $n,w$. This operation must not be confused with the modular generator $T_{\rm ws}:\tau\mapsto\tau+1$, which acts on the domain of the worldsheet trace.

Poisson summation over $n$ uses the Fourier transform of $e^{-\pi A x^2+2\pi i bx}$, namely $A^{-1/2}e^{-\pi(m-b)^2/A}$ for $A>\mathsf Z_{\mathbb R}$. Taking $A=\alpha'\tau_2/R^2$ and $b=\tau_1w$ gives

$$Z_R(\tau)=\frac{R}{\ell_s\sqrt{\tau_2}|\eta(\tau)|^2}\sum_{m,w\in\mathbb Z}\exp\left[-\frac{\pi R^2}{\alpha'\tau_2}|m-w\tau|^2\right].\tag{7.24}$$

Under $\tau\mapsto-1/\tau$, the imaginary part transforms by $\tau_2/|\tau|^2$, and $|m-w(-1/\tau)|^2/(\tau_2/|\tau|^2)=|m\tau+w|^2/\tau_2$. Relabel $(m,w)$ by $(w,-m)$. The prefactor is invariant because $|\eta(-1/\tau)|^2=|\tau||\eta(\tau)|^2$. Thus the sum includes winding around both independent worldsheet cycles; removing one would generally spoil modular invariance. The torus has Euler characteristic zero, so this trace does not determine the dilaton shift needed at other topologies.

**Proposition 7.3 (certified compact lattice cutoff).** For the theta sum in (7.23), set $A=\pi\tau_2/r^2$, $B=\pi\tau_2r^2$, both positive. Let $S_N(A)=\sum_{|n|\le N}e^{-An^2}$. The omitted absolute weight for a rectangular charge cutoff $|n|\le N$, $|w|\le M$ satisfies

$$\begin{aligned}U_N(A)&=\frac{2e^{-A(N+1)^2}}{1-e^{-A(2N+3)}},\\|\Theta-\Theta_{N,M}|&\le U_N(A)[S_M(B)+U_M(B)]+S_N(A)U_M(B).\end{aligned}\tag{7.25}$$

*Proof.* For $n\ge N+1$ the ratio between successive Gaussian weights is $e^{-A(2n+1)}\le e^{-A(2N+3)}$. Sum the two geometric tail bounds, one on each sign. The phase in (7.23) has absolute value one. Partition the complement into $|n|>N$ with arbitrary $w$, and $|n|\le N$ with $|w|>M$; apply the two bounds. This proves the estimate. The oscillator factor is finite on the upper half-plane; multiplying the bound by its absolute factor gives the corresponding trace error. The cutoff is exactly T-dual when the rectangle is exchanged to $(M,N)$ in the dual radius. This is not an exact modular cutoff under Poisson summation. $\square$

The bound is uniform on compact subsets of the upper half-plane with radii in a positive bounded interval, but no uniform result on the full space of radii or all moduli follows. In particular as $r$ grows, the momentum Gaussian becomes less suppressing. The number of momentum sectors needed at a fixed physical accuracy grows. An exchange of cutoffs is an exact finite lattice identity; a modular-invariance claim for the full infinite sum needs the convergence argument and the eta transformation. A string vacuum amplitude also needs the remaining target coordinates, ghosts, the moduli measure and any physical degeneration prescription of Chapter 5.

### Gauged shift and global sectors

Use the dimensionless angle $\theta=Y/R$ with period $2\pi$. Gauge its shift with a worldsheet $U(1)$ one-form $A$ and introduce a periodic Lagrange multiplier $\widetilde\theta$ of the same period. In Euclidean signature a first-order action is

$$S_{\rm first}=\frac{R^2}{4\pi\alpha'}\int_\Sigma(d\theta+A)\wedge*(d\theta+A)+\frac{i}{2\pi}\int_\Sigma\widetilde\theta\,dA.\tag{7.26}$$

A periodic multiplier is defined with the appropriate topological pairing when it is not globally a single-valued lift. Its single-valued fluctuations impose local flatness; integrating its constant mode enforces the integral flux constraint. Flat connections can still carry Wilson lines around noncontractible cycles. In a symplectic basis of cycles the integer winding sectors of the multiplier pair with those holonomies. Summing their Fourier phases imposes that the holonomies are trivial modulo $2\pi$. Thus local flatness alone is insufficient to recover the original circle theory. A real nonperiodic multiplier would miss this compact global constraint.

Alternatively choose the gauge $\theta=\mathsf Z_{\mathbb R}$. Locally integrate the topological term by parts to $-i\int d\widetilde\theta\wedge A/(2\pi)$. With the Euclidean Hodge norm, the square completion produces the dual action coefficient $\alpha'/(4\pi R^2)$. One way to see the sign is to write the linear term as $-i\langle A,*d\widetilde\theta\rangle/(2\pi)$, in a compatible orientation; the Gaussian shift of the integration variable is imaginary and the remaining kinetic term is positive. This is precisely $R'^2/(4\pi\alpha')$. Analytic continuation of the first-order relation to the Lorentzian cylinder gives equal left derivatives and opposite right derivatives, as in (7.4), up to the overall choice of the dual circle orientation.

The quantum measure gives the inherited shift [8]

$$\Phi'=\Phi-\log(R/\ell_s),\qquad g_s'=g_s\ell_s/R.\tag{7.5}$$

Its sign is also fixed by comparing the lower-dimensional NS–NS normalization $Re^{-2\Phi}=R'e^{-2\Phi'}$. The shifted dilaton in (7.16) is invariant. At genus $g$ with $b$ boundaries, the constant dilaton contributes the Euler-characteristic factor of Chapter 5; canonically normalized insertions and brane sources must transform along with it. Checking the compact spectrum or the genus-one matter trace alone cannot verify this normalization. The two directions of the map compose to restore $g_s$, since $r'=r^{-1}$.

### Local Buscher bridge with spectators

For an isometry coordinate labelled by the conventional source index $\mathsf Z_{\mathbb N}$ (not the target-time label), choose dimensionless coordinates and $E=g+b=(G+B)/\alpha'$ with $g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}>\mathsf Z_{\mathbb R}$. The other coordinates are spectators $x^i$. In the dual orientation used here the algebraic elimination gives

$$\begin{aligned}\widetilde E_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}&=1/g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}},&\widetilde E_{\mathsf Z_{\mathbb N}i}&=E_{\mathsf Z_{\mathbb N}i}/g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}},\\\widetilde E_{i\mathsf Z_{\mathbb N}}&=-E_{i\mathsf Z_{\mathbb N}}/g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}},&\widetilde E_{ij}&=E_{ij}-E_{i\mathsf Z_{\mathbb N}}E_{\mathsf Z_{\mathbb N}j}/g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}},\\\widetilde\Phi&=\Phi-\tfrac12\log g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}.&&\end{aligned}\tag{7.27}$$

The first-order bilinear in gauge fields is $g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}A\bar A+A(E_{\mathsf Z_{\mathbb N}j}\bar\partial x^j+\bar\partial\widetilde\theta)+(\partial x^iE_{i\mathsf Z_{\mathbb N}}-\partial\widetilde\theta)\bar A$. Integrating them out subtracts the product of the two linear coefficients divided by $g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}$. Expanding that Schur complement gives the four displayed entries and signs; the determinant supplies the scalar dilaton change in the stated scheme. Because $\widetilde g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}=1/g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}$, a second application restores the off-diagonal blocks, adds back exactly the term subtracted from $E_{ij}$ and cancels the logarithmic shift. The argument needs a nondegenerate spacelike fiber and the assumed isometry, not merely a small coordinate value. In a nontrivial fibration transition functions, periods, fluxes and possible corrected scheme transformations need a separate global witness. The local formula is not an all-order statement about arbitrary singular backgrounds.

## 7.1.9 Open strings and D-branes under T-duality

On a Neumann open endpoint $\partial_\sigma Y=\mathsf Z_{\mathbb R}$. The Lorentzian duality relations $\partial_\tau Y'=\partial_\sigma Y$ and $\partial_\sigma Y'=\partial_\tau Y$ give $\partial_\tau Y'=\mathsf Z_{\mathbb R}$ at that endpoint, a constant Dirichlet position. The reverse gives Neumann. In the doubled-plane description the right chiral reflection changes the sign of the gluing coefficient in the compact direction. A D$p$-brane wrapping that circle becomes a D$(p-1)$ localized on the dual circle. A transverse circle instead gives a D$(p+1)$ wrapping the dual direction. The boundary label and target source both change; the dual open carrier is not the old carrier with a numerical sign change only.

Take diagonal Wilson holonomies $e^{i\vartheta_a}$ on a stack wrapping the original circle, and fix the orientation of an $ab$ open string. Its momentum is $[n+(\vartheta_b-\vartheta_a)/(2\pi)]/R$. Under T-duality the branes lie at $y_a'=R'\vartheta_a$ modulo $2\pi R'$. The oriented stretched length to an image of the second brane gives

$$\frac{y_b'-y_a'+2\pi R'n}{2\pi\alpha'}=\frac{n+(\vartheta_b-\vartheta_a)/(2\pi)}R.\tag{7.28}$$

Squaring either side gives the compact contribution to the mass formula. The oscillator levels and intercept are unchanged. A change $\vartheta_b\mapsto\vartheta_b+2\pi$ requires $n\mapsto n-1$, making both sides invariant. A same-brane endpoint pair can nevertheless carry a nonreference image integer; the endpoint label alone is not a length witness. Momentum conservation at a joined endpoint matches addition of oriented stretches when the image lifts are chosen consistently. In particular, the difference of the two Wilson phases must be retained before taking a magnitude or square, since oppositely oriented strings have conjugate charge and Chan–Paton order.

For Type II BPS branes in asymptotic string-frame units the tension is

$$T_p(g_s)=\frac{1}{(2\pi)^p g_s\ell_s^{p+1}}.$$

The bosonic brane normalization has the same radius and coupling scaling, without implying supersymmetry. The wrapped and transverse checks are

$$2\pi R T_p(g_s)=T_{p-1}(g_s'),\qquad T_p(g_s)=2\pi R'T_{p+1}(g_s').\tag{7.29}$$

Substituting $g_s'=g_s\ell_s/R$ and $RR'=\ell_s^2$ proves them directly. They compare effective tensions per noncompact worldvolume. The disk source factors of Chapter 5 would not match if the dilaton were left unchanged. The witness therefore includes the transformed boundary-state normalization and frame as well as the open spectrum. A tension identity alone does not supply all boundary-state sewing conditions or verify dynamical stability of a non-BPS brane.

## 7.1.10 Superstrings, chiral reflection and RR ranks

In the RNS theory of Chapter 6, the matter supercurrent is $G=\psi\cdot j$, with a barred partner. Reflecting $\bar j^y$ requires reflecting $\bar\psi^y$ as well to preserve $\bar G$. On the Ramond stationary module this reflects one Clifford generator. In a Dirac convention a spin lift is $M_y=\Gamma_{11}\Gamma^y$ up to phase. Conjugation by it changes the sign of $\Gamma^y$ and preserves the other vector gamma matrices; it anticommutes with $\Gamma_{11}$. This is verified using the even-dimensional Clifford anticommutator and the anticommutation of chirality with every generator. Hence it exchanges the two right-moving Weyl modules while leaving the left module fixed. The oscillator parity of the right fermions does not change under a sign reflection. With the GSO convention of Chapter 6 the resulting single spacelike duality interchanges IIA on $R$ and IIB on $R'$. The BRST ghost data are unchanged in this free product example and the matter super-Virasoro generators are intertwined. The relative constraints, ghost picture and boundary conditions must still be chosen on the two carriers as in (7.10). Two right chirality reversals restore the Type II label; possible lift phases are separate data.

For the low-energy RR polyform in a local untwisted orthonormal circle basis $e^y$, write $F=F_\perp+e^y\wedge F_\parallel$. A consistent degree-parity convention for the local Clifford action is

$$\mathcal T_y(F)=e^{\widetilde y}\wedge F_\perp+F_\parallel,\qquad \mathcal T_y=\varepsilon_y+\iota_y.\tag{7.30}$$

Here $\varepsilon_y$ means exterior multiplication by the normalized circle form and $\iota_y$ contraction by its dual vector. In the same identified orthonormal exterior carrier, $\varepsilon_y^2=\iota_y^2=\mathsf Z_{\operatorname{End}(V)}$ and $\varepsilon_y\iota_y+\iota_y\varepsilon_y=I$, so the action is invertible and flips parity. A component containing the circle index loses it; a component without the index gains it. The precise signs and metric factors in spacetime field strengths depend on the orientation, frame, and chosen placement of the spin factor. IIA even strengths map to IIB odd strengths, with the potentials and charge couplings accordingly transformed. The democratic Hodge constraints must be mapped too, not counted as independent fluxes twice. General flux backgrounds need the appropriate twisted RR fields and patching with the NS–NS Buscher rules; (7.30) alone is not a global flux theorem.

The bosonic self-dual enhancement is not automatically present in the supersymmetric circle. In the Type II physical NS sector $N\ge1/2$ with intercept $a_{\rm NS}=1/2$; in R $N\ge\mathsf Z_{\mathbb R}$ with $a_{\rm R}=\mathsf Z_{\mathbb R}$. The chiral mass equations $\alpha'M^2/4=N_L-a_L+\alpha'p_L^2/4$ and the right counterpart contain sums of nonnegative terms. For a massless state each must vanish, so $p_L=p_R=\mathsf Z_{\mathbb R}$, which means $n=w=\mathsf Z_{\mathbb Z}$ for finite $R>\mathsf Z_{\mathbb R}$. The bosonic enhancement uses the discarded NS-like ground contribution and does not supply additional $\mathfrak{su}(2)_L\oplus\mathfrak{su}(2)_R$ gauge bosons in the simple flat-circle Type II theory. Other compactifications, asymmetric projections or lattice extensions can change that test and are not covered by this statement.

The broader web includes the heterotic $\mathrm{Spin}(32)/\mathbb Z_2$ and $E_8\times E_8$ compactifications with Wilson lines. Their circle duality involves the full gauge–momentum–winding lattice, not the isolated two-dimensional lattice above. Type I is obtained from IIB through an orientifold projection plus the required open-string and source consistency conditions. Its circle T-dual is an interval orientifold with O8 fixed planes and D8 sources, not an ordinary free oriented circle theory. These distinctions record the expected loss and additional carrier construction of the orientifold bridge.

# 7.2 Type IIB S-duality

Lecture locus [1], Section 7.2, pp. 285–288.

## 7.2.1 Einstein frame and the axiodilaton

Set $\lambda=C_{\mathsf Z_{\mathbb N}}+ie^{-\Phi}=\lambda_1+i\lambda_2$, with $\lambda_2>\mathsf Z_{\mathbb R}$, and define $G_E=e^{-\Phi/2}G_s$. Here $C_{\mathsf Z_{\mathbb N}}$ denotes the RR scalar, not an absent potential. The inverse transformation $G_s=e^{\Phi/2}G_E$ in ten dimensions gives $\sqrt{-G_s}=e^{5\Phi/2}\sqrt{-G_E}$, each inverse metric a factor $e^{-\Phi/2}$, and the scalar curvature a factor $e^{-\Phi/2}$ with the Weyl derivative terms. In the string-frame NS–NS gravitational term the prefactor $e^{-2\Phi}$ cancels the remaining measure factor. Applying the ten-dimensional Weyl formula of Section 7.1.3, with $\omega=\Phi/4$, yields $\mathcal R_E-\tfrac12(\partial\Phi)^2$ after combining the original dilaton term and discarding the stated boundary divergence. The RR axion contributes $-\tfrac12 e^{2\Phi}(\partial C_{\mathsf Z_{\mathbb N}})^2$. Therefore the scalar kinetic density is $-\partial\lambda\cdot\partial\bar\lambda/(2\lambda_2^2)$, because $|d\lambda|^2/\lambda_2^2=e^{2\Phi}(dC_{\mathsf Z_{\mathbb N}})^2+(d\Phi)^2$.

Let $F_3^{\mathsf Z_{\mathbb N}}=dC_2$, $H_3=dB_2$, $F_3=F_3^{\mathsf Z_{\mathbb N}}-C_{\mathsf Z_{\mathbb N}}H_3$ and $G_3=F_3^{\mathsf Z_{\mathbb N}}-\lambda H_3$. For a $k$-form the norm includes $1/k!$, with complex conjugation in the second factor for a complex form. The Einstein-frame kinetic density for the two three-forms is $-|G_3|^2/(2\lambda_2)$, since $|G_3|^2/\lambda_2=e^{\Phi}|F_3|^2+e^{-\Phi}|H_3|^2$. The pseudo-action has the invariant Einstein scalar curvature and the usual five-form term, with self-duality imposed after variation. One may write its bosonic kinetic part schematically as

$$\frac1{2\kappa_{\mathsf Z_{\mathbb N}}^2}\int\sqrt{-G_E}\left[\mathcal R_E-\frac{\partial\lambda\cdot\partial\bar\lambda}{2\lambda_2^2}-\frac{|G_3|_E^2}{2\lambda_2}-\frac14|F_5|_E^2\right].\tag{7.31}$$

The topological coupling is proportional to $C_4\wedge H_3\wedge F_3^{\mathsf Z_{\mathbb N}}$ in the Chapter 6 conventions. The five-form includes the correction $\tfrac12(B_2\wedge dC_2-C_2\wedge H_3)$ and obeys $F_5=*F_5$. The expression $G_3\wedge G_3$ vanishes because the form degree is odd and the coefficients commute. In contrast $G_3\wedge\bar G_3=-2i\lambda_2 H_3\wedge F_3^{\mathsf Z_{\mathbb N}}$ in the ordering just defined, so a complex expression for the topological term must involve both factors. Vanishing of an odd form's self-wedge is a graded identity, not evidence that its flux is absent.

## 7.2.2 Group law and the quantum charge condition

For $M=\begin{pmatrix}a&b\\c&d\end{pmatrix}$, $ad-bc=1$, take

$$\lambda'=\frac{a\lambda+b}{c\lambda+d},\qquad\begin{pmatrix}C_2'\\B_2'\end{pmatrix}=M\begin{pmatrix}C_2\\B_2\end{pmatrix}.\tag{7.32}$$

The denominator cannot vanish in the upper half-plane for real $c,d$ in a determinant-one matrix. Differentiating gives $d\lambda'=d\lambda/(c\lambda+d)^2$ and subtracting the conjugate gives $\lambda_2'=\lambda_2/|c\lambda+d|^2$. Inserting both transformed three-forms gives $G_3'=G_3/(c\lambda+d)$. Thus the scalar kinetic metric and three-form norm are invariant; the five-form correction and the topological coupling are invariant because the determinant-one mixing preserves the alternating pairing on the doublet. Self-duality is preserved with the Einstein metric held fixed. These checks establish the classical two-derivative bosonic transformation, not a perturbative proof of the full theory. Fermionic fields require the appropriate compensating local phase and spin data in a full lift.

The classical continuous group is $SL(2,\mathbb R)$. If the charge lattice is $\mathbb Z^2$ in the normalized fundamental-string and D-string units, an automorphism and its inverse must preserve integer charges. Acting on the two basis charges forces integer entries, and the determinant-one condition gives $SL(2,\mathbb Z)$. The periodic axion identification is consistent with $\lambda\mapsto\lambda+1$. This is a restriction on the allowed duality candidates from charge quantization, not a derivation that every such element acts on the full quantum theory.

With the electric source phase $\exp[i\int(pB_2+qC_2)]$ in normalized charge units, invariance requires the row $(q',p')=(q,p)M^{-1}$. Consequently

$$p'=ap-bq,\qquad q'=-cp+dq,\qquad p'+q'\lambda'=\frac{p+q\lambda}{c\lambda+d}.\tag{7.33}$$

The last identity follows by substituting (7.32), collecting the $p$ and $q$ terms and using $ad-bc=1$. The transformation of the ordered column $(p,q)^t$ is $J M J$ with $J=\operatorname{diag}(1,-1)$. This proves the group law on the charge column in the same order as the transformation of $\lambda$. The antisymmetric pairing $pq_2-qp_2$ between integer charge pairs is unchanged under this determinant-one action. Magnetic charge vectors transform with the appropriate dual representation so that their electric–magnetic pairing is preserved. In the doublet ordering of (7.32) the transformation of the potential is $M$ and that of its paired electric covector is $M^{-1}$ on the right, which explicitly preserves the source contraction. An integer unimodular matrix also preserves the greatest common divisor of a charge pair: common divisibility in either direction follows by the integral inverse. Thus primitive pairs remain primitive.

The two familiar generators in the stated convention are

$$S=\begin{pmatrix}\mathsf Z_{\mathbb R}&-1\\1&\mathsf Z_{\mathbb R}\end{pmatrix},\qquad T_{\rm ax}=\begin{pmatrix}1&1\\\mathsf Z_{\mathbb R}&1\end{pmatrix},\qquad S^2=(ST_{\rm ax})^3=-I.\tag{7.34}$$

At vanishing axion, $S$ maps $g_s$ to $1/g_s$ and $(p,q)$ to $(q,-p)$. A second application maps the charges to their negatives even though it restores $\lambda$. For the axion shift $T_{\rm ax}$ the charge becomes $(p-q,q)$. The central element $-I$ acts trivially on the scalar but reverses the doublet and oriented charges. Therefore the action on scalar moduli alone factors through a projective group, while the displayed charge action does not. Additional fermionic lifts may need further phases; the matrix relation is not a claim about all such lifts. Non-collapse here forbids equating two charge witnesses just because their background scalar and tension agree.

**Proposition 7.4 (charge and tension bridge).** On the upper half-plane with signed integral charges, the simultaneous transformation (7.32)–(7.33) preserves the scalar kinetic metric, the normalized source pairing, the primitive-charge property and the quadratic tension invariant $|p+q\lambda|^2/\lambda_2$. The displayed action composes with the matrix group law.

*Proof.* The scalar and source identities have been derived above. The Möbius map composes by matrix multiplication, as follows by applying a second fractional-linear expression and clearing the first denominator. The charge column action $JMJ$ composes since $J^2=I$. The modulus of (7.33) divided by the transformed imaginary part cancels $|c\lambda+d|^2$. Integer inverses give the primitive-charge statement. This proves the claimed restricted bridge; it does not decide the multiplicity or normalizability of charged sectors or the full nonperturbative quantum equivalence. $\square$

A useful alternative is to represent the tension as a positive quadratic form on the charge lattice:

$$\mathcal M(\lambda)=\frac1{\lambda_2}\begin{pmatrix}1&\lambda_1\\\lambda_1&|\lambda|^2\end{pmatrix},\qquad \det\mathcal M=1.\tag{7.35}$$

Its positive definiteness follows from $\lambda_2>\mathsf Z_{\mathbb R}$ and the completed square $(p+q\lambda_1)^2/\lambda_2+q^2\lambda_2$. For $A_M=JMJ$ the covariance $A_M^t\mathcal M(\lambda')A_M=\mathcal M(\lambda)$ follows for all real charge columns from the tension identity. This is a direct matrix witness, useful when comparing not just one BPS charge but the full quadratic form. The two real components of $\lambda$ remain distinct from the signed integers $p,q$ under the encodings of Section 7.0.2.

## 7.2.3 Protected tensions with a fixed string scale convention

In the invariant Einstein frame, with $\alpha'$ fixed as a parameter in the chosen convention, the protected tension of a $(p,q)$ string is [9]

$$T_{p,q}^E=\frac{1}{2\pi\alpha'}\frac{|p+q\lambda|}{\sqrt{\lambda_2}}.\tag{7.6}$$

For $C_{\mathsf Z_{\mathbb N}}=\mathsf Z_{\mathbb R}$, the elementary F1 tension is $g_s^{1/2}/(2\pi\alpha')$ and the D1 tension is $g_s^{-1/2}/(2\pi\alpha')$. Under $S$, the oriented charges transform as above, so the two values exchange. At nonzero axion the cross term $2pq\lambda_1$ in (7.35) matters. A comparison restricted to pure charges at vanishing axion would not check it. A multiple of a primitive pair has tension scaling by the absolute multiple; that alone cannot establish a distinct one-particle or one-string normalizable bound state instead of a multiparticle threshold configuration. The BPS charge spectrum and its dynamics require separate evidence.

The string metric satisfies $G_s=e^{\Phi/2}G_E$. A D$p_b$-brane, where $p_b$ denotes spatial brane dimension rather than the signed F1 charge, has string-frame tension $\mu_{p_b}/g_s$ and worldvolume determinant factor $e^{(p_b+1)\Phi/4}$ when expressed in the Einstein metric. Thus

$$T_{D p_b}^{E}=\mu_{p_b}g_s^{(p_b-3)/4},\qquad\mu_{p_b}=\frac1{(2\pi)^{p_b}\ell_s^{p_b+1}}.\tag{7.36}$$

For D3 the exponent is zero, consistent with coupling to the invariant self-dual five-form. For D5 it is $+1/2$, whereas the string-frame NS5 tension scales as $g_s^{-2}$ and the same Einstein rescaling gives $-1/2$. Thus the five-brane magnetic partners of the F1/D1 doublet exchange under the strong–weak map with their orientations and source normalization retained. This is also compatible with Dirac charge pairing. At vanishing axion, $G_s'=g_s^{-1}G_s$; a dual fundamental string of tension $1/(2\pi\alpha')$ expressed in the old string metric has coefficient $1/(2\pi g_s\alpha')$, the old D1 coefficient. Describing this in old string units using an effective $\alpha'$ rescaling is a choice of frame comparison, not an independent transformation of $\alpha'$ in (7.6).

The full IIB strong–weak duality is a nonperturbative correspondence [9,A,12]. Classical field transformations, discrete charge automorphisms, protected tensions and consistent brane charges are mutually useful evidence. They do not supply arbitrary finite-coupling scattering amplitudes or the proof of a unique quantum completion. The bridge status must be attached to the precise claim.

# 7.3 The eleven-dimensional limit and M-theory

Lecture locus [1], Section 7.3, pp. 288–292. The correspondence in this section uses the normalization conventions specified here. We distinguish the scalar curvature $\mathcal R_{11}$ from the compact radius $R_{11}$. A comparison in asymptotic units means that the ten- and eleven-dimensional reference metrics are matched there; unshifted dilaton or dimensionless-circle conventions require explicit conversion.

## 7.3.1 D$_{\mathsf Z_{\mathbb N}}$ charge and the emergent circle

In Type IIA a D$_{\mathsf Z_{\mathbb N}}$-brane carries a unit of RR one-form electric charge with protected mass $M_{D\mathsf Z_{\mathbb N}}=1/(g_s\ell_s)$. For signed total charge $n$ the threshold BPS mass is $|n|/(g_s\ell_s)$. Negative charge is the opposite orientation; zero charge is not a missing state. In particular the neutral KK gravitational sector of eleven-dimensional supergravity is not obtained by treating an empty D$_{\mathsf Z_{\mathbb N}}$ list as a graviton. The D$_{\mathsf Z_{\mathbb N}}$ quantum-mechanical bound-state calculation [A,11] is additional evidence for identifying charged states with a KK tower. A sum of separated elementary masses does not itself establish a normalizable threshold bound state.

Comparing the charged mass scale with $|n|/R_{11}$ and matching gravitational couplings yields the inherited relations

$$R_{11}=g_s\ell_s,\qquad \ell_{11}=g_s^{1/3}\ell_s.\tag{7.7}$$

Use $2\kappa_{11}^2=(2\pi)^8\ell_{11}^9$ and $2\kappa_{A,\rm phys}^2=(2\pi)^7g_s^2\ell_s^8$. With the reference period $2\pi R_{11}$ and matched asymptotic metric the Einstein term reduces by multiplication of its coefficient by that period. Therefore

$$2\kappa_{A,\rm phys}^2=\frac{2\kappa_{11}^2}{2\pi R_{11}},\qquad \ell_{11}^9=R_{11}g_s^2\ell_s^8=g_s^3\ell_s^9.\tag{7.37}$$

The unshifted dilaton convention used in Chapter 6 puts $g_s$ in the NS–NS dilaton weight instead of the bare gravitational coefficient: $\kappa_{A,\rm phys}=g_s\kappa_{\mathsf Z_{\mathbb N}}$. Confusing these two normalization choices would change the apparent powers of radius and string coupling. Inverting (7.7) on the positive domain gives

$$\alpha'=\ell_{11}^3/R_{11},\qquad g_s=(R_{11}/\ell_{11})^{3/2}.\tag{7.38}$$

In eleven-dimensional Planck units $R_{11}/\ell_{11}=g_s^{2/3}$. At strong IIA coupling this ratio tends to infinity and the KK spacing $\ell_{11}/R_{11}$ tends to zero. An effective description retaining only the neutral mode is no longer separated from the increasingly dense tower at fixed positive Planck-scaled energy. For a positive cutoff $E$, the number of integer momentum grades with $|n|/R_{11}\le E$ is $2\lfloor ER_{11}\rfloor+1$, including the reference grade. In the large-radius limit this is asymptotic to $2ER_{11}$, not to a fixed number of retained grades. This counting test is a concrete obstruction to treating the zero-mode theory as uniformly valid along the limit.

A more precise distributional statement uses a smooth compactly supported test function $f$ of one real momentum. Then $R_{11}^{-1}\sum_{n\in\mathbb Z}f(n/R_{11})\to\int_{\mathbb R}f(p)\,dp$ by the Riemann-sum theorem. For a continuously differentiable $f$ with integrable derivative, the error is bounded by $R_{11}^{-1}\int|f'|$ by integrating the difference between each sample and its neighboring interval. This is a convergence witness for a KK momentum measure. It is not the reconstruction of the interacting eleven-dimensional amplitudes. In the regime of energies small relative to the eleven-dimensional Planck scale the expected low-energy theory is eleven-dimensional supergravity; the nonperturbative M-theory correspondence goes beyond it.

## 7.3.2 Circle reduction of eleven-dimensional supergravity

Take the conventional two-derivative bosonic action with orientation compatible with Chapter 6,

$$\begin{aligned}S_{11}&=\frac1{2\kappa_{11}^2}\left[\int(\mathcal R_{11}*1-\tfrac12 F_4^{(11)}\wedge*F_4^{(11)})\right.\\&\qquad\left.-\tfrac16\int A_3\wedge F_4^{(11)}\wedge F_4^{(11)}\right],\\F_4^{(11)}&=dA_3.\end{aligned}\tag{7.39}$$

The fermions complete the 32-supercharge multiplet. Let $\varphi=\Phi-\Phi_\infty$ and let $y$ have period $2\pi R_{11}$. Use hatted RR fields for the rescaled IIA fields, $\mathcal C_1=g_s C_1$ and $\mathcal C_3=g_s C_3$ relative to the unshifted string-frame convention in Chapter 6. The metric and three-form ansatz is

$$ds_{11}^2=e^{-2\varphi/3}ds_{A,s}^2+e^{4\varphi/3}\vartheta^2,\quad \vartheta=dy-\mathcal C_1,\quad A_3=\mathcal C_3+B_2\wedge dy.\tag{7.40}$$

The sign of $\mathcal C_1$ in the metric fixes the sign of the horizontal four-form below. The off-diagonal metric vector is identified with the RR one-form up to that convention; the local fiber scale is the dilaton. The reduction keeps fields independent of $y$. Its massless truncation does not include the charged KK tower.

For the gravitational reduction apply (7.1) to the base metric $g'=e^{-2\varphi/3}g_s$ with radion $\sigma=2\varphi/3$ and connection $-\mathcal C_1$. The volume factor is $e^{-8\varphi/3}\sqrt{-g_s}$. With $\omega=-\varphi/3$ the ten-dimensional base scalar curvature is $e^{2\varphi/3}(\mathcal R_s+6\Box_s\varphi-8(\nabla_s\varphi)^2)$. Multiplying by the measure produces $e^{-2\varphi}$; integrating the term $6e^{-2\varphi}\Box_s\varphi$ by parts adds $12e^{-2\varphi}(\nabla_s\varphi)^2$ to the bulk action. The fiber divergence is discarded only with the stated boundary prescription, leaving $\mathcal R_s+4(\nabla_s\varphi)^2$ in the NS–NS dilaton-weighted sector. The vector norm has weight $e^{4\varphi/3}$ from the fiber radius squared and $e^{4\varphi/3}$ from its two inverse base metrics, canceling the volume factor. Thus its RR kinetic term does not have the NS–NS dilaton weight.

The field strength splits as

$$F_4^{(11)}=(d\mathcal C_3-\mathcal C_1\wedge H_3)+H_3\wedge\vartheta,\qquad H_3=dB_2.\tag{7.41}$$

Indeed $dy=\vartheta+\mathcal C_1$, and the horizontal term from $H_3\wedge\mathcal C_1$ has a minus sign when the one-form is moved to the left. The two components are orthogonal in the adapted metric. Four inverse horizontal metric factors supply $e^{8\varphi/3}$, canceling the measure for the horizontal four-form. Three horizontal inverse factors and one fiber inverse factor supply $e^{2\varphi-4\varphi/3}$ for the mixed component, so with the measure the weight is $e^{-2\varphi}$. Using the differential-form norm (including the factorial) ensures that the horizontal and mixed forms have the correct relative normalization. The gravitational vector contributes $-\tfrac12|d\mathcal C_1|^2$, equal to $-F_{\mu\nu}F^{\mu\nu}/4$ when expressed in components. After integrating the fiber, the kinetic part in matched string units is

$$\begin{aligned}S_{A,\mathrm{kin}}=\frac1{2\kappa_{A,\rm phys}^2}\int \sqrt{-g_s}\,\bigg\{&e^{-2\varphi}\big[\mathcal R_s+4(\nabla_s\varphi)^2-\tfrac12|H_3|_s^2\big]\\&-\tfrac12|d\mathcal C_1|_s^2-\tfrac12|d\mathcal C_3-\mathcal C_1\wedge H_3|_s^2\bigg\}.\end{aligned}\tag{7.42}$$

Because $e^{-2\varphi}=g_s^2e^{-2\Phi}$ and each RR field here has a factor $g_s$, converting the prefactor $\kappa_{A,\rm phys}=g_s\kappa_{\mathsf Z_{\mathbb N}}$ returns the unshifted massless IIA normalization. This checks both kinetic weights rather than merely comparing the ranks of forms.

For the topological term use the original $dy$ coordinate, $dA_3=d\mathcal C_3+H_3\wedge dy$. Only one factor of $dy$ can contribute. With the circle form on the right, the terms are $B_2\wedge d\mathcal C_3\wedge d\mathcal C_3$ and $2\mathcal C_3\wedge d\mathcal C_3\wedge H_3$. Since

$$d(\mathcal C_3\wedge d\mathcal C_3\wedge B_2)=d\mathcal C_3\wedge d\mathcal C_3\wedge B_2-\mathcal C_3\wedge d\mathcal C_3\wedge H_3,\tag{7.43}$$

integration by parts equates the latter single term to the former up to the specified boundary contribution. Thus the total coefficient $-1/6$ becomes $-1/2$ in the reduced ten-dimensional topological coupling, with the same circle integral as the kinetic term. Flux patches or nontrivial boundary data require the global completion; the local partial integration does not erase those data.

A polarization check uses the massless eleven-dimensional little group $\mathrm{Spin}(9)$. A symmetric traceless tensor has $9\cdot A/2-1=44$ polarizations, splitting under $\mathrm{Spin}(8)$ into $35_v+8_v+1$. The three-form has $\binom93=84$ polarizations, splitting into $\binom83+\binom82=56+28$. These reproduce the ten-dimensional graviton, KK vector, scalar, RR three-form and NS–NS two-form. A gamma-traceless vector spinor in nine transverse dimensions has $9\cdot16-16=128$ polarizations, splitting into the two chiral fermion sectors of IIA, with the gravitini and dilatini. These massless counts check the zero-mode correspondence, independent of the charged tower evidence. The reduction uses eleven and ten total spacetime dimensions respectively, not a renaming of dimensional addresses.

## 7.3.3 M-branes, wrapping and the magnetic monopole

The M2 and M5 tensions in matched asymptotic units are

$$T_{M2}=\frac1{(2\pi)^2\ell_{11}^3},\qquad T_{M5}=\frac1{(2\pi)^5\ell_{11}^6},\qquad 2\kappa_{11}^2T_{M2}T_{M5}=2\pi.\tag{7.44}$$

The last identity is the elementary electric–magnetic normalization check; the powers of $\ell_{11}$ cancel. An M2 couples to $A_3$ and an M5 is magnetic to $F_4^{(11)}$. The eleven-dimensional equation of motion in source-free patches follows by varying (7.39). The kinetic term gives $d*F_4^{(11)}$; the Chern–Simons variation gives three copies of the four-form product because of integration by parts and its even degree. With the displayed sign convention,

$$d*F_4^{(11)}+\tfrac12F_4^{(11)}\wedge F_4^{(11)}=\mathsf Z_{\operatorname{Form}},\qquad d\left(*F_4^{(11)}+\tfrac12 A_3\wedge F_4^{(11)}\right)=\mathsf Z_{\mathbb R}.\tag{7.45}$$

The latter equality also uses the Bianchi identity $dF_4^{(11)}=\mathsf Z_{\operatorname{Form}}$. By the local Poincaré lemma this closed seven-form can be $dA_6$ on a contractible patch. Gauge shifting $A_3$ by $d\Lambda_2$ shifts the closed combination by $\tfrac12d(\Lambda_2\wedge F_4^{(11)})$ and can be compensated by shifting $A_6$ accordingly. Writing $*F_4^{(11)}=dA_6$ without this correction is only valid in a suitably restricted sector. Quantized flux and electric/magnetic source definitions require global patch data, and the closed local combination need not be globally exact or gauge independent as a potential. The form degree four is even, so its self-wedge does not vanish by graded antisymmetry, in contrast to the IIB three-form example. This difference is a concrete instance of typed algebra.

Wrapping a worldvolume direction once multiplies the asymptotic tension by the physical period $2\pi R_{11}$. With (7.7) the resulting IIA configurations and tensions in matched string units are

| Eleven-dimensional configuration | IIA counterpart | Mass or tension |
|---|---|---|
| Momentum $n$ on the circle | D$_{\mathsf Z_{\mathbb N}}$ charge $n$ | $|n|/(g_s\ell_s)$ |
| Unwrapped M2 | D2 | $1/[(2\pi)^2g_s\ell_s^3]$ |
| M2 wrapped once | F1 | $1/(2\pi\ell_s^2)$ |
| Unwrapped M5 | NS5 | $1/[(2\pi)^5g_s^2\ell_s^6]$ |
| M5 wrapped once | D4 | $1/[(2\pi)^4g_s\ell_s^5]$ |
| KK monopole with circle fiber | D6 | $1/[(2\pi)^6g_s\ell_s^7]$ in the elementary normalization |

For an unwrapped M2 each horizontal length in the induced worldvolume measure contributes $e^{-\varphi/3}$; its three-dimensional measure is therefore $e^{-\varphi}$. With one wrapped dimension the two horizontal factors and one fiber factor $e^{2\varphi/3}$ cancel. Its coupling to $B_2\wedge dy$ reduces to the fundamental-string coupling, while the unwrapped brane couples to $\mathcal C_3$. An unwrapped M5 has six horizontal factors yielding $e^{-2\varphi}$, and a once-wrapped M5 has five horizontal and one fiber factor yielding $e^{-\varphi}$. Thus the variable-dilaton coupling scalings agree with the IIA table, in addition to the asymptotic tensions. Orientation of a wrapping supplies the sign of its charge; the tension alone depends on the absolute value. Multiple wrapping and the existence of a bound state again require distinctions between charge, geometry and dynamics.

The D6 interpretation is magnetic KK charge, rather than M5 wrapping. A local eleven-dimensional transverse Taub–NUT geometry can be written

$$ds_{\rm TN}^2=V(\mathbf x)d\mathbf x^2+V(\mathbf x)^{-1}(dy+A)^2,\quad V=1+\frac{R_{11}}{2|\mathbf x|},\quad dA=\pm *_3dV.\tag{7.46}$$

For a linking sphere, $|\int_{S^2}dA|=2\pi R_{11}$ since the derivative of $V$ is $-R_{11}/(2r^2)$ in the outward radial coordinate. Dividing by the period $2\pi R_{11}$ yields a unit first Chern number for the normalized fiber connection; the sign is the monopole orientation. A patch change translates the fiber by a function, with transition consistency defined modulo its period. Reduction gives a unit magnetic charge of the KK one-form, which is identified with the RR one-form in (7.40). An integral flux and a regular local metric away from the center are different checks; the globally smooth Taub–NUT construction uses the matching period. The elementary D6 tension in the table is its IIA source normalization, not a new derivation of the ADM mass from the local metric alone.

## 7.3.4 An eleven-dimensional view of the IIB coupling

Take a rectangular M-theory two-torus of periods $2\pi R_9$ and $2\pi R_{11}$. In a common matched asymptotic frame reduce first on the eleventh direction to IIA, then T-dualize the ninth. Using (7.5) and (7.7)–(7.38) gives

$$R_B=\ell_s^2/R_9=\ell_{11}^3/(R_9R_{11}),\quad g_B=R_{11}/R_9,\quad \lambda_B=iR_9/R_{11}.\tag{7.47}$$

Here $\lambda_B$ denotes the zero-axion IIB axiodilaton and the first torus basis vector has length $2\pi R_{11}$. The shape extends naturally to an upper-half-plane modulus $\lambda_B$ for a tilted torus, with the charge orientations and basis chosen consistently. Let $L_1$ denote the first period length. A primitive cycle $(p,q)$ has length $L_1|p+q\lambda_B|$, and the oriented torus area in this basis is $\mathcal A=L_1^2\operatorname{Im}\lambda_B$. Therefore

$$\frac{L_{p,q}^2}{\mathcal A}=\frac{|p+q\lambda_B|^2}{\operatorname{Im}\lambda_B}.\tag{7.48}$$

This normalized length is exactly the squared dimensionless tension ratio of (7.6). Basis changes act fractionally on the shape and contragrediently on the cycle labels. The comparison is the geometry of the two-dimensional lattice at fixed area, not a claim that the absolute M2 and IIB string tensions can be compared without the remaining metric rescaling and $T_{M2}$. In the rectangular area-to-zero limit at fixed shape and $\ell_{11}$, $R_B\to\infty$ by (7.47), consistent with a decompactified IIB interpretation. This protects the distinction between the torus shape, area, coupling and emergent spacetime length. It does not construct a generic perturbation series of uncompactified M-theory.

# 7.4 Independent checks of the duality maps

## 7.4.1 Canonical interchange of momentum density and winding

On the Lorentzian cylinder the compact free boson has $P_Y=\dot Y/(2\pi\alpha')$ and Hamiltonian density $\mathcal H=\pi\alpha'P_Y^2+(\partial_\sigma Y)^2/(4\pi\alpha')$. In each fixed winding sector use the local generating functional

$$\mathscr F[Y,Y']=\frac1{2\pi\alpha'}\int_{\mathsf Z_{\mathbb N}}^{2\pi}Y\partial_\sigma Y'\,d\sigma,\quad P_Y=\frac{\partial_\sigma Y'}{2\pi\alpha'},\quad P_{Y'}=\frac{\partial_\sigma Y}{2\pi\alpha'}.\tag{7.49}$$

The derivative with respect to $Y'$ is negative by integration by parts, and the type-one generating relation $P_{Y'}=-\delta\mathscr F/\delta Y'$ supplies the second sign. This is a local statement in the lifted coordinates; the integration by parts has winding endpoint terms. The quantum phase must include the matching topological information, as supplied by the periodic multiplier in Section 7.1.8. For example shifting $Y$ by its period changes $\mathscr F$ by $2\pi RR'w'/\alpha'=2\pi w'$, so its exponential is unchanged. This verifies one essential large-shift condition, not a general definition for arbitrary flux fibrations. The two terms in the Hamiltonian interchange exactly, and the spatial momentum flux $P_Y\partial_\sigma Y$ is invariant. Integrating the first relation gives $n/R=w'R'/\alpha'$ and hence $n=w'$. Integrating the inverse gives $w=n'$. The preservation of the spatial worldsheet momentum is the classical precursor of level matching.

The local time derivatives also map correctly: $\dot Y=\partial_\sigma Y'$ and $\dot Y'=\partial_\sigma Y$. Their compatibility is the free wave equation. This derivation and the compact gauged path integral share the same invariant radii and charges but have different witnesses: one is a canonical map of classical variables with a quantum phase condition, the other a functional integral with its holonomy and measure constraints.

## 7.4.2 A massive state followed through both backgrounds

Set $R=2\ell_s$, $(n,w)=(2,-1)$ and $(N_L,N_R)=(2,\mathsf Z_{\mathbb N})$. Its matching residual is $2-\mathsf Z_{\mathbb N}-2=\mathsf Z_{\mathbb Z}$. The compact momenta are $\ell_s p_L=-1$, $\ell_s p_R=3$ and (7.3) yields $\alpha'M^2=5$. The left shell is $(-5+1)/4+2=1$; the right is $(-5+9)/4+\mathsf Z_{\mathbb N}=1$. Now $R'=\ell_s/2$, $(n',w')=(-1,2)$; the left momentum remains $-1/\ell_s$ and the right becomes $-3/\ell_s$. Both chiral conditions and levels are preserved. This test also fixes the sign of the level-matching formula, since merely negating winding without exchanging the roles would reverse the charge product. The physical oscillator representatives transform by reflection, not by deleting their right chiral information.

| Witness slot | Original | Dual |
|---|---|---|
| Radius in units of $\ell_s$ | $2$ | $1/2$ |
| Charge address $(a(n),a(w))$ | $(4,3)$ | $(3,4)$ |
| Occupancy address $(N_L+1,N_R+1)$ | $(3,1)$ | $(3,1)$ |
| Dimensionless chiral momenta | $(-1,3)$ | $(-1,-3)$ |
| Matching residual | $\mathsf Z_{\mathbb Z}$ | $\mathsf Z_{\mathbb Z}$ |
| Dimensionless mass squared | $5$ | $5$ |
| Compact primary lift phase | $(-1)^{-2}=1$ | same |

The invariant quadratic form in (7.21) controls the mass term. The lattice product $nw$ and the transformed OPE cocycle control distinct structural claims. At the fixed radius the enhancement mass is $4\sinh^2\sigma/\ell_s^2$ with $\sigma=\log(R/\ell_s)$, confirming the evenness under $\sigma\mapsto-\sigma$ noted earlier.

## 7.4.3 A tension check with nonzero axion

Let $\lambda=1/3+2i$, $(p,q)=(2,-1)$. Then $p+q\lambda=5/3-2i$ and $|p+q\lambda|^2/\lambda_2=61/18$. Under $S$ the modulus is $-3/37+18i/37$ and the charge becomes $(-1,-2)$. The transformed complex charge is $-31/37-36i/37$; its squared norm divided by $18/37$ is again $61/18$. Under the axion shift $\lambda\mapsto\lambda+1$ the charge is $(3,-1)$, and the complex charge itself is unchanged. This tests the relative sign of the two charges and the axion cross term, not just the inverse coupling.

For a further group-law test, applying $S$ twice returns $\lambda$ but maps $(2,-1)$ to $(-2,1)$. Their tensions agree, while their source couplings have opposite sign. A replay system that indexes only the tension would lose the central element action. The quadratic form (7.35), its oriented lattice and the appropriate source coupling provide a richer witness. In a signed address representation these pairs have different keys, even though the same mass or tension observable is returned. Agreement of replayed numerical values cannot promote the correspondence to a theorem about the full Hilbert space.

## 7.4.4 Convention notes and scope

The following qualifications refer to printed equation ranges of [1]; these are navigation and convention notes, not claims of errors; the external equations have not each been independently audited.

| Source | Treatment in this chapter |
|---|---|
| 7.1–7.13 | Orthogonal Fourier normalization, mixed-vector kinetic factor, Stückelberg pairing, positive spacelike fiber square and radius-weighted reduced measure. |
| 7.14–7.38 | Winding momentum distinct from integer winding; matching spin $N_L-N_R+nw$. |
| 7.43–7.56 | Correctly normalized $\mathfrak{su}(2)_1$ currents, compatible signs and complete massless lattice label list. |
| 7.57–7.73 | Wilson holonomy to brane position, right superpartner and chirality reflection, dilaton shift and disk normalization. |
| 7.74–7.92 | Odd three-form self-wedge vanishes; use the doublet or conjugate forms, invariant Einstein-frame protected tension. |
| 7.93–7.107 | Protected D$_{\mathsf Z_{\mathbb N}}$ tower and consistent Newton coefficient; masses alone do not prove normalizable states. |
| 7.108–7.114 | Wrapped M-brane tension and coupling checks; six-form requires Chern–Simons correction. |

The three independent checks above give worked examples; further computational exercises and certificates appear in Section 7.8. The chapter also develops the finite lattice tail bound, the explicit charge quadratic-form covariance and the duality-compatible cutoff and deformation results below.

# 7.5 The duality web

The figure is a map of proposed and established correspondences, not a uniform proof graph. Circle T-duality is an exact free compact-CFT equivalence in the stated setting; the local Buscher map has its isometry and scheme assumptions. IIB S-duality and the IIA/M-theory strong-coupling identification are nonperturbative correspondences with protected and effective-action checks, not proved here. Mirror symmetry and AdS/CFT are outside the constructions of this chapter.

![Figure 7.1: The compactified duality web and its eleven-dimensional limit. ](Witness_State_Theory_Chapter_7_assets/duality_web.png){width=92%}

The IIA–IIB arrow requires a compact spacelike direction. The heterotic arrow additionally requires gauge lattice and Wilson-line data. The IIB self-arrow involves S-duality with the scope distinguished in Section 7.2. Type I is connected to IIB by the orientifold construction and associated source consistency, not an invertible projection of the original closed Hilbert space. The Type I–heterotic strong–weak relation is another nonperturbative correspondence, not derived here from the product-circle CFT. The eleven-dimensional node refers to M-theory with supergravity as its low-energy description. A path through the diagram must record the actual compactification and limits in their order; a cycle of arrows is not automatically an identity of all witnesses.

**Proposition 7.5 (scope-safe composition).** Suppose maps $F:A\to B$ and $G:B\to C$ preserve declared observables via $O_B F=O_A$ and $O_C G=O_B$ on the same intermediate domain. Then $O_C GF=O_A$. If each map is a carrier isomorphism with the relevant product, constraints and pairing preserved, their composite has those properties and inverse $F^{-1}G^{-1}$. A reduction or conjectural correspondence along the path cannot be promoted to an exact invertible bridge solely from this composition formula.

*Proof.* Substitute the two preservation equations; the compatibility of the intermediate domain makes the substitution valid. Invertible composition and preservation of each declared structure follow by applying its relation twice. The equation for the composite only concerns the chosen observable; it has no logical implication of injectivity. As a counterexample, projecting a KK tower to its reference mode and embedding back preserves a reference-mode observable, yet its composite on the original tower discards all nonreference states. Similarly, the proof for an exact map cannot supply an unproved premise for a conjectural map. $\square$

For implementation the `MathBridgeRecord` must identify the exact intermediate object or its certified equivalent, the scope of its preservation claim, the domain and the expected loss. For example the free compact boson bridge lists a lattice permutation and cocycle lift, no loss on the complete free carrier and a proved CFT relation. A finite charge cutoff bridge records the tail estimate and expected loss, and a low-energy gravitational reduction records its derivative and energy regime. A correspondence to M-theory records the protected quantities tested, the needed hypotheses and its nonperturbative scope. Combining these records preserves the weakest required premise, not the strongest proof status found anywhere along the path.

# 7.6 Printed equation index

The concordance contains 126 distinct printed source identifiers, including lettered subequations. Page numbers refer to the external lecture. The inventory establishes coverage of labels, not an independent proof or audit of every source equation.

| Source | Page | Revised locus | Source | Page | Revised locus |
|---|---:|---|---|---:|---|
| 7.1 | 274 | Sec. 7.1.1 | 7.2 | 274 | Sec. 7.1.1 |
| 7.3 | 274 | Sec. 7.1.1 | 7.4 | 274 | Sec. 7.1.1 |
| 7.5 | 274 | Sec. 7.1.1 | 7.6 | 275 | Sec. 7.1.1 |
| 7.7 | 275 | Sec. 7.1.1 | 7.8 | 275 | Sec. 7.1.1 |
| 7.9 | 275 | Sec. 7.1.2 | 7.10 | 275 | Sec. 7.1.2 |
| 7.11 | 275 | Sec. 7.1.2 | 7.12 | 276 | Sec. 7.1.3 |
| 7.13 | 276 | Sec. 7.1.3 | 7.14 | 276 | Sec. 7.1.4 |
| 7.15 | 276 | Sec. 7.1.4 | 7.16 | 276 | Sec. 7.1.4 |
| 7.17 | 276 | Sec. 7.1.4 | 7.18 | 276 | Sec. 7.1.4 |
| 7.19 | 277 | Sec. 7.1.4 | 7.20 | 277 | Sec. 7.1.4 |
| 7.21 | 277 | Sec. 7.1.4 | 7.22 | 277 | Sec. 7.1.4 |
| 7.23 | 277 | Sec. 7.1.4 | 7.24 | 277 | Sec. 7.1.4 |
| 7.25 | 277 | Sec. 7.1.4 | 7.26 | 277 | Sec. 7.1.4 |
| 7.27 | 278 | Sec. 7.1.4 | 7.28 | 278 | Sec. 7.1.4 |
| 7.29 | 278 | Sec. 7.1.4 | 7.30 | 278 | Sec. 7.1.4 |
| 7.31 | 278 | Sec. 7.1.4 | 7.32 | 278 | Sec. 7.1.4 |
| 7.33a | 278 | Sec. 7.1.4 | 7.33b | 278 | Sec. 7.1.4 |
| 7.34 | 279 | Eq. (7.3) | 7.35 | 279 | Eq. (7.3) |
| 7.36 | 279 | Eq. (7.3) | 7.37 | 279 | Eq. (7.3) |
| 7.38 | 279 | Eq. (7.3) | 7.39 | 27A | Sec. 7.1.5 |
| 7.40 | 27A | Sec. 7.1.5 | 7.41 | 27A | Sec. 7.1.5 |
| 7.42a | 27A | Sec. 7.1.5 | 7.42b | 27A | Sec. 7.1.5 |
| 7.42c | 27A | Sec. 7.1.5 | 7.43 | 27A | Sec. 7.1.6 |
| 7.44 | 27A | Sec. 7.1.6 | 7.45 | 27A | Sec. 7.1.6 |
| 7.46 | 281 | Sec. 7.1.6 | 7.47 | 281 | Sec. 7.1.6 |
| 7.48 | 281 | Sec. 7.1.6 | 7.49 | 281 | Sec. 7.1.6 |
| 7.50a | 281 | Sec. 7.1.6 | 7.50b | 281 | Sec. 7.1.6 |
| 7.50c | 281 | Sec. 7.1.6 | 7.51a | 281 | Sec. 7.1.6 |
| 7.51b | 281 | Sec. 7.1.6 | 7.51c | 281 | Sec. 7.1.6 |
| 7.52a | 282 | Sec. 7.1.6 | 7.52b | 282 | Sec. 7.1.6 |
| 7.52c | 282 | Sec. 7.1.6 | 7.53a | 282 | Sec. 7.1.6 |
| 7.53b | 282 | Sec. 7.1.6 | 7.53c | 282 | Sec. 7.1.6 |
| 7.54 | 282 | Sec. 7.1.6 | 7.55 | 282 | Eq. (7.3) |
| 7.56 | 282 | Eq. (7.4) | 7.57 | 283 | Sec. 7.1.9 |
| 7.58 | 283 | Sec. 7.1.9 | 7.59 | 283 | Sec. 7.1.9 |
| 7.60 | 283 | Sec. 7.1.9 | 7.61 | 283 | Sec. 7.1.10 |
| 7.62 | 284 | Sec. 7.1.10 | 7.63 | 284 | Sec. 7.1.10 |
| 7.64 | 284 | Sec. 7.1.10 | 7.65 | 284 | Sec. 7.1.10 |
| 7.66 | 284 | Sec. 7.1.10 | 7.67 | 284 | Sec. 7.1.10 |
| 7.68 | 284 | Sec. 7.1.10 | 7.69 | 284 | Sec. 7.1.10 |
| 7.70 | 284 | Sec. 7.1.10 | 7.71 | 285 | Sec. 7.1.10 |
| 7.72 | 285 | Eq. (7.5) | 7.73 | 285 | Eq. (7.5) |
| 7.74 | 286 | Sec. 7.2.1 | 7.75 | 286 | Sec. 7.2.1 |
| 7.76 | 286 | Sec. 7.2.1 | 7.77 | 286 | Sec. 7.2.1 |
| 7.78 | 286 | Sec. 7.2.1 | 7.79 | 286 | Sec. 7.2.2 |
| 7.80 | 286 | Sec. 7.2.2 | 7.81 | 287 | Sec. 7.2.2 |
| 7.82 | 287 | Sec. 7.2.2 | 7.83 | 287 | Sec. 7.2.2 |
| 7.84 | 287 | Sec. 7.2.2 | 7.85 | 287 | Sec. 7.2.3 |
| 7.86 | 287 | Sec. 7.2.3 | 7.87 | 287 | Sec. 7.2.3 |
| 7.88 | 287 | Sec. 7.2.3 | 7.89 | 287 | Sec. 7.2.3 |
| 7.90 | 287 | Sec. 7.2.3 | 7.91 | 288 | Sec. 7.2.3 |
| 7.92 | 288 | Sec. 7.2.3 | 7.93 | 288 | Sec. 7.3.1 |
| 7.94 | 288 | Sec. 7.3.1 | 7.95 | 288 | Sec. 7.3.1 |
| 7.96 | 288 | Sec. 7.3.1 | 7.97 | 289 | Sec. 7.3.1 |
| 7.98 | 289 | Sec. 7.3.2 | 7.99 | 289 | Sec. 7.3.2 |
| 7.100 | 289 | Sec. 7.3.1 | 7.101 | 289 | Sec. 7.3.1 |
| 7.102 | 289 | Sec. 7.3.1 | 7.103 | 28A | Sec. 7.3.3 |
| 7.104a | 28A | Sec. 7.3.1 | 7.104b | 28A | Sec. 7.3.1 |
| 7.105 | 28A | Sec. 7.3.1 | 7.106 | 28A | Sec. 7.3.1 |
| 7.107 | 28A | Sec. 7.3.1 | 7.108 | 291 | Sec. 7.3.3 |
| 7.109 | 291 | Sec. 7.3.3 | 7.110 | 291 | Sec. 7.3.3 |
| 7.111 | 291 | Sec. 7.3.3 | 7.112 | 291 | Sec. 7.3.3 |
| 7.113 | 291 | Sec. 7.3.3 | 7.114 | 291 | Sec. 7.3.3 |

# 7.7 Witness preservation, recurrence and candidate dynamics

## 7.7.1 Exact finite symmetry is a domain property

The finite projection identities of Chapters 3–5 apply directly to charge sums. Suppose a background $b$ has a dual $b'$ and an invertible lattice map $U$ carrying its states to the target. Let $P_b$ and $P_{b'}$ retain specified state blocks on the two backgrounds. Then $P_{b'}U=UP_b$ is a direct test of a symmetry-compatible truncation. If it holds, the restriction $U:P_b\mathcal H_b\to P_{b'}\mathcal H_{b'}$ is an isomorphism, with inverse the corresponding restricted $U^{-1}$. This does not by itself say that the retained block is the full physical cohomology or closes under all products.

For T-duality the finite cutoff $|n|\le N$, $|w|\le M$ maps exactly to $|n'|\le M$, $|w'|\le N$. A symmetric square cutoff is stable under the charge exchange, but it need not be stable under operator multiplication because $K+L$ can leave the square. For a mass threshold the invariant mass and matching residual imply a matched spectral cutoff, provided the same oscillator and sector restrictions are transported. Chapter 5's intermediate-state preservation still has to be checked before evaluating amplitudes.

**Proposition 7.6 (finite duality obstruction).** No nonempty finite subset of $\mathbb Z^2$ containing a nonneutral charge is invariant under the full charge action of $SL(2,\mathbb Z)$ in (7.33).

*Proof.* If $q\ne\mathsf Z_{\mathbb Z}$, iterating the axion generator sends $(p,q)$ to $(p-kq,q)$ for all integers $k$. These charges are distinct. If $q=\mathsf Z_{\mathbb Z}$ and $p\ne\mathsf Z_{\mathbb Z}$, applying $S$ produces $(\mathsf Z_{\mathbb N},-p)$ and reduces to the previous case. The only finite invariant subsets are therefore the empty set and the singleton neutral charge. $\square$

The proposition is a finite computation constraint, not an argument that S-duality is false. It concerns a fixed finite subset of bare lattice labels under the full group. One can transport a finite set along a specified group element, keep a family of cutoffs depending on background parameters, or use exact symbolic orbit descriptions. For instance define $P_{\lambda,L}$ by $K^t\mathcal M(\lambda)K\le L^2$ for a fixed positive threshold $L$. The positive quadratic form in (7.35) implies this is a finite set at each fixed $\lambda$; if $\mu_{\min}>\mathsf Z_{\mathbb R}$ is its smallest Euclidean eigenvalue, then $p^2+q^2\le L^2/\mu_{\min}$. Equation (7.35) also proves exact transport to $P_{\lambda',L}$ under the charge action. It need not have a uniform finite cardinality over the entire upper half-plane, especially near a cusp. The set family is equivariant, even though no fixed finite nonneutral charge set can be invariant. An example illustrates the difference: for $\lambda=i y$ and $q=\mathsf Z_{\mathbb Z}$ the tension condition admits $|p|\le L\sqrt y$, so the number grows without bound as $y\to\infty$. A valid certificate stores both the cutoff and the transformed background.

## 7.7.2 Canonical states and replay around the duality web

The two-level object/recurrent distinction [C7] inherited from Chapter 1 is essential. Denote by $W_j$ the canonical witness of the object at a declared bridge step $j$, by $\widetilde W_j$ the recurrent representation, and by $\mathcal E_j$ the external verification record. A step has a map $F_j$ with an inverse or explicit expected loss, a scope and a composition certificate. Its replay may be represented by

$$W_{j+1}=F_j(W_j),\qquad \widetilde W_{j+1}=\mathcal R(\widetilde W_j,W_{j+1},\mathcal E_{j+1}).\tag{7.50}$$

The first equation is notation for an admissible bridge on canonical objects, not an assertion of temporal evolution; the second is the algorithmic update. A bridge on background moduli, a BRST quotient and a physical Hamiltonian flow are different operations. The temporal witness profile [C6] keeps an origin, clock binding, resolution and reconstruction conditions when a physical time measurement is involved. Here $j$ only orders computational steps; an S-duality word is not a physical trajectory in time. Likewise a worldsheet modular parameter is geometric and not a clock reading.

The group word $SS$ closes on the axiodilaton but acts as $-I$ on the charge. In the example of Section 7.4.3, a recurrent cache keyed only by $(\lambda,T_{p,q}^E)$ would report the initial state again while losing the reversed charge. A stronger record retains $K$, the group word and its reduced matrix, the field and orientation action, lift phase if relevant, and the invariant being compared. This allows a deterministic check of the residual action on the declared carrier. The circle compact-boson word $TT$ with the explicit cocycle lift of Section 7.1.7 does return the initial compact witness. That result does not prove that every arrow loop in the duality web is trivial on all sectors. The check is of the particular composition. If a bridge has only conjectural status, its occurrence in many recurrent paths cannot supply independent physical proof.

A minimal concrete bridge profile in mathematical notation can use the tuple $(b,b',\Lambda,U,\mathcal O,\mathcal L,\Pi)$, where $\mathcal O$ is the list of preserved observables, $\mathcal L$ the declared loss, and $\Pi$ includes assumptions and proof status. It corresponds to a physics specialization of `MathBridgeRecord`. For an exact circle charge exchange, $\mathcal O$ includes the two lattice forms in (7.21), the chiral weights and cocycle identity, and $\mathcal L$ is empty on the complete compact boson. For a finite lattice sum, $\mathcal L$ includes the omitted terms and their bound; for a classical low-energy bridge, it includes neglected derivative orders and omitted sectors. For a nonperturbative correspondence, $\Pi$ retains the scope of the evidence, not a fabricated inverse on an unavailable full state space. Replaying a bridge is verification of its declared mathematical relation, not a source of new empirical evidence.

## 7.7.3 Constraints on independent witness dynamics

If a candidate physical theory introduces a new internal witness sector, the central charge conditions derived in Chapters 3 and 6 remain necessary in the standard gauge construction. For a bosonic matter theory with $d$ free spacetime coordinates and an independent internal CFT, $d+c_W=26$. For a product RNS theory with $d$ free supercoordinates, $3d/2+c_W=15$. These follow from the unchanged ghost sectors. They do not prove that the internal CFT exists, has appropriate spin structures, a positive physical cohomology or a modular invariant partition function. At $d=4$ the RNS condition is $c_W=9$; conventional internal SCFTs already furnish examples of this central charge. A new witness sector would have to specify an actual worldsheet theory with consistent OPE, GSO and sewing data, not merely assign a central charge or add computational records to the state.

Physical time evolution, when an admissible clock and a unitary or otherwise appropriate quantum evolution are defined, must also transform compatibly if two descriptions are meant to be dynamically equivalent. For time-independent duality map $U$ with the same clock normalization, the sufficient Hamiltonian relation is $H' U=UH$ on a mapped common domain, together with the pairing and physical-carrier conditions. Then $e^{-itH'}U=Ue^{-itH}$ by functional calculus for self-adjoint generators and unitary $U$. For a time-dependent lift $U(t)$, differentiation yields $H'=UHU^{-1}+i\dot U U^{-1}$ in the Schrödinger convention. The additional term is required if the time-dependent description is a representation change. None of these compatibility statements establishes a new $H$ or defines a clock in an arbitrary constrained geometry.

A useful candidate test is to alter the compact chiral weights by a common charge-dependent correction, with the oscillator and ghost sectors held fixed. A first algebraic condition is

$$\delta h(K;r)=\delta\bar h(K;r),\qquad \delta h(TK;r^{-1})=\delta h(K;r).\tag{7.51}$$

These preserve matching spin and the T-dual equality of the shifted weights. They are necessary for the proposed restricted deformation, not sufficient for a CFT. Local OPE associativity, conformal Ward identities, crossing, BRST nilpotency, modular covariance, spectrum and amplitudes need independent checks. To demonstrate how a candidate can fail despite meeting (7.51), consider the deformation that rescales the sum of the two compact primary weights by a common factor $s>\mathsf Z_{\mathbb R}$ while leaving their difference unchanged by using an equal additive correction: $\delta h=\delta\bar h=(s-1)K^t\mathcal H(r)K/4$. On the imaginary torus axis this rescales the positive lattice energy by $s$ while preserving the spin at general $\tau_1$. At $s=1$ it is the original theory. At $s\ne1$ the following test rules out the simple proposal with no compensating change in any other sector.

**Proposition 7.7 (modular obstruction to a uniform lattice-energy deformation).** On the product-circle trace with the same oscillator factor, replace $K^t\mathcal H(r)K$ by $sK^t\mathcal H(r)K$, $s>\mathsf Z_{\mathbb R}$, in the imaginary-axis theta sum. Keep the same integer lattice and no additional sectors. Modular $S$ invariance of the trace requires $s=1$.

*Proof.* Write $\tau=it$ and $\Theta_s(t)=\sum_{n,w}e^{-\pi st(n^2/r^2+r^2w^2)}$. By eta inversion the required identity is $\Theta_s(1/t)=t\Theta_s(t)$. As $t\to\infty$, the right side divided by $t$ tends to one, since the unique neutral charge has unit weight and all other terms vanish by Gaussian domination. Poisson summation in both variables gives

$$\Theta_s(1/t)=\frac{t}{s}\sum_{m,v}e^{-\pi(t/s)(r^2m^2+v^2/r^2)}.\tag{7.52}$$

The left side divided by $t$ therefore tends to $1/s$. The identity implies $s=1$. The deformation is invariant under charge exchange and does not alter the matching spin, yet the full modular condition rules it out. $\square$

The result is restricted to this uniform deformation with the unchanged compact oscillator trace and lattice; other internal sectors or genuinely modified CFT data would require new analysis. It does not prohibit the known radius deformation, whose two quadratic coefficients change reciprocally with determinant one. It illustrates a substantive use of the witness framework for discovery: a candidate is proposed, its separate preservation obligations are tested, and a failed global constraint excludes it even if local spectral checks pass. No changed physical prediction is claimed from this excluded model. A viable independent dynamics would have to pass the same tests and give an observable differing from the conventional theory with a stated regime and uncertainty. This chapter supplies consistency and obstruction results, not experimental evidence for an independent fundamental law.

# 7.8 Finite computational checks and conformance scope

The calculations below implement selected identities and finite tests. They are independent of the external lecture equation numbering. The exact groups use Python integers, rational numbers and symbolic matrix algebra; the numerical group checks the convergence and transformations of a finite approximation at chosen parameters. Neither kind of test alone establishes every identity of an infinite-dimensional quantum theory. Proofs in the text specify the general hypotheses, and the test results are retained as computational evidence under [C2,C3].

## 7.8.1 Verification results

| Group | Method and scope | Result |
|---|---|---|
| 1 | Bijective digit expansion in four bases, signed addresses, baseline operations | PASS — exact |
| 2 | Circle quadratic forms, rational masses and chiral conditions, self-dual enumeration | PASS — exact |
| 3 | Compact lattice cocycle, associativity and chosen involutive lift | PASS — exact |
| 4 | Symbolic Buscher inverse, reduced coupling, wrapped and transverse brane tensions | PASS — exact |
| 5 | $SL(2,\mathbb Z)$ matrix words, source pairing, primitive charge and tension form | PASS — exact |
| 6 | Ten-dimensional Clifford anticommutator, chirality reflection and exterior degree parity | PASS — exact |
| 7 | Eleven-dimensional scale identities, M-brane wrapping, field counts, metric exponents and cycle shape | PASS — exact |
| 8 | Matched finite lattice domains, nonneutral orbit samples and tension cutoff transport | PASS — exact |
| 9 | Finite compact partition trace, modular transformations, tail bound and rejected deformation | PASS — numerical |

The exact mass test ranges over four rational radii, integer charges from minus four to four, and left and right levels from the reference level to three: 5,184 label combinations. The chiral shell equality is tested on the matching subset. The cocycle test enumerates 25 cubed ordered triples. The self-dual massless list contains nine label blocks before oscillator polarizations are counted. The Clifford test uses explicit complex $32\times32$ matrices, with a timelike gamma matrix of square minus the identity. The trace calculations use 55 decimal digits of working precision, a charge cutoff of 25 in both directions for the modular comparison, and 15A oscillator factors in the eta product. The finite numerical comparisons use stated tolerances; these are not interval-certified floating-point error bounds. The analytical Gaussian tail result is independent of those comparisons.

## 7.8.2 Reproducible verification script

The following Python script requires SymPy and mpmath. It is also included as `verify_chapter7.py` in the source bundle. It uses decoded arithmetic as an exact reference and tests the encoded identities at their interface, rather than using raw positive address values as charge eigenvalues. The listing is written in the converted form recorded in Section 11.6.44: every identity in it is a typed binding defined inside the listing itself -- the counting identity as the length of the empty word, the rational identity from the carrier's empty construction, the symbolic identity built from the counting one, and the numeral base as the size of the bijective digit alphabet, with magnitudes entering as bijective words read by the word reader defined in the listing.

```python
from fractions import Fraction as F
from itertools import product
from math import gcd, comb
import sympy as sp
import mpmath as mp

# Typed identities (zero-consistency conversion, Section 11.6.44):
# ZN is the counting carrier's typed identity, the length of the
# empty word; ZQ is the rational carrier's typed identity, from
# its empty construction; ZS is the symbolic carrier's typed
# identity, built from the counting one; BASE is the numeral
# base, the size of the bijective digit alphabet; read_word
# recovers a magnitude from its bijective word.
DIGITS = '123456789A'
BASE = len(DIGITS)
ZN = len('')
ZQ = F()
ZS = sp.Integer(ZN)


def read_word(word):
    n = ZN
    for ch in word:
        n = BASE*n + DIGITS.index(ch) + 1
    return n


def addr(n):
    return 1 if n == ZN else 2*n if n > ZN else 2*abs(n)+1


def decode(a):
    assert a >= 1
    return a//2 if a % 2 == ZN else -(a-1)//2


def digits(n, base):
    assert n > ZN and base >= 2
    ds = []
    while n:
        n, rem = divmod(n-1, base)
        ds.append(rem+1)
    return tuple(reversed(ds))


for b in (2, 3, BASE, 16):
    for n in range(1, read_word('4A1')):
        ds = digits(n, b)
        assert sum(d*b**k for k, d in enumerate(ds[::-1])) == n
        assert all(1 <= d <= b for d in ds)
for n in range(-read_word('9A'), read_word('A1')):
    assert decode(addr(n)) == n
for a, b in product(range(11), repeat=2):
    p, q = a+1, b+1
    assert p+q-1 == a+b+1
    assert (p-1)*(q-1)+1 == a*b+1
print('PASS 1: bijective charge addresses and baseline arithmetic')


def compact(r, n, w, L, R):
    pl, pr = n/r+w*r, n/r-w*r
    mass = n*n/r**2+w*w*r**2+2*(L+R-2)
    return pl, pr, mass, L-R+n*w


eta = sp.Matrix([[ZN, 1], [1, ZN]])
r = sp.symbols('r', positive=True)
H = sp.diag(r**-2, r**2)
assert eta.T*eta*eta == eta
assert eta.T*H.subs(r, 1/r)*eta == H
for R in (F(1, 3), F(1), F(2), F(5, 2)):
    for n, w, L, Rlev in product(range(-4, 5), range(-4, 5),
                                range(4), range(4)):
        pl, pr, m, spin = compact(R, n, w, L, Rlev)
        a, b, c, d = compact(1/R, w, n, L, Rlev)
        assert (a, b, c, d) == (pl, -pr, m, spin)
        if spin == ZN:
            assert (-m+pl*pl)/4+L == (-m+pr*pr)/4+Rlev == 1
sol = {(n,w,L,R) for n,w,L,R in product(range(-3,4),
       range(-3,4),range(3),range(3))
       if compact(F(1),n,w,L,R)[2:] == (ZN,ZN)}
assert sol == {(ZN,ZN,1,1),(1,1,ZN,1),(-1,-1,ZN,1),
               (1,-1,1,ZN),(-1,1,1,ZN),(2,ZN,ZN,ZN),
               (-2,ZN,ZN,ZN),(ZN,2,ZN,ZN),(ZN,-2,ZN,ZN)}
assert compact(F(2),2,-1,2,ZN) == (-1,3,5,ZN)
print('PASS 2: circle mass shells, matching and self-dual labels')


def add(K, L):
    return K[ZN]+L[ZN], K[1]+L[1]


def eps(K, L):
    return 1 if (K[1]*L[ZN]) % 2 == ZN else -1


def rho(K):
    return 1 if (K[ZN]*K[1]) % 2 == ZN else -1


lat = list(product(range(-2,3), repeat=2))
for K, L, M in product(lat, repeat=3):
    assert eps(K,L)*eps(add(K,L),M) == eps(L,M)*eps(K,add(L,M))
    assert eps(K[::-1],L[::-1])*eps(K,L) == rho(K)*rho(L)*rho(add(K,L))
    assert rho(K)*rho(K[::-1]) == 1
print('PASS 3: cocycle associativity, reflection lift and inverse')


a,b,c,d,e,f,g,h,j = sp.symbols('a b c d e f g h j', real=True)
G = sp.Matrix([[a,b,c],[d,e,f],[g,h,j]])


def buscher(E):
    x = E[ZN,ZN]
    return sp.Matrix(3,3, lambda i,k:
        1/x if i == k == ZN else E[ZN,k]/x if i == ZN else
        -E[i,ZN]/x if k == ZN else E[i,k]-E[i,ZN]*E[ZN,k]/x)


assert (buscher(buscher(G))-G).applyfunc(sp.simplify) == sp.zeros(3)
R, ls, gs = sp.symbols('R ls gs', positive=True)
Rp, gp = ls**2/R, gs*ls/R
assert sp.simplify(R/gs**2-Rp/gp**2) == ZS
# Dimensionful brane normalizations, using an abstract 2*pi.
u = sp.symbols('u', positive=True)
for p in range(1,9):
    tp = 1/(u**p*gs*ls**(p+1))
    assert sp.simplify(u*R*tp-1/(u**(p-1)*gp*ls**p)) == ZS
    assert sp.simplify(tp-u*Rp/(u**(p+1)*gp*ls**(p+2))) == ZS
for n, k in product(range(-3,4), repeat=2):
    phase = F(2,7)
    assert n+phase == n-k+(phase+k)
print('PASS 4: Buscher inverse, dilaton and brane normalization')


S = sp.Matrix([[ZN,-1],[1,ZN]])
T = sp.Matrix([[1,1],[ZN,1]])
J = sp.diag(1,-1)
assert S*S == (S*T)**3 == -sp.eye(2)
I = sp.I
z = sp.Rational(1,3)+2*I
p,q = 2,-1


def mob(M,z):
    a,b,c,d = list(M)
    return sp.expand_complex((a*z+b)/(c*z+d)).simplify()


def tens(z,p,q):
    x,y = sp.re(z),sp.im(z)
    return sp.simplify(((p+q*x)**2+(q*y)**2)/y)


assert tens(z,p,q) == sp.Rational(61,18)
for M in (S,T,S*T,T*S,S*S,T**-3,S*T**4*S):
    zz = mob(M,z)
    A = J*M*J
    pp,qq = A*sp.Matrix([p,q])
    assert tens(zz,pp,qq) == tens(z,p,q)
    assert sp.Matrix([[qq,pp]])*M == sp.Matrix([[q,p]])
    assert A.T*sp.Matrix([[ZN,1],[-1,ZN]])*A == sp.Matrix([[ZN,1],[-1,ZN]])
    assert gcd(int(pp),int(qq)) == gcd(p,q)
    x,y = sp.re(zz),sp.im(zz)
    mat = sp.Matrix([[1,x],[x,x*x+y*y]])/y
    assert mat.det() == 1
    ref = sp.Matrix([[1,sp.re(z)],
                     [sp.re(z),z*sp.conjugate(z)]])/sp.im(z)
    assert (A.T*mat*A-ref).applyfunc(sp.simplify) == sp.zeros(2)
assert mob(S,mob(T,z)) == mob(S*T,z)
assert J*S*S*J*sp.Matrix([p,q]) == sp.Matrix([-p,-q])
print('PASS 5: SL(2,Z) charge group, source and tension invariants')

# Spacelike Clifford reflection in a ten-dimensional Dirac module.
X = sp.Matrix([[ZN,1],[1,ZN]])
Y = sp.Matrix([[ZN,-I],[I,ZN]])
Z = sp.diag(1,-1)
Id = sp.eye(2)
kr = sp.kronecker_product
Gam = []
for k in range(5):
    for op in (X,Y):
        Gam.append(kr(*([Z]*k+[op]+[Id]*(4-k))))
Gam[ZN] = I*Gam[ZN]  # timelike square -1
for i, j in product(range(BASE), repeat=2):
    expected = (2*(-1 if i == ZN else 1)*sp.eye(32)
                if i == j else sp.zeros(32))
    assert Gam[i]*Gam[j]+Gam[j]*Gam[i] == expected
chir = sp.eye(32)
for op in Gam:
    chir = chir*op
assert chir*chir == sp.eye(32)
My = chir*Gam[9]
My_inv = My.inv()
for k, op in enumerate(Gam):
    assert My*op*My_inv == (-op if k == 9 else op)
assert My*chir == -chir*My
# Wedge/contraction in the exterior algebra of a four-axis example.
for mask in range(16):
    # With y chosen first, insertion/removal has sign +1.
    # Its two Clifford actions restore the original bit mask.
    assert ((mask ^ 1) ^ 1) == mask
    assert (mask.bit_count()-(mask ^ 1).bit_count()) % 2 == 1
print('PASS 6: Clifford reflection and exterior degree parity')

# All dimensionful relations use the same positive asymptotic units.
R11 = gs*ls
l11 = gs**sp.Rational(1,3)*ls
k11 = u**8*l11**9  # 2*kappa_11**2
kA = u**7*gs**2*ls**8
assert sp.simplify(k11/(u*R11)-kA) == ZS
assert sp.simplify(l11**3/R11-ls**2) == ZS
m2, m5 = 1/(u**2*l11**3), 1/(u**5*l11**6)
assert sp.simplify(k11*m2*m5-u) == ZS
assert sp.simplify(m2-1/(u**2*gs*ls**3)) == ZS
assert sp.simplify(u*R11*m2-1/(u*ls**2)) == ZS
assert sp.simplify(m5-1/(u**5*gs**2*ls**6)) == ZS
assert sp.simplify(u*R11*m5-1/(u**4*gs*ls**5)) == ZS
assert 9*BASE//2-1 == 35+8+1
assert comb(9,3) == comb(8,3)+comb(8,2) == 84
assert 9*16-16 == 128
assert F(-8,3)+F(8,3) == ZQ
assert F(-8,3)+2-F(4,3) == -2
# Normalized squared cycle length equals the tension quadratic form.
l1 = F(5,2)
x, y = F(1,3), F(2)
for p, q in lat:
    length_sq = l1*l1*((p+q*x)**2+(q*y)**2)
    assert length_sq/(l1*l1*y) == ((p+q*x)**2+(q*y)**2)/y
print('PASS 7: eleven-dimensional scales, wrapping and field counts')

for N,M in product(range(1,5), repeat=2):
    K = set(product(range(-N,N+1),range(-M,M+1)))
    assert {x[::-1] for x in K} == set(product(range(-M,M+1),range(-N,N+1)))
for p,q in lat:
    if q:
        assert len({(p-k*q,q) for k in range(31)}) == 31
    elif p:
        assert len({(k*p,-p) for k in range(31)}) == 31
# An explicit tension cutoff at lambda=i, then an axion shift.
K = {(p,q) for p,q in product(range(-BASE,11),repeat=2) if p*p+q*q<=9}
L = {(p,q) for p,q in product(range(-BASE,11),repeat=2) if (p+q)**2+q*q<=9}
assert {(p-q,q) for p,q in K} == L
print('PASS 8: finite duality cutoff transport and orbit samples')

# Numerical checks supplement, not replace, the Gaussian tail proof.
mp.mp.dps = 55
pi = mp.pi
r = mp.mpf('1.3')
tau = mp.mpc(mp.mpf(17)/BASE**2,'1.2')


def theta(r,tau,N,M):
    return mp.fsum(mp.exp(-pi*tau.imag*(n*n/r**2+w*w*r**2)
                   +2j*pi*tau.real*n*w)
                   for n in range(-N,N+1) for w in range(-M,M+1))


def eta_abs(tau):
    q = mp.exp(2j*pi*tau)
    return abs(mp.exp(pi*1j*tau/12)*mp.fprod(1-q**k for k in range(1,161)))


def Zpart(r,tau):
    return theta(r,tau,25,25)/eta_abs(tau)**2


def U(A,N):
    return 2*mp.exp(-A*(N+1)**2)/(1-mp.exp(-A*(2*N+3)))


def finite(A,N):
    return mp.fsum(mp.exp(-A*n*n) for n in range(-N,N+1))


assert abs(theta(r,tau,3,4)-theta(1/r,tau,4,3)) < mp.mpf('1e-48')
assert abs(Zpart(r,tau)-Zpart(r,-1/tau)) < mp.mpf('1e-45')
assert abs(Zpart(r,tau)-Zpart(r,tau+1)) < mp.mpf('1e-45')
A,B = pi*tau.imag/r**2,pi*tau.imag*r**2
bound = U(A,2)*(finite(B,3)+U(B,3))+finite(A,2)*U(B,3)
assert abs(theta(r,tau,25,25)-theta(r,tau,2,3)) < bound
# A uniform s != 1 energy deformation fails modular S at t=2.
s = mp.mpf('1.2')

def deformed(t):
    return mp.fsum(mp.exp(-pi*s*t*(n*n/r**2+w*w*r**2))
                   for n,w in product(range(-25,26),repeat=2))


assert abs(deformed(mp.mpf(1)/2)-2*deformed(mp.mpf(2))) > mp.mpf(1)/BASE**2
print('PASS 9: numerical modular and T-dual trace, tail and deformation test')
print('All 9 groups passed (8 exact finite; 1 high-precision numerical).')
```

**Recorded execution output:**

```text
PASS 1: bijective charge addresses and baseline arithmetic
PASS 2: circle mass shells, matching and self-dual labels
PASS 3: cocycle associativity, reflection lift and inverse
PASS 4: Buscher inverse, dilaton and brane normalization
PASS 5: SL(2,Z) charge group, source and tension invariants
PASS 6: Clifford reflection and exterior degree parity
PASS 7: eleven-dimensional scales, wrapping and field counts
PASS 8: finite duality cutoff transport and orbit samples
PASS 9: numerical modular and T-dual trace, tail and deformation test
All 9 groups passed (8 exact finite; 1 high-precision numerical).
```

## 7.8.3 Conformance and adversarial examples

A proposed duality witness should fail validation when a required carrier, inverse or global condition is absent. In particular the following are independent tests; passing one must not promote a failure in another.

| Trial | Required disposition |
|---|---|
| Change $R$ to $\alpha'/R$ but keep arbitrary $(n,w)$ fixed | Reject the claimed general spectral isomorphism. |
| Swap charges but discard the vertex cocycle | Incomplete operator-product bridge; require a compatible lift. |
| Use only a torus matter partition trace to fix the dilaton shift | Insufficient topology information. |
| Keep only KK momentum in the charge trace | Reduction with loss; not a general modular-invariant circle trace. |
| Negate right compact oscillators but not their RNS fermions | Reject preservation of the supercurrent. |
| Identify $S^2$ with the identity on oriented charges | Reject; it acts as minus the identity in the declared representation. |
| Keep charges fixed under an arbitrary axiodilaton transform | Reject general protected-tension equivalence. |
| Treat a finite rectangular charge cutoff as full S-duality invariant | Reject by Proposition 7.6; permit matched cutoffs with declared scope. |
| Compare M-brane wrapping without consistent metric or Newton units | Incomplete normalization witness. |
| Infer a new physical force from computational replay | Unsupported physical claim. |
| Promote the uniform energy deformation after T-duality and level matching only | Reject the claimed compact CFT by Proposition 7.7. |

For a complete runtime record, specify the source and target object identities and ambient domains, signed lattice encodings, normalization conventions, admissibility predicates, map and inverse where defined, preserved observables, exact loss or error bound, supporting proofs and computation logs, and status of the claim. The contract's positive-baseline physical measurement profile also requires calibration and failure-state distinction if a physical signal implements the code. No such hardware experiment is performed here. This chapter provides the mathematical encoding and selected computation checks, not a production-ready runtime or an experimental measurement of a physical witness field.

# 7.9 Contract concordance

| Inherited foundation | Application in Chapter 7 |
|---|---|
| Chapter 1 — witness identity and arithmetic transport | Signed charge encodings, proof scope, canonical identities and bridge composition (7.0, 7.5). |
| Chapter 2 — gauge, clock and reduced evolution | KK gauge covariance, physical time versus replay, canonical duality transformation (7.1.2–3, 7.4.1, 7.7.2–3). |
| Chapter 3 — physical string quotient and cutoff | Chiral mass equations, level matching, reflected oscillator carrier and finite restrictions (7.1.4–7, 7.7.1). |
| Chapter 4 — CFT and boundary products | Cocycles, current enhancement, operator isomorphism and open boundary gluing (7.1.6–A). |
| Chapter 5 — perturbative amplitude and regulator | Euler-characteristic coupling, modular trace, lattice bounds and normalization (7.1.8–9). |
| Chapter 6 — supersymmetry, spin and RR sectors | Chiral spin lift, GSO, democratic constraints and protected charges (7.1.10, 7.2, 7.3). |
| Contract four pillars [C1] | Distinct obligations for syntax, domain, replay and semantic non-collapse. |
| Mathematical Canon [C2] | Bridge type, preservation claim, expected loss, proof status and context. |
| Non-Collapse [C3] | Opposite charges, neutral sectors, exact relations versus conjectures. |
| Positive-Baseline framework [C4,C5] | Reversible positive addresses, transported operations and explicit measurement limits. |
| Temporal profile [C6] | Separation of clock, geometric moduli and replay order. |
| Research alignment [C7] | Canonical object, recurrent state and evidence remain independent. |

**Conclusion and transition.** Chapters 1–7 establish a compatibility layer for conventional worldline and worldsheet dynamics, quantization, local operator algebras, amplitudes, superstrings and duality. This chapter develops free-circle lattice and vertex-algebra bridges, a charge-covariant IIB tension comparison, a finite lattice remainder bound and restrictions on truncation and deformations. Chapter 8 specifies a concrete dynamical radius benchmark and a separate effective hypothesis; Chapter 9 develops reconstruction and formal verification. Fundamental completion and experimental validation remain open. Mathematical checks establish their declared identities, not the empirical truth of a new theory.

# References




**Pinned contract sources.** All refer to the supplied archive v1.6 Draft 5.3.18; documents retain their internal version labels.

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`, and associated pillar contracts under `authority/`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

**Scientific bibliography.** External works provide the scientific background; they have not been independently audited in their entirety.

[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>.

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, supplied project manuscript, especially U and sections 2, 3, 14, 20H and 20AC.

[3] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[4] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[5] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, supplied project paper, 2026.

[6] J. Cardy, *Boundary Conformal Field Theory*, arXiv:hep-th/0411189v2. <https://arxiv.org/abs/hep-th/0411189v2>.

[7] J. Polchinski, *String Theory*, Vol. 2, Cambridge University Press, 1998.

[8] T. H. Buscher, *Path-integral derivation of quantum duality in nonlinear sigma-models*, Phys. Lett. B 201 (1988), 466–472.

[9] J. H. Schwarz, *An SL(2,Z) multiplet of type IIB superstrings*, arXiv:hep-th/9508143. <https://arxiv.org/abs/hep-th/9508143>.

[10] E. Witten, *String theory dynamics in various dimensions*, arXiv:hep-th/9503124. <https://arxiv.org/abs/hep-th/9503124>.

[11] S. Sethi and M. Stern, *D-brane bound states redux*, arXiv:hep-th/9705046. <https://arxiv.org/abs/hep-th/9705046>.

[12] C. M. Hull and P. K. Townsend, *Unity of superstring dualities*, arXiv:hep-th/9410167. <https://arxiv.org/abs/hep-th/9410167>.
