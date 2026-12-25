---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 6: The superstring"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Superstring witnesses.** Local supersymmetry, graded and Clifford arithmetic, spin structures, physical projections, ten-dimensional spectra, boundary states, superghost pictures and certified sector-preserving reductions.

**Scope.** Chapters 1–5 supply the mathematical and physical foundations. The conventional Ramond–Neveu–Schwarz (RNS) formulation in flat target space is the compatibility baseline. Transport of arithmetic and mathematical witnesses does not, by itself, change its physical content. Physical hypotheses are distinguished from established results. External lecture identifiers provide navigation, not an independent audit of the external text. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

**Notation and scope.** Chapter 1, §1.1.3 supplies the normative carrier-indexed neutral vocabulary. $\mathsf Z_X$ is the additive identity in declared carrier $X$; $\mathsf Z_{\mathrm{Op}}$ is the zero map on the declared source, target and grade, $\mathsf Z_V$ the zero vector in the declared state or component space, and $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$ and $\mathsf Z_{\mathrm{Dist}}$ identify their respective field, tensor, form and distribution spaces. Decoded constants and external equation identifiers are not serialized witness tokens. The compatibility theorems and physical hypotheses have distinct evidential status.

# 6.0 The supersymmetric witness

The bosonic perturbative construction of Chapter 5 teaches that anomaly cancellation, convergence and stability are separate obligations. The RNS theory adds an odd local gauge constraint and worldsheet spinors, and sums over global spin structures. Neither a local super-Virasoro calculation nor a vanishing torus supertrace alone establishes a physical spectrum. A superstring witness must keep the input modules and the transformations that precede the final numerical contraction. The Ramond stationary mode is an occupied Clifford generator. It is not an absent mode, and the stationary mode of an even superghost is not an exterior generator. The physical distinction between two Ramond chiralities persists even when their unrefined characters are equal.

## 6.0.1 Carrier, admissibility and the four pillars

Extend the Chapter 1 witness $W=(\mathcal D,x,A,\sim,O,\Pi)$ by taking

$$\begin{aligned}
x&=(\Sigma,\mathfrak s_L,\mathfrak s_R,\mathcal H,\mathcal G,\mathcal P,\mathcal B,\mathcal N,\Gamma),\\
\mathcal H&=(\mathcal H_m,\mathcal H_{bc},\mathcal H_{\beta\gamma},Q,\langle\,,\,\rangle,\mathcal C),\\
\mathcal P&=(P_{\rm GSO},g_{\rm gh},p_\varphi,P_{\rm pic},\chi_L,\chi_R),\\
\mathfrak W&=(W,\widetilde W,\mathcal E).
\end{aligned}\tag{6.5}$$

Here $\Sigma$ is the oriented marked worldsheet; $\mathfrak s_{L,R}$ specify spin lifts, cycles and the left and right mode lattices; $\mathcal H$ is the matter and ghost carrier with its differential, pairing and additional relative or semirelative constraints $\mathcal C$. $\mathcal G$ includes the gauge slice and supermoduli prescription. $\mathcal P$ contains the projector, ghost grade, bare scalar exponent, full picture charge and chirality labels. $\mathcal B$ includes boundary gluing, orientation, endpoint sectors and Chan–Paton data; $\mathcal N$ contains units and normal-ordering conventions. $\Gamma$ is the integration chain and its degeneration, branch and regulator data as in Chapter 5. $O$ specifies whether the observable is a local OPE coefficient, a physical cohomology class, a sector-refined trace, a protected charge or an integrated amplitude. $A$ and $\Pi$ declare the hypotheses and the supporting proof or evidence. $\widetilde W$ and $\mathcal E$ are respectively the recurrent calculation record and independent evidence record, not additional physical oscillators.

| Contract pillar | Application in this chapter |
|---|---|
| Syntax of Evidence | Typed spin sectors, odd and even products, Clifford actions, ghost pictures, ordered endpoints and charge forms. |
| Pragmatics of Authority | Verify moding, momentum support, allowed primitives, GSO compatibility, anomaly cancellation and supermoduli conditions. |
| Semiotics of Replay | Preserve Wick signs, mode addresses, modular matrices, spin lifts, projection maps and channel pairings. |
| Metaphysics of Non-Collapse | Distinguish null, exact, vacuum, absent, unresolved, excluded by projection and cancellation of nonempty sectors. |

The three axioms [C3] require an explicit justification for any identification of different primitive categories, evidence external to repetition for promotion of a claim, and independent syntactic, pragmatic, replay and non-collapse checks. These are adapted mathematical proof obligations, not additional spacetime interactions. In particular physical equivalence is a declared quotient, not an illicit identification of all representatives. A vanishing vacuum amplitude is an observable with a typed cancellation witness. It does not say the physical Hilbert space is empty. A candidate numerical computation is not a theorem merely because a recurrent algorithm reproduces it. A `MathBridgeRecord` [C2] distinguishes exact equality, isomorphism, quotient equivalence, a controlled approximation and a conjectural correspondence.

## 6.0.2 Bijective mode addresses and graded arithmetic

For a positive magnitude $n$, use the Chapter 1 alphabet $\{\sigma_1,\ldots,\sigma_B\}$ with value $d(\sigma_i)=i$ and word valuation $\sum_j d(\sigma_j)B^{m-j}$. A signed integer is represented by `REF` at the reference grade and otherwise by its sign and unique positive magnitude word. A mode in the half-integral NS lattice uses the integer $k=2r$, restricted to odd $k$; a Ramond mode uses the even lattice. An address for decoded integer $k$ is

$$a(k)=\begin{cases}1&k=\mathsf Z_{\mathbb Z},\\2k&k>\mathsf Z_{\mathbb Z},\\2|k|+1&k<\mathsf Z_{\mathbb Z}.\end{cases}\qquad r=k/2.\tag{6.6}$$

The inverse reads address one as the reference, even addresses as positive half their address, and odd addresses above one as negative half the address minus its unit. The sector tag is part of the identifier: a bosonic oscillator, $b$ ghost, Ramond fermion and Ramond $\gamma$ of the same grade are distinct operators. The NS lattice does not include a reference fermionic mode, whereas the R lattice does. This is a domain distinction, not arithmetic rounding. Reference grade, scalar additive identity and vacuum are typed separately. For nonnegative occupancies a positive baseline $P=n+1$ implements $P\oplus Q=P+Q-1$ and $P\otimes Q=(P-1)(Q-1)+1$. An odd mode allows occupancies only absent or once; an even commuting oscillator has arbitrary nonnegative occupancy in its declared Fock presentation. An odd monomial is encoded by an ordered subset of occupied positive addresses and a signed coefficient. The empty subset represents the unit exterior monomial, not the null vector. A duplicate generator gives a typed algebraic null contribution. Complex amplitudes use the reversible component profile of Chapter 4, and half-integral weights use reduced rationals.

Let $E_K,D_K$ be inverse encodings on a carrier $K$. On the encoded graded algebra use

$$\widehat A\widehat\cdot\widehat B=E(AB),\quad
[\widehat A,\widehat B]_{\rm gr}^{E}=E(AB-(-1)^{ab}BA),\quad
\widehat Q^2=E(Q^2),\tag{6.7}$$

where $a,b$ are the parities of the decoded homogeneous operators. The minus sign is part of the transported multiplication, not a negative address. For two independent factors use the graded tensor product $(A\otimes B)(C\otimes D)=(-1)^{|B||C|}AC\otimes BD$. Fermion fields in independent chiral copies may be realized with this convention; commuting superghosts remain even despite their half-integral conformal weights. Clifford multiplication differs from exterior multiplication: $\Gamma^\mu\Gamma^\nu+\Gamma^\nu\Gamma^\mu=2\eta^{\mu\nu}I$. Its contraction term cannot be deleted as a repeated index. The Grassmann and Clifford carriers share a possible basis encoding but do not share their products.

**Proposition 6.1 (graded transport).** If the encoding is bijective on each homogeneous component and preserves its grade labels, transported addition, products, differential, pairing and constraints preserve every polynomial graded identity. For a nilpotent $Q$, the encoded complex has canonically equivalent cohomology.

*Proof.* Decode each expression tree. At leaves the inverse returns the original value; at a product node the decoded result is the original product, with its original permutation sign. Induct on the tree. The same reasoning for the linear differential identifies its kernel and image grade by grade. A preimage $Q\lambda$ transports to $\widehat Q\widehat\lambda$, and decoding proves the converse. The pairing is transported with both arguments, not recomputed from positive addresses. For analytic operations the corresponding topology, domain and limit must also transport. $\square$

Write $\mathsf Z_K$ for the additive identity of a carrier, $\mathsf Z_{\mathrm{Op}}$ for the null endomorphism, `VAC` for a realized vacuum and `Absent`, `Unknown`, `Invalid` for record statuses. Mode subscripts, formula identifiers and source identifiers now carry the typed identities of their carriers, in the converted form of the pass. The zero-free encoding does not remove the additive identity of a field or the null vector of a module.

## 6.0.3 Three projections that must not be confused

The GSO projector is a physical sector selection on a specified theory. A relative or small-space restriction changes the admissible BRST carrier; the induced cohomology is then computed on that carrier. A finite projector is a computational truncation that may or may not preserve the original cohomology. The last operation is not a way to define a new physical GSO choice. If $P$ is an even projector, its restriction is a subcomplex when $(I-P)QP=\mathsf Z_{\mathrm{Op}}$. A commuting projector preserves its image and kernel as complexes, but the discarded complex can still contain physical states. A contractible discarded complement is sufficient for an equivalence; a vanishing trace of that complement is not. These distinctions will be used in Sections 6.3, 6.5 and 6.8.

# 6.1 Superconformal field theory

Lecture locus [1], Section 6.1, pp. 1AA–219.

## 6.1.1 The free matter multiplet

Pair every coordinate $X^\mu$ with one real two-component worldsheet fermion in Lorentz signature. After Euclidean continuation the holomorphic and antiholomorphic components $\psi^\mu,\bar\psi^\mu$ are independent in the local complex algebra. Keep the target metric mostly plus, and use $d^2z=dx\,dy$ and the complex derivative conventions of Chapter 4. The action is

$$S_m=\frac1{2\pi}\int d^2z\left(\frac2{\alpha'}\partial X\cdot\bar\partial X+\psi\cdot\bar\partial\psi+\bar\psi\cdot\partial\bar\psi\right).\tag{6.8}$$

For the odd kinetic form the two variations combine after integration by parts and exchange of odd fields. The equations are $\bar\partial\psi=\mathsf Z_{\mathrm{Fld}}$, $\partial\bar\psi=\mathsf Z_{\mathrm{Fld}}$ and $\partial\bar\partial X=\mathsf Z_{\mathrm{Fld}}$. The Green kernel uses $\bar\partial(1/z)=\pi\delta^{(2)}(z)$ in this measure. Define $j=i\sqrt{2/\alpha'}\,\partial X$ and $t=z-w$. The singular chiral products are

$$j^\mu(z)j^\nu(w)\sim\frac{\eta^{\mu\nu}}{t^2},\qquad
\psi^\mu(z)\psi^\nu(w)\sim\frac{\eta^{\mu\nu}}t,\qquad j^\mu(z)\psi^\nu(w)\sim\text{regular}.\tag{6.9}$$

The stress tensor and odd current are $T_m=\tfrac12:j\cdot j:-\tfrac12:\psi\cdot\partial\psi:$ and $G_m=:j\cdot\psi:$. The factor one half in the fermionic stress tensor makes the field a primary of weight one half; a real chiral fermion contributes half the central charge of a boson. Direct contraction in $T_\psi(z)\psi(w)$ gives $\psi/(2t^2)+\partial\psi/t$. In particular using an even Wick rule would give the wrong result. The witness for a product records the ordered factors, each allowed contraction, its sign, the remaining normal product and the expansion about $w$. Coincident fields are not ordinary pointwise products.

**Exercise 6.1.1 — Matter stress tensor.** The bosonic double contractions give $D/(2t^4)$, and the single contractions yield $2T_X/t^2+\partial T_X/t$. For the fermion order $(\psi_z,\partial\psi_z,\psi_w,\partial\psi_w)$ the pairings $(1,3)(2,4)$ and $(1,4)(2,3)$ have relative signs minus and plus. Their bare products are respectively $-2/t^4$ and $-1/t^4$. After the coefficients from the two stress tensors the result is $1/(4t^4)$ per real fermion. The single contractions give $2T_\psi/t^2+\partial T_\psi/t$; the cubic pole cancels, as the coincident symmetric contraction of two odd fields is null. Thus

$$T_m(z)T_m(w)\sim\frac{3D/4}{t^4}+\frac{2T_m(w)}{t^2}+\frac{\partial T_m(w)}t,\qquad c_m=\frac{3D}{2}.\tag{6.10}$$

Contracting inverse metrics gives the target dimension even for the timelike coordinate. The sign of the timelike norm must still enter the physical quotient, but it does not subtract one from the central count.

## 6.1.1.1 Current products and the super-Virasoro algebra

The current $G_m$ is primary of weight $3/2$ by explicit Wick contraction. With the independent free sectors of (6.9), $T_X(z)j^\mu(w)=j^\mu(w)/t^2+\partial j^\mu(w)/t$ in the singular part: the two single contractions of $:j\cdot j:/2$ give $j^\mu(z)/t^2$, and a double contraction is impossible against one current. Likewise $T_\psi(z)\psi^\mu(w)$ has singular part $\psi^\mu/(2t^2)+\partial\psi^\mu/t$ from the two graded single contractions. The other factor is a spectator in each product. Thus $T_X(z)G_m(w)$ gives $G_m/t^2+:(\partial j)\cdot\psi:/t$ and $T_\psi(z)G_m(w)$ gives $G_m/(2t^2)+:j\cdot\partial\psi:/t$. Neither piece has a cubic pole for this free current: each stress-tensor term has only one available contraction target in its own sector of the supercurrent. Adding yields the first OPE of (6.11). Mutual regularity alone would not suffice if the stress tensors or composite constituents had other singularities. For $G_mG_m$, the double contraction gives $D/t^3$. The fermion contraction alone leaves $:j\cdot j:/t$. The current contraction leaves $:\psi(z)\cdot\psi(w):/t^2$, whose first nonzero Taylor coefficient is $-:\psi\cdot\partial\psi:/t$. Consequently both the matter and ghost superalgebras take the form

$$T(z)G(w)\sim\frac{3G(w)}{2t^2}+\frac{\partial G(w)}t,\qquad G(z)G(w)\sim\frac{2c}{3t^3}+\frac{2T(w)}t.\tag{6.11}$$

Take contours $L_m=\oint dz\,z^{m+1}T/(2\pi i)$ and $G_r=\oint dz\,z^{r+1/2}G/(2\pi i)$. Their branch is the assigned spin frame. Residues of the fourth, third, second and first poles give

$$\begin{aligned}
[L_m,L_n]&=(m-n)L_{m+n}+\frac c{12}(m^3-m)\delta_{m+n,\mathsf Z_{\mathbb Z}},\\
[L_m,G_r]&=(m/2-r)G_{m+r},\\
\{G_r,G_s\}&=2L_{r+s}+\frac c3(r^2-1/4)\delta_{r+s,\mathsf Z_{\mathbb Z}}.
\end{aligned}\tag{6.1}$$

For the central odd bracket, differentiating $z^{r+1/2}$ twice and dividing by two gives $(r+1/2)(r-1/2)w^{r-3/2}/2$. Multiplication by the cubic coefficient $2c/3$ and the outer test gives the stated central term. The mixed bracket follows from weight $3/2$. The Kronecker delta is a test for the reference grade in the sum lattice, not an address collision. Its encoded value is the multiplicative identity when the test succeeds and the typed additive identity otherwise. The NS global modes $L_{-1},L_{\mathsf Z_{\mathbb N}},L_1,G_{-1/2},G_{1/2}$ have no central residue. Testing only them would leave the central charge undetermined.

## 6.1.2 Worldsheet supersymmetry

On a simply connected plane patch let $\mathcal X=i\sqrt{2/\alpha'}X_L$ so that $j=\partial\mathcal X$. The odd contour derivation $s=[G_{-1/2},\cdot]_{\rm gr}$ satisfies

$$s\mathcal X=\psi,\quad s\psi=j,\quad sj=\partial\psi,\qquad s^2=\partial.\tag{6.12}$$

The first two statements follow from the simple poles; the last from the first Taylor coefficient of the double pole in $G(z)j(w)$. On the opposite chiral copy use its own odd generator. A local parameter $\epsilon$ yields $\delta j=\partial(\epsilon\psi)$. Gauging the local symmetry introduces a worldsheet gravitino; its variation imposes the odd current constraint, while the metric imposes the even stress constraint. Gauging an odd symmetry requires commuting ghosts. These are not additional positive-norm matter spinors.

**Exercise 6.1.2 — Square the variation.** Acting twice on $\mathcal X,\psi,j$ gives $j,\partial\psi,\partial j$ respectively. An odd derivation has self-bracket $2s^2$, not $s^2$. The plane NS relation $\{G_{-1/2},G_{-1/2}\}=2L_{-1}$ agrees. This translation is an actual operation; it must not be confused with nilpotency of the BRST differential after adding ghosts. In the Ramond frame the local contour has a different monodromy.

## 6.1.3 Superconformal ghosts

The odd $bc$ system has weights $(2,-1)$ and $b(z)c(w)\sim1/t$. The even $\beta\gamma$ system has weights $(3/2,-1/2)$ with $\beta(z)\gamma(w)\sim-1/t$ and $\gamma(z)\beta(w)\sim1/t$. The two opposite signs implement the commuting canonical bracket. Adopt

$$T_{bc}=-2:b\partial c:-:(\partial b)c:,
\qquad T_{\beta\gamma}=-\tfrac32:\beta\partial\gamma:-\tfrac12:(\partial\beta)\gamma:.\tag{6.13}$$

**Exercise 6.1.3 — Ghost weights.** In $T_{\beta\gamma}\beta$ the kernels $\partial\gamma(z)\beta(w)=-1/t^2$ and $\gamma(z)\beta(w)=1/t$ give $3\beta(z)/(2t^2)-\partial\beta(z)/(2t)$. Expansion gives $3\beta/(2t^2)+\partial\beta/t$. For $\gamma$, use $\beta(z)\gamma(w)=-1/t$ and $\partial\beta(z)\gamma(w)=1/t^2$. The weight is $-1/2$, with simple coefficient $\partial\gamma$. Negative conformal weight does not imply missing field data.

**Exercise 6.1.4 — Ghost central term.** Set $A=:\beta\partial\gamma:$ and $B=:(\partial\beta)\gamma:$. The double-contraction coefficients for $AA,AB,BA,BB$ are $1,2,2,1$ at order $t^{-4}$. Their contraction signs differ from an odd pair. The stress coefficients give $9/4+3+1/4=11/2$. The $bc$ result from Chapter 4 is $c_{bc}=-26$. Thus

$$c_{\beta\gamma}=11,\quad c_{\rm gh}=-15,\quad
c_{\rm tot}=\frac32D-15,\qquad c_{\rm tot}=\mathsf Z_{\mathbb R}\ \Longleftrightarrow\ D=A.\tag{6.14}$$

This holds per independent chiral sector in the flat free RNS theory. The matter and ghost sectors remain nonempty when their central contributions cancel. The ghost supercurrent in the chosen conventions is $G_{\rm gh}=:(\partial\beta)c:+\tfrac32:\beta\partial c:-2:b\gamma:$. In $G_{\rm gh}G_{\rm gh}$ the cross contractions with $-2b\gamma$ give $-5/t^3$ in each direction. Their simple residues sum to $2(T_{bc}+T_{\beta\gamma})/t$ and the double poles cancel after expansion. This checks the odd central charge with a different kernel from the stress-tensor test. A change of target indexing convention cannot alter the central count; an additional physical matter sector would have to alter it consistently.

## 6.1.3.1 BRST charge and antighost tests

A contour representative, with conformal normal ordering and total derivatives omitted, is

$$\begin{aligned}
j_B={}&cT_m+\gamma G_m+:bc\partial c:-:c\beta\partial\gamma:\\
&+\tfrac12:(\partial c)\beta\gamma:-:b\gamma^2:,
\qquad Q=\oint\frac{dz}{2\pi i}j_B .
\end{aligned}\tag{6.2}$$

A local weight-one improved current and its integrated charge need not have identical OPE coefficients. The final term is required by the odd constraint anticommutator; it cannot be discarded because the ghost is commuting. There are separate matter and ghost stress and supercurrent contributions. The grading of $Q$ is odd and its ghost number is one. The BRST integrand has trivial spin monodromy in a compatible spin sector, although $G_m$ and $\gamma$ separately need not.

**Exercise 6.1.5 — Antighosts.** For the $b$ variation the matter term gives $T_m$, the $bc$ cubic gives $-:b\partial c:-\partial(:bc:)$, and the $\beta\gamma$ terms give $-\beta\partial\gamma-\tfrac12\partial(\beta\gamma)$. The sum is $T_{\rm tot}$. In the $\beta$ variation the matter term gives $G_m$, the mixed terms give $\partial(c\beta)+\tfrac12(\partial c)\beta$, and the double $\gamma$ term gives $-2b\gamma$. Therefore

$$\{Q,b\}=T_{\rm tot},\qquad [Q,\beta]=G_{\rm tot},\qquad
sc=c\partial c-\gamma^2,\quad s\gamma=c\partial\gamma-\tfrac12(\partial c)\gamma.\tag{6.15}$$

Here $s=[Q,\cdot]_{\rm gr}$. To check the ghost closure without using a field equation, expand $s(c c')=(sc)c'-c(sc)'$ and $s(\gamma^2)=2\gamma s\gamma$. Substituting gives $-\gamma^2c'+2c\gamma\gamma'$ and $2c\gamma\gamma'-c'\gamma^2$, whose difference vanishes. Similarly $s(c\gamma'-c'\gamma/2)=(sc)\gamma'-c(s\gamma)'-(sc)'\gamma/2+c'(s\gamma)/2$; the terms with $c^2$, $(c')^2$, the mixed $cc'$, $cc''$ and the cubic $\gamma^2\gamma'$ all cancel. This ghost-variation calculation alone does not test the quantum central term.

The two antighost tests distinguish the even and odd cocycles. From $[Q^2,\beta_r]=\{Q,G_r^{\rm tot}\}$, commute with $\beta_s$. Since $[G_r^{\rm tot},\beta_s]=-2b_{r+s}$, graded Jacobi reduces the answer to the central coefficient in $\{G_r^{\rm tot},G_s^{\rm tot}\}$. The two $b$ tests give the Virasoro central defect with the sign determined by their order. The mixed test cancels the noncentral bracket. In the invariant plane convention the resulting operator is

$$Q^2=\frac{c_{\rm tot}}{12}\sum_{m>\mathsf Z_{\mathbb N}}(m^3-m)c_{-m}c_m
+\frac{c_{\rm tot}}6\sum_r(r^2-1/4)\gamma_{-r}\gamma_r .\tag{6.16}$$

The second sum includes both signs, and the reference mode in the Ramond lattice. With $[\gamma_r,\beta_s]=\delta_{r+s,\mathsf Z_{\mathbb Z}}$ the two ordinary commutators recover $c_{\rm tot}(r^2-1/4)\delta_{r+s,\mathsf Z_{\mathbb Z}}/3$. At $r=\mathsf Z_{\mathbb Z}$ this is $-c_{\rm tot}/12$, not an absent central test. At $r=\pm1/2$ the central coefficient is neutral. The ghost scalar ambiguity is excluded by ghost grade in the normal-ordered representation. This is the local algebraic obstruction; cohomology requires the subsequent admissible carrier. At criticality $Q^2=\mathsf Z_{\mathrm{Op}}$ and the corresponding quotient is defined. A projected finite operator can still have a nonzero square, as proved in Chapter 3 and tested in Section 6.8.

# 6.2 The closed RNS string

Lecture locus [1], Section 6.2, pp. 219–236.

## 6.2.1 Neveu–Schwarz and Ramond spin structures

Let the spatial cylinder have period $2\pi$. The NS spinor is antiperiodic and the R spinor periodic. Under $z=e^w$ the cylinder field is $z^{1/2}\psi(z)$. This square root accounts for the sign change under one revolution. The plane NS field is single-valued about its vacuum; the plane R field changes sign around its spin-field insertion. The mode expansion in the selected frame is

$$\psi(z)=\sum_{r\in\mathbb Z+\nu}\psi_r z^{-r-1/2},\qquad \nu=\begin{cases}1/2&\mathrm{NS},\\\mathsf Z_{\mathbb R}&\mathrm R.\end{cases}\tag{6.17}$$

The integer moding of $b,c$ remains unchanged. The $\beta,\gamma$ lattice matches that of the supercurrent. The contour residue on the appropriate cover gives $\{\psi_r^\mu,\psi_s^\nu\}=\eta^{\mu\nu}\delta_{r+s,\mathsf Z_{\mathbb Z}}$, while $[\alpha_m^\mu,\alpha_n^\nu]=m\eta^{\mu\nu}\delta_{m+n,\mathsf Z_{\mathbb Z}}$. Using normal ordering in the selected sector yields

$$\begin{aligned}
L_n^m&=\tfrac12\sum_m:\alpha_{n-m}\cdot\alpha_m:+\tfrac12\sum_r(r-n/2):\psi_{n-r}\cdot\psi_r:,\\
G_r^m&=\sum_n\alpha_n\cdot\psi_{r-n}.
\end{aligned}\tag{6.18}$$

The plane ground contribution in $L_{\mathsf Z_{\mathbb N}}$ is included separately. Expanding $-\psi\partial\psi/2$ and averaging the exchanged odd factors gives the coefficient $(r-n/2)/2$. At the stationary Virasoro mode a positive frequency contributes $r\psi_{-r}\cdot\psi_r$. The current product enforces $n+s=r$, not $s=n-r$; the check $[L_{\mathsf Z_{\mathbb N}},G_r]=-rG_r$ certifies the grade. Independent left/right spin structures yield NS–NS, NS–R, R–NS, R–R before projection. A tuple of the two tags is not an unordered set: swapping left and right changes the orientation and potentially the chirality convention.

## 6.2.2 Vacua, the Clifford module, and the intercepts

The NS matter oscillator vacuum is killed by all positive modes. In R the reference generators $\Gamma^\mu=\sqrt2\psi_{\mathsf Z_{\mathbb N}}^\mu$ satisfy the target Clifford algebra. In ten dimensions the complex Dirac spin module has $2^5=32$ components, split by chirality into two sixteen-dimensional modules. A Lorentzian Majorana condition can be imposed in the corresponding real form. The transverse eight-dimensional Clifford algebra has a sixteen-state Dirac spin module $8_s\oplus8_c$. On nonzero null momentum, $\not p$ has rank sixteen in the covariant Dirac module: in a null frame it is proportional to $\Gamma^+$ and $\{\Gamma^+,\Gamma^-\}=-2I$. A rescaled product gives a complementary pair of projectors onto image and kernel. On a Weyl module the map into the opposite chirality has rank eight. These ranks can change at neutral momentum. Neither the spinor ground nor the $\psi_{\mathsf Z_{\mathbb N}}$ operators are removed when their oscillator energy is neutral.

The cylinder vacuum energy uses a common high-frequency subtraction. For positive $\epsilon$, differentiating the geometric series yields

$$\sum_{n\ge \mathsf Z_{\mathbb N}}(n+a)e^{-\epsilon(n+a)}=-\partial_\epsilon\frac{e^{-a\epsilon}}{1-e^{-\epsilon}}
=\epsilon^{-2}-\tfrac12(a^2-a+1/6)+O(\epsilon).\tag{6.19}$$

For a bosonic integer tower the half sum gives $-1/24$. A real fermion contributes minus one half its positive-frequency sum. At $a=1/2$ (NS) its finite energy is $-1/48$; at $a=1$ (R) it is $+1/24$. Their difference is $1/16$, yielding the plane spin-field ground weight $D/16$. This compares finite parts in a common scheme; taking absolute values of the sums or cutting them at unrelated numbers of modes is not this prescription. For eight transverse pairs the total energies are $-1/2$ and the scalar additive identity, hence $a_{\rm NS}=1/2$, $a_{\rm R}=\mathsf Z_{\mathbb R}$. The plane Ramond weight $5/8$ at $D=A$ is not the lightcone cylinder intercept. The difference is precisely the distinction between a plane representation and its cylinder-shifted energy.

An explicit spin module can be realized using five exterior generators with creation $a_i^\dagger$ and contraction $a_i$, satisfying $\{a_i,a_j^\dagger\}=\delta_{ij}$. For the Euclidean continued Clifford algebra let $\Gamma_{2i-1}=a_i+a_i^\dagger$, $\Gamma_{2i}=i(a_i-a_i^\dagger)$. Their squares are identity, distinct generators anticommute, and the parity $(-1)^{\sum_i a_i^\dagger a_i}$ is a chirality operator. Continuation of the timelike gamma supplies its negative square. This construction is verified on all basis monomials by the exterior sign rule: insertion or removal at address $i$ contributes $(-1)^{\#\{j<i:j\text{ occupied}\}}$. A positive address is never itself an oscillator value. The Clifford contraction is an additional operation on that basis.

## 6.2.3 Old covariant conditions and low levels

The positive $L_n,G_r$ constrain the matter representative. Ghost dressing in the NS $-1$ picture has weight $-1+1/2=-1/2$ and in the R $-1/2$ picture has weight $-1+3/8=-5/8$. The matter weights required for total weight neutral are therefore $1/2$ and $5/8$. The R stationary odd constraint obeys

$$G_{\mathsf Z_{\mathbb N}}^2=L_{\mathsf Z_{\mathbb N}}-c_m/24,\qquad c_m=15\ \Rightarrow\ G_{\mathsf Z_{\mathbb N}}^2=L_{\mathsf Z_{\mathbb N}}-5/8.\tag{6.20}$$

The linear condition $G_{\mathsf Z_{\mathbb N}}|\Psi\rangle=\mathsf Z_V$ is stronger than imposing only its square on an indefinite carrier. The old covariant quotient removes spurious null directions on the physical kernel, not every vector of self-null norm. The BRST form uses admissible primitives instead (Chapter 3). In the NS ground $L_{\mathsf Z_{\mathbb N}}=\alpha'p^2/4$ for a closed nonwinding chiral sector; the unprojected NS–NS state has $M^2=-2/\alpha'$. In the open theory the corresponding coefficient is $\alpha'p^2$ and the mass is $-1/(2\alpha')$. Both are tachyonic before the Type II/open BPS GSO selection.

At NS first level the polarization $\epsilon\cdot\psi_{-1/2}|p\rangle$ obeys $p\cdot\epsilon=\mathsf Z_{\mathbb R}$ because $\{G_r,\psi_s^\mu\}=\alpha_{r+s}^\mu$. The state proportional to $p\cdot\psi_{-1/2}|p\rangle$ is the $G_{-1/2}$ descendant of the on-shell matter ground, and is removed by the null quotient. At nonzero null $p$, $p^\perp/\langle p\rangle$ has dimension $D-2=8$. A reference momentum cannot be treated by the same rank argument. The R ground obeys $\alpha_{\mathsf Z_{\mathbb N}}\cdot\psi_{\mathsf Z_{\mathbb N}}|u\rangle=\mathsf Z_V$, the massless Dirac equation, leaving eight on-shell polarizations per selected chirality.

The first massive NS level after GSO has $N=3/2$. The allowed transverse monomials are $\psi^i_{-3/2}$, $\alpha^i_{-1}\psi^j_{-1/2}$ and $\psi^i_{-1/2}\psi^j_{-1/2}\psi^k_{-1/2}$ with the last antisymmetric. Their dimensions are $8$, $64$, $\binom83=56$, totaling 128. Under the massive little group Spin(9) these form the traceless symmetric two-tensor of dimension $9\cdot A/2-1=44$ and the three-form of dimension $\binom93=84$. Restriction to Spin(8) gives $35+8+1$ and $56+28$, explaining all the terms. The R first massive level has $\alpha_{-1}^i$ on the selected ground chirality and $\psi_{-1}^i$ on the opposite ground chirality to preserve total GSO parity. Both contributions have dimension 64, giving the 128-dimensional gamma-traceless Spin(9) vector-spinor ($9\cdot16-16$). Equal dimension does not identify these bosonic and fermionic modules. It is the supersymmetry map on physical states that relates them.

## 6.2.4 Lightcone solution and the closed mass formula

Retain the time-first target convention of Chapters 1–3; write $X^\pm=(X^{\rm time}\pm X^{\parallel})/\sqrt2$. The metric has longitudinal line element $-2dX^+dX^-$. In the canonical chart $p^+\ne \mathsf Z_{\mathbb R}$ use even residual gauge freedom to make $X^+$ linear, and odd gauge freedom to set $\psi^+=\mathsf Z_{\mathrm{Fld}}$. Smooth classical gauge fixing also needs nonvanishing chiral $+$ derivatives and compatible spin and boundary data. In the closed nonwinding chiral normalization $j^+=\alpha_{\mathsf Z_{\mathbb N}}^+/z$, $\alpha_{\mathsf Z_{\mathbb N}}^+=\sqrt{\alpha'/2}\,p^+$. Then the local constraints solve

$$j^-=\frac{T_\perp}{j^+},\qquad \psi^-=\frac{j^i\psi^i}{j^+},\qquad T_\perp=\tfrac12:j^ij^i:-\tfrac12:\psi^i\partial\psi^i:.\tag{6.21}$$

The solution is a reconstruction map on its domain, with the quantum normal-ordering and stationary shifts treated separately. It removes no target dimensions; it expresses constrained variables using transverse variables. At $p^+=\mathsf Z_{\mathbb R}$ a different chart or exceptional covariant analysis is required. The transverse Fock space has positive metric and a bosonic polynomial/fermionic exterior basis. Full covariance and equivalence with the BRST quotient require the critical representation/no-ghost theorem; a classical gauge solution alone is not that theorem. The matched closed mass law is

$$\frac{\alpha'M^2}{4}=N_L-a_L=N_R-a_R.\tag{6.3}$$

Before GSO a negative NS ground level cannot be paired with a nonnegative R level at that mass. After Type II GSO, NS oscillator numbers are half-integers with half-odd parity and start at $1/2$; R oscillator numbers are integers beginning at the reference level with the correlated chirality. Thus the matched shifted levels are nonnegative integers. The open formula is $\alpha'M^2=N-a+Y^2/(4\pi^2\alpha')$ for straight stretched strings between parallel branes. The tension scale is unchanged by the bijective label scheme. At a given level the witness preserves each sector and polarization representation, not only its mass and dimension.

## 6.2.5 Tachyons and the modular test

The two torus cycles carry independent spin data. A trace with no parity insertion is antiperiodic in the Euclidean trace direction; an insertion of fermion parity makes it periodic. Let $q=e^{2\pi i\tau}$, and define $\eta(\tau)=q^{1/24}\prod_{n\ge1}(1-q^n)$ and theta constants by the integer and half-integer Gaussian sums. For eight transverse fermions the four blocks are

$$\begin{aligned}
F_{\rm NS}^{+}&=q^{-1/6}\prod_{r\in\mathbb Z_{>\mathsf Z_{\mathbb N}}-1/2}(1+q^r)^8=(\theta_3/\eta)^4,\\
F_{\rm NS}^{-}&=q^{-1/6}\prod_{r\in\mathbb Z_{>\mathsf Z_{\mathbb N}}-1/2}(1-q^r)^8=(\theta_4/\eta)^4,\\
F_{\rm R}^{+}&=16q^{1/3}\prod_{n\ge1}(1+q^n)^8=(\theta_2/\eta)^4,\\
F_{\rm R}^{-}&=\mathsf Z_{\mathbb R}\quad\text{at unrefined fugacity}.
\end{aligned}\tag{6.22}$$

The R signed trace is neutral by cancellation of the two ground chiralities, not because the module is empty. Its sector label is retained and a Cartan-refined trace generally distinguishes its weights. The products are the Jacobi triple-product evaluations with the indicated cylinder ground energies; each is also multiplied by eight bosonic transverse factors. Under $S:\tau\mapsto-1/\tau$, $\theta_2,\theta_4$ exchange, $\theta_3$ is fixed, and the theta/eta factors share the weight. Under $T:\tau\mapsto\tau+1$, $\theta_3,\theta_4$ exchange and $\theta_2$ gains $e^{i\pi/4}$. These transformations require the whole spin-structure family before evaluating the trace. The bosonic and measure factor, up to normalization, is $\tau_2^{-4}|\eta|^{-16}d^2\tau/\tau_2^2$: under $S$, the momentum factor gains $|\tau|^8$ and the oscillator factor loses $|\tau|^8$. The fundamental-domain distinction of Chapter 5 still applies. A modularly invariant theory can be tachyonic; a spin sum chosen to cancel a particular numerical value is not automatically modularly admissible.

# 6.3 GSO projection

Lecture locus [1], Section 6.3, pp. 236–237.

For nonreference fermionic occupancy $N_f$, define $P_{\rm NS}=-(-1)^{N_f}$ and $P_{\rm R}=\Gamma_{\rm tr}(-1)^{N_f}$ with a chosen transverse chirality convention. The physical projectors are $(I+P_{\rm NS})/2$ and $(I\pm P_{\rm R})/2$. Since the sign operators square to identity, both choices give idempotents; the two R projectors are complementary. The GSO action on the full BRST carrier includes compatible ghost conventions, or equivalently locality with the supercharge in Section 6.5.4. The displayed matter parity on the physical transverse space should not be used as an arbitrary projector on the entire ghost algebra. At NS ground $P_{\rm NS}=-1$; at the single-fermion excitation it is $+1$. In R the oscillator sign changes the retained ground chirality at odd occupation. This explicit rule retains the multiplicities without counting both chiralities at every level.

The Spin(8) characters are

$$\begin{aligned}
O_8&=(\theta_3^4+\theta_4^4)/(2\eta^4),& V_8&=(\theta_3^4-\theta_4^4)/(2\eta^4),\\
S_8&=(\theta_2^4+\theta_1^4)/(2\eta^4),& C_8&=(\theta_2^4-\theta_1^4)/(2\eta^4).
\end{aligned}\tag{6.23}$$

At the unrefined point $\theta_1(\mathsf Z_{\mathbb R}|\tau)=\mathsf Z_{\mathbb R}$. The formal names retain the two modules even there. For the ordered character labels $(O,V,S,C)$, the modular matrices are

$$S=\frac12\begin{pmatrix}1&1&1&1\\1&1&-1&-1\\1&-1&1&-1\\1&-1&-1&1\end{pmatrix},\qquad
T=e^{-i\pi/3}\operatorname{diag}(1,-1,-1,-1).\tag{6.24}$$

The $S$ transformation exchanges the fourth powers of $\theta_2$ and $\theta_4$ and keeps $\theta_3$; the formal odd block has the consistent fourth-power phase. The $T$ transformation exchanges the NS blocks, negates the R fourth powers and contributes the common eta phase. This derives the rows, retaining the formally odd block before evaluation. The rows of $2S$ have squared length four and are mutually orthogonal. For $u=e_V-e_S$, $v=e_V-e_C$, direct multiplication gives $Su=u$, $Sv=v$, and $Tu,Tv$ have the same unit-modulus phase. IIB has the vacuum character pairing $uu^T$, IIA $uv^T$ (left/right names fixed). A global swap of both spinor labels changes the naming convention, not the relative chirality. The signed mixed sectors are spacetime fermions. Type $\mathsf Z_{\mathbb N}$B instead has identity pairing, and Type $\mathsf Z_{\mathbb N}$A the permutation $M$ exchanging $S$ and $C$ while keeping $O,V$. Both commute with $S$ and $T$, both include $O\bar O$, and neither has the mixed spacetime fermions. This is an explicit modularly invariant tachyonic counterexample.

The Jacobi identity is $\theta_3^4-\theta_4^4-\theta_2^4=\mathsf Z_{\mathbb R}$. Let $a=\theta_3(2\tau)$ and $b=\theta_2(2\tau)$. In the square of the integer Gaussian sum separate variables with the same or opposite parity after changing to their sum and difference. This gives $\theta_3(\tau)^2=a^2+b^2$, $\theta_4(\tau)^2=a^2-b^2$. The two shifted integer sums similarly give $\theta_2(\tau)^2=2ab$. Squaring and subtracting proves the identity. Thus $V_8-S_8=V_8-C_8=\mathsf Z_{\mathbb R}$ as functions at the unrefined point. The proof is analytic for $\Im\tau>\mathsf Z_{\mathbb R}$ where the sums converge absolutely. It does not say $8_v$ is literally the same representation as $8_s$ or $8_c$.

**Proposition 6.2 (trace non-collapse).** A finite sector-labelled state inventory admits a linear evaluation to an unrefined signed trace. If that evaluation has a nontrivial kernel, equality of its values cannot prove equivalence of the labelled inventories. In particular the two Type II torus expressions cannot be identified by their vanishing unrefined value.

*Proof.* On the formal vector space of characters, the independent labels $e_S,e_C$ evaluate to identical functions at unrefined fugacity, so $e_S-e_C$ is in the kernel but is not the null vector in the domain. The independent chirality operator distinguishes them: its ground traces are $8$ and $-8$. The relative chirality in the two tensor products changes the RR representation in Section 6.4.1. Equality after this evaluation is strictly weaker than an isomorphism preserving the group action, BRST grading and field content. $\square$

The corresponding bridge records the evaluation as lossy and describes the lost chirality data. The $V-S$ cancellation retains its witness of paired multiplicities. The local gauge anomaly, modular representation, GSO parity and physical supersymmetry are independent tests; higher-genus sewing and supermoduli still require additional analysis.

# 6.4 Type II superstrings

Lecture locus [1], Section 6.4, pp. 237–25A.

## 6.4.1 Closed-string spectra

Fix the left Ramond ground to be $8_s$. The right ground is $8_c$ in IIA and $8_s$ in IIB. Both NS first levels are $8_v$. These labels refer to the little group Spin(8) at nonzero null momentum. Triality is an outer automorphism of Spin(8) which permutes its vector and spinor representations. A triality transformation is a bridge with an automorphism of the group action, not equality of the three labelled representations with their group action fixed. Figure 6.2 illustrates the three outer nodes of its Dynkin diagram. The decomposition of the tensor products below is a witness of representations, not merely a sum of dimensions.

### 6.4.1.1 Common NS–NS fields and the two fermion sectors

The common NS–NS product has a trace, an antisymmetric part and a symmetric traceless part:

$$8_v\otimes8_v=1\oplus28\oplus35_v.\tag{6.25}$$

For a transverse polarization $E_{ij}$, the actual projections are $\delta_{ij}\operatorname{tr}E/8$, $(E_{ij}-E_{ji})/2$, and $(E_{ij}+E_{ji})/2-\delta_{ij}\operatorname{tr}E/8$. They are pairwise complementary and reconstruct $E$ on summation. The three summands describe the dilaton, antisymmetric two-form and graviton respectively. The last number counts physical helicities, not covariant metric components. For a mixed sector take $u_i\in8_s$ and the gamma-trace map $u\mapsto\sum_i\Gamma^i u_i\in8_c$. Since $u_i=\Gamma_i v/8$ has trace $v$, the map is onto; subtracting this lift gives a gamma-traceless representative in the 56-dimensional kernel. This gives the dilatino and gravitino, and the other mixed sector uses its own Ramond chirality. IIA has opposite-chirality gravitini, IIB same-chirality gravitini. In both cases the mixed sectors contain $2(56+8)=128$ physical fermionic states. Worldsheet oscillator parity is distinct from the spacetime parity of these tensor products. The NS–NS and R–R sectors are spacetime even, the mixed sectors odd.

### 6.4.1.2 The IIA and IIB RR tensors

Antisymmetrized products of transverse Clifford matrices give a basis of the full endomorphism algebra on the transverse sixteen-component Dirac module. Its dimension is $16^2=2^8$, the sum of binomial coefficients of all form ranks. Odd products reverse chirality and even products preserve it. Hodge duality relates complementary ranks on a specified chiral block. Thus

$$\begin{aligned}
8_s\otimes8_c&=8_v\oplus56 &&\text{(IIA)},\\
8_s\otimes8_s&=1\oplus28\oplus35_s &&\text{(IIB)}.
\end{aligned}\tag{6.26}$$

In IIA the independent transverse potentials are a one-form and three-form, of dimensions $8$ and $\binom83=56$. In IIB they are a scalar, a two-form and a four-form of one middle-degree Hodge eigenspace. The transverse star squares to identity on four-forms, and maps each ordered four-element subset to its complement up to orientation. There are $\binom84/2=35$ complementary pairs and one eigenvector for each sign per pair. The opposite chiral square corresponds to the other sign in the chosen orientation. The IIB ten-dimensional five-form field strength is self-dual; counting both eigenspaces would double its physical contribution. Each theory therefore has $64+64=128$ massless bosonic polarizations and 128 fermionic ones. These are nonempty spaces with equal signed-trace contributions, not absent states.

### 6.4.1.3 String-frame equations and IIB self-duality

Write $|F_n|^2=F_{\mu_1\ldots\mu_n}F^{\mu_1\ldots\mu_n}/n!$, $H=dB$ and use the unshifted dilaton $\Phi$. The common string-frame NS–NS two-derivative action is

$$S_{\rm NS}=\frac1{2\kappa_{1A}^2}\int d^A x\sqrt{-G}\,e^{-2\Phi}\left(R+4|\nabla\Phi|^2-\tfrac12|H|^2\right).\tag{6.27}$$

The convention $2\kappa_{1A}^2=(2\pi)^7(\alpha')^4$ keeps the asymptotic string coupling in $\Phi$, rather than in this parameter. For massless IIA take $F_2=dC_1$ and $F_4=dC_3-C_1\wedge H$. In the common overall normalization the additional densities are $-\sqrt{-G}(|F_2|^2+|F_4|^2)/2$ and the integral of $-B\wedge dC_3\wedge dC_3/2$ with the chosen topological orientation. The $F_4$ Bianchi identity is $dF_4=-F_2\wedge H$ for closed $H$ in this convention. Reversing potential or orientation conventions requires transporting the Chern–Simons term as well.

For IIB take

$$\begin{aligned}
F_1&=dC_{\mathsf Z_{\mathbb N}},& F_3&=dC_2-C_{\mathsf Z_{\mathbb N}}H,\\
F_5&=dC_4-\tfrac12 C_2\wedge H+\tfrac12 B\wedge dC_2,\\
dF_5&=H\wedge F_3,& F_5&=*_A F_5.
\end{aligned}\tag{6.28}$$

In the Bianchi calculation $d(C_2\wedge H)=dC_2\wedge H=-H\wedge dC_2$, whereas $d(B\wedge dC_2)=H\wedge dC_2$. The two half contributions add, and $H\wedge H=\mathsf Z_{\Lambda}$ for an odd-degree form over characteristic zero. This shows why replacing the two different exterior products by the same one gives the wrong result. The pseudo-action contains $-\sqrt{-G}(|F_1|^2+|F_3|^2)/2-\sqrt{-G}|F_5|^2/4$ and the topological coupling $-C_4\wedge H\wedge dC_2/2$, within the common overall normalization. Vary before imposing the five-form constraint. In Lorentzian ten dimensions the star on five-forms squares to identity, but a self-dual five-form has a vanishing quadratic contraction because $F_5\wedge F_5=\mathsf Z_{\Lambda}$. Substitution before variation would erase the necessary unconstrained variation. This is a specific non-collapse obligation: vanishing of the action density on the constraint surface does not imply that its derivative transverse to the surface vanishes. The displayed pseudo-action is bosonic and two-derivative; fermionic completion, higher derivative terms and massive IIA extensions are not derived here.

A form witness comprises degree, orientation, normalization, gauge patches, transition functions and the field-strength constraint. If a physical equivalence is asserted between potential and flux descriptions, it is local unless the global cohomology data have also been supplied. Multiplication in the encoded exterior algebra carries the sign $(-1)^{rs}$ for exchanging degrees $r,s$ and therefore preserves both Bianchi calculations exactly by Proposition 6.1.

### 6.4.1.4 Covariant RR bispinors

The closed RR vertex in picture $(-1/2,-1/2)$ carries a bispinor polarization. Its BRST-invariant on-shell content is the field strength. In a convention with $C^{-1}\Gamma_{11}^TC=-\Gamma_{11}$, consider $S_L^TC\Gamma^{\mu_1\ldots\mu_n}S_R$. Multiplying by chirality from the left and moving it past the gamma product gives $\lambda_L= -(-1)^n\lambda_R$ for a nonvanishing bilinear. Thus opposite Weyl eigenvalues in IIA allow even field-strength ranks, and equal eigenvalues in IIB allow odd ranks. The potential rank is one lower, so the rule for potentials is reversed. Hodge relations of complementary ten-dimensional gamma products then remove the redundant rank descriptions. This is not an independent multiplicity of democratic RR potentials.

The stationary matter supercurrents on the two chiral sectors require $\not p\,\mathcal F=\mathsf Z_{\mathrm{Fld}}=\mathcal F\,\not p$ with the chosen right index convention. Under the Clifford–form dictionary, left multiplication has the exterior and contraction parts $p\wedge F+\iota_p F$; right multiplication has their opposite relative sign after the grade factor. Combining the two equations on each independent form gives

$$\begin{aligned}p\wedge F&=\mathsf Z_{\Lambda},& \iota_p F&=\mathsf Z_{\Lambda},\\ dF&=\mathsf Z_{\Lambda},& d*F&=\mathsf Z_{\Lambda}\quad\text{(linear flat theory)}.\end{aligned}\tag{6.29}$$

For the Fourier transformation the factor $i$ is common; closure and co-closure therefore follow in the decoded real-space equations. Locally on a contractible patch, the Poincaré lemma gives $F=dC$. A gauge shift $C\mapsto C+d\Lambda$ has null field-strength difference, with explicit primitive $\Lambda$. On nontrivial topology closed flux need not have a global potential. For example, a sphere with nonzero integrated flux cannot have a globally defined one-form primitive by Stokes' theorem. A complete electric holonomy requires the patching data rather than an arbitrary global representative. The bridge's preservation claim is the curvature and gauge-invariant source phase on its declared domain. The quotient does not identify different quantized cohomology classes.

### 6.4.1.5 Electric and magnetic charges

An $n$-form field strength in ten dimensions has potential rank $n-1$ coupling to an electric worldvolume of that dimension. Its spatial rank is $p=n-2$. The dual field strength has rank $A-n$ and magnetic spatial rank $6-p$. Thus $F_2$ pairs D$\mathsf Z_{\mathbb N}$/D6, $F_4$ pairs D2/D4, $F_3$ pairs D1/D5 and the IIB five-form is of D3 self-dual charge type. The scalar gradient $F_1$ pairs the Euclidean D-instanton with D7. A brane with spatial rank $-1$ is a Euclidean event, not a negative number of ordinary spatial axes. A Hodge dual of the potential itself would give a different rank and is not the magnetic potential. The D8 is associated with the top dual of the Romans mass and D9 with a space-filling source; neither adds an independent propagating flat-space plane-wave polarization to the preceding spectrum.

For an elementary magnetic monopole, cover the linking sphere by northern and southern potentials $A_N=(g_m/4\pi)(1-\cos\theta)d\phi$, $A_S=-(g_m/4\pi)(1+\cos\theta)d\phi$. Their curvatures agree and $\int_{S^2}F=g_m$. On the overlap $A_N-A_S=(g_m/2\pi)d\phi$. The electric phase changes around the equator by $e^{iq_e g_m}$, so the gauge transition is single-valued if $q_e g_m\in2\pi\mathbb Z$. This derivation retains orientation and the winding number. In the higher-form case a change of magnetic Dirac sheet sweeps a linking flux, and the electric coupling $e^{i\mu_p\int C_{p+1}}$ picks up the product of the charges times the intersection number. The geometric flux includes the normalization of the kinetic term. In unshifted string frame use

$$2\kappa_{1A}^2=(2\pi)^7(\alpha')^4,\quad
\mu_p=(2\pi)^{-p}(\alpha')^{-(p+1)/2},\quad T_p=\frac{\mu_p}{g_s}.\tag{6.30}$$

The elementary dual-brane flux is $2\kappa_{1A}^2\mu_{6-p}$, and hence

$$2\kappa_{1A}^2\mu_p\mu_{6-p}=2\pi.\tag{6.4}$$

The $\alpha'$ exponent is $4-(p+1)/2-(7-p)/2=\mathsf Z_{\mathbb R}$ and the $2\pi$ exponent is $7-p-(6-p)=1$. Transport both the coupling and the canonically normalized kinetic form if another charge convention is used. The arithmetic is rational and exact even for a negative power of a dimensional scale; no numeral address is a physical charge. An opposite orientation gives a negative charge with positive tension. Two opposite elementary charges sum to the neutral scalar, but their branes are not absent. Flux quantization is a statement about single-valued holonomy, not about recurrence or confidence in a measured charge.

## 6.4.2 D-branes and open superstrings

### 6.4.2.1 Gluing, boundary states and the annulus

On a real boundary let $R=P_N-P_D$ for orthogonal tangent/normal projectors, with the Lorentzian time included in the tangent for the ordinary timelike branes. In the upper-half-plane frame $j=R\bar j$ and $\psi=\eta R\bar\psi$ for $\eta=\pm1$. Orthogonality gives $T=\bar T$, $G=\eta\bar G$. For a strip with distinct endpoint conditions, doubling the spinor around its doubled period multiplies the two endpoint signs and reflections (and uses the chosen spin lift). Thus an NS or R label is determined by the monodromy, not by an individual boundary sign. The closed circular channel includes the rotation phase; a consistent convention is

$$\begin{aligned}
(\alpha_n+R\bar\alpha_{-n})|B,\eta\rangle&=\mathsf Z_V,\\
(\psi_r+i\eta R\bar\psi_{-r})|B,\eta\rangle&=\mathsf Z_V,\\
(L_n-\bar L_{-n})|B,\eta\rangle&=\mathsf Z_V,\\
(G_r-i\eta\bar G_{-r})|B,\eta\rangle&=\mathsf Z_V .
\end{aligned}\tag{6.31}$$

The factor $i$ is not a new spin sector: the product of the boson and fermion gluing and the mode reversal in the stress tensor give precisely the stress and supercurrent constraints. In a graded tensor product the two odd copies anticommute. For positive modes the fermionic constraints have coherent solution with exponential $\exp[-i\eta\sum_{r>\mathsf Z_{\mathbb N}}\psi_{-r}\cdot R\bar\psi_{-r}]$. Commuting $\psi_r$ through the even bilinear leaves $-i\eta R\bar\psi_{-r}$; higher commutators vanish. The barred constraint follows with the exchanged odd signs. The bosonic coherent factor is $\exp[-\sum_{n>\mathsf Z_{\mathbb N}}\alpha_{-n}\cdot R\bar\alpha_{-n}/n]$. These solve the nonreference modes, not the R stationary Clifford constraint. The latter is a finite spinor gluing problem with orientation and GSO data. A full boundary state also contains the ghosts, momentum/position support and normalization. Its overlap is defined as a disk one-point functional or regulated closed-cylinder amplitude; it is not in general a normalizable vector of the flat Fock Hilbert space.

The annulus bridge of Chapter 5 exchanges the propagation and periodic directions and transforms the integration density. In the present theory it must also transform the spin structures, their GSO phases and boundary signs. A brane has positive NS–NS tension and an RR orientation; an antibrane has the same tension and reversed RR coupling. Canonically normalized massless closed fields give matching magnitudes for BPS sources after the dilaton factors are transported, not literal equality of the raw string-frame $T_p$ and $\mu_p$. A sum of a brane and antibrane has twice the tension and neutral net RR charge but retains two distinct boundary objects and their open endpoint sectors. This explicit distinction is the physical example of the contract's non-collapse principle.

### 6.4.2.2 Parallel charged branes and the BPS test

For equal brane orientations the NS vacuum is projected out. The first excitation $\psi^i_{-1/2}$ gives a worldvolume gauge vector plus transverse scalars; the R ground supplies worldvolume fermions. At separation $Y$ the projected ground multiplet receives $Y^2/(4\pi^2\alpha'^2)$ in the mass squared, from the classical string tension times the separation. Coincident $N$ branes have oriented Chan–Paton factors in the adjoint of $U(N)$; a generic diagonal separation leaves the corresponding diagonal gauge subgroup. The orientation labels specify the ordered endpoint matrix, not an unsigned multiplicity.

For $d_\parallel=p+1$ continuous tangent coordinates the annulus density per oriented sector in the conventions of Chapter 5 is, up to a common volume and normalization,

$$\frac{dt}{2t}(8\pi^2\alpha't)^{-d_\parallel/2}
\exp[-tY^2/(2\pi\alpha')]\,\frac{V_8(it)-S_8(it)}{\eta(it)^8}.\tag{6.32}$$

The open signed character vanishes pointwise by Jacobi's identity in the common spin sum. An unsigned physical trace would not vanish. The closed long cylinder has attractive NS–NS exchange and repulsive like-charge RR exchange, with equal normalized magnitudes. Equality of the regulated signed expression uses the same measure, cutoff and continuation for its terms. It does not authorize subtracting two separately divergent integrals with different prescriptions. In the flat parallel BPS example the cancellation is at every positive modulus, not merely at leading large separation.

If the endpoints differ in $\nu$ ND directions, a changed transverse boson goes from integer to half-integral modes, shifting the cylinder energy by $1/16$ ($-1/24$ to $+1/48$). An NS fermion goes from half-integral to integer and shifts by $1/16$ ($-1/48$ to $+1/24$). A changed R fermion instead shifts oppositely to the boson. Thus

$$a_{\rm NS}(\nu)=\frac12-\frac\nu8,\qquad a_{\rm R}(\nu)=\mathsf Z_{\mathbb R}.\tag{6.33}$$

The calculation does not set the changed NS fermion ground degeneracy to one: each periodic real fermion contributes to the corresponding Clifford module. For $\nu=4$ the unshifted NS ground is massless at zero stretch and aligned nested branes with compatible signs preserve common supersymmetry. For arbitrary angles, fluxes and boundary orientations the spin lift, not this intercept alone, tests supersymmetry. The NS spectrum and the brane–antibrane spectrum below are not the same witness merely because one can choose a separation giving an equal mass.

### 6.4.2.3 D3-branes and four-dimensional N = 4 Yang–Mills

The massless adjoint multiplet on $N$ parallel D3-branes contains two vector helicities, six real scalars, and four Weyl fermions in four dimensions. Its sixteen real supercharges and Spin(6) $\simeq SU(4)$ R-symmetry arise from ten-dimensional $\mathcal N=1$ super Yang–Mills reduction. The transverse six is the antisymmetric rank-two representation of $SU(4)$, and the fermions transform in the fundamental or its conjugate according to chirality. The corresponding Dynkin diagrams are shown in Figure 6.4. In a Hermitian gauge convention with $D_M=\partial_M-i[A_M,\cdot]$ and fields independent of the six reduced directions, $F_{\mu i}=D_\mu\phi_i$, $F_{ij}=-i[\phi_i,\phi_j]$. Hence reduction of the kinetic term gives the scalar kinetic energy and a positive static commutator-square potential: for Hermitian matrices $-[\phi_i,\phi_j]^2$ has nonnegative trace. Reduction of the ten-dimensional fermionic Dirac term gives both the four-dimensional kinetic and the Yukawa coupling involving $[\phi_i,\lambda]$. The trace part decouples because its commutators vanish. For a diagonal scalar background $\phi_i=\operatorname{diag}(y_i^{(a)}/(2\pi\alpha'))$, the squared mass of an off-diagonal fluctuation is $\sum_i(y_i^{(a)}-y_i^{(b)})^2/(2\pi\alpha')^2$. This reconstructs the open stretch law and its endpoint labels. Equal brane positions are an enhanced gauge-symmetry locus, not a singular absence of endpoint objects.

Expand the D3 DBI kinetic term. Using $T_3=(2\pi)^{-3}\alpha'^{-2}/g_s$, its coefficient is $T_3(2\pi\alpha')^2/4=1/(8\pi g_s)$. For $S_{\rm YM}=-\int\operatorname{Tr}F^2/(2g_{\rm YM}^2)$ and $\operatorname{Tr}(T^a T^b)=\delta^{ab}/2$ this gives

$$g_{\rm YM}^2=4\pi g_s.\tag{6.34}$$

The trace convention is indispensable. The witness bridge to the field theory is low-energy, discarding massive string modes and higher-derivative terms at $\alpha'E^2\ll1$. Decoupling bulk gravity is an additional limit; finite-scale open-string theory is not exactly pure Yang–Mills. The field theory is a useful consistent limiting observable but not an invertible map reconstructing the full string tower.

### 6.4.2.4 Brane–antibrane sectors and lower-brane charge

Relative RR orientation reverses the open GSO sign in off-diagonal brane–antibrane sectors while preserving the ordinary projection on the diagonal sectors. The conjugate off-diagonal NS ground fields form a complex tachyon of relative $U(1)$ charge. Its mass squared is

$$M_T^2=\frac{Y^2}{4\pi^2\alpha'^2}-\frac1{2\alpha'},\qquad
M_T^2<\mathsf Z_{\mathbb R}\ \Longleftrightarrow\ Y<\pi\sqrt{2\alpha'}\quad(Y\ge \mathsf Z_{\mathbb R}).\tag{6.35}$$

At large separation the sign reversal makes RR and NS–NS long-range contributions attractive rather than canceling. At small separation the tachyon denotes an instability of the initial configuration, not a proof of a particular dynamical endpoint. A schematic complex effective potential may have a circle of minima with the phase gauged. This picture is not an exact worldsheet potential. For a winding-$w$ tachyon vortex, finite covariant gradient energy at large radius requires $\int(F_a-F_{\bar b})=2\pi w$. The Wess–Zumino source difference contains $\mu_p(2\pi\alpha')C_{p-1}\wedge(F_a-F_{\bar b})$. Integrating the flux gives

$$\mu_p(2\pi\alpha')(2\pi w)=w\mu_{p-2}.\tag{6.36}$$

Thus the codimension-two defect carries the charge of $w$ D$(p-2)$ branes (with signed orientation). This calculation is protected charge bookkeeping, not a derivation of the vortex profile, condensation rate or exact potential [12]. Figures 6.5 and 6.6 retain the schematic effective potential and vortex data. The neutral total charge of the initial pair does not imply a trivial spectrum; decay to a no-brane state in a homogeneous case requires the actual condensation dynamics. Stable isolated non-BPS branes, orientifold projections and quotient constructions have distinct global and charge constraints.

**Proposition 6.3 (charge bridge).** A flux-preserving oriented gauge bridge with the same kinetic normalization preserves the elementary electric holonomy quantization and the charge induced by a relative vortex.

*Proof.* On closed linking cycles the difference of curvatures which is exact integrates to zero by Stokes. The patching phases fix the integral intersection number. Substitution into the electric phase leaves $e^{iq_eg_m}$ unchanged. For a vortex the oriented relative flux integral is $2\pi w$ in the same units; multiplying by the Wess–Zumino coefficient gives (6.36). Orientation reversal changes the signed flux and corresponding charge. Neither equality establishes equivalence of the boundary spectra without an independent boundary-state and open-channel comparison. $\square$

# 6.5 Bosonization and picture charge

Lecture locus [1], Section 6.5, pp. 25A–272.

## 6.5.1 Fermion pairs and spin fields

After target continuation group ten real fermions into five complex systems $\psi_I^\pm$. Introduce scalars $H_I$ with $H_I(z)H_J(w)\sim-\delta_{IJ}\log t$. Use cocycles $K_I^\pm$ to enforce anticommutation between different systems:

$$\psi_I^\pm=K_I^\pm:e^{\pm iH_I}:,\qquad S_s=K_s:e^{is\cdot H}:,\quad s_I=\pm\tfrac12.\tag{6.37}$$

Two scalar exponentials carry local factor $t^{q\cdot q'}$ for charges $q,q'$. The conjugate pair has factor $t^{-1}$ and its first regular coefficient is $i\partial H_I$ in the convention $:\psi_I^+\psi_I^-:$. Equal charges have factor $t$, and independent pairs have no scalar singularity but require the cocycle sign. The stress tensor of each complex pair has central charge one, agreeing with that of its scalar. The spin field has weight $s^2/2=5/8$ and OPE with $\psi_I^\pm$ has power $\pm s_I$, hence monodromy minus. The five binary sign choices give 32 covariant spin weights; their sign product records chirality. This finite description is an explicit signed rational witness, not five real-space coordinate axes. Clifford stationary modes raise or lower one spin weight with the appropriate cocycle signs. For a transverse four-pair representation the two chiral modules each have eight weights. The bosonized local Ramond spin field implements the periodic cylinder sector by the plane monodromy in Figure 6.1.

An equality of products in the bosonized and fermionic representations needs compatible cocycles and the correct spin sector, not just a match of central charge. On a nontrivial surface the bosonized charge lattice, spin structure and global phases must be transported too. The inverse map on a charge character is not necessarily an inverse on the complete local operator algebra; the witness preserves the specified product, module and pairing to the extent established.

## 6.5.2 Bosonizing the commuting superghosts

Use the odd pair $(\eta,\xi)$ of weights $(1,\mathsf Z_{\mathbb Z})$ with $\eta(z)\xi(w)\sim1/t$, and a scalar $\varphi(z)\varphi(w)\sim-\log t$. In compatible cocycle conventions

$$T_\varphi=-\tfrac12:(\partial\varphi)^2:-\partial^2\varphi,
\qquad \beta=e^{-\varphi}\partial\xi,\quad \gamma=\eta e^\varphi.\tag{6.38}$$

The factors are arranged so the two ghosts are even. In $\beta(z)\gamma(w)$ the scalar factor is $t$, and the odd derivative pair gives $-1/t^2$. Reversing order gives $+1/t$. The weight of $e^{q\varphi}$ is

$$h(q)=-\frac{q(q+2)}2,\qquad h(-1)=\frac12,\quad h(-\tfrac12)=\frac38.\tag{6.39}$$

The double pole from the quadratic term in $T_\varphi$ gives $-q^2/2$; the background charge term gives $-q$. Thus $e^\varphi$ has weight $-3/2$, and adding the weights of $\eta,\partial\xi$ recovers $\gamma,\beta$ weights $-1/2,3/2$. The scalar's central term has $1/(2t^4)$ from its quadratic part and $6/t^4$ from $\partial^2\varphi$ paired with itself, giving $c_\varphi=13$. The odd first-order system has $c_{\eta\xi}=-2$, so their combined charge is 11 as in Section 6.1.3. This calculation checks a bosonization bridge beyond the leading ghost OPE.

A chiral sphere correlation of pure exponential insertions needs total scalar exponent $-2$ in this background-charge convention. This follows from the scalar stationary integration in the presence of background curvature, or the cubic term $+2/t^3$ in $T_\varphi(z)(-\partial\varphi(w))$. In the small-space pairing one may normalize $\langle c\partial c\,\partial^2c\,e^{-2\varphi}/2\rangle$ with the chosen odd orientation. In the large space also saturate the reference $\xi$ mode. The full picture charge is $P(e^{q\varphi})=q$, $P(\xi)=1$, $P(\eta)=-1$, hence $P(\beta)=P(\gamma)=\mathsf Z_{\mathbb Z}$. This makes the bare exponent $q$ a distinct field of the witness, not generally the total picture of an arbitrary composite. Ghost number is an independent grading with opposite $\eta$ and $\xi$ degrees. The small-space ghost vacuum, picture vacuum and matter Ramond ground are likewise distinct objects.

## 6.5.3 The two state spaces and picture changing

Let $\eta_{\mathsf Z_{\mathbb N}}=\oint dz\,\eta(z)/(2\pi i)$ and $\xi_{\mathsf Z_{\mathbb N}}=\oint dz\,\xi(z)/(2\pi iz)$. Their anticommutator is identity. The small space is $\mathcal H_S=\ker\eta_{\mathsf Z_{\mathbb N}}$ inside the large space $\mathcal H_L$. Every large vector has the decomposition

$$\Psi=\eta_{\mathsf Z_{\mathbb N}}\xi_{\mathsf Z_{\mathbb N}}\Psi+\xi_{\mathsf Z_{\mathbb N}}\eta_{\mathsf Z_{\mathbb N}}\Psi,
\quad \eta_{\mathsf Z_{\mathbb N}}^2=\xi_{\mathsf Z_{\mathbb N}}^2=\mathsf Z_{\mathrm{Op}},\quad\{\eta_{\mathsf Z_{\mathbb N}},\xi_{\mathsf Z_{\mathbb N}}\}=I.\tag{6.40}$$

Both $\eta_{\mathsf Z_{\mathbb N}}\xi_{\mathsf Z_{\mathbb N}}\Psi$ and $\eta_{\mathsf Z_{\mathbb N}}\Psi$ are small, and uniqueness follows by applying $\eta_{\mathsf Z_{\mathbb N}}$ and the first projector. The operator $Q$ anticommutes with $\eta_{\mathsf Z_{\mathbb N}}$, so the small space is a BRST subcomplex. The $\eta_{\mathsf Z_{\mathbb N}}$ differential is contractible on the large space via $\xi_{\mathsf Z_{\mathbb N}}$ but this is not a contraction inside the small space. In the formal large-space local operator algebra a BRST homotopy $P_{\rm hom}$ is proportional to $c\xi\partial\xi e^{-2\varphi}$, with sign fixed by $\{Q,P_{\rm hom}\}=I$ and compatible normal products [7,8]. Its $\xi$ dependence is why a small-space cocycle need not have an admissible primitive. The local statement is also distinct from an operator statement on a restricted zero-mode complex with coincident products.

Define the picture raising operator $\mathcal X=\{Q,\xi\}$ and lowering $\mathcal Y=[\eta_{\mathsf Z_{\mathbb N}},P_{\rm hom}]_{\rm gr}$ (proportional to $c\partial\xi e^{-2\varphi}$). Graded Jacobi and the identity above give

$$[Q,\mathcal X]=[\eta_{\mathsf Z_{\mathbb N}},\mathcal X]=[Q,\mathcal Y]=[\eta_{\mathsf Z_{\mathbb N}},\mathcal Y]=\mathsf Z_{\mathrm{Op}}.\tag{6.41}$$

For $\mathcal X$, $[Q,\{Q,\xi\}]=[Q^2,\xi]=\mathsf Z_{\mathrm{Op}}$ and commuting with $\eta_{\mathsf Z_{\mathbb N}}$ leaves $-[Q,\{\eta_{\mathsf Z_{\mathbb N}},\xi\}]=\mathsf Z_{\mathrm{Op}}$. For $\mathcal Y$, use $\eta_{\mathsf Z_{\mathbb N}}^2=\mathsf Z_{\mathrm{Op}}$ and the local homotopy equation. The two operators have pictures $+1$ and $-1$. Compatible regularized separated products can give the identity modulo BRST, but that does not prove the zero-mode maps literal inverses on every relative or semirelative carrier. The Ramond commuting reference pair admits different Fock presentations; contact terms and constraints may restrict their domains. At generic nonzero momentum the usual physical cohomologies in alternative pictures are equivalent [7,8]; closed semirelative RR cohomology at neutral momentum gives actual picture dependence [11]. A picture-changing witness must specify the source and target complexes, momentum, admissible primitives, map, proof of its induced kernel and image, and the pairing or observable being transported.

**Proposition 6.4 (admissible picture equivalence).** Suppose $Q_A,Q_B$ are nilpotent on declared graded carriers, and picture maps $X:A\to B$, $Y:B\to A$ commute with their differentials and preserve the additional restrictions. If there are degree-minus-one maps $h_A,h_B$ on those carriers with

$$YX-I_A=Q_Ah_A+h_AQ_A,\qquad XY-I_B=Q_Bh_B+h_BQ_B,\tag{6.42}$$

then they induce inverse cohomology maps. If the pairing is also preserved, the corresponding sewn physical states have the same pairing.

*Proof.* Apply the first relation to a closed $a$. The difference $YXa-a=Q_Ah_Aa$ is exact on $A$; similarly for closed $b$. Commuting with the differential transports exact states to exact states, so these maps descend to the quotients, where their compositions are identity. The pairing claim requires the separate hypothesis and the induced nondegenerate physical pairings. A primitive available only in $\mathcal H_L$ does not satisfy this proposition on $\mathcal H_S$. $\square$

For a massless NS chiral vertex in picture $-1$ take $c e^{-\varphi}\epsilon\cdot\psi\,e^{ipX_L}$. The total weight is $-1+1/2+1/2=\mathsf Z_{\mathbb R}$ on shell. With $k=\sqrt{\alpha'/2}\,p$, the $G_m$ product with the matter part has double pole $k\cdot\epsilon$ and simple pole $\epsilon\cdot j+(k\cdot\psi)(\epsilon\cdot\psi)$ times the plane wave in the chosen order. The first simple contribution comes from the fermionic contraction and the second from the current contracting the exponential; the double pole comes from both. Multiplication by $e^\varphi(z)e^{-\varphi}(w)\sim t$ converts the double pole into a BRST residue and the simple pole into the picture-raised matter component

$$\big[\epsilon\cdot j+(k\cdot\psi)(\epsilon\cdot\psi)\big]e^{ipX_L}.\tag{6.43}$$

Transversality removes the double pole. The full unintegrated vertex includes further ghost terms; the expression above is its matter component, not the complete $Q$ cocycle. The R ground $c e^{-\varphi/2}S_s e^{ipX_L}$ has weight $-1+3/8+5/8=\mathsf Z_{\mathbb R}$ at null momentum. Its BRST residue imposes the Dirac equation; the fractional $G_m$ branch combines with the superghost exponent to give the correct integral contour. The two closure tests are different even though both total weights vanish.

For a sphere, total picture is $-2$ in each chiral copy; on a disk the doubled total is $-2$. Three NS boundary vertices may use pictures $(-1,-1,\mathsf Z_{\mathbb Z})$; one RR bulk insertion and one NS boundary insertion may use $(-1/2,-1/2;-1)$. The three $c$ Killing modes are a different ghost saturation requirement. Moving a local picture changer gives $\partial\mathcal X=\{Q,\partial\xi\}$, where $\partial\xi$ is small. For integrated amplitudes this identity produces total derivatives, including boundaries of moduli space. Singular collisions, spurious poles and transitions between local supermoduli slices must be included [A]. There is no proof of global amplitude independence from the local equation alone. Chapter 5's amplitude bridge applies only after the requisite integration chains and boundary contributions are matched.

## 6.5.4 GSO as locality with the supercharge

For a bosonized matter charge $q$ and bare scalar exponent $p_\varphi$, the OPE with $e^{-\varphi/2}S_s$ has fractional power modulo integer derivative contributions

$$\rho=s\cdot q+\frac{p_\varphi}{2}\pmod{\mathbb Z}.\tag{6.44}$$

Cocycles can supply graded exchange signs but do not erase a fractional monodromy. The NS vacuum in picture $-1$ has power $-1/2$ and fails locality; the vector excitation with $q=\pm e_I$ gives powers $\mathsf Z_{\mathbb Z},-1$ and passes. For an R spin field of the same form as (6.37) at picture $-1/2$, let $d$ be the number of sign differences from $s$. Then $s\cdot q=(5-2d)/4$, so the full power is $1-d/2$. It is integral precisely for even $d$, giving the selected chirality. Excitations change matter charges and preserve the correlated oscillator GSO condition when the net monodromy is integral. This gives an independent route to the projection and explains the ghost-picture contribution to locality. Encoded rational arithmetic tests the reference remainder of the power modulo the integer lattice. No approximate angle tolerance is needed for these half-integral weights. The picture and BRST maps must preserve this admissible local sector, including the exchange signs and ghost grading.

## 6.5.5 Spacetime supercharges and boundary supersymmetry

The current $e^{-\varphi/2}S_s$ has weight $3/8+5/8=1$. Its contour defines a spacetime odd supercharge. In the product of equal-chirality spin fields the vector channel has power $h_\psi-2h_S=1/2-A/8=-3/4$. The two scalar exponents give $t^{-1/4}$, so the vector appears in a simple pole as $\psi^\mu e^{-\varphi}$ with its gamma coefficient. Picture changing the integrated current gives $j^\mu$ up to normalization. Thus on the appropriate physical carrier the anticommutator gives the target translation with its spinor matrix. Opposite-chirality fields in the same chiral copy have half-integral total powers and cannot be chosen simultaneously as mutually local chiral supercharges. IIA instead uses opposite chiralities on the two independent copies, with the graded tensor-product convention. The perturbative flat vacuum anticommutator contains translations; brane backgrounds have additional charge sectors not derived by equating a vacuum trace to zero.

For a flat D$p$ brane, let $M_p$ be the lift in spinor indices of the target reflection. In compatible charge-conjugation conventions its bilinear relation is $M_p\Gamma^\mu C^{-1}M_p^T=R^\mu{}_{\nu}\Gamma^\nu C^{-1}$. This follows by applying the known vector gluing to the supercharge OPE residue. In usual flat spin frames the lift involves the product along the worldvolume $\Gamma^{\rm time\ldots p}$ with the phases and chirality factors appropriate to the convention. Its chirality parity is $(-1)^{p+1}$. It can relate opposite chiral modules for even $p$ in IIA and equal chiral modules for odd $p$ in IIB. A preserved combination obeys a relation between the left and right spinor parameters. With one brane, the invertible lift fixes one of the two independent sixteen-component parameters in terms of the other; sixteen of the 32 real charges survive. Reversing its orientation negates the relation. A parallel brane and antibrane cannot have a nonzero common solution.

For two branes eliminate the right parameter using the first gluing. The other condition is

$$M_p^{-1}M_q\epsilon=\epsilon\quad\text{with the relative RR signs included}.\tag{6.45}$$

For aligned nested branes with four relative ND directions the lift on the relevant module is a signed product $J=\Gamma^1\Gamma^2\Gamma^3\Gamma^4$ of orthogonal spacelike matrices in that subspace. $J^2=(-1)^6I=I$. A product of one gamma among these four and one orthogonal to all four preserves chirality and conjugates $J$ to $-J$. Therefore the two eigenspaces have equal dimension, and the common compatible supersymmetries number eight. The actual relative spin lift is needed for general angles, fluxes and orientations. A dimension difference divisible by four in the simple nested configuration is not a universal criterion. The spinor projector check and the NS intercept check (6.33) are independent, although the aligned four-ND example passes both.

# 6.6 Effective ten-dimensional superstring theories

Lecture locus [1], Section 6.6, pp. 272–273.

The following is a reference survey, not a coverage claim that every worldsheet has been constructed in this book. The familiar five supersymmetric perturbative strings in ten flat dimensions differ by their spin-sector organization, projection, gauge degrees of freedom and chirality. Their low-energy descriptions are effective two-derivative theories with independent loop and derivative corrections.

| Reference theory (IIA/IIB treated in detail) | Perturbative worldsheet and branes | Low-energy spectrum and gauge structure |
|---|---|---|
| IIA | Oriented closed string; even-$p$ charged D-branes | Nonchiral IIA supergravity, 32 real supercharges |
| IIB | Oriented closed string; odd-$p$ charged D-branes | Chiral IIB supergravity with self-dual five-form, 32 real supercharges |
| Type I | Unoriented closed and open strings | Ten-dimensional $\mathcal N=1$ supergravity and $\mathfrak{so}(32)$ Yang–Mills, 16 charges |
| Heterotic Spin(32)/$\mathbb Z_2$ | Oriented closed string, asymmetric chiral matter | $\mathcal N=1$ supergravity and $\mathfrak{so}(32)$ gauge algebra, 16 charges |
| Heterotic $E_8\times E_8$ | Oriented closed string, asymmetric chiral matter | $\mathcal N=1$ supergravity and $\mathfrak e_8\oplus\mathfrak e_8$ gauge algebra, 16 charges |

Type I combines the orientation quotient with the open sector necessary for tadpole cancellation. In its standard ten-dimensional flat construction the O9 source has negative RR charge canceled by 32 elementary D9 charges. The tadpole condition is a global source equation, not the same as the local worldsheet central-charge condition. The heterotic construction instead combines a supersymmetric chiral half with a bosonic half, where sixteen additional bosonic central-charge units are supplied by a positive even self-dual gauge lattice. The two ten-dimensional choices of lattice give the Spin(32)/$\mathbb Z_2$ and $E_8\times E_8$ gauge possibilities; the common SO(32) shorthand for the algebra does not by itself specify the global gauge group or charge lattice. Its perturbative worldsheet has closed strings; this does not rule out nonperturbative solitons. These named flat ten-dimensional theories are not a classification of all consistent compactifications or all noncritical strings.

The Type I and Spin(32)/$\mathbb Z_2$ heterotic descriptions are related by strong–weak duality, with $g_I=1/g_H$ in matching asymptotic conventions. The mass, tension and charge data are compared after frame and scale transformations, not by equating raw string-frame coefficients. Circle T-duality interchanges IIA and IIB by exchanging momentum and winding and reflecting one chiral sector, flipping its Ramond chirality. Chapter 7 will construct the bridge on the compactified spectrum, coupling and brane boundary data. A weak-coupling calculation in one description is not in itself proof of all nonperturbative claims. The witness records the tested observable and status of the correspondence.

### 6.6.1 Heterotic internal lattice and Type I transverse-channel test

For the heterotic reference construction, combine a left bosonic matter system of ten noncompact scalars and sixteen compact chiral bosons with the right ten-dimensional RNS matter system. The local central charges are $26$ on the left and $15$ on the right, canceled by the corresponding ghosts. On the left internal Euclidean lattice define $D_n=\{v\in\mathbb Z^n:\sum_i v_i\in2\mathbb Z\}$ and $s_n=(1/2,\ldots,1/2)$. For $n=8,16$, the union $D_n^+=D_n\cup(D_n+s_n)$ is a lattice because $2s_n\in D_n$. For $v\in D_n$, $v^2$ is even, $2v\cdot s_n=\sum_i v_i$ is even and $s_n^2=n/4$ is even. Thus both cosets have even squared norms. Polarization gives integral inner products. The volume of $D_n$ is two and the index-two extension has volume one; integral and unimodular imply self-dual. The two rank-sixteen examples are $D_{16}^+$ and $D_8^+\oplus D_8^+$ (the latter is the $E_8\oplus E_8$ lattice). The norm-two vectors in $D_{16}^+$ are the $4\binom{16}{2}=47A$ roots of $D_{16}$; its shifted coset has minimum norm four. In each $D_8^+$, there are $4\binom82=112$ integer roots and 128 even-parity half-integer roots. These give 23A roots and, with eight Cartan currents, 248 currents per $E_8$. Adding sixteen Cartan currents to the first lattice gives 496 currents in either rank-sixteen case.

With $\Theta_\Lambda(\tau)=\sum_{v\in\Lambda}e^{\pi i\tau v^2}$, evenness gives $\Theta_\Lambda(\tau+1)=\Theta_\Lambda(\tau)$, and Poisson summation gives $\Theta_\Lambda(-1/\tau)=(-i\tau)^8\Theta_\Lambda(\tau)$ for these rank-sixteen self-dual lattices. Dividing by $\eta^{16}$ cancels the $S$ weight and gives the $T$ phase $e^{-4\pi i/3}$. The remaining lightcone bosonic oscillators contribute $\eta^{-8}$ with $T$ phase $e^{-2\pi i/3}$; together the left factor is $T$ invariant. The right lightcone factor $(V_8-S_8)/\eta^8$ is likewise invariant under $T$ by (6.24), and its $S$ weight is canceled by the noncompact momentum Gaussian in the full measure. This is an explicit internal-lattice and torus modular check for the heterotic reference. It does not supply all heterotic vertex cocycles, anomaly descent or interacting amplitudes.

For Type I, tree-channel factorization of the RR ten-form tadpole requires the boundary and crosscap charge sum to vanish. In units of one D9 charge, use the conventional O9-minus crosscap normalization $-32$ [7]. An annulus with two boundaries contributes a coefficient proportional to $N^2$, a Klein bottle with two crosscaps to $32^2$, and the Möbius strip interference to $-64N$. The relative factors follow by expanding the square of the total massless source, with two mixed contractions. With all three expressed in the same transverse-channel regulator and normalization, their RR source coefficient is therefore $(N-32)^2$. Cancellation requires $N=32$, with the orthogonal Chan–Paton projection giving $\mathfrak{so}(32)$. The crosscap normalization and orientifold projection are inherited inputs here, not derived from the witness postulates or from the square itself. This is a massless tadpole factorization calculation, not the complete direct-channel oscillator partition functions or a proof of Type I consistency at every genus.

# 6.7 Independent calculations of the local and global conditions

The following derivations establish independent checks rather than relying on a single numerical trace. They are carried on the declared analytic or finite-dimensional carrier before performing the encoded arithmetic.

## 6.7.1 Local supersymmetry of the free action

Let $A=\sqrt{\alpha'/2}$ and take a local odd parameter $\epsilon(z,\bar z)$. The even variations including the parameter are $\delta X=-iA\epsilon\psi$, $\delta\psi=iA^{-1}\epsilon\partial X$, $\delta\bar\psi=\mathsf Z_{\mathrm{Fld}}$. For a compactly supported variation (or a compatible boundary condition) the bosonic kinetic variation is obtained by integrating the two identical terms into the derivative $\bar\partial(\epsilon\psi)$. The odd kinetic variation uses the graded exchange and integration by parts. Explicitly,

$$\begin{aligned}
\delta S_X&=-\frac{i}{\pi A}\int d^2z\,\partial X\cdot[(\bar\partial\epsilon)\psi+\epsilon\bar\partial\psi],\\
\delta S_\psi&=\frac{i}{\pi A}\int d^2z\,\epsilon\partial X\cdot\bar\partial\psi,\\
\delta S_m&=-\frac1\pi\int d^2z\,(\bar\partial\epsilon)G_m.
\end{aligned}\tag{6.46}$$

Here $2A/\alpha'=A^{-1}$, and $G_m=(i/A)\partial X\cdot\psi$. To see the odd sign in the second line, write the variation as $(\delta\psi)\bar\partial\psi+\psi\bar\partial(\delta\psi)$, integrate the latter by parts and anticommute the two odd factors. Both terms then agree. For holomorphic $\epsilon$ the bulk variation vanishes; the omitted boundary term must vanish or be matched on the actual integration domain. The antiholomorphic variation gives the opposite current. A passive even coordinate variation of a weight-half primary is $-v\partial\psi-\tfrac12(\partial v)\psi$; reversing to the active contour convention reverses both signs. This Noether calculation verifies the local symmetry without identifying the parameter with the commuting supersymmetry ghost.

An independent Ramond ground-weight calculation comes from the two-point kernel on the plane in the Ramond vacuum pairing. Sum the positive integer fermion modes and add the half contribution of the symmetric reference pairing. This gives

$$F_R(z,w)=\frac{z+w}{2\sqrt{zw}(z-w)}
=\frac1t+\frac{t}{8w^2}+O(t^2).\tag{6.47}$$

For the expansion set $z=w+t$, factor $1/t$ and expand $(1+t/(2w))(1+t/w)^{-1/2}$; the linear term cancels and the quadratic term is $t^2/(8w^2)$. Differentiate the subtracted kernel in $w$ at fixed $z$ and then take coincidence. Its finite part is $-1/(8w^2)$, so $-:\psi\partial\psi:/2$ has expectation $1/(16w^2)$ per real fermion. This independently obtains $D/16$ for the ground weight from the plane normal ordering, and agrees with the common-subtraction cylinder calculation in (6.19). Without the reference-mode pairing the kernel would fail this test.

## 6.7.2 Ghost vacua, dual pictures and the stationary choice

The superghost picture vacuum $|p\rangle_{\beta\gamma}$ corresponds to $e^{p\varphi}$ with no $\xi_{\mathsf Z_{\mathbb N}}$ dependence and the specified $\eta\xi$ oscillator vacuum. Its leading products are $\beta(z)e^{p\varphi}(\mathsf Z_{\mathbb R})\sim z^p e^{(p-1)\varphi}\partial\xi$ and $\gamma(z)e^{p\varphi}(\mathsf Z_{\mathbb R})\sim z^{-p}e^{(p+1)\varphi}\eta$. Compare with $\beta_rz^{-r-3/2}$ and $\gamma_rz^{-r+1/2}$. Terms with powers lower than the leading regular power must annihilate. Hence the conditions are

$$\beta_r|p\rangle=\mathsf Z_V\quad(r\ge -p-1/2),\qquad
\gamma_r|p\rangle=\mathsf Z_V\quad(r\ge p+3/2).\tag{6.48}$$

The compatible mode lattice is essential. For picture $-1$ both bounds are $1/2$. For R picture $-1/2$ the bounds are $(\mathsf Z_{\mathbb Z},1)$ and for R picture $-3/2$ they are $(1,\mathsf Z_{\mathbb Z})$. In the first Ramond representation the reference $\beta$ annihilates, $\gamma$ creates; in the second their roles reverse. A single even canonical pair $[\gamma_{\mathsf Z_{\mathbb N}},\beta_{\mathsf Z_{\mathbb N}}]=I$ has no finite-dimensional exact representation: the trace of a finite commutator vanishes, whereas the trace of the identity is its positive dimension. An unrestricted Ramond zero-mode tower therefore cannot be declared a finite level block simply because its $L_{\mathsf Z_{\mathbb N}}$ grade is neutral. A finite calculation must specify a constraint, domain or approximation and account for the boundary defect. For example on polynomials $\gamma_{\mathsf Z_{\mathbb N}}=x,\beta_{\mathsf Z_{\mathbb N}}=-\partial_x$, the full bracket is identity. Compress to polynomials through degree $M$ and let $X,D$ be the compressed multiplication and negative derivative. On monomials below degree $M$ the bracket is identity, but on the top monomial it is $-M$ times that monomial, so the omitted path contributes $(M+1)$ times the top projector. This is a finite exact model of why ordinary cutoffs cannot preserve the whole commuting zero-mode algebra.

The BPZ dual bare exponent to $p$ is $-2-p$: the background charge fixes their sum, and (6.39) gives $h(p)=h(-2-p)$. Equal weights alone would also allow equal exponents; that option satisfies the sphere pairing only for the self-paired $-1$ picture. R dual pictures are $-1/2$ and $-3/2$, with distinct stationary annihilators. In closed RR each side satisfies its own pairing condition. The full relative or semirelative ghost insertions must also be matched. In particular a tensor product of two arbitrarily chosen picture modules need not implement the correct BPZ bilinear.

An independent local constraint test uses the NS $-1$ vertex and the matter current: its double pole $k\cdot\epsilon$ becomes the BRST residue by the factor $t$ of the superghost OPE. The $cT$ residue imposes the total weight; for a longitudinal polarization $\epsilon\propto k$ the matter state is the covariant $G_{-1/2}$ descendant on shell. In R the branch $G_m S_s$ is canceled by the appropriate superghost power, and the leading residue is the stationary Dirac constraint. The proof of closure and quotient is distinct from a count of polarizations. These tests reproduce the different constraints of Section 6.2.3 and do not identify the two matter vacua.

## 6.7.3 Annulus exchange, orientation and explicit finite modular checks

The formal vectors $e_V-e_S$ and $e_V-e_C$ are $S$-invariant by (6.24). For opposite RR orientation the closed signed combination $e_V+e_S$ instead maps to $e_O-e_C$. Thus the formerly absent NS ground appears in the open channel, and the R chirality is reversed in that convention. A common swap of the names $S,C$ gives the corresponding swapped expression. This calculation identifies the source of the tachyonic sector without confusing a boundary sign with the spacetime grading of a trace.

At finite modulus regulator $\delta\le t\le L$, the change $\ell=1/t$ gives the closed interval $1/L\le\ell\le1/\delta$. The common Jacobian and $\eta$ transformation are those of Chapter 5. The sector vector is transformed by $S$ before summing and the transformed endpoints are used on the same integral. Thus a regulated BPS zero in the open channel corresponds to the same regulated signed cancellation in the closed channel, not to a separately assigned finite NS–NS or RR amplitude. If the boundary sign is reversed the same change of variable still applies but the spin coefficient is different. At large separation a massless exchange approximation is a separate projection, not an exact statement about the full oscillator tower. At small separation the surviving $O$ block gives the mass formula (6.35).

The finite matrices can be checked before evaluating the theta constants: $S^2=I$ and $\operatorname{transpose}(S)=S$. The transpose is not multiplication by the modular matrix $T$. If $T_{\mathsf Z_{\mathbb N}}=\operatorname{diag}(1,-1,-1,-1)$, then $(ST_{\mathsf Z_{\mathbb N}})^3=-I$, so the full phase $T=e^{-i\pi/3}T_{\mathsf Z_{\mathbb N}}$ gives $(ST)^3=I=S^2$. The matrix $M$ for the $\mathsf Z_{\mathbb N}$A exchange commutes with $S$ and the relative diagonal $T$ signs. Both $uu^T$ and $uv^T$ are invariant under $S$ on the left and right; the common $T$ phases cancel on the two factors. The unrefined vanishing IIA/IIB functions would not recover any of these representation checks. A further independent finite calculation is the four-gamma lift $J$ in Section 6.5.5: its two eigenspaces on a chiral ten-dimensional spin module have dimension eight by the conjugation argument. The verification script below computes the same ranks by explicit matrices.

# 6.8 Cross-checks on levels, sectors and projections

## 6.8.1 The first two levels from product traces

Set $x=q^{1/2}$ so that the decoded half-integral oscillator grades are integer exponents in a formal series. Let $B(x)=\prod_{j\ge1}(1-x^{2j})^{-8}$. Before the NS intercept shift the projected transverse trace is

$$Z_{\rm NS}^{\rm osc}(x)=\frac{B(x)}2\left[\prod_{j\ge \mathsf Z_{\mathbb N}}(1+x^{2j+1})^8-\prod_{j\ge \mathsf Z_{\mathbb N}}(1-x^{2j+1})^8\right].\tag{6.49}$$

The difference selects odd occupation. The coefficient of $x$ is 8. At $x^3$, a single oscillator of frequency $3/2$ gives 8, three distinct frequency-$1/2$ oscillators give 56, and a frequency-one boson times a frequency-$1/2$ fermion gives 64. Dividing by $x$ for the intercept gives $8+128q+\cdots$. In the R theory one chirality of eight ground states is selected per nonzero-mode fermionic monomial according to its parity. Thus

$$Z_{\rm R}^{\rm osc}(q)=8\prod_{n\ge1}\frac{(1+q^n)^8}{(1-q^n)^8}=8+128q+\cdots.\tag{6.50}$$

At the first R oscillator level the boson and fermion each contribute 64, with different ground chiralities. At matched closed mass the two independent chiral spaces multiply only after imposing level matching. At the first massive closed level each of the four NS/R pairings contributes $128^2=16384$ physical states in the flat Type II spectrum. The full first massive closed level thus has 65536 states, with half even and half odd spacetime parity. Their signed supertrace vanishes. The massless closed level has 64 per pairing, giving 256 states. Level matching is a restriction on the pair of shifts, not equality of the unshifted NS and R oscillator numbers.

To compute finite coefficients exactly, represent the bosonic grade-$n$ factor by $\sum_{k\ge \mathsf Z_{\mathbb N}}\binom{k+7}{7}q^{nk}$. Each fermionic grade contributes $\sum_{k=\mathsf Z_{\mathbb N}}^8\binom8k(\pm1)^kq^{rk}$; use the common half-unit variable for NS. Convolve these polynomials and truncate at the desired exponent. All omitted factors begin above the cutoff, so the retained coefficients of each formal series are exact. In the signed expression first retain both NS parity products independently, then subtract and divide by two. An integer equality of their shifted coefficients is not a proof that the two theories or even the two ground representations are identical. The Cartan spin weights $\epsilon_i=\pm1$ for four transverse pairs have chirality observable $\prod_i\epsilon_i$. The even-flip ground set has chirality trace $8$, the odd-flip set $-8$, although both dimensions are 8. Thus the trace evaluation in Proposition 6.2 has a concrete finite witness.

For positive real $q<1$, a controlled R product approximation also follows directly from the logarithm: $\log[(1+u)/(1-u)]\le 2u/(1-u)$ for $\mathsf Z_{\mathbb R}\le u<1$, by the power series or the integral of $2/(1-u^2)$. Hence if $R_M$ is the product (6.50) through frequency $M$, the tail satisfies

$$1\le\frac{Z_{\rm R}^{\rm osc}(q)}{R_M(q)}\le
\exp\left[\frac{16q^{M+1}}{(1-q)(1-q^{M+1})}\right].\tag{6.51}$$

The logarithm of the omitted product is bounded by summing $16q^n/(1-q^n)$ and replacing its denominator by $1-q^{M+1}$. This estimate is not uniform as $q\to1$; it cannot on its own certify a modular cusp integral. For the NS products the same method applies to the individual positive factors and to absolute differences before subtraction. Near a cancellation a relative error bound for the signed difference is not inferred from a relative bound for each factor. This is the perturbative regulator and spectral-certificate distinction of Chapter 5 in the present spin theory.

## 6.8.2 Keeping a BRST primitive on the required carrier

For an even finite projector $P$, expanding the intermediate identity gives

$$(PQP)^2=PQ^2P-PQ(I-P)QP.\tag{6.52}$$

Take basis $u,a,b,v$ in degrees $\mathsf Z_{\mathbb N},1,1,2$ and $Qu=a+b$, $Qa=v$, $Qb=-v$, $Qv=\mathsf Z_{\mathrm{Op}}$. The full square vanishes. Retain $u,a,v$. Its compressed square sends $u$ to $v$, the omitted path through $b$ being $-v$. Thus even preservation of total weight and ghost grade is insufficient when an intermediate state is removed. In the superstring the commuting Ramond stationary ghosts introduce additional domain conditions, as in Section 6.7.2. At critical dimension the actual central term is zero; this does not authorize deleting nonzero computational anomalies. A finite block must either be invariant or include a controlled defect, and its primitives and pairing must remain compatible with the carrier.

There is a second counterexample distinct from omitted intermediate paths. Take the two-state graded vector space with basis $v$ even, $w$ odd. Define $Qw=v$, $Qv=\mathsf Z_{\mathrm{Op}}$, and $\eta w=v$, $\eta v=\mathsf Z_{\mathrm{Op}}$, $\xi v=w$, $\xi w=\mathsf Z_{\mathrm{Op}}$. Thus $Q^2=\eta^2=\mathsf Z_{\mathrm{Op}}$, $\{Q,\eta\}=\mathsf Z_{\mathrm{Op}}$ and $\{\eta,\xi\}=I$. The small carrier is $\ker\eta=\langle v\rangle$ and has a nonzero $Q$ cohomology class; the large carrier is contractible. The primitive $w$ is excluded from the small carrier. This toy model is not the full RNS ghost complex, but it proves that exactness in the large space cannot certify exactness on a restricted small space. The analogue for actual picture-changing is Proposition 6.4. If the chosen momentum or picture causes the required primitive to leave the domain, a separate cohomology calculation is necessary.

**Proposition 6.5 (finite graded certification).** Let $P$ preserve the relevant grading and be a projector on the declared finite portion of a complex. If $[P,Q]=\mathsf Z_{\mathrm{Op}}$ and the discarded part admits an internal contracting homotopy $h$ with $Qh+hQ=I-P$, then inclusion and projection induce inverse cohomology maps. For a finite product of operators between selected external states, retaining every intermediate state with a nonzero path contribution suffices to preserve that product's matrix elements, with the original pairing.

*Proof.* The commuting projector splits the differential. Every discarded closed vector is exact by the homotopy relation. A retained closed vector exact in the full space is exact with a retained primitive obtained by applying $P$. This proves the first statement. In a finite product insert the full basis resolution with the inverse pairing between every adjacent operator. Every summand omitted by the restriction has a missing intermediate path; the reachability hypothesis makes its contribution zero. Equivalently, insert $P+(I-P)$ between every pair of factors and sum. This second statement requires the original pairing and does not prove the first for an arbitrary set of external matrix elements. For a continuum or unbounded carrier further domain and convergence conditions are needed. $\square$

A certified fixed-level test records the exact finite basis including chirality, picture and admissible ghost modes, the differential and ghost/physical pairings, and the proof of either invariance or a reported truncation defect. If $G$ is the Gram matrix and $B$ a basis of the physical kernel in a finite covariant test, then the radical is the kernel of $B^\dagger G B$, as in Chapter 3. A null norm is not a proof that a vector lies in that radical. A valid positive-metric lightcone comparison requires the induced representation and pairing, not just equality of counts. Infinite Ramond modules require a domain specification even for level-zero calculations. These are the mathematical constraints on applying the finite witness reduction rather than a declaration that all superstring cohomology is finite.

## 6.8.3 Convention notes for the lecture reference

The following consistency qualifications specify the corresponding witness obligations. These are conventions and results used here, not assertions that the cited lectures contain errors; the external lecture text has not been independently audited in full.

| Source range | Statement and verification obligation |
|---|---|
| 6.6–6.34 | Passive conformal variation has a common sign; the supercurrent mode retains grade $r$; the self-bracket of the odd derivation is twice its square. |
| 6.39–6.52 | Ghost central charge is $-15$; $c_{\rm tot}=3D/2-15$ per chirality. Even and odd antighosts require distinct graded brackets. |
| 6.65–6.123 | Ramond reference generators carry a Clifford module; $G_{\mathsf Z_{\mathbb N}}^2=L_{\mathsf Z_{\mathbb N}}-c_m/24$ on the plane; the intercept and gauge-chart conditions are separate. |
| 6.124–6.152 | Preserve both spin-cycle labels and chirality before the modular comparison. Type $\mathsf Z_{\mathbb N}$ gives the tachyonic modular-invariant counterexample. |
| 6.153–6.187 | RR potential and field strength have different ranks; use both exterior terms in $F_5$ and impose self-duality after variation. |
| 6.188–6.234 | Quantized charges and brane tension require a consistent kinetic normalization; compare the signed annulus with matched regulators. |
| 6.235–6.248 | D3 gauge coupling depends on generator trace; relative brane–antibrane endpoint sectors carry a complex tachyon; vortex charge follows from relative flux. |
| 6.274–6.304 | The small carrier is $\ker\eta_{\mathsf Z_{\mathbb N}}$; picture changes need admissible primitives and contact-term tests. |
| 6.305–6.324 | Use the common invariant subspace of actual spin lifts for preserved supersymmetry. Perturbative heterotic closed sectors do not preclude solitonic degrees of freedom. |

# 6.9 Diagrams

The six schematics are presented in figure order. They illustrate spin monodromy, triality, charge patching, the low-energy symmetry and the effective tachyon/vortex topology. The potential is schematic, not an exact calculated string potential. The captions retain their original figure identifiers.

![Figures 6.1–6.3.](Witness_State_Theory_Chapter_6_assets/plate_1.png){width=94%}

![Figures 6.4–6.6.](Witness_State_Theory_Chapter_6_assets/plate_2.png){width=94%}

# 6.10 Printed equation index

The concordance contains 39A distinct printed identifiers. Each entry gives the external lecture equation, printed page and corresponding local section or equation. This is a navigation aid, not an independent audit of every external equation.

| Source | Page | Here | Source | Page | Here |
|---|---:|---|---|---:|---|
| 6.1 | 1AA | Sec. 6.1.1 | 6.2a | 1AA | Sec. 6.1.1 |
| 6.2b | 1AA | Sec. 6.1.1 | 6.2c | 1AA | Sec. 6.1.1 |
| 6.3a | 211 | Sec. 6.1.1 | 6.3b | 211 | Sec. 6.1.1 |
| 6.4 | 211 | Sec. 6.1.1 | 6.5 | 211 | Sec. 6.1.1 |
| 6.6 | 211 | Sec. 6.1.1 | 6.7 | 211 | Sec. 6.1.1 |
| 6.8 | 212 | Sec. 6.1.1 | 6.9 | 212 | Sec. 6.1.1 |
| 6.10 | 212 | Sec. 6.1.1 | 6.11 | 213 | Sec. 6.1.1.1 |
| 6.12 | 213 | Sec. 6.1.1.1 | 6.13 | 213 | Sec. 6.1.1.1 |
| 6.14 | 213 | Sec. 6.1.1.1 | 6.15 | 213 | Sec. 6.1.1.1 |
| 6.16 | 213 | Sec. 6.1.1.1 | 6.17 | 213 | Sec. 6.1.1.1 |
| 6.18 | 213 | Sec. 6.1.1.1 | 6.19 | 214 | Sec. 6.1.1.1 |
| 6.20 | 214 | Sec. 6.1.1.1 | 6.21a | 214 | Sec. 6.1.1.1 |
| 6.21b | 214 | Sec. 6.1.1.1 | 6.21c | 214 | Sec. 6.1.1.1 |
| 6.22 | 214 | Sec. 6.1.1.1 | 6.23 | 214 | Sec. 6.1.1.1 |
| 6.24 | 214 | Sec. 6.1.1.1 | 6.25 | 215 | Sec. 6.1.1.1 |
| 6.26 | 215 | Sec. 6.1.1.1 | 6.27 | 215 | Sec. 6.1.1.1 |
| 6.28 | 215 | Sec. 6.1.1.1 | 6.29 | 215 | Sec. 6.1.1.1 |
| 6.30 | 215 | Sec. 6.1.1.1 | 6.31 | 215 | Sec. 6.1.1.1 |
| 6.32 | 216 | Sec. 6.1.2 | 6.33a | 216 | Sec. 6.1.2 |
| 6.33b | 216 | Sec. 6.1.2 | 6.33c | 216 | Sec. 6.1.2 |
| 6.34 | 216 | Sec. 6.1.2 | 6.35 | 216 | Sec. 6.1.2 |
| 6.36a | 217 | Sec. 6.1.3 | 6.36b | 217 | Sec. 6.1.3 |
| 6.36c | 217 | Sec. 6.1.3 | 6.36d | 217 | Sec. 6.1.3 |
| 6.37 | 217 | Sec. 6.1.3 | 6.38a | 217 | Sec. 6.1.3 |
| 6.38b | 217 | Sec. 6.1.3 | 6.39a | 217 | Sec. 6.1.3 |
| 6.39b | 217 | Sec. 6.1.3 | 6.40a | 217 | Sec. 6.1.3 |
| 6.40b | 217 | Sec. 6.1.3 | 6.41 | 217 | Sec. 6.1.3 |
| 6.42 | 218 | Sec. 6.1.3 | 6.43 | 218 | Sec. 6.1.3 |
| 6.44 | 218 | Sec. 6.1.3.1 | 6.45 | 218 | Sec. 6.1.3.1 |
| 6.46 | 218 | Sec. 6.1.3.1 | 6.47 | 218 | Sec. 6.1.3.1 |
| 6.48a | 218 | Sec. 6.1.3.1 | 6.48b | 218 | Sec. 6.1.3.1 |
| 6.49 | 218 | Sec. 6.1.3.1 | 6.50 | 219 | Sec. 6.1.3.1 |
| 6.51 | 219 | Sec. 6.1.3.1 | 6.52a | 219 | Sec. 6.1.3.1 |
| 6.52b | 219 | Sec. 6.1.3.1 | 6.53a | 219 | Sec. 6.1.2 |
| 6.53b | 219 | Sec. 6.1.2 | 6.53c | 219 | Sec. 6.1.2 |
| 6.54 | 21A | Sec. 6.2.1 | 6.55 | 21A | Sec. 6.2.1 |
| 6.56 | 21A | Sec. 6.2.1 | 6.57 | 21A | Sec. 6.2.1 |
| 6.58 | 21A | Sec. 6.2.1 | 6.59 | 21A | Sec. 6.2.1 |
| 6.60 | 221 | Sec. 6.2.1 | 6.61a | 221 | Sec. 6.2.1 |
| 6.61b | 221 | Sec. 6.2.1 | 6.62a | 221 | Sec. 6.2.1 |
| 6.62b | 221 | Sec. 6.2.1 | 6.63a | 221 | Sec. 6.2.1 |
| 6.63b | 221 | Sec. 6.2.1 | 6.64 | 221 | Sec. 6.2.1 |
| 6.65a | 222 | Sec. 6.2.1 | 6.65b | 222 | Sec. 6.2.1 |
| 6.66a | 222 | Sec. 6.2.1 | 6.66b | 222 | Sec. 6.2.1 |
| 6.66c | 222 | Sec. 6.2.1 | 6.66d | 222 | Sec. 6.2.1 |
| 6.67a | 222 | Sec. 6.2.1 | 6.67b | 222 | Sec. 6.2.1 |
| 6.68a | 222 | Sec. 6.2.1 | 6.68b | 222 | Sec. 6.2.1 |
| 6.69 | 223 | Sec. 6.2.2 | 6.70 | 223 | Sec. 6.2.2 |
| 6.71 | 223 | Sec. 6.2.2 | 6.72 | 223 | Sec. 6.2.2 |
| 6.73 | 223 | Sec. 6.2.2 | 6.74a | 223 | Sec. 6.2.2 |
| 6.74b | 223 | Sec. 6.2.2 | 6.75 | 223 | Sec. 6.2.2 |
| 6.76 | 224 | Sec. 6.2.2 | 6.77 | 224 | Sec. 6.2.2 |
| 6.78 | 224 | Sec. 6.2.2 | 6.79 | 224 | Sec. 6.2.2 |
| 6.80a | 225 | Sec. 6.2.3 | 6.80b | 225 | Sec. 6.2.3 |
| 6.80c | 225 | Sec. 6.2.3 | 6.81a | 225 | Sec. 6.2.3 |
| 6.81b | 225 | Sec. 6.2.3 | 6.81c | 225 | Sec. 6.2.3 |
| 6.82 | 225 | Sec. 6.2.3 | 6.83 | 225 | Sec. 6.2.3 |
| 6.84 | 225 | Sec. 6.2.3 | 6.85 | 226 | Sec. 6.2.3 |
| 6.86 | 226 | Sec. 6.2.3 | 6.87 | 226 | Sec. 6.2.3 |
| 6.88a | 226 | Sec. 6.2.3 | 6.88b | 226 | Sec. 6.2.3 |
| 6.89 | 226 | Sec. 6.2.3 | 6.90 | 226 | Sec. 6.2.3 |
| 6.91a | 227 | Sec. 6.2.3 | 6.91b | 227 | Sec. 6.2.3 |
| 6.92 | 227 | Sec. 6.2.3 | 6.93 | 227 | Sec. 6.2.3 |
| 6.94 | 227 | Sec. 6.2.3 | 6.95 | 227 | Sec. 6.2.3 |
| 6.96 | 227 | Sec. 6.2.3 | 6.97 | 227 | Sec. 6.2.3 |
| 6.98 | 228 | Sec. 6.2.4 | 6.99 | 228 | Sec. 6.2.4 |
| 6.100 | 228 | Sec. 6.2.4 | 6.101a | 228 | Sec. 6.2.4 |
| 6.101b | 228 | Sec. 6.2.4 | 6.102 | 228 | Sec. 6.2.4 |
| 6.103 | 229 | Sec. 6.2.4 | 6.104 | 229 | Sec. 6.2.4 |
| 6.105 | 229 | Sec. 6.2.4 | 6.106 | 229 | Sec. 6.2.4 |
| 6.107 | 229 | Sec. 6.2.4 | 6.108 | 229 | Sec. 6.2.4 |
| 6.109a | 229 | Sec. 6.2.4 | 6.109b | 229 | Sec. 6.2.4 |
| 6.110a | 229 | Eq. (6.3) | 6.110b | 22A | Eq. (6.3) |
| 6.111 | 22A | Eq. (6.3) | 6.112 | 22A | Eq. (6.3) |
| 6.113 | 22A | Eq. (6.3) | 6.114 | 22A | Eq. (6.3) |
| 6.115 | 22A | Eq. (6.3) | 6.116 | 22A | Sec. 6.2.2 |
| 6.117 | 231 | Sec. 6.2.2 | 6.118 | 231 | Sec. 6.2.2 |
| 6.119a | 231 | Sec. 6.2.2 | 6.120 | 231 | Sec. 6.2.2 |
| 6.121 | 231 | Sec. 6.2.2 | 6.122 | 231 | Sec. 6.2.2 |
| 6.123 | 231 | Sec. 6.2.2 | 6.124 | 232 | Sec. 6.2.2 |
| 6.125 | 232 | Sec. 6.2.5 | 6.126 | 233 | Sec. 6.2.5 |
| 6.127a | 233 | Sec. 6.2.5 | 6.127b | 233 | Sec. 6.2.5 |
| 6.128 | 233 | Sec. 6.2.5 | 6.129 | 233 | Sec. 6.2.5 |
| 6.130 | 233 | Sec. 6.2.5 | 6.131 | 233 | Sec. 6.2.5 |
| 6.132 | 234 | Sec. 6.2.5 | 6.133a | 234 | Sec. 6.2.5 |
| 6.133b | 234 | Sec. 6.2.5 | 6.134 | 234 | Sec. 6.2.5 |
| 6.135 | 234 | Sec. 6.2.5 | 6.136a | 234 | Sec. 6.2.5 |
| 6.136b | 234 | Sec. 6.2.5 | 6.137 | 234 | Sec. 6.2.5 |
| 6.138 | 235 | Sec. 6.2.5 | 6.139 | 235 | Sec. 6.2.5 |
| 6.140a | 235 | Sec. 6.2.5 | 6.140b | 235 | Sec. 6.2.5 |
| 6.140c | 235 | Sec. 6.2.5 | 6.140d | 235 | Sec. 6.2.5 |
| 6.141a | 235 | Sec. 6.2.5 | 6.141b | 235 | Sec. 6.2.5 |
| 6.141c | 235 | Sec. 6.2.5 | 6.141d | 235 | Sec. 6.2.5 |
| 6.142 | 235 | Sec. 6.2.5 | 6.143 | 236 | Sec. 6.3 |
| 6.144 | 236 | Sec. 6.3 | 6.145 | 236 | Sec. 6.3 |
| 6.146 | 236 | Sec. 6.3 | 6.147 | 236 | Sec. 6.3 |
| 6.148 | 237 | Sec. 6.3 | 6.149 | 237 | Sec. 6.3 |
| 6.150 | 237 | Sec. 6.3 | 6.151 | 237 | Sec. 6.3 |
| 6.152 | 237 | Sec. 6.3 | 6.153 | 238 | Sec. 6.4.1.1 |
| 6.154 | 238 | Sec. 6.4.1.1 | 6.155 | 238 | Sec. 6.4.1.1 |
| 6.156 | 238 | Sec. 6.4.1.1 | 6.157 | 239 | Sec. 6.4.1.1 |
| 6.158 | 239 | Sec. 6.4.1.1 | 6.159 | 239 | Sec. 6.4.1.1 |
| 6.160 | 239 | Sec. 6.4.1.2 | 6.161 | 239 | Sec. 6.4.1.2 |
| 6.162 | 239 | Sec. 6.4.1.2 | 6.163 | 239 | Sec. 6.4.1.2 |
| 6.164 | 239 | Sec. 6.4.1.2 | 6.165 | 239 | Sec. 6.4.1.2 |
| 6.166a | 23A | Sec. 6.4.1.2 | 6.166b | 23A | Sec. 6.4.1.2 |
| 6.167 | 241 | Sec. 6.4.1.3 | 6.168 | 242 | Sec. 6.4.1.3 |
| 6.169a | 242 | Sec. 6.4.1.3 | 6.169b | 242 | Sec. 6.4.1.3 |
| 6.169c | 242 | Sec. 6.4.1.3 | 6.170 | 242 | Sec. 6.4.1.4 |
| 6.171 | 242 | Sec. 6.4.1.4 | 6.172a | 242 | Sec. 6.4.1.4 |
| 6.172b | 242 | Sec. 6.4.1.4 | 6.173a | 243 | Sec. 6.4.1.4 |
| 6.173b | 243 | Sec. 6.4.1.4 | 6.174 | 243 | Sec. 6.4.1.4 |
| 6.175 | 243 | Sec. 6.4.1.4 | 6.176 | 243 | Sec. 6.4.1.4 |
| 6.177a | 243 | Sec. 6.4.1.4 | 6.177b | 243 | Sec. 6.4.1.4 |
| 6.178 | 243 | Sec. 6.4.1.4 | 6.179 | 243 | Sec. 6.4.1.4 |
| 6.180 | 244 | Sec. 6.4.1.4 | 6.181a | 244 | Sec. 6.4.1.4 |
| 6.181b | 244 | Sec. 6.4.1.4 | 6.182 | 244 | Sec. 6.4.1.4 |
| 6.183 | 244 | Sec. 6.4.1.4 | 6.184 | 244 | Sec. 6.4.1.4 |
| 6.185a | 244 | Sec. 6.4.1.4 | 6.185b | 244 | Sec. 6.4.1.4 |
| 6.186 | 244 | Sec. 6.4.1.4 | 6.187 | 245 | Sec. 6.4.1.4 |
| 6.188 | 245 | Sec. 6.4.1.5 | 6.189 | 245 | Sec. 6.4.1.5 |
| 6.190a | 245 | Sec. 6.4.1.5 | 6.190b | 245 | Sec. 6.4.1.5 |
| 6.191 | 245 | Sec. 6.4.1.5 | 6.192 | 245 | Sec. 6.4.1.5 |
| 6.193a | 246 | Sec. 6.4.1.5 | 6.193b | 246 | Sec. 6.4.1.5 |
| 6.194a | 246 | Sec. 6.4.1.5 | 6.194b | 246 | Sec. 6.4.1.5 |
| 6.195 | 246 | Sec. 6.4.1.5 | 6.196 | 246 | Sec. 6.4.1.5 |
| 6.197 | 246 | Sec. 6.4.1.5 | 6.198 | 246 | Sec. 6.4.1.5 |
| 6.199 | 246 | Sec. 6.4.1.5 | 6.200a | 246 | Sec. 6.4.1.5 |
| 6.200b | 247 | Sec. 6.4.1.5 | 6.201 | 247 | Sec. 6.4.1.5 |
| 6.202 | 247 | Sec. 6.4.1.5 | 6.203 | 247 | Sec. 6.4.1.5 |
| 6.204 | 247 | Sec. 6.4.1.5 | 6.205 | 247 | Sec. 6.4.1.5 |
| 6.206 | 248 | Sec. 6.4.1.5 | 6.207 | 248 | Sec. 6.4.1.5 |
| 6.208 | 248 | Sec. 6.4.1.5 | 6.209 | 249 | Sec. 6.4.1.5 |
| 6.210 | 249 | Sec. 6.4.1.5 | 6.211 | 249 | Sec. 6.4.1.5 |
| 6.212 | 249 | Sec. 6.4.1.5 | 6.213 | 249 | Sec. 6.4.1.5 |
| 6.214 | 249 | Sec. 6.4.1.5 | 6.215 | 24A | Sec. 6.4.1.5 |
| 6.216a | 24A | Sec. 6.4.2.1 | 6.216b | 24A | Sec. 6.4.2.1 |
| 6.217 | 24A | Sec. 6.4.2.1 | 6.218 | 24A | Sec. 6.4.2.1 |
| 6.219a | 251 | Sec. 6.4.2.1 | 6.219b | 251 | Sec. 6.4.2.1 |
| 6.219c | 251 | Sec. 6.4.2.1 | 6.220 | 251 | Sec. 6.4.2.1 |
| 6.221 | 251 | Sec. 6.4.2.1 | 6.222 | 251 | Sec. 6.4.2.1 |
| 6.223 | 251 | Sec. 6.4.2.1 | 6.224 | 252 | Sec. 6.4.2.1 |
| 6.225 | 252 | Sec. 6.4.2.1 | 6.226 | 252 | Sec. 6.4.2.1 |
| 6.227 | 252 | Sec. 6.4.2.1 | 6.228 | 252 | Sec. 6.4.2.1 |
| 6.229 | 252 | Sec. 6.4.2.2 | 6.230 | 253 | Sec. 6.4.2.2 |
| 6.231 | 253 | Sec. 6.4.2.2 | 6.232 | 254 | Sec. 6.4.2.2 |
| 6.233 | 254 | Sec. 6.4.2.2 | 6.234 | 254 | Sec. 6.4.2.2 |
| 6.235 | 254 | Sec. 6.4.2.3 | 6.236 | 255 | Sec. 6.4.2.3 |
| 6.237 | 255 | Sec. 6.4.2.3 | 6.238 | 255 | Sec. 6.4.2.3 |
| 6.239 | 255 | Sec. 6.4.2.3 | 6.240 | 256 | Sec. 6.4.2.3 |
| 6.241 | 256 | Sec. 6.4.2.3 | 6.242 | 257 | Sec. 6.4.2.4 |
| 6.243 | 257 | Sec. 6.4.2.4 | 6.244 | 257 | Sec. 6.4.2.4 |
| 6.245 | 257 | Sec. 6.4.2.4 | 6.246 | 257 | Sec. 6.4.2.4 |
| 6.247 | 258 | Sec. 6.4.2.4 | 6.248 | 259 | Sec. 6.4.2.4 |
| 6.249a | 25A | Sec. 6.5.1 | 6.249b | 25A | Sec. 6.5.1 |
| 6.250 | 25A | Sec. 6.5.1 | 6.251 | 25A | Sec. 6.5.1 |
| 6.252 | 25A | Sec. 6.5.1 | 6.253 | 25A | Sec. 6.5.1 |
| 6.254a | 25A | Sec. 6.5.1 | 6.254b | 25A | Sec. 6.5.1 |
| 6.255 | 25A | Sec. 6.5.1 | 6.256 | 25A | Sec. 6.5.1 |
| 6.257 | 261 | Sec. 6.5.1 | 6.258 | 261 | Sec. 6.5.1 |
| 6.259 | 261 | Sec. 6.5.1 | 6.260a | 261 | Sec. 6.5.2 |
| 6.260b | 261 | Sec. 6.5.2 | 6.261 | 261 | Sec. 6.5.2 |
| 6.262 | 261 | Sec. 6.5.2 | 6.263 | 261 | Sec. 6.5.2 |
| 6.264 | 262 | Sec. 6.5.2 | 6.265 | 262 | Sec. 6.5.2 |
| 6.266 | 262 | Sec. 6.5.2 | 6.267 | 262 | Sec. 6.5.2 |
| 6.268 | 262 | Sec. 6.5.2 | 6.269 | 262 | Sec. 6.5.2 |
| 6.270 | 262 | Sec. 6.5.2 | 6.271 | 262 | Sec. 6.5.2 |
| 6.272 | 262 | Sec. 6.5.2 | 6.273 | 262 | Sec. 6.5.2 |
| 6.274 | 263 | Sec. 6.5.2 | 6.275 | 263 | Sec. 6.5.2 |
| 6.276 | 263 | Sec. 6.5.3 | 6.277 | 263 | Sec. 6.5.3 |
| 6.278 | 264 | Sec. 6.5.3 | 6.279 | 264 | Sec. 6.5.3 |
| 6.280 | 264 | Sec. 6.5.3 | 6.281 | 264 | Sec. 6.5.3 |
| 6.282 | 264 | Sec. 6.5.3 | 6.283 | 264 | Sec. 6.5.3 |
| 6.284 | 264 | Sec. 6.5.3 | 6.285 | 265 | Sec. 6.5.3 |
| 6.286 | 265 | Sec. 6.5.3 | 6.287 | 265 | Sec. 6.5.3 |
| 6.288 | 265 | Sec. 6.5.3 | 6.289a | 265 | Sec. 6.5.3 |
| 6.289b | 265 | Sec. 6.5.3 | 6.290 | 265 | Sec. 6.5.3 |
| 6.291 | 266 | Sec. 6.5.3 | 6.292 | 266 | Sec. 6.5.3 |
| 6.293 | 266 | Sec. 6.5.3 | 6.294 | 266 | Sec. 6.5.3 |
| 6.295a | 266 | Sec. 6.5.4 | 6.295b | 266 | Sec. 6.5.4 |
| 6.295c | 266 | Sec. 6.5.4 | 6.296a | 267 | Sec. 6.5.4 |
| 6.296b | 267 | Sec. 6.5.4 | 6.297a | 267 | Sec. 6.5.4 |
| 6.297b | 267 | Sec. 6.5.4 | 6.297c | 267 | Sec. 6.5.4 |
| 6.298a | 267 | Sec. 6.5.4 | 6.298b | 267 | Sec. 6.5.4 |
| 6.298c | 267 | Sec. 6.5.4 | 6.299a | 267 | Sec. 6.5.4 |
| 6.299b | 267 | Sec. 6.5.4 | 6.300 | 267 | Sec. 6.5.4 |
| 6.301 | 267 | Sec. 6.5.4 | 6.302 | 267 | Sec. 6.5.4 |
| 6.303a | 268 | Sec. 6.5.4 | 6.303b | 268 | Sec. 6.5.4 |
| 6.304 | 268 | Sec. 6.5.4 | 6.305a | 268 | Sec. 6.5.5 |
| 6.305b | 268 | Sec. 6.5.5 | 6.306a | 268 | Sec. 6.5.5 |
| 6.306b | 268 | Sec. 6.5.5 | 6.306c | 268 | Sec. 6.5.5 |
| 6.307 | 268 | Sec. 6.5.5 | 6.308 | 268 | Sec. 6.5.5 |
| 6.309 | 269 | Sec. 6.5.5 | 6.310 | 269 | Sec. 6.5.5 |
| 6.311 | 269 | Sec. 6.5.5 | 6.312 | 269 | Sec. 6.5.5 |
| 6.313 | 269 | Sec. 6.5.5 | 6.314 | 269 | Sec. 6.5.5 |
| 6.315 | 26A | Sec. 6.5.5 | 6.316 | 26A | Sec. 6.5.5 |
| 6.317 | 26A | Sec. 6.5.5 | 6.318 | 26A | Sec. 6.5.5 |
| 6.319 | 26A | Sec. 6.5.5 | 6.320 | 26A | Sec. 6.5.5 |
| 6.321 | 271 | Sec. 6.5.5 | 6.322 | 271 | Sec. 6.5.5 |
| 6.323 | 271 | Sec. 6.5.5 | 6.324 | 273 | Sec. 6.6 |

# 6.11 Witness evolution, recurrence and possible physical extensions

The preceding sections give the compatibility formulation. A new law of physics would require more than a choice of arithmetic or an improved computation of an existing trace. The following establishes the distinction mathematically and develops concrete consistency obligations for a proposed extension of the RNS system.

## 6.11.1 Canonical state, physical time and recurrent evidence

As in [C6,C7] and Chapters 1–5, keep a canonical object witness $W$ separate from a recurrent representation $\widetilde W$ and its evidence $\mathcal E$. In a chosen physical lightcone chart, write $t$ for target clock time, $\tau$ for a worldsheet time and $k$ for a computational replay step (each with separately declared origins and resolution). There is no automatic identification of the modular parameter, the logarithmic radial coordinate, the target clock and a proof-step index. A chronological log of intermediate BRST states is not a timelike target history. In a chart where a physical Hamiltonian $H$ is defined, let $U(t',t)$ be its evolution on a physical carrier. Under the appropriate invariant constraints and a unitary $U$, the canonical data can be transported by

$$\begin{aligned}
Q_{t'}&=UQ_tU^{-1},& |\Psi_{t'}\rangle&=U|\Psi_t\rangle,\\
P_{t'}&=UP_tU^{-1},& \langle\Psi_{t'},\Phi_{t'}\rangle_{t'}&=\langle\Psi_t,\Phi_t\rangle_t,\\
\widetilde W_{k+1}&=\mathcal R_k(\widetilde W_k,W_{t'},\mathcal E_k).&&
\end{aligned}\tag{6.53}$$

The first two lines are a bridge when $U$ extends to the relevant BRST carrier or is an explicitly induced map on it; otherwise define only the physical quotient evolution and do not write an unsupported conjugation of ghosts. The third line is an update of the evidence and computational representation. For a fixed BRST carrier one may instead require $[H,Q]=\mathsf Z_{\mathrm{Op}}$, $[H,P_{\rm GSO}]=\mathsf Z_{\mathrm{Op}}$ and the preservation of any other restrictions. Then $U=e^{-iH\Delta t}$ descends to the physical quotient under the common invariant domain hypotheses. An observable transported along the same bridge preserves its expectation; an observable held fixed may genuinely evolve. The physical composition $U(t'',t')U(t',t)=U(t'',t)$ and the recurrence replay law have different domains. A recurrence certificate cannot fill a missing physical time interval or independently attest a claim simply by repeating it.

The inverse of an invertible arithmetic transport reconstructs the decoded physical values. A lossy recurrent summary instead needs a separate preservation or error theorem. For example, if a summary retains only the mass and signed trace, it loses the chirality observables in Proposition 6.2 even though those stored quantities agree. A useful sector-level record retains the signed label, actual basis or reconstruction map, ghost picture, cycle and boundary identifiers, and coefficients with their normalization. In a compound contraction, [C5] requires each child coefficient to be decoded before the parent applies its operator; in an odd contraction the pairing permutation sign is also retained. The baseline of a child cell must not be added to a physical amplitude. If a child state is unresolved, the resulting amplitude contribution is unresolved, not a neutral term. This gives a specific implementation contract for storing or replaying graded sewing data.

## 6.11.2 Candidate internal witness dynamics: consistency and obstruction

Consider the hypothesis that independent internal witness degrees of freedom enter the physical worldsheet action, rather than merely encoding a state. In a decoupled conformal realization denote their matter central charge by $c_W$ and their stress and supercurrent by $T_W,G_W$. To gauge a single combined local $\mathcal N=1$ superconformal symmetry, their OPE must have the super-Virasoro form and be mutually regular with the original matter factors. With $d$ ordinary free target supercoordinates and the unchanged ghost system the necessary local condition is

$$c_{\rm tot}=\frac32d+c_W-15=\mathsf Z_{\mathbb R},\qquad c_W=15-\frac32d.\tag{6.54}$$

This follows by adding independent stress and supercurrent central coefficients, not by reordering coordinates. At $d=A$, an added free spacelike supermultiplet has $c_W=3/2$ and produces a nonzero anomaly. It is incompatible with the unchanged ghost charge. A pure gauge or topological sector would need a separately justified central and physical cohomology accounting; simply giving it zero numerical weight is not a demonstration of consistency. At $d=4$, a hypothetical unitary compact internal $\mathcal N=1$ sector must supply $c_W=9$ per chirality. Ordinary six compact free supercoordinates supply this number and provide a conventional compatibility example, not new physics. It is not evidence that the computational witness record itself is such a worldsheet sector. In an interacting realization the exact total central charge must be computed; additivity only holds for the specified decoupled factorization.

A candidate internal NS primary of chiral matter weight $h_W$ and ordinary noncompact oscillator weight $N_{\rm ext}$ contributes to the shell condition. In the factorized flat external theory the ghost-dressed NS constraint is $\alpha'p^2/4+N_{\rm ext}+h_W=1/2$, so the corresponding necessary mass relation is

$$\frac{\alpha'M^2}{4}=N_{\rm ext}+h_W-\frac12\quad\text{in the NS chiral sector}.\tag{6.55}$$

The R sector instead requires the total plane weight $5/8$ at critical charge and the stationary odd constraint; its ground contribution need not equal that of the NS internal module. Both chiral factors must level-match, satisfy GSO, have the appropriate physical cohomology and positive norm. Changing $h_W$ would change a candidate physical mass only after those conditions are satisfied. Equation (6.55) is a conditional spectral test, not a prediction of a new particle or a complete internal CFT. Its observable is an actual mass pole with the correct residue, not a recurrence similarity score. An independently proposed interaction must also reproduce the established limit and supply a stable spectrum and amplitudes.

A general formal deformation of the BRST operator on a fixed carrier is $Q_\lambda=Q+\lambda Q_1+\lambda^2Q_2+\cdots$ with all $Q_i$ odd of ghost number one. Expanding its square gives

$$\{Q,Q_1\}=\mathsf Z_{\mathrm{Op}},\qquad \{Q,Q_2\}+Q_1^2=\mathsf Z_{\mathrm{Op}},\quad
\sum_{i+j=n}Q_iQ_j=\mathsf Z_{\mathrm{Op}}\quad(n\ge1),\quad Q_{\mathsf Z_{\mathbb N}}=Q.\tag{6.56}$$

The first condition says that $Q_1$ is closed for the graded adjoint differential. If $Q_1=[K,Q]$ for an even grade-preserving generator $K$, then $e^{\lambda K}Qe^{-\lambda K}$ realizes this first-order term as a similarity deformation and preserves cohomology when the carrier and additional constraints also transport. It is not evidence of new physical dynamics. A nontrivial candidate has to solve all higher-order obstructions, preserve a consistent stress and supercurrent algebra and its ghost realization, and possess admissible GSO, spin, modular and sewing data. At order two, $Q_1^2$ must be exact for the adjoint differential. This is a concrete obstruction test independent of a numerical projection of the spectrum. It also separates a mathematically equivalent representation from a changed differential, and a genuinely changed observable from a similarity transform of all observables. For conformal perturbations, the supermoduli and beta-function conditions of Chapter 5 have to be extended to the new action. An admissible interaction and its amplitudes are not derived from (6.56) alone.

**Proposition 6.6 (deformation compatibility).** In the decoupled free-coordinate setting above, any nilpotent gauged deformation with unchanged superconformal ghosts must obey (6.54). For a formal deformation on a fixed graded carrier the coefficients obey (6.56), and an invertible even similarity with transported auxiliary constraints and pairing cannot change the corresponding physical cohomology or transported observables.

*Proof.* The two independent matter central terms add in the singular products, so the double-antighost central test in (6.16) requires their sum to cancel the fixed ghost charge. Expand the formal square coefficient by coefficient to obtain (6.56). An invertible similarity takes closed vectors to closed vectors and exact vectors to exact vectors in both directions; transporting the pairing and observable completes the bridge by Proposition 6.1. The converse is not established: vanishing of the local anomaly and the first-order obstruction alone does not construct a full superstring theory. $\square$

# 6.12 Finite computational checks and conformance scope

The executable tests supplied with the source package use integer, rational and exact complex matrix arithmetic, and symbolic differentiation. They verify selected finite results, not a continuum no-ghost theorem, a global supermoduli construction or the new physical hypothesis. Each test specifies the evaluated carrier and preserves chirality and grading before taking a trace. The product coefficients are exact formal truncations; the analytic tail bound was proved separately in (6.51). The complete test file and actual output are included below.

## 6.12.1 Exact finite results

All nine verification groups below passed when executed with Python 3 and SymPy. The test of the central coefficients uses rational contraction coefficients and the Bernoulli finite part, rather than implementing the entire continuum OPE. The finite product test counts the transverse physical oscillator model; it does not prove the covariant no-ghost theorem.

| Test group | Checked result |
|---|---|
| Signed arithmetic | Bijective words through 99A; half-grade addresses for signed integers; baseline addition and multiplication. |
| Clifford and Dirac | Exact 32-dimensional matrices; null Dirac rank 16 and rank 8 per Weyl domain; four-ND common eigenspaces. |
| Central and intercept | Exact contraction coefficients, critical dimension, cylinder shifts, Ramond kernel and ND energies. |
| Picture and locality | BPZ weights, stationary ghost annihilators and all 32 covariant spin weights. |
| Modular representation | Four formal characters; Type II and Type $\mathsf Z_{\mathbb N}$ pairings, annulus sector exchange and chirality. |
| Spectral coefficients | Exact equality of NS and R shifted dimensions through level 8, with sector labels retained. |
| Form and charge | 7A-dimensional transverse four-form Hodge matrix, 35-dimensional eigenspaces, charge exponents and D3 coefficient. |
| Restricted complex | Omitted-path defect, small-carrier primitive counterexample and stationary commuting oscillator cutoffs. |
| Deformation | Finite even similarity through second order and central-charge obstruction. |

The exact shifted multiplicities (per chiral sector, after the stated GSO choice) are:

| Shifted level | NS | R |
|---:|---:|---:|
| $\mathsf Z_{\mathbb N}$ | 8 | 8 |
| 1 | 128 | 128 |
| 2 | 1152 | 1152 |
| 3 | 767A | 767A |
| 4 | 42112 | 42112 |
| 5 | 19A448 | 19A448 |
| 6 | 855552 | 855552 |
| 7 | 33453A8 | 33453A8 |
| 8 | 12166272 | 12166272 |

The reference row denotes the realized massless sector. Its nonzero counts are not removed by a vanishing signed supertrace. The rank calculation above is at a nonzero null momentum in the continued Clifford representation; it is not a generic statement about all covariant momenta or picture cohomologies.

## 6.12.2 Reproducible verification script

```python
"""Selected exact finite checks for Witness State Theory, Chapter 6.
Python 3 and SymPy. No continuum or physical hypothesis is certified by this script.
"""
from fractions import Fraction as F
ZN = len('')
ZQ = F()
BASE = len('123456789A')
from math import comb
from itertools import product, combinations
import sympy as s


def bijective(n, b=BASE):
    assert n > ZN
    digits = []
    while n:
        n, r = divmod(n-1, b)
        digits.append(r+1)
    return tuple(reversed(digits))


def decode(ds, b=BASE):
    n = ZN
    for d in ds:
        assert 1 <= d <= b
        n = b*n+d
    return n


def address(k):
    return 1 if not k else 2*k if k > ZN else 2*abs(k)+1


def unaddress(a):
    return a//2 if a % 2 == ZN else -(a-1)//2


for n in range(1, BASE**3+1):
    assert decode(bijective(n)) == n
for k in range(-BASE**2, BASE**2+1):
    assert unaddress(address(k)) == k
    assert F(unaddress(address(k)), 2) == F(k, 2)
for a,b in product(range(BASE), repeat=2):
    p,q = a+1,b+1
    assert p+q-1 == a+b+1
    assert (p-1)*(q-1)+1 == a*b+1
print('PASS: bijective digits, half-grade addresses and baseline operations')

# Exterior creation and contraction, with an exact complex Clifford representation.
def clifford(pairs):
    n = 2**pairs
    gs = []
    for j in range(pairs):
        cre = s.zeros(n)
        for x in range(n):
            if not x & (1 << j):
                parity = (x & ((1 << j)-1)).bit_count() % 2
                cre[x | (1 << j), x] = (-1)**parity
        ann = cre.T
        gs.extend([ann+cre, s.I*(ann-cre)])
    ch = s.diag(*[(-1)**x.bit_count() for x in range(n)])
    return gs, ch


g, ch = clifford(5)
I = s.eye(32)
for i in range(BASE):
    assert g[i]*ch+ch*g[i] == s.zeros(32)
    for j in range(BASE):
        assert g[i]*g[j]+g[j]*g[i] == (2*I if i==j else s.zeros(32))
assert ch.trace() == ZN and ch**2 == I
slash = s.I*g[ZN]+g[1]
assert slash**2 == s.zeros(32) and slash.rank() == 16
for sign in (1,-1):
    P = (I+sign*ch)/2
    assert P.rank() == 16 and (slash*P).rank() == 8
J = g[2]*g[3]*g[4]*g[5]
assert J**2 == I and J*ch == ch*J
for chir, sign in product((1,-1), repeat=2):
    assert ((I+chir*ch)*(I+sign*J)/4).rank() == 8
print('PASS: 32-dimensional Clifford algebra, null Dirac ranks and four-ND lifts')

# Wick central coefficients and reference shifts.
assert F(1,4)*(2-1) == F(1,4)
assert F(9,4)+F(3,2)*2+F(1,4) == F(11,2)
assert F(3,2)*BASE-26+11 == ZN
assert F(2*15,3) == BASE
assert F(-15,3)*(ZQ**2-F(1,4)) == F(5,4)
finite = lambda a: -F(1,2)*(a*a-a+F(1,6))
E_b, E_ns, E_r = finite(F(1))/2, -finite(F(1,2))/2, -finite(F(1))/2
assert (E_b,E_ns,E_r) == (F(-1,24),F(-1,48),F(1,24))
assert E_r-E_ns == F(1,16)
assert 8*(E_b+E_ns)==-F(1,2) and 8*(E_b+E_r)==ZN
for nu in range(9):
    assert -(8-nu)*(E_b+E_ns)-nu*(finite(F(1,2))/2+E_r) == F(1,2)-F(nu,8)
    assert (8-nu)*(E_b+E_r)+nu*(finite(F(1,2))/2+E_ns)==ZN
w,t = s.symbols('w t', positive=True)
f = (2*w+t)/(2*w*s.sqrt(1+t/w)*t)
assert s.expand(s.series(f,t,ZN,2).removeO()-1/t-t/(8*w**2)) == ZN
print('PASS: central coefficients, Ramond shift, intercepts and ND energies')

# Superghost picture weights and exact locality for all ten-dimensional spin weights.
h = lambda p: -p*(p+2)/2
for k in range(-12,13):
    p=F(k,2)
    assert h(p)==h(-2-p)
assert h(F(-1))==F(1,2) and h(F(-1,2))==F(3,8)
assert h(F(-3,2))==F(3,8)
for p,b,c in [(F(-1),F(1,2),F(1,2)),(F(-1,2),ZN,1),(F(-3,2),1,ZN)]:
    assert (-p-F(1,2),p+F(3,2))==(b,c)
for signs in product((1,-1), repeat=5):
    d=signs.count(-1)
    power=sum(F(x,4) for x in signs)-F(1,4)
    assert (power.denominator==1)==(d%2==ZN)
assert h(F(-1,2))+F(5,8)==1
print('PASS: picture vacua, BPZ weights and spin-field locality')

# Formal modular representation, before unrefining any character.
S=s.Matrix([[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])/2
T=s.diag(1,-1,-1,-1)  # common phase omitted in left-right pairings
O,V,A,C=[s.eye(4)[:,i] for i in range(4)]
u,v=V-A,V-C
M=s.Matrix([[1,ZN,ZN,ZN],[ZN,1,ZN,ZN],[ZN,ZN,ZN,1],[ZN,ZN,1,ZN]])
assert S*S==s.eye(4) and S.T==S
# T here omits exp(-i*pi/3), whose cube is -1.
assert (S*T)**3 == -s.eye(4) and S*T != S
assert S*u==u and S*v==v and T*u==-u and T*v==-v
assert S*(V+A)==O-C
for m in (s.eye(4),M,u*u.T,u*v.T):
    assert S*m*S.T==m and T*m*T.T==m
assert u*u.T!=u*v.T
for chir in (-1,1):
    weights=[x for x in product((1,-1),repeat=4) if (-1)**x.count(-1)==chir]
    assert len(weights)==8 and sum((-1)**x.count(-1) for x in weights)==8*chir
print('PASS: modular matrices, Type '+str(ZN)+'/II pairings and refined chirality')

# Exact polynomial products. Terms above the cutoff cannot affect lower degrees.
def mul(a,b,N):
    out=[ZN]*(N+1)
    for i,ai in enumerate(a):
        for j,bj in enumerate(b[:N+1-i]):
            out[i+j]+=ai*bj
    return out


def tower(N, step, start, fermion=False, sign=1):
    out=[1]+[ZN]*N
    for k in range(start,N+1,step):
        factor=[ZN]*(N+1)
        for j in range(min(8,N//k)+1 if fermion else N//k+1):
            factor[k*j]=(comb(8,j)*sign**j if fermion else comb(j+7,7))
        out=mul(out,factor,N)
    return out


N=17
B=tower(N,2,2)
p=mul(B,tower(N,2,1,True,1),N)
m=mul(B,tower(N,2,1,True,-1),N)
assert all((a-b)%2==ZN for a,b in zip(p,m))
ns=[(p[k]-m[k])//2 for k in range(1,N+1,2)]
r=[8*x for x in mul(tower(8,1,1),tower(8,1,1,True),8)]
assert ns==r and ns[:2]==[8,128]
assert 4*ns[1]**2==65536
print('PASS: exact NS/R shifted coefficients through level 8:', ns)

# Exterior form signs, Hodge pairing and charge exponents.
forms=list(combinations(range(8),4)); pos={a:i for i,a in enumerate(forms)}
star=s.zeros(len(forms))
for a in forms:
    b=tuple(i for i in range(8) if i not in a)
    inv=sum(i>j for i in a for j in b)
    star[pos[b],pos[a]]=(-1)**inv
assert star**2==s.eye(7*BASE) and star.trace()==ZN
assert (s.eye(7*BASE)+star).rank()==35
assert comb(8,2)==28 and comb(8,3)==56
for p in range(-1,8):
    assert 7-p-(6-p)==1
    assert 4-F(p+1,2)-F(7-p,2)==ZN
    assert -F(p+1,2)+1==-F(p-1,2)
    assert -p+2==-(p-2)
a,g_s,pi=s.symbols('alpha_prime g_s pi',positive=True)
T3=(2*pi)**(-3)*a**(-2)/g_s
assert s.simplify(T3*(2*pi*a)**2/4-1/(8*pi*g_s))==ZN
# 3-forms H and dC2 anticommute; their two half terms add.
assert -F(1,2)*(-1)**(3*3)+F(1,2)==1
assert 1+(-1)**(3*3)==ZN  # odd form squares vanish
print('PASS: transverse Hodge split and charge normalization exponents')

# Projected BRST defect and the independent small-carrier obstruction.
Q=s.zeros(4); Q[1,ZN]=1;Q[2,ZN]=1;Q[3,1]=1;Q[3,2]=-1
P=s.diag(1,1,ZN,1); I4=s.eye(4)
assert Q**2==s.zeros(4)
assert (P*Q*P)**2==-P*Q*(I4-P)*Q*P
assert (P*Q*P)**2*s.eye(4)[:,ZN]==s.eye(4)[:,3]
eta=s.Matrix([[ZN,1],[ZN,ZN]]); xi=eta.T; Q=eta
assert eta*xi+xi*eta==s.eye(2) and Q*eta+eta*Q==s.zeros(2)
assert Q.rank()==1 and Q**2==s.zeros(2)
small=s.eye(2)[:,ZN]
assert eta*small==s.zeros(2,1) and Q*small==s.zeros(2,1)
assert Q*xi*small==small and eta*xi*small!=s.zeros(2,1)
for n in range(1,13):
    X=s.zeros(n); D=s.zeros(n)
    for k in range(n-1):
        X[k+1,k]=1;D[k,k+1]=-(k+1)
    top=s.zeros(n);top[-1,-1]=1
    assert X*D-D*X==s.eye(n)-n*top
print('PASS: BRST omitted path, restricted primitive and commuting zero-mode cutoff')

# Finite similarity deformation and second-order obstruction check.
Q=s.Matrix([[ZN,ZN],[1,ZN]]); K=s.diag(1,3)
Q1=K*Q-Q*K; Q2=(K*Q1-Q1*K)/2
assert Q*Q1+Q1*Q==s.zeros(2)
assert Q*Q2+Q2*Q+Q1**2==s.zeros(2)
assert F(3,2)*4+9-15==ZN and F(3,2)*BASE+F(3,2)-15!=ZN
print('PASS: finite deformation compatibility and central-charge obstruction')
```

**Recorded output.**

- PASS: bijective digits, half-grade addresses and baseline operations
- PASS: 32-dimensional Clifford algebra, null Dirac ranks and four-ND lifts
- PASS: central coefficients, Ramond shift, intercepts and ND energies
- PASS: picture vacua, BPZ weights and spin-field locality
- PASS: modular matrices, Type $\mathsf Z_{\mathbb N}$/II pairings and refined chirality
- PASS: exact NS/R shifted coefficients through level 8: [8, 128, 1152, 767A, 42112, 19A448, 855552, 33453A8, 12166272]
- PASS: transverse Hodge split and charge normalization exponents
- PASS: BRST omitted path, restricted primitive and commuting zero-mode cutoff
- PASS: finite deformation compatibility and central-charge obstruction

## 6.12.3 Minimum conformance profile

A superstring calculation records the sector and spin lift of each chiral component, its mode lattice and stationary representation, all statistics and operator grades, the declared matter and ghost central coefficients, the normal ordering and intercept, and the chosen momentum chart. A physical-state witness includes the differential, GSO operator, small/large and relative/semirelative carrier, ghost and picture grades, basis or reconstruction map, admissible primitives and physical pairing. A finite comparison additionally records the cutoff, missing intermediate paths, exact or numerical character of each check and any certified error bound. A modular or boundary comparison includes the complete sector vector and pairing, orientation and phases, both endpoint gluing maps and integration-density transformation. A charge witness includes the frame, normalization, oriented cycles and patching. An amplitude witness retains the supermoduli prescription and all contact or degeneration contributions. A proposed dynamics must add an action or explicitly defined evolution law, derivation of consistency and testable observables. In each case evidence of a finite arithmetic result is distinguished from proof of an analytic statement and from evidence for a physical hypothesis.

# 6.13 Contract concordance

| Contract | Implementation in Chapter 6 |
|---|---|
| [C1] Four pillars | The supersymmetric carrier (6.5), graded verification obligations and phase/sector replay. |
| [C2] Mathematical canon | Ambient spin, picture and module context; graded transport, trace-loss, charge and cohomology bridges. |
| [C3] Non-collapse | Reference versus absent modes; vacuum versus null vector; excluded versus canceled sectors; exactness versus admissible exactness. |
| [C4] Positive-baseline computation | Bijective addresses (6.6), exact half-grades, signed coefficients, transported operator multiplication (6.7). |
| [C5] Witness integration | Decode children before contractions, keep graded permutation signs and preserve separate unknown statuses. |
| [C6] Temporal witness | Separate worldsheet time, target clock, radial evolution, modulus and computational replay in (6.53). |
| [C7] Research alignment | Canonical witness, recurrent representation and external evidence maintained separately; Section 6.11. |

This chapter includes five explicitly marked exercises, six diagrams and a concordance of 39A printed equation identifiers. It develops graded arithmetic, trace non-collapse, charge and picture bridges, finite graded certification and deformation compatibility, together with the Ramond zero-mode cutoff defect and a convergent spectral tail bound. The chapter uses conventional decoded notation alongside witness encoding and does not claim that encoding alone changes physics. Neither the external lecture corpus nor the full continuum construction or the proposed physical extension has been independently proved consistent by the finite checks.

# References








**Contract sources.** The following identifiers refer to the supplied pinned archive, v1.6 Draft 5.3.18. Individual documents retain their internal version labels.

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`; associated Syntax of Evidence, Pragmatics of Authority and Semiotics of Replay contracts, under `authority/`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

**Scientific bibliography.** The external works have not been independently audited in their entirety.

[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>.

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, supplied project manuscript, especially U and sections 2, 3, 14, 20H and 20AC.

[3] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[4] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[5] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, supplied project paper, 2026.

[6] J. Cardy, *Boundary Conformal Field Theory*, arXiv:hep-th/0411189v2. <https://arxiv.org/abs/hep-th/0411189v2>.

[7] J. Polchinski, *String Theory*, Vol. 2, Cambridge University Press, 1998.

[8] D. Friedan, E. Martinec and S. Shenker, *Conformal invariance, supersymmetry and string theory*, Nucl. Phys. B 271 (1986), 93–165.

[9] F. Gliozzi, J. Scherk and D. Olive, *Supersymmetry, supergravity theories and the dual spinor model*, Nucl. Phys. B 122 (1977), 253–290.

[10] E. Witten, *Notes on super Riemann surfaces and their moduli*, arXiv:1209.2459. <https://arxiv.org/abs/1209.2459>.

[11] N. Berkovits and B. Zwiebach, *On the picture dependence of Ramond–Ramond cohomology*, arXiv:hep-th/9711087. <https://arxiv.org/abs/hep-th/9711087>.

[12] A. Sen, *Tachyon condensation on the brane antibrane system*, arXiv:hep-th/9805170. <https://arxiv.org/abs/hep-th/9805170>.

[13] E. Witten, *The Feynman $i\epsilon$ in string theory*, JHEP 04 (2015), 055. <https://arxiv.org/abs/1307.5124>.

[14] J. Polchinski, *Dirichlet-branes and Ramond–Ramond charges*, Phys. Rev. Lett. 75 (1995), 4724–4727.

**Transition to Chapter 7.** The witness now retains spin structures, chirality and picture, boundary orientation, normalized charge, graded cohomology and the precise scope of the modular and physical equivalences. Compactification and string dualities must transport these data along with momentum, winding, radius and coupling. Equality of masses or unrefined traces is not sufficient to establish the required bridge.
