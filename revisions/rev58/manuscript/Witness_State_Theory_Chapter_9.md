---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 9: Reconstruction convergence and formal foundations"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Purpose.** Chapter 8 gives a concrete string benchmark and a distinct effective hypothesis. This chapter closes a separate gap: what a recurrent reconstruction can certify, and when. It adds general mathematical proofs rather than promoting a finite conformance test to a theorem. A proof-assistant source accompanies the book; it is compiled and verified under the current pin (Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679) on prod4 (see `formal/STATUS.md`). The definitions are a restricted mathematical interface, not a formalization of all of Type II string theory or the full Witness Contract.

# 9.1 The witness core as a mathematical interface

Retain $W=(\mathcal D,x,A,\sim,O,\Pi)$ from Chapter 1. For the mathematical interface fix a carrier $X$, a subset $S=\{x:A(x)\}$, an equivalence relation on $S$, an observable $O:S\to Y$ and evidence of its invariance. A witness record is meaningful only with these types and its hypotheses. The evidence language, scope and acceptance semantics are defined in Section 1.1.5; an arbitrary annotation is not an accepted proof. A canonical code is an element of a second carrier $C$ together with an explicit inverse pair $E:S\to C$, $D:C\to S$. We use equality on a canonical carrier only when the declared equivalence warrants it. If $E$ has merely a left inverse, then it is injective on $S$ but it need not be surjective onto a larger set of syntactically possible records. For that situation replace $C$ by its realized image or declare a validity predicate on $C$.

A map $F:S_1\times\cdots\times S_k\to S_o$ on its declared domain is transported as

$$\widehat F(c_1,\ldots,c_k)=E_o(F(D_1c_1,\ldots,D_kc_k)).\tag{9.1}$$

**Proposition 9.1 (typed composition and quotient).** If each $D_iE_i=I$ and $E_iD_i=I$ on the realized carriers, then every well-typed finite composition of transported maps decodes to the original composition. If $O$ is constant on equivalence classes, it factors uniquely through the quotient.

*Proof.* For one operation, $D_o\widehat F=F(D_1,\ldots,D_k)$ by the first inverse identity. Induction on the finite expression tree cancels each internal pair $D_iE_i$. For quotient descent define $\bar O([x])=O(x)$; invariance establishes well-definedness. Every quotient class has a representative, so any second descended map agreeing on the quotient projection agrees everywhere. Conversely descent implies invariance. This establishes exact arithmetic transport, not a dynamical modification. Limits need the topological argument below, not an infinite application of syntactic cancellation. $\square$

For graded vector spaces the operations include linear combinations and the differential, provided the types carry the correct grades. A code for an exact vector is not interchangeable with a finite approximation to that vector. If a real, complex or operator code is partial, the admissibility of every operation must be checked on its actual domain. The finite complex rational-component codec in Chapter 1 is an instance of the realized-carrier construction, not a finite encoding of all analytic complex numbers.

# 9.2 A convergence theorem with residual bounds

Fix a nonempty complete metric space $(X,d)$ and a reconstruction map $T:X\to X$ such that $d(Tx,Ty)\le qd(x,y)$ for a **declared** constant $\mathsf Z_{\mathbb R}\le q<1$. The mathematical point of this condition is contraction of the decoded states, not monotonic improvement of their hashes. Suppose the implemented iteration gives $x_{k+1}$ with a certified error $d(x_{k+1},Tx_k)\le\varepsilon_k$. The error could come from a finite tail bound, arithmetic enclosure, truncation, or an explicitly bounded approximate solver. A self-reported success bit is not such a certificate.

**Proposition 9.2 (inexact recurrent reconstruction).** Under these hypotheses there is a unique $x_*$ with $Tx_*=x_*$. For any initial point and any finite step $n$,

$$d(x_n,x_*)\le q^n d(x_{\mathsf Z_{\mathbb N}},x_*)+\sum_{j=\mathsf Z_{\mathbb N}}^{n-1}q^{n-1-j}\varepsilon_j.\tag{9.2}$$

If $\varepsilon_n\to\mathsf Z_{\mathbb R}$ then $x_n\to x_*$; if $\varepsilon_n\le\varepsilon$ uniformly then $\limsup d(x_n,x_*)\le\varepsilon/(1-q)$. Also every candidate $y$ with a certified fixed-point residual $d(y,Ty)\le\delta$ satisfies

$$d(y,x_*)\le\frac{\delta}{1-q}.\tag{9.3}$$

*Proof.* For the exact sequence $z_{k+1}=Tz_k$, consecutive distances are bounded by $q^kd(z_1,z_{\mathsf Z_{\mathbb N}})$. For $m>n$ the triangle inequality and geometric sum give $d(z_n,z_m)\le q^nd(z_1,z_{\mathsf Z_{\mathbb N}})/(1-q)$. Completeness yields a limit $x_*$. Lipschitz continuity gives $Tx_*=x_*$. Any two fixed points have distance bounded by $q$ times their distance, hence coincide. For the inexact sequence apply the triangle inequality and contraction to get $d(x_{k+1},x_*)\le\varepsilon_k+q d(x_k,x_*)$. Induction gives (9.2). If the errors are bounded by $\varepsilon$, the finite sum is at most $\varepsilon(1-q^n)/(1-q)$. If the errors tend to zero, split the sum at a fixed $J$: the finitely many early terms tend to zero, and the late terms are bounded by $\sup_{j\ge J}\varepsilon_j/(1-q)$, which tends to zero with $J$. Finally $d(y,x_*)\le d(y,Ty)+d(Ty,Tx_*)\le\delta+q d(y,x_*)$, which proves (9.3). $\square$

**Corollary.** An observable $O$ with Lipschitz constant $L_O$ on the same domain has output error at most $L_O$ times the right side of (9.2) or (9.3). A discontinuous decision rule, including a sector switch at a threshold, needs additional separation from its discontinuity; the same estimate cannot be applied automatically.

Under reversible encoding, define $\widehat d(c,c')=d(Dc,Dc')$. This makes $E$ an isometry onto the realized code carrier, so completeness and the bounds are transported exactly. If the practical code stores only intervals, a sound decoder must be set-valued or use an enclosure rather than pretending to be an exact inverse. The certificate must then include how enclosure widths and rounding contribute to $\varepsilon_n$.

A useful weaker statement does not assume a contraction: if a sequence in a complete metric space has $d(x_{n+1},x_n)\le a_n$ with $\sum a_n<\infty$, it converges and the tail error is bounded by $\sum_{j\ge n}a_j$. This follows from the same triangle inequality and completeness. It does not show a fixed point, uniqueness, or physical correctness. The evidence remains conditional on an independent admissibility check and the preservation of the intended observable.

## 9.2.1 Variable coefficients: the product–sum form

Proposition 9.2 uses one contraction factor for every step. Reconstruction in practice has a factor per step — the decoded map, the enclosure, or the solver changes — and the R-WST register (Section 11.6.22) needs the residual sequence itself stated as a typed record: not merely that the per-step errors vanish, but at what recorded rate. A nonnegative sequence $(\varepsilon_n)$ is a *typed vanishing sequence* when $\varepsilon_n\to \mathsf Z_{\mathbb R}$ and its vanishing is carried by its *tail datum* $E_J=\sup_{j\ge J}\varepsilon_j$, a nonincreasing sequence with $E_J\to \mathsf Z_{\mathbb R}$; two typed vanishing sequences with different tail data are different witness data, and the theorem below is stated against the tail datum, not against the bare assertion of vanishing.

**Proposition 9.2a (variable-coefficient convergence).** *Let $e_n\ge \mathsf Z_{\mathbb R}$ satisfy $e_{n+1}\le q_n e_n+\varepsilon_n$ with $\mathsf Z_{\mathbb R}\le q_n\le q$ for a declared uniform constant $q<1$, and let $(\varepsilon_n)$ be a typed vanishing sequence. Then, with empty products read as $1$,*
$$e_n\;\le\;\Bigl(\prod_{k=\mathsf Z_{\mathbb N}}^{n-1}q_k\Bigr)e_{\mathsf Z_{\mathbb N}}+\sum_{j=\mathsf Z_{\mathbb N}}^{n-1}\Bigl(\prod_{k=j+1}^{n-1}q_k\Bigr)\varepsilon_j\;\le\;q^n e_{\mathsf Z_{\mathbb N}}+\sum_{j=\mathsf Z_{\mathbb N}}^{n-1}q^{\,n-1-j}\varepsilon_j,\tag{9.2a}$$
*and $\limsup_n e_n\le E_J/(1-q)$ for every $J$, hence $e_n\to \mathsf Z_{\mathbb R}$. If instead only $\varepsilon_n\le\varepsilon$ uniformly, the conclusion is $\limsup_n e_n\le\varepsilon/(1-q)$. Constant coefficients $q_n=q$ recover (9.2) exactly, since every product is then a power. Both hypotheses are load-bearing: (i) with no uniform $q<1$ the conclusion fails — $q_n=1-2^{-(n+2)}$, $\varepsilon_n$ the identically vanishing sequence, and equality in the recurrence with $e_{\mathsf Z_{\mathbb N}}=1$ give $e_n=\prod_{k<n}(1-2^{-(k+2)})\ge 1-\sum_{k<n}2^{-(k+2)}>1/2$ for all $n$, by the product inequality $\prod(1-a_k)\ge 1-\sum a_k$ for $\mathsf Z_{\mathbb R}\le a_k\le 1$: the infinite sum $\sum_{k\ge \mathsf Z_{\mathbb N}}2^{-(k+2)}$ equals $1/2$ exactly, and only its finite partial sums are strictly below $1/2$ -- the inequality consumes a finite partial sum, which is where the strictness lives -- although every $q_n<1$; (ii) with $(\varepsilon_n)$ not vanishing the conclusion fails — constant $\varepsilon_n=\varepsilon>\mathsf Z_{\mathbb R}$ and constant $q_n=q$ solve exactly to $e_n=q^ne_{\mathsf Z_{\mathbb N}}+\varepsilon(1-q^n)/(1-q)\to\varepsilon/(1-q)>\mathsf Z_{\mathbb R}$.*

*Proof.* Unrolling the recurrence by induction gives the first inequality of (9.2a): the step multiplies the accumulated bound by $q_n$ and adds $\varepsilon_n$, which is exactly the product–sum recursion, and the $\le$ form is preserved because all terms are nonnegative. Bounding each product of length $m$ by $q^m$ gives the second inequality. For the tail statement split the sum at $J$: the finitely many terms with $j<J$ carry a product of length at least $n-J$, hence a factor $\le q^{\,n-J}$ times a fixed finite sum, and vanish as $n\to\infty$; the terms with $j\ge J$ are bounded by $E_J\sum_{m\ge \mathsf Z_{\mathbb N}}q^m=E_J/(1-q)$ after the uniform bound. Letting first $n\to\infty$ and then $J\to\infty$ through the tail datum gives $e_n\to \mathsf Z_{\mathbb R}$. The two sharpness examples are the displayed computations. $\square$

Applied to Proposition 9.2 with $e_n=d(x_n,x_*)$, the $q_n$ are per-step contraction factors of a step-dependent reconstruction and the $\varepsilon_n$ are its certified per-step errors: the convergence certificate is then the pair (uniform bound, tail datum), and a certificate carrying only one of the two is, by (i) and (ii), not a certificate. The suite `verify_variable_coefficient_convergence.py` checks the product–sum expansion, the uniform bound, the constant-coefficient recovery of (9.2), the finite tail bound, and both sharpness examples in exact rational arithmetic (1,169 checks), and accepts only records carrying both hypotheses at exactly this strength.

One hypothesis is used silently in that application and is recorded here: the target $x_*$ is the same at every step. For step-dependent maps $T_n$ whose fixed points move, the error recurrence acquires the target drift $d(x_{*,n+1}, x_{*,n})$ as an additional residual term, and a certificate that omits the drift certifies nothing: alternating the constant maps to $1$ and to $-1$ gives contraction factor $\mathsf Z_{\mathbb R}$ at every step, yet the iterates oscillate and approach neither target. This does not contradict Proposition 9.2a, whose recurrence is stated against one fixed target; it marks the boundary of its application -- a step-dependent reconstruction must either share a common target across steps or carry the drift inside its residual sequence $(\varepsilon_n)$.

# 9.3 Quotient reconstruction for constraint complexes

Let $V^k$ be a graded Hilbert complex with bounded differentials $Q_k:V^k\to V^{k+1}$ satisfying $Q_{k+1}Q_k=\mathsf Z_{\operatorname{End}(V)}$. Assume the images used for the quotient are closed. Put $Z^k=\ker Q_k$, $B^k=\operatorname{im}Q_{k-1}$ and $H^k=Z^k/B^k$. The quotient norm is the distance to the closed boundary subspace. In particular a sequence of exact states can only converge to an exact state in this norm under the closed-image hypothesis. Without it the quotient may be non-Hausdorff; finite matrix ranks cannot certify closed image in the continuum.

Let a bounded idempotent $P:V\to V$ and bounded degree-minus-one map $h$ satisfy, on the declared complex,

$$P^2=P,\quad QP=PQ=\mathsf Z_{\operatorname{End}(V)},\quad I-P=Qh+hQ.\tag{9.4}$$

**Proposition 9.3 (certified representative).** For a closed $x$, $Px$ is closed, $x-Px=Qhx$ is exact, and $P$ sends every exact state to the neutral vector. The map $[x]\mapsto Px$ is a linear isomorphism from cohomology to $\operatorname{im}P$ in each grade. With the quotient norm it is bounded by $\|P\|$ and its inverse has norm at most one.

*Proof.* For a cycle apply (9.4), using $Qx=\mathsf Z_V$. If $x$ changes by $Qy$, its projected representative does not change because $PQ=\mathsf Z_{\operatorname{End}(V)}$. If $Px=\mathsf Z_V$, the same identity shows that $x$ is exact. Every point of the image is closed and fixed by $P$. These facts establish a well-defined bijection. For each boundary $b$, $Px=P(x-b)$ implies $\|Px\|\le\|P\|\|x-b\|$; taking the infimum proves boundedness. The inverse maps a representative $z\in\operatorname{im}P$ to its class, which has norm at most $\|z\|$. $\square$

For an approximate state $x$ (not necessarily closed), the same identity yields $x-Px-Qhx=hQx$ and the certificate

$$\|x-Px-Qhx\|\le\|h\|\|Qx\|.\tag{9.5}$$

This does not declare $x$ physical; it supplies the error in a projected reconstruction and records the nonzero constraint residual. To recover an actual closed class one needs the projection and the hypotheses in (9.4). If a finite implementation uses maps with defects, those defects must be included: for $D=I-P-Qh-hQ$ the corresponding bound is $\|h\|\|Qx\|+\|D\|\|x\|$. Approximate nilpotency and approximate idempotence do not become exact by applying this bound.

Physical BRST complexes can have indefinite kinematic pairings and unbounded operators. The Hilbert metric, closed ranges and bounded homotopy assumed here are additional analytic hypotheses; the theorem is not an automatic proof of the full continuum BRST reduction of all chapters. In the free string's regular lightcone sector positivity is supplied by the conventional physical quotient, not by replacing its kinematic ghost pairing with an arbitrary positive norm. The relation to Chapter 2's finite reduction is precise: a finite exact certificate implies (9.4) on that finite complex, while extending it to a completion requires uniform operator and domain control.

# 9.4 A worked exact recurrence and an adversarial example

Consider the scalar reconstruction on the interval $[-1,1]$, with $T(x)=x/3+1/3$, fixed point $x_*=1/2$. Take $x_{\mathsf Z_{\mathbb N}}=\mathsf Z_{\mathbb R}$ and the exact update $x_{k+1}=T(x_k)$; then $x_k=(1-3^{-k})/2$. The residual is $|x_k-Tx_k|=3^{-k}/3$. Formula (9.3) gives precisely $3^{-k}/2$, the actual error. This is a case where the certificate is sharp. With additive implementation error at most $1/99A$ per update, the asymptotic error is at most $3/199A$, regardless of the signs of those errors, if the iterates remain in the declared domain. For an implementation that might leave the interval, use the same map on the complete real line or enforce a justified admissibility operation.

Contrast the map $T(x)=-x$ on the real line. Its Lipschitz constant is one, it has a unique fixed point at zero, and an exact recurrent sequence starting at one alternates between one and minus one without convergence. Its per-step implementation error $\varepsilon_k$ is zero; its fixed-point residual is $|x_k-Tx_k|=2$ at every step. This counterexample shows why replay verification, even when exact, does not establish convergence without a contractive or other suitable analytic mechanism.

For a field-theory witness a useful route is to combine a certified approximation of the physical map with an appropriate norm and a proved stability estimate. Chapter 8's compact lattice tail (8.15) is one explicit example of a certificate for an infinite sum, not a general contraction theorem for the physical path integral. No claim is made that all gravitational or string dynamics satisfy a contraction; reversible unitary dynamics ordinarily preserve distance rather than contracting it.

# 9.5 Proof-assistant interface and actual verification boundary

The accompanying `formal/WitnessCore.lean` supplies a Lean 4 core with definitions of an encoded carrier, transported unary and binary maps, preservation of composition, quotient descent and a finite abstract formulation of cycle/boundary projection. It is deliberately kept independent of the external contract's software schema. The text of Propositions 9.1–9.3 is the mathematical argument; the Lean source covers selected algebraic statements from 9.1 and 9.3, not the analytic convergence theorem or the full worldsheet BRST complex. The Lean source is compiled and verified in the pinned project on prod4 under the current pin (Lean 4.35.0, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679): all five formal sources compiled with exit code 0 in the toolchain-port job 20261210T033607Z-b5aaab4099 and again at the Rev 16 release gate (job 20261210T044945Z-a052a65705), and the formal sources are byte-identical since that gate; the receipts are in `formal/STATUS.md`. Lean, Lake and Mathlib are not available in the local build environment, so compilation is a prod4 gate step, not a local one. No theorem is described as machine-checked solely because Lean source exists — the compiled status above is the receipt, and it covers only the statements the source actually formalizes.

The Python verification scripts test finite exact instances of the codec, complex, charge lattice, duality and recurrent estimates, symbolic derivatives, and numerical modular transformations. The suite checks an explicit mathematical domain with rational radii and bounded integer charges, rather than asserting truth for all inputs from a passing loop. The analytic proofs establish the corresponding general statements subject to their assumptions. The environment record distinguishes exact rational and symbolic tests, high-precision numerical checks, and unexecuted formalization.

# 9.6 Unified working glossary and proposition guide

| Symbol or role | Meaning and source |
|---|---|
| $W,\mathfrak W$ | Physical witness core and typed envelope; Chapter 1 |
| NC, EG, LV | Non-collapse, evidence gap and layered verification; §1.1.3 |
| $E,D$ | Encoding and inverse on realized carriers; §1.2, §9.1 |
| $\mathsf Z_X$ | Additive identity in carrier $X$, not absence; §1.1.3 |
| REF, VAC | Stationary grade and occupied vacuum, distinct roles |
| $Q,H(Q)$ | BRST differential and physical cohomology; Chapters 2–4, 6 |
| $P,h$ | Certified projection and contracting homotopy; §2.7, §9.3 |
| $\Gamma,\mathcal N$ | Integration chain and normalization witness; Chapter 5 |
| GSO, NS, R | Projection and fermion spin sectors; Chapter 6 |
| $n,w,R,\alpha'$ | KK charge, winding, circle radius, string scale squared; Chapter 7 |
| $\rho,\phi_9,\varphi$ | Log radius, shifted dilaton, canonical radion; Chapter 8 |
| B, S, D | Exact benchmark, proposed vacuum selection, proposed EFT dynamics |
| $\mu$ | Extra EFT mass parameter, not part of the exact SCFT |
| $\widetilde W,\mathcal E$ | Recurrent reconstruction and independent evidence, not physical fields |
| $q,\varepsilon_n$ | In §9.2 only: contraction factor and certified update error |

The separate `INDEX.md` enumerates all numbered propositions and equation identifiers mechanically from the nine manuscripts. It is an editorial navigation aid, not an assertion that every statement is independently proved by a computer. The index uses the equation and proposition identifiers of this book.

## 9.6.1 Primitive evidence categories

The following are the operational meanings used in this book. Administrative statuses describe evidence handling, not new physical variables.

| Category | Meaning |
|---|---|
| `zero` | Additive identity in a specified carrier. |
| `absence` | Expected object or record not present. |
| `unknown` | Claim or value not established. |
| `invalid` | Fails a declared formation or admissibility condition. |
| `empty` | A realized collection with no members. |
| `null` | A carrier-specific degeneracy, such as zero norm; not necessarily the zero vector. |
| `computational_evidence` | Result of an identified computation, with its scope. |
| `theorem` | Statement established by a proof under declared hypotheses. |
| `conjectural` | Proposed but not established. |
| `self_trained` | Record produced by a self-training procedure; not independent evidence. |
| `authoritative` | Accepted under a declared authority and scope; not automatically mathematical truth. |
| `audit_only` | Retained for inspection, not used as an active premise without justification. |
| `active` | Currently used in a declared process. |
| `observation` | Recorded measurement with protocol and uncertainty. |
| `proof` | Derivation with specified premises and rules. |
| `explanation` | Account of a result or mechanism; not necessarily a proof. |
| `fact` | Established claim within a stated evidential scope. |
| `policy_approval` | Permission under a policy, not physical evidence. |
| `human_attestation` | Human assertion or confirmation with provenance. |
| `synthetic_witness` | Constructed example or record, distinguished from observed evidence. |
| `activation_witness` | Record of a declared activation event; not evidence of truth by itself. |

# 9.7 What a fundamental completion would still require

The circle benchmark is a positive existence example in the standard Type II moduli family. The proposed effective law D has a fixed action, a locally stable radion direction with a massless shifted dilaton, a conditional measurable pole and a duality-even potential. It is not yet a consistent new perturbative string theory. In particular the extra potential is incompatible with leaving the entire supersymmetric flat-moduli family unmodified. A successful completion must specify the modified underlying background or worldsheet degrees of freedom and demonstrate the following linked results, rather than importing the benchmark proofs by analogy.

First, derive the effective potential (or another specified potential with a distinguishable prediction) from a full action and state what replaces the unbroken supersymmetry. Demonstrate Weyl invariance, BRST nilpotency, physical positivity and level matching on that action; the linearized spacetime scalar pole alone cannot determine a BRST spectrum. Second, compute the changed vertex algebra, sewing and genus-one measure with all required additional sectors, checking that poles are physical and their residues satisfy Ward identities. Third, establish radiative stability and an appropriate low-energy limit with controlled errors; compactify the remaining dimensions and derive a specified matter/probe sector before comparing with existing experiments. Fourth, derive the duality and strong-coupling behavior of the *modified* theory. Finally, if a replacement for the Born rule or an emergent gravity claim is intended, state its exact dynamics and probability rule, and show that the standard limit is recovered. Neither of these last claims follows from mathematical record reconstruction.

A failure to find a completion is not a proof that none exists. A positive completion must not be asserted until its action and carrier are fixed and its tests passed; a general impossibility theorem would likewise require explicit assumptions and a proof. The distinction is the central application of NC, EG and LV to the research program itself. This book develops the program with one exact example, a separately testable effective hypothesis, continuum reconstruction theorems and an auditable implementation boundary. It does not close all of fundamental physics.

# 9.8 Computational verification summary

The included Python checks are finite conformance tests. Exact arithmetic and symbolic identities are distinguished from numerical sampling. They do not prove arbitrary continuum dynamics.

| Suite | Check scope | Status |
|---|---|---|
| Chapter 1 | Exact codec, certificate and 529 complex-component pairs; 11 malformed records rejected | PASS — finite checks |
| Chapter 2 | Worldline and finite BRST tests | PASS — finite checks |
| Chapter 3 | Finite oscillator and constraint tests; trial coefficients algebra only | PASS — finite checks |
| Chapter 4 | Ten CFT groups, including exact tail bound | PASS — finite checks |
| Chapter 5 | Nine amplitude and regulator groups | PASS — finite checks |
| Chapter 6 | Finite graded, GSO and modular checks | PASS — finite checks |
| Chapter 7 | Nine duality groups, including high-precision samples | PASS — finite checks |
| Chapter 8 | Charge lattice, cocycle, potential, modular and residue checks | PASS — finite checks |
| Chapter 9 | Exact recurrent paths and projection matrices | PASS — finite checks |
| Evidence interface and review regressions | Rational proof checker, invalid certificates, exact modular and lapse-coordinate tests | PASS — finite checks |
| Effective analytic fragment | Integral enclosures, altered records, collar and charge-gas identities | PASS — finite checks of the stated formulas |
| Typed wire and extensions | 236 numeric round trips; 57,364 exact operations; 1,125 integral enclosures; graded contraction, two-form, scalar cut and rate checks | PASS — finite checks of the stated formulas |
| Physical cuts and capstone | Zero-mode ranks, transverse projector, modular blocks, source balance and full amplitude record | PASS — scoped exact and numerical checks |
| Weyl consistency and resonance | Scalar anomaly algebra, compact normalization, first-pole residue, thermal moment and joint Hessian | PASS — finite formula checks |
| Composed string-rate witness | Exact graph replay, dependency and interval validation; partial absorptive spectrum and control-model checks | PASS — scoped deterministic graph and formula checks |
| Lean core | Selected algebraic definitions and typed grammar fragment in source | Compiled and verified — Lean 4.35.0 / Mathlib 56a00585 on prod4, exit code 0; covers the formalized statements only |

The additional typed-wire and analytic/rate verifier checks exact record round-trips and rejection, rational-function enclosure fields, graded tensor contraction and the stated linearized, scalar-cut and kinetic identities. Its test results and scope accompany the book. The scripts and logs do not establish string-level completion. Chapter 10 has a complete continuum amplitude record, with explicit cut, zero-mode and modular tests. A separate suite checks the scalar Weyl-coefficient algebra, circle normalization, first-pole residue, thermal moment and competing-source Hessian; Chapter 11 adds a composed physical rate record and a partial absorptive operator; there are two hundred fifteen Python suites in total. The algebraic no-ghost result applies to the regular relative critical carrier (Chapter 3), and the tensor retraction applies to the doubly relative closed complex (Chapter 4). Neither claim extends automatically to exceptional or semirelative cohomology; Section 10.2 derives these additional complexes for the specified flat bosonic carrier.
