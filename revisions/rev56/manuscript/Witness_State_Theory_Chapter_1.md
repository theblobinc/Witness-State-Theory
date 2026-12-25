---
title: "Witness State Theory"
subtitle: "String Theory — Chapter 1: Physical states and their witnesses"
author: "Hugh Armstrong"
date: "December 2026"
lang: en-US
---

**Foundational chapter.** Typed mathematical identity, bijective numeration, witness-preserving reduction, relativistic time, quantum fields, gravity, relativistic strings and scattering amplitudes with explicit bounds.



**Scope.** The mathematical framework specifies typed witnesses, their admissible transformations and evidence. The compatibility sector uses conventional physical dynamics; additional physical hypotheses are distinguished from mathematical theorems and finite checks. The witness arithmetic is reversible on its declared carriers; it does not eliminate the mathematical additive identity or physical vacuum. No experimental confirmation of independent witness dynamics is asserted. The mathematical witness obligations are defined in Chapter 1; the related Witness Contract [C1–C7] is cited as background.

A physical prediction specifies not only an observable but also the conditions under which that observable exists. The same worldsheet admits multiple coordinate descriptions, the same physical polarization may have multiple representatives, and one amplitude may be assembled through different intermediate channels. An admissible transformation relates those descriptions without identifying information that the transformation has not been shown to preserve.

The central distinction is between a state, a representation of that state, a claim about the state and evidence for the claim. A graviton has neutral mass-squared, a non-neutral state vector and a polarization class subject to gauge equivalence. Those statements can simultaneously hold. A zero-norm vector in an indefinite space can be non-neutral; a vacuum is an occupied state; a missing observation says neither that a vacuum exists nor that a scalar has its additive identity. The theory must retain these distinctions even when their conventional formulas contain the same numeral.

Witness State Theory (WST), in the sense defined in this chapter, is a typed, compositional mathematical framework for constructing, comparing and verifying physical-state descriptions. Its compatibility sector lifts established dynamics into an explicitly witnessed representation. A possible extension in which witness relations enter the dynamical law is a separate research problem, subject to the constraints developed in Section 1.8.

Throughout, **contract** refers to the mathematical and epistemic requirements of the pinned project specification [C1–C7]; **inherited** means a result of conventional mathematics or physics [1–18]; **proposition** identifies a result proved in this chapter under stated assumptions; **hypothesis** identifies a proposed change not established by those results. An evidence label is not a proof by itself.

# 1.1 The witness object and its four foundations

## 1.1.1 From mathematical objects to physical witnesses

Let $\mathcal D$ be an ambient mathematical domain with a declared coefficient field, topology or measurable structure where required, signature, units, conventions and assumptions. Let $X_{\mathcal D}$ be its carrier of representatives. An admissibility predicate $A$ selects a subset $S=\{x\in X_{\mathcal D}:A(x)\}$. A relation $\sim$ on $S$ declares which representatives are physically equivalent for a stated purpose. The physical observable is a map $O:S\to Y$ into its declared output carrier. Let $\Pi$ be a typed evidence record (defined in Section 1.1.5) for claims about admissibility, relations and observable values. The witness is the following physical-state record:

$$W=(\mathcal D,x,A,\sim,O,\Pi).\tag{1.1}$$

The record is supplemented by a typed envelope

$$\mathfrak W=(W,\mathcal C,\mathcal N,\mathcal B,\mathcal T,\mathcal E,\mathcal R).\tag{1.2}$$

Here $\mathcal C$ is canonical object identity and ambient context; $\mathcal N$ is a notation and arithmetic profile; $\mathcal B$ is a family of declared mathematical bridges; $\mathcal T$ is a temporal profile when relevant; $\mathcal E$ contains claim types, scope and evidence status; $\mathcal R$ supplies replay assumptions and verification procedures. Optional fields have an explicit typed absence, not an arbitrary neutral scalar. Equation (1.2) is a proposed physics-facing profile of the contract, not a claim that the contract has already standardized this exact tuple. The six-component core remains recoverable by projection.

The CanonicalMathObject and AmbientContext records of [C2] distinguish the canonical payload from its notation, normalizer, serializer, assumptions, construction witnesses and source witnesses. We use that separation here: canonical identity must be independent of display-only notation under a declared equality rule. A digest is useful for matching serialized records but is not a proof of equality of mathematical or physical objects. In particular a normalizer must not identify gauge orbits, isomorphism classes or analytic functions merely because two finite fingerprints agree.

For a polarization witness the domain specifies the metric and momentum shell; the representative contains momentum and polarization; admissibility contains the transversality equation; equivalence specifies permitted longitudinal shifts; the observable could be a scattering matrix element; evidence contains the explicit gauge shift or the proof of its decoupling. The notation layer may change, the physical domain need not.



**Proposition 1.1 (observable descent).** If $\sim$ is an equivalence relation on $S$, the map $O$ descends uniquely to $\overline O:S/\sim\to Y$ precisely when $x\sim y$ implies $O(x)=O(y)$.

*Proof.* If $O=\overline O\circ\pi$, equal classes have equal output. Conversely define $\overline O([x])=O(x)$. The assumption makes this independent of the representative; surjectivity of the quotient map $\pi$ establishes uniqueness. This does not make $O$ injective: equal outputs alone do not establish equivalent states. The domain and the declared relation determine the quotient.

## 1.1.2 The four pillars as mathematical obligations

The Four Pillar Corpus Map [C1] organizes the contract under Syntax of Evidence, Pragmatics of Authority, Semiotics of Replay and Metaphysics of Non-Collapse. Their use in this chapter is a physics adaptation, not the identification of administrative authority with physical causation.

| Pillar | Obligation in a physical-state calculation |
|---|---|
| Syntax of Evidence | Form a typed statement with explicit premises, operations, carriers and conclusion. An inference records its rule and premise witnesses. |
| Pragmatics of Authority | Declare assumptions, applicable approximation, regime and strength of claim. A computed result cannot become a theorem or observation by relabeling. |
| Semiotics of Replay | Preserve conventions, units, initial/boundary conditions, branch, regulator, algorithms, error bounds and criteria needed to repeat the result. |
| Metaphysics of Non-Collapse | Preserve distinctions between semantic, mathematical and evidential states; require justification for any identified equivalence or status transition. |

For instance, a local equation of motion, a physical mass-shell restriction and an experimental statement about the spectrum occupy distinct claim types. A proof of one is not necessarily evidence of another. A conjunction of two claims records both premises; its truth conditions and domain must be stated. The original contract includes policy and delegation machinery: its mathematical adaptation uses admissibility, proof obligations and scope, not software permissions as laws of nature.

## 1.1.3 Non-collapse axioms and neutral roles

The contract [C3] names twenty-one primitive categories, including `zero`, `absence`, `unknown`, `invalid`, `empty`, `null`, `computational_evidence`, `theorem`, `conjectural`, `self_trained`, `authoritative`, `audit_only`, `active`, `observation`, `proof`, `explanation`, `fact`, `policy_approval`, `human_attestation`, `synthetic_witness` and `activation_witness`. Its three axioms forbid unlicensed category mergers, promotion by repetition and promotion without layered verification. The following physical formulation instantiates those rules.

**NC — non-collapse.** Distinct typed predicates, carriers or evidence categories remain distinguishable unless an explicit bridge states the identification and verifies its scope. A quotient may identify representatives by a proved relation; it must not erase the distinction between the quotient class and a representative.

**EG — evidence gap.** Repeating a claim or recomputing an identical expression with identical assumptions does not by itself justify a stronger epistemic status. Any promotion requires a new applicable verification or evidence record, such as a proof, independent check or observation with calibration.

**LV — layered verification.** A claim must pass formation, scope/admissibility, replay and non-collapse checks appropriate to its asserted strength. Passing those checks is not a universal truth oracle; a mathematical theorem still needs a proof and a physical assertion requires relevant physical evidence.

These are requirements on the construction and interpretation of witnesses. They are not axioms about wavefunction collapse or additional forces.

A single notation profile applies throughout this book. For any declared additive carrier $X$, $\mathsf Z_X$ is its additive identity, and $\widehat{\mathsf Z}_X=E_X(\mathsf Z_X)$ is its encoded identity. The subscript is mandatory for a witness-neutral symbol; there is no untyped witness token. A conventional decoded identity glyph of the DEC profile (including the reference subscript in $L_{\mathsf Z_{\mathbb N}}$) is allowed only as an ordinary mathematical constant or label, not as a serialized witness or an evidence status. The unit is $\mathsf U_K$ for scalars or $\mathsf I_V$ for an identity map; $\mathsf I$ is the identity on the stated operator domain. Write $\operatorname{NullNorm}(v)$ for $\langle v,v\rangle=\mathsf Z_{\mathbb R}$ in a Hermitian pairing, not $v=\mathsf Z_V$. More general bilinear pairings use their declared scalar carrier.

The following table is normative for the physics profile in this book. It is a specialization of the contract, not a claim that the archive already standardizes these physics spellings. A short carrier name is a typed alias for the domain declared in the calculation; the machine record retains its full type, grading, units and source/target spaces.

| Mathematical or record role | Canonical notation / serialization |
|---|---|
| Integer scalar | $\mathsf Z_{\mathbb Z}$; `ADD_ID:Z` |
| Rational scalar | $\mathsf Z_{\mathbb Q}$; `ADD_ID:Q` |
| Real scalar | $\mathsf Z_{\mathbb R}$; `ADD_ID:R` |
| Complex scalar | $\mathsf Z_{\mathbb C}$; `ADD_ID:C` |
| General coefficient carrier | $\mathsf Z_K$; `ADD_ID:<carrier-id>` with a declared $K$ |
| Vector or state | $\mathsf Z_V$; full vector-space identifier required |
| Operator or graded linear map | $\mathsf Z_{\mathrm{Op}}$; domain, codomain and degree required |
| More explicit operator carrier | $\mathsf Z_{\operatorname{Hom}(V,W)}$ or $\mathsf Z_{\operatorname{End}(V)}$ |
| Field, tensor, differential form | $\mathsf Z_{\mathrm{Fld}}$, $\mathsf Z_{\mathrm{Ten}}$, $\mathsf Z_{\mathrm{Form}}$; component or bundle type required |
| Exterior or Grassmann carrier | $\mathsf Z_\Lambda$; identify the exterior algebra and grade |
| Distribution | $\mathsf Z_{\mathrm{Dist}}$; test space required |
| Reference grade | `REF` (occupied grade); not a scalar-absence token |
| Vacuum | `VAC` (occupied state with sector and normalization) |
| Empty collection | `Empty`; cardinality statement, not a state vector |
| Missing / unresolved / invalid evidence | `Absent` / `Unknown` / `Invalid`; no scalar value inferred |

The serializations `ADD_ID:Z`, `ADD_ID:Q`, `ADD_ID:R`, `ADD_ID:C` are type-qualified strings: their final letters name the scalar carriers, not digits or interchangeable names for an empty record. A non-scalar identity may be serialized as `ADD_ID:<carrier-id>` only with the complete carrier record. `REF` is the mode-label encoding of the integer identity, not a competing generic scalar serialization. A positive-baseline profile may encode an identity by its baseline magnitude instead, as in Section 1.2.3; its declared decoder establishes the equivalence to the same decoded identity. The symbols $Z[J]$, $Z_{\rm R}^{\rm osc}$ and $Z_R$ used for generating functions or partition functions are ordinary named functions, not witness-neutral tokens. All companion chapters inherit this table.

| Typed expression | Meaning and necessary check |
|---|---|
| $p=\mathsf Z_V$ | Every component of the momentum is neutral. |
| $p^2=\mathsf Z_{\mathbb R}$ | Lorentzian null shell; momentum may be non-neutral. |
| $Q\psi=\mathsf Z_V$ | Closed representative for a differential on the declared domain. |
| $\psi=Q\lambda$ | Exact representative; provide an admissible preimage. |
| $Q^2=\mathsf Z_{\mathrm{Op}}$ | Nilpotent composition; verify operator domains. |
| $|\mathsf{VAC}\rangle$ | Occupied reference state with specified normalization and sector. |
| $\mathsf{REF}$ | Stationary Fourier or oscillator label, not a missing slot. |
| $\mathsf{Absent}$ | Expected record not supplied; no scalar assertion. |
| $\mathsf{Unknown}$ | Status unresolved; no inferred value. |
| $\mathsf{Invalid}$ | Failed admissibility, typing or domain test. |

An empty collection, an undefined quotient, a null implementation pointer, an explicit contradiction and a geometric origin are likewise different types [C2]. A null norm in a Lorentzian or ghost pairing is not the implementation category `null`. The same state can satisfy several compatible mathematical predicates: a vacuum may have neutral momentum, for example. Non-collapse does not force those predicates to be disjoint.

**Type, identity, and physical supply.** Three questions are asked of every record in this book, and they are distinct; this paragraph states their separation once, and every later use cites it rather than restating it. (i) *Type:* is the record well-formed — does it satisfy the field list and typing discipline of its registered kind? Well-formedness is a property of the record's shape, decidable by the kind's checker, and it constrains no value. (ii) *Identity:* which object does the record identify — which member of the kind's fibre over the collapsed data does it pin down? A well-formed record may leave its object underdetermined, and an identification is complete only when the record carries every field its kind proves necessary to separate the fibre. (iii) *Physical supply:* has the identified object actually been delivered — by a construction in the book's own carrier, or by a named external computation or observation? Supply is an event in the world, not a property of a record: no field of a kind, and no flag asserting that supply has occurred, is itself the supply. No one of the three implies another. A record can be well-formed at arbitrary values and so identify nothing (Proposition 11.5l: well-formedness is not supply, and the flag is not the vertices). A kind can carry a complete identification record — every field necessary, and sufficient on its registered classes — while the supply remains external and undelivered (Proposition 11.6z: the eleven-field identification record for the wrapped D0). And a supply claim is audited field by field against the separation: a bare value without its normalisation and background data fails at identity, before supply is even asked (Proposition 11.5k, whose status flags record separately whether values were supplied and whether genuine components were supplied). Where this book says a record is *missing*, the missing one of the three is named: a type gap, an identity gap, or a supply gap — never an undifferentiated absence.

## 1.1.4 Canonical equality and mathematical bridges

The canon [C2] distinguishes literal, alpha-equivalent, definitional, propositional, isomorphic, equivalent, Morita-equivalent, derived-equivalent, numerically close and conjecturally correspondent modes. We retain the distinction rather than assigning all such cases the symbol of literal equality. A verified gauge relation is generally equivalence under a declared relation; a change of basis is an isomorphism; a numerical interval is a proximity claim; a proposed strong-coupling correspondence may be conjectural. Equal values of one observable are insufficient to prove a full equivalence of theories.

A physics adaptation of MathBridgeRecord has source and target objects and domains, a map $T$, specified invariants, expected loss, proof status, replay identity and supporting witnesses. A bridge may be a partial transformation, an embedding, a reduction, a correspondence or an isomorphism. Its permitted composition depends on those types.

**Proposition 1.2 (scoped bridge composition).** Suppose $T:S_A\to S_B$ and $U:S_B\to S_C$ map admissible representatives into admissible representatives, respect the relevant equivalence relations, and satisfy $O_B T=O_A$ and $O_C U=O_B$ on their domains. Then $UT$ respects the equivalences and $O_C UT=O_A$. If both induce bijections on the respective quotient spaces, so does their composition.

*Proof.* Apply each preservation identity in order. For equivalent inputs, the first map gives equivalent intermediate inputs and the second gives equivalent outputs. In the bijective case the inverse is the composition of the quotient inverses in reverse order. For partial maps restrict the domain to points on which both are defined. For approximate bridges, let $(Y_A,d_A)$, $(Y_B,d_B)$ and $(Y_C,d_C)$ be the observable metric spaces, and let $F:Y_A\to Y_B$ and $G:Y_B\to Y_C$ be the reference observable transformations. Assume $d_B(O_B(Tx),F(O_A(x)))\leq\epsilon_T$ and $d_C(O_C(Uy),G(O_B(y)))\leq\epsilon_U$ on the applicable domains, including $y=Tx$. Assume $G$ is $L$-Lipschitz on a set containing both intermediate observable values. These are approximate, not exact, intertwining identities. The triangle inequality gives $d_C(O_C(UTx),G(F(O_A(x))))\leq\epsilon_U+L\epsilon_T$. For the same observable carrier take $F$ and $G$ as identities and $L=1$. The preceding exact quotient statement is not inferred from this estimate.

Canonical representation does not guarantee a global canonical representative of a gauge orbit. A locally convenient gauge may require a chart, fail on a singular locus or intersect an orbit more than once. Record the chart and its domain; a numerical identifier cannot cure these obstructions.

## 1.1.5 Evidence semantics, scoped judgments and effective replay

The evidence field is not an extra coordinate of a particle or string. It is a finite record for a particular typed claim. Fix a language of well-formed judgments $\Gamma\vdash C$, where $\Gamma$ lists the assumptions, carrier, units, operators and their domains, and $C$ is a predicate or equation in that language. Its semantic meaning is that every admitted interpretation satisfying $\Gamma$ satisfies $C$. A proof system is sound for this meaning if every accepted derivation has that property. In applications with continuous carriers the axioms, analytic hypotheses and physical inputs must be supplied separately; the finite checker below is not a decision procedure for those carriers.

Define a claim record as $c=(\Gamma,C,k,s)$, where $k$ identifies the claim kind (instance equality, universally quantified statement, conditional bound, observation or hypothesis) and $s$ identifies its declared scope. An evidence entry is $e=(c,m,d,v)$: $m$ is the method identifier and version, $d$ the supplied derivation, numerical certificate or observation record, and $v$ the checker or declared inference system. A verification judgment $\operatorname{Check}(c,e)$ returns accepted, rejected or unknown; an accepted judgment is always relative to the semantics of $m,v$ and the scope of $c$. Unknown includes missing evidence and unsupported methods; it is not a false mathematical statement. Rejection means the proposed certificate fails, not necessarily that the claim is false. A counterexample is a different certificate: an admissible input and checked violation of the universal predicate.

In (1.1), $\Pi$ is a finite family of these entries keyed to the individual claims $A(x)$, $x\sim y$ when asserted, and $O(x)=o$ or a specified enclosure of $O(x)$. An unsupported entry cannot establish its claim. $\mathcal E$ in (1.2) is the set of claim records and their current evidence judgments; $\mathcal R$ specifies the replay procedure, including executable checker identity, input values, domains, precision, termination assumptions and the output predicate it checks. Neither a hash nor a replay log alone is a proof. The constructor $\operatorname{Witness}(x,\mathcal D,A,\sim,O,\Pi)$ in (1.11) forms (1.1) with these types; formation does not imply that every entry has been accepted. For a physical observation $d$ records the preparation, apparatus, units, uncertainty, calibration and reported outcome; checking it does not deductively establish a fundamental law.

**A concrete finite proof interface.** For closed rational expressions, take a typed grammar with rational constants and binary addition, subtraction, multiplication and division, where division is admitted only for nonzero denominator. A claim is $(\mathbb Q,t,u)$ asserting equality of two closed expressions. The certificate contains a postorder list of rational values for each node of both expression trees. A deterministic verifier checks each leaf against the literal, checks each internal value against the exact operation on its already checked children, rejects an undefined division, and accepts precisely when the two root values are equal and no extra nodes remain. For any accepted certificate, the asserted equality holds: induction on the ordered nodes establishes that each checked value is the mathematical evaluation of its subtree. Conversely, every well-defined true equality in this finite grammar has such a certificate obtained by evaluation. Termination follows from the finite tree and exact rational arithmetic. This is an instance-level soundness and completeness statement for a specified decidable language, not a universal mathematical proof system.

A concrete quotient witness is equally explicit. Given finite rational matrices $Q_{k-1},Q_k$ with $Q_kQ_{k-1}=\mathsf Z_{\operatorname{Mat}}$, a cycle claim supplies $x$ and the exact product $Q_kx=\mathsf Z_{\operatorname{Vec}}$. An equivalence claim supplies two cycles $x,y$ and a rational primitive $a$ such that $x-y=Q_{k-1}a$. The verifier checks the matrix dimensions, complex identity, cycles and equality independently. Soundness follows directly from the definition of the quotient; exact Gaussian elimination can decide whether a primitive exists. Failure of a supplied primitive is not a proof of inequivalence; an exact linear functional annihilating the image and nonzero on $x-y$ certifies inequivalence. This works in finite rational dimension, not without additional hypotheses on domains or closed ranges in the continuum.

**Inference policy.** NC is implemented by disjoint typed claim and evidence constructors; an equality of serialized strings is not an equality across their carriers. EG is implemented by aggregating a set of distinct accepted evidence entries rather than counting repeats: adjoining the same entry leaves the set unchanged, so a status determined by that set cannot change. A universal theorem requires a sound derivation of the quantified judgment, not any number of closed-instance certificates. LV requires formation, applicability, replay and correct claim-kind checks before acceptance. These are explicit restrictions on inference and record interpretation, not independent axioms of spacetime. Their operation can be tested by malformed claims, incorrect node values, scope substitution and duplicate entries. The supplied finite checker demonstrates this restricted interface; all broader analytic and physical claims still require their own arguments.

# 1.2 Bijective witness arithmetic and mathematical transport

## 1.2.1 Four layers of representation

The Positive-Baseline Polygonal Computation specification [C4] separates meaning, notation, recursive computational structure and physical encoding. Each layer has its own equality and failure modes. The number is not its written string, a local aggregate is not its live codeword, and an active physical signal is not automatically a true statement about the source. This chapter adopts those distinctions and extends the representation to mathematical domains needed by relativistic and quantum theory.

For readability the mathematical exposition uses ordinary operation glyphs, fractions, decimal scientific units and standard analytic functions on the *decoded* carrier. In the witness profile, actual finite integer numeral strings are bijective; neutral identities are printed as typed symbols rather than a universal digit. The bridge equations below define exactly how every arithmetic formula is evaluated on the encoded carrier. Conventional notation in cited names, bibliographic dates, physical constants, section labels and the decoding glossary is not an encoded numeral. The string `26` is not self-identifying: it happens to denote twenty-six under both ordinary decimal and bijective base ten. A record must carry its profile, carrier, alphabet, baseline and sign convention, even when its payload string coincides with another profile. For example, the tagged decoded integer 26, the bijective magnitude word `26`, and the unity-baseline encoding `27` of the nonnegative payload 26 have different types. Displayed physical equations use decoded mathematical values; a codeword is only interpreted by its declared profile. The notation $\mathsf Z_X$ denotes the mathematical additive identity of $X$, not a serialized token. Earlier revisions presented the book in two layers — a typed operational interface over a decoded layer in which the ordinary decoded glyph for that identity remained in use — and stated that presentation honestly as a licence, not as a completed elimination. That licence is REVOKED as of Rev 44 by the DUO zero-consistency scope decision (Hugh, 2026-12-14; registered as an axiom-witness record in Section 11.6.24(vi) and executed as the pass of Section 11.6.28): DUO-math is used consistently throughout the document — every vanishing is a typed vanishing record, every additive identity is the typed empty-magnitude record of its carrier, explanatory notation carries the same discipline, and counts and example values are rendered in bijective base ten (digits 1–9, A for ten, the empty-magnitude record for the empty magnitude; no zero digit). The WST1 `DEC` profile of Section 1.2.1.1 is retained only as a labelled external wire profile — the literature-facing decoding glossary — and is not the book's own notation. Section 11.6.28 records the pass's pinned display convention, its audit method, and its current state; until that state reads complete, occurrences swept by the audit are classified there, not silently licensed here.

### 1.2.1.1 An explicit typed byte-level interface

Printed mathematical prose is not the input language of a verifier. To remove context-dependent layer inference at the operational boundary, define the following small canonical wire profile, WST1. Each record is a single ASCII byte string; there is no whitespace, escaping, case folding, inferred carrier or omitted field. Fields are separated by a literal vertical bar. The grammar consists of these alternatives (the names at the right are grammar metavariables, not bytes):

```
WST1|D|Z|DEC|<signed-integer>
WST1|D|Q|DEC|<numerator>/<denominator>
WST1|E|Z|B10U|ADD_ID:Z
WST1|E|Z|B10U|<sign>:<word>
WST1|E|Q|B10U|ADD_ID:Q
WST1|E|Q|B10U|<sign>:<word>/<word>
WST1|S|NONE|STATUS|<status>
```

Here D is decoded, E encoded, S a record status. Z and Q denote the dimensionless integer and rational carriers. DEC is ordinary decimal, B10U is the signed unity-baseline profile with the alphabet `123456789A`. A decoded integer is either the DEC identity token, a positive decimal without leading zero, or that positive decimal preceded by `-`; decoded rationals have a signed numerator and a strictly positive denominator in reduced terms, including the unique rational identity, spelled with the identity numerator over the unit denominator. The numerator follows exactly the signed-integer grammar above: the signed spellings of that identity token, and leading-glyph numerators, are explicitly excluded. The sign in an encoded nonzero record is `POS` or `NEG`, and each word is nonempty with exactly the declared alphabet. Integer magnitude is the bijective word for $|x|+1$; rational magnitude is the reduced numerator and denominator of $|x|+1$, each in bijective base ten. A signed magnitude decoding to zero or less, or a nonreduced rational, is inadmissible. The only status payloads are `Absent`, `Unknown`, `Invalid`; none is a numerical value. This profile is deliberately restricted to Z and Q; the real and complex component records in Section 1.2.4 are not silently accepted under it. The profile is dimensionless and does not certify units in arbitrary physics expressions.

For example `WST1|D|Z|DEC|26` and `WST1|E|Z|B10U|POS:27` denote the same integer after decoding, but are not equal byte strings. The word `26` alone is not a record. `WST1|D|Q|DEC|` carrying the DEC identity payload and `WST1|E|Q|B10U|ADD_ID:Q` are distinct typed records; no status is an identity value. A parser returns a tagged tuple (layer, carrier, value), not a bare number. Conversion between layers is a separate operation; arithmetic in this profile requires explicit layer and carrier, and rejects a mixed pair until a declared conversion has been performed. In particular integer-to-rational promotion is not implicit. Division is not included in the integer operation fragment.

**Canonicality argument.** The field separators cannot occur inside the accepted payload grammar, and the fixed alternatives have disjoint layer/carrier/profile prefixes. The decimal grammar and reduced fractions have unique spelling. The bijective digit recursion of (1.3) is injective, and the offset and sign have unique inverses on the declared nonzero magnitude domain. The zero case has a separate spelling. Thus within each declared numeric layer and carrier, encoding followed by parsing is the identity on mathematical values, and parsing followed by encoding is the identity on accepted byte strings. Cross-layer semantic comparison is possible only after explicit decoding, and cross-carrier comparison only after a declared embedding. This closes the ambiguity for this wire grammar, not for arbitrary printed mathematics. No finite grammar for all exact real numbers is claimed. The executable checker accompanying Section 9.8 enforces exact canonical round trips, rejects invalid records and tests operations against independent rational arithmetic. The reference implementation limits records to 3A96 bytes as a resource policy; exceeding that bound is a resource failure, not a semantic assertion about the unbounded grammar.

## 1.2.2 Positive integer numerals

For integer base $B\geq1$, let the ordered alphabet be $\Sigma_B=(\sigma_1,\ldots,\sigma_B)$ and assign $d(\sigma_i)=i$. For a nonempty word $s=s_1\cdots s_m$ define

$$\operatorname{val}_B(s)=\sum_{i=1}^{m}d(s_i)B^{m-i}.\tag{1.3}$$

For $B>1$ and a positive integer $n$, the unique last digit is $r=1+((n-1)\bmod B)$, and the prefix value is $q=(n-r)/B$. Then $n=Bq+r$, $1\leq r\leq B$ and $q<n$. If $q=\mathsf Z_{\mathbb Z}$ the prefix terminates; otherwise apply the same step. For $B=1$ the unique word is $n$ copies of the single symbol, and the recursion also terminates. Uniqueness follows by the remainder rule and induction on $n$. A neutral integer is a separate typed word `ADD_ID:Z`, not an empty record. The source allows several conventions for neutral payload; the present profile chooses explicit typed strings.

For bijective base ten use the alphabet `123456789A`, with the literal digit `A` denoting ten. The digit is a character in a numeral word (mathematically $\sigma_B$ for $B=A$), not the admissibility predicate $A$ in (1.1), not a physical area, and not a coefficient named $A$ in an integral calculation. Ordinary values ten, eleven, twenty, one hundred, and one thousand have words `A`, `11`, `1A`, `9A`, and `99A` respectively. A sequence address begins at one even when its associated excitation grade is neutral. The reference grade occupies address one; a grade $n>\mathsf Z_{\mathbb Z}$ has positive address $n+1$. The number of entries, the grade and the address are different mathematical fields.

## 1.2.3 Positive-baseline operations

Let $v\geq\mathsf Z_{\mathbb R}$ be a nonnegative payload and $\tau>\mathsf Z_{\mathbb R}$ a fixed baseline. The source construction [C4] is

$$E_\tau(v)=v+\tau,\qquad D_\tau(P)=P-\tau.\tag{1.4}$$

Its image is $[\tau,\infty)$ (intersected with the shifted payload domain where applicable). $D_\tau E_\tau=\mathrm{id}$ and $E_\tau D_\tau=\mathrm{id}$ on this image. Transport addition, subtraction, multiplication and division by decoding their arguments and re-encoding the result:

$$\begin{aligned}
P\oplus_\tau Q&=P+Q-\tau,\\
P\ominus_\tau Q&=P-Q+\tau,\\
P\otimes_\tau Q&=(P-\tau)(Q-\tau)+\tau,\\
P\oslash_\tau Q&=\frac{P-\tau}{Q-\tau}+\tau.
\end{aligned}\tag{1.5}$$

Subtraction is admitted on the nonnegative domain only when $D_\tau(P)\ge D_\tau(Q)$; division requires a non-neutral denominator and a result in the declared domain. A saturating subtraction is a different operator, not an algebraic inverse. For a unity baseline, codeword one is the additive identity; codeword two is the multiplicative identity. The number one in the decoded domain has not become the additive identity. Mixed baselines must carry their profiles; addition with result baseline $\tau_R$ uses $P+Q-\tau_P-\tau_Q+\tau_R$.

## 1.2.4 Signed, rational, real and complex extensions

A fixed offset cannot keep all negative real numbers positive. To extend the source specification without losing signed values, define a disjoint tagged carrier

$$\mathcal S_K=\{\texttt{ADD\_ID}:K\}\sqcup(\{+,-\}\times K_{>\mathsf Z_{K}})$$

for $K=\mathbb Z,\mathbb Q,\mathbb R$. Encode a neutral scalar as its typed word and any other $x$ as $(\operatorname{sgn}x,E_\tau(|x|))$ with magnitude in the positive-baseline image. Decode using the sign and $D_\tau$. The positive magnitude must be strictly positive after decoding; reject a signed neutral magnitude to prevent duplicate canonical representations. This is a bijection onto the valid code domain by construction. Sign negation swaps the two sign tags and fixes the typed identity. On rational payloads represent the non-neutral magnitude by a reduced pair of positive integers $(a,b)$ with $\gcd(a,b)=1$; serialize both via (1.3). Division by a neutral scalar is undefined, not absence. Integer division, exact rational division and finite-precision real approximation are distinct profiles.

For $\mathbb R$, take mathematical real values as payloads; an exact real need not have a finite computable representation. A real object may be a symbolic expression, a specified constructive representation, or an interval enclosure with explicit error and refinement rules. A finite interval is not a bijective encoding of every real it encloses. For $z=x+iy$ in $\mathbb C$, define $E_{\mathbb C}(z)=(E_{\mathbb R}(x),E_{\mathbb R}(y))$. This product encoding is bijective as a mathematical map. Complex conjugation changes the sign of the imaginary component. Multiplication transports the two real operations giving $xu-yv$ and $xv+yu$ for $z(x,y)$ times $w(u,v)$. The encoded complex additive identity consists of two independently typed neutral components; the encoded unit has real component one and neutral imaginary component.

**Canonical complex serialization.** Distinguish the mathematical product encoding from its wire representation. The two neutral real components serialize as the single complex token `ADD_ID:C`. Every other complex value serializes as an ordered `COMPLEX` record with two real-component encodings; reject a pair of neutral components in that record to avoid duplicate wire forms. The decoder expands the neutral token into the ordered pair of real additive identities. The complex token is not a real or rational identity token and does not denote absence. For the executable exact profile, restrict the two real components to rational values, with unity baseline and canonical reduced positive shifted magnitudes encoded using bijective digits. Reject invalid digits, nonpositive decoded magnitudes, noncanonical ratios and wrong carrier tags. The inverse exists by the component inverse and the disjoint neutral/non-neutral cases; no finite encoding of arbitrary real numbers is asserted. The finite test in §1.7.3.1 exercises round-trips, cancellation, conjugate products and malformed records on 529 ordered rational pairs and 11 rejection cases. The record-level test does not establish interoperability of an unspecified byte-level serialization format.

An example: the real payload $-3$ with unity baseline has signed code `NEG:4`, the payload $+3$ has `POS:4`, and their transported sum is `ADD_ID:R`, not a missing signal. The product is `NEG:A` in the bijective decimal code profile because the magnitude nine has encoded value ten. For complex payloads $1+i$ and $1-i$ the product is two with neutral imaginary component; cancellation in that component does not erase the complex scalar.

## 1.2.5 Transport theorem for all declared operations

**Proposition 1.3 (algebraic transport by definition).** For any collection of typed carriers $X_i$ and bijections $E_i:X_i\to\widehat X_i$ with inverses $D_i$, define for every operation $f:X_1\times\cdots\times X_k\to Y$,

$$\widehat f(\widehat x_1,\ldots,\widehat x_k)=E_Y\bigl(f(D_1\widehat x_1,\ldots,D_k\widehat x_k)\bigr).\tag{1.6}$$

Then every well-typed finite expression formed from these operations satisfies $D_Y(\widehat t(E_1x_1,\ldots,E_kx_k))=t(x_1,\ldots,x_k)$. A predicate is transported by precomposition with the decoders. A partial operation has the transported domain, not an artificially extended domain. For the effective version of this proposition, assume in addition finite codes with decidable validity, computable encoders and decoders on the declared effective inputs, and computable operations on their admissible domains. Under these hypotheses the transported finite expression is computable by composition. No computability claim is made for the abstract version.

*Proof.* Induct on the expression tree. The statement for variables follows from $D_iE_i=\mathrm{id}$. At an operation node the induction hypothesis recovers the payload arguments, and $D_YE_Y$ removes the result encoding. Relations are preserved by substitution. Hence associative, distributive, graded and identity laws hold in the image whenever the original laws hold in the declared domain. Conversely, apply the decoder to an encoded identity. In particular no change of numerical syntax can remove a non-neutral anomaly in the decoded algebra.

The proposition is a change-of-representation identity, not an independent theorem about string dynamics, algorithms or implementation correctness. For effective replay, restrict to representations with decidable validity on finite codes and computable encoding and decoding on the declared effective inputs, and to operations with verified implementations on their stated domains. Arbitrary bijections of abstract carriers need not be computable. A total exact real-number codec on finite strings is impossible by cardinality; computable real presentations may still have undecidable equality. The transported topology does not prove convergence in a separately chosen implementation metric. Section 1.1.5 gives independent proof obligations for such an implementation.

For vectors and tensors encode components in a declared basis, with rank, coefficient field, units and index types retained. A basis change $T$ becomes $E_{V'}\circ T\circ D_V$. Tensor product and contraction transport as operations, not as arithmetic on flattened storage addresses. For a Grassmann algebra with ordered generators $\theta_i$, represent each exterior monomial by its ordered positive generator addresses and encode coefficients separately. The unit corresponds to the empty monomial product, not an absent algebra element. With $i\ne j$, $\theta_i\theta_j=-\theta_j\theta_i$, and $\theta_i^2=\mathsf Z_{\Lambda}$; the encoded products obey the same relations. Operator domains, dense subspaces, composition order and grading remain declared. For $A$ of grade $a$ and $B$ of grade $b$ the graded bracket is $[A,B]_{\rm gr}=AB-(-1)^{ab}BA$; its transported bracket is given by (1.6).

For functions, distributions and Hilbert spaces the profile transports the *objects*, not arbitrary finite approximations. A distribution is a continuous linear functional on a declared test space; its pairing, derivatives and support are transported with the spaces. For a topological carrier transport open sets by $E$ so that $E$ is a homeomorphism by construction. For a Hilbert space use the pulled-back vector operations and pairing $\langle\widehat v,\widehat w\rangle_{\widehat V}=\langle D\widehat v,D\widehat w\rangle_V$ (or its scalar encoding). Completeness and convergence are preserved for that transported metric. An integral is transported through its measure and function space; a finite quadrature remains an approximation. This extension does not supply existence of a functional measure, convergence of a path integral, or a finite representation for every state.

## 1.2.5.1 Sector separation: Compatibility Transport and Native Witness Evolution

Proposition 1.3 transports operations through an encoding. The book also contains operations that are not transports of anything: the zero-type arithmetic of §11.1.3–§11.1.4 acts on typed vanishing data directly, and no scalar operation sits underneath it. This subsection names the two sectors distinctly, so that a claim made in one is never read as a claim in the other. The separation is definitional only: it introduces no dynamics, no evolution law in time, and no physical claim.

**The scalar projection.** Let $\widehat X$ be a typed carrier and $X$ its conventional scalar carrier. The projection $D_X:\widehat X\to X$ assigns to a typed object its scalar value, forgetting its type data; in the vanishing case it is the collapse map of §11.1.3, whose fibre over the typed identity value contains every zero type. A declared section $E_X:X\to\widehat X$ chooses, for each scalar value, one canonical typed representative (for a vanishing scalar, the declared canonical zero type). Then $D_XE_X=\mathrm{id}_X$ exactly, while $E_XD_X$ is not the identity on $\widehat X$ in general: it replaces every typed object in a fibre by the fibre's canonical representative. Conventional scalar arithmetic is thereby reclassified: it is arithmetic on the image of $D_X$ — quotient arithmetic, in which an equality is an equality after projection, not a typed identity. This is the hierarchy of Proposition 1.3 read in the direction the rest of the book uses: the typed carrier is primary, and the scalar carrier is its quotient.

**Compatibility Transport.** An operation belongs to the *Compatibility Transport* sector when it is defined, as in (1.6), by $\widehat f=E_Y\circ f\circ D_X$ for a scalar operation $f$ — decode, compute conventionally, re-encode. Every operation of §§1.2.1–1.2.5 is of this form. Two consequences are immediate from the definition. First, a transported operation's output depends on its inputs only through their scalar values: typed objects in the same $D_X$-fibre give the same transported output. Second, the sector inherits exactly the scalar laws and adds nothing: a transported identity is a scalar identity after projection, and the sector supplies no dynamics, as §1.8.1 already states for bijectively transported physics.

**Native Witness Evolution.** An operation belongs to the *Native Witness Evolution* sector when it is specified by a typed rule on the carriers themselves, with no factorisation through a decode step in its definition: a native operation $N:\widehat X\to\widehat Y$ is given by what it does to type data. The book's instances are the zero-type product, quotient and sum rules of §11.1.3 (Proposition 11.1a), the typed composition rules audited in §11.1.4, and the type evaluator of the ZeroTypeKernel, whose soundness theorem (§11.1.6) computes the type of an expression from the types of its leaves without passing through collapsed values. A native operation refines its scalar shadow where one exists — projecting a native product gives the scalar product of the projections — but it is not determined by that shadow: typed lifts of one scalar value can have different native products, which is exactly the information the Compatibility Transport sector discards. Native operations compose natively: the composite of typed rules is a typed rule, and for the registered fragment its associativity and soundness are the mechanically checked content of §11.1.6 and the accompanying suite. The word "evolution" in the sector's name refers to the stepwise action of typed rules on typed carriers along an expression, not to time evolution of a physical system.

**Separation, stated once.** The two sectors are distinguished by definition, not by notation: an operation is in Compatibility Transport if and only if its definition factors through $D_X$ and a scalar operation; it is native if and only if its defining rule acts on type data and does not so factor. One and the same pair of carriers can carry operations of both sectors, and a mixed expression is classified step by step. No conclusion proved for one sector transfers to the other without a separate argument: in particular, the transport theorem (Proposition 1.3) says nothing about native operations, and the existence of native operations says nothing about physical dynamics — an independently specified law is still required for that, exactly as §1.8 requires. The suite `verify_sector_separation.py` checks the finite model of this subsection: the projection and its canonical section, the fibre collapse, the constancy of transported operations on fibres, the fibre-sensitivity and associativity of the native product, and the classification discipline, with every claim of dynamics, measurement content, or sector transfer rejected.

## 1.2.6 Recursive composition and baseline leakage

The source specification uses local polygonal cells with a declared operator, ordered sockets and decoded child interface [C4,C5]. Let a cell $H$ with local baseline $\tau_H$ have payload $V(H)=F_H(x_1,\ldots,x_k,V(H_1),\ldots)$ and code $P(H)=E_{\tau_H}(V(H))$. A parent consumes $D_{\tau_j}(P(H_j))=V(H_j)$, not the child's local code. Structural induction on a finite acyclic graph establishes that valid recursive contraction preserves the decoded root. This finite induction is a mathematical consequence of the declared child interface in the project specification [C4,C5]; it is not claimed to be an independently established conventional physics theorem. Cyclic networks require a distinct specified evolution or fixed-point rule and a convergence proof; contraction alone is insufficient.

For a linear cell $V(H)=c_H(\sum_i a_ix_i+\sum_j b_j V(H_j))$, feeding child codewords as payload adds the precise bias $\Delta_H=c_H\sum_j b_j\tau_j$. For instance two child payloads two and three with unity baselines yield codewords three and four. The correct parent sum is five, encoded as six, whereas the erroneous decoded sum is seven, encoded as eight. The discrepancy of two is independent of the input values but depends on occupancy and weights. A missing socket must not be substituted for an occupied neutral payload unless the operator explicitly specifies that default. The source makes liveness contingent on calibration and noise margin: a positive signal is not a universal fault detector. No physical lattice or sixfold spacetime geometry is implied by a polygonal representation.

# 1.3 Preservation, reconstruction and state evolution

## 1.3.1 Reduction defects and physical quotient criteria

For a projector $P^2=P$ on a carrier $V$, set $Q_P=PQP|_{\operatorname{im}P}$. On a common invariant domain where all products exist, insertion of $\mathsf I=P+(\mathsf I-P)$ gives

$$Q_P^2=PQ^2P-PQ(\mathsf I-P)QP.\tag{1.7}$$

This proposition, developed explicitly in Chapter 3, separates the true projected anomaly from an omitted intermediate transition. Likewise for a graded projector and homogeneous operators,

$$\begin{aligned}
[PAP,PBP]_{\rm gr}={}&P[A,B]_{\rm gr}P\\
&-PA(\mathsf I-P)BP+(-1)^{ab}PB(\mathsf I-P)AP.
\end{aligned}\tag{1.8}$$

Both identities follow directly by expansion; they require no assumption of nilpotency or closure beyond the declared domains. A sufficient condition to remove the defect is invariance of the retained carrier under the relevant operators. Grade preservation alone does not establish that. In a four-vector toy complex let $Qu=v+w$, $Qv=z$, $Qw=-z$, $Qz=\mathsf Z_V$. The two paths cancel in the full carrier. Retaining $u,v,z$ omits the path through $w$ and produces $Q_P^2u=z$. No reinterpretation of a neutral identity can repair the lost path.

For a cochain complex $(V,Q)$ with $Q^2=\mathsf Z_{\mathrm{Op}}$, the physical cohomology is $H(Q)=\ker Q/\operatorname{im}Q$ on the relevant grade and carrier. Suppose a finite-dimensional contraction is supplied by $P$ and $h$ satisfying

$$P^2=P,\quad QP=PQ=\mathsf Z_{\mathrm{Op}},\quad Qh+hQ=\mathsf I-P.\tag{1.9}$$

**Proposition 1.4 (reconstruction of classes).** Every closed vector $\psi$ obeys $\psi=P\psi+Qh\psi$. The map $[\psi]\mapsto P\psi$ is a bijection from cohomology to $\operatorname{im}P$ under the given identities.

*Proof.* The homotopy identity gives the decomposition for a closed vector. Changing $\psi$ by an exact vector changes its projection by $PQ\lambda=\mathsf Z_{V}$. Every $y$ in the image of $P$ is closed since $QP=\mathsf Z_{\mathrm{Op}}$, and $Py=y$. If $P\psi=\mathsf Z_{V}$, the decomposition gives an explicit preimage. Thus the map is well-defined, onto and one-to-one. The proof does not establish positivity of a physical pairing; if the original carrier has indefinite metric, evaluate the quotient pairing separately. Chapter 2 develops an exact finite algorithm and Chapter 3 applies it to complete string levels.

The general witness-preservation principle is conditional: preserve the needed observable, equivalence, operator closure, pairing and convergence claim, or identify the precise loss. A quotient need not preserve every representative; a record of the equivalence preimage may preserve the information needed for reconstruction. Arbitrary compression and approximate similarity do not satisfy this principle by default.

## 1.3.2 Temporal semantics and the order of dimensions

We choose time as the first named target coordinate, with spatial axes following, $X=(X^{\mathrm t},X^{\mathrm s_1},\ldots,X^{\mathrm s_{d-1}})$. The temporal role is explicit and independent of the storage address. If the positive addresses of the ordered list are $1,\ldots,d$, the temporal coordinate has address one. In a time-oriented Lorentzian manifold, the metric in a flat orthonormal frame has signature $(-,+,\ldots,+)$; a timelike vector satisfies $g(v,v)<\mathsf Z_{\mathbb R}$. The dimension $d$ is the total manifold dimension; the spatial count in a flat frame is $d-1$. Time-first semantics do not by themselves change the dimension, signature, Lorentz group or number of fields contributing to a central charge. A coordinate order is not a new geometry.

A temporal witness follows [C6] in recording origin, tick family, resolution, clock binding, drift and replay identity, not treating a wall-clock timestamp as canonical time. The physics adaptation also records the physical curve, metric, time orientation and units. Proper time along a future timelike curve is

$$\Delta\tau=\frac1c\int_{\lambda_a}^{\lambda_b}\sqrt{-g_{\mu\nu}(X)\frac{dX^\mu}{d\lambda}\frac{dX^\nu}{d\lambda}}\,d\lambda.\tag{1.10}$$

Under an increasing reparametrization $\widetilde\lambda=f(\lambda)$ the velocity divides by $f'$ and the measure multiplies by it, so the integral is invariant. This is an explicit bridge, not a claim that coordinate time and proper time are always equal. For a flat inertial frame with $X^{\mathrm t}=ct$ and speed $v$, $d\tau=dt\sqrt{1-v^2/c^2}$; a null curve has neutral proper-time interval even while its affine parameter changes. A timelike clock, null affine parameter, worldsheet time coordinate and computational step counter must not be conflated.

For sampled measurements a temporal profile can specify a finite expected tick set partitioned into observed, recorded absence and unresolved gaps (with transport failures or policy omissions tagged in the appropriate partition). Counts add to the expected cardinality only if the partition is exhaustive and disjoint. The source's AbsenceWitness and gap accounting forbid silently joining the gap into observed continuity. Interpolation is an additional model with a bound, not an observation. An absent reading is not a physical state of neutral energy. Decay intent in the contract concerns memory authority; it is not the decay of an unstable particle.

## 1.3.3 Canonical and recurrent states

Research alignment [C7] distinguishes canonical object witness $W_t$, recurrent witness state $\widetilde W_t$ and separate attestation. In physics we introduce the corresponding record $\mathcal S_t=(x_t,W_t,\widetilde W_t,\Pi_t)$, where $x_t$ is the physical representative, $W_t$ its canonical witness, $\widetilde W_t$ a recurrent information state, and $\Pi_t$ the evidence. The attestation is an epistemic layer, not another coordinate or field. A declared physical map $U(t',t)$ and recurrent update $R$ give the compatibility construction

$$\begin{aligned}
x_{t'}&=U(t',t)x_t,\\
W_{t'}&=\operatorname{Witness}(x_{t'},\mathcal D,A,\sim,O,\Pi_{t'}),\\
\widetilde W_{t'}&=R(\widetilde W_t,W_{t'},e_{t'}).
\end{aligned}\tag{1.11}$$

Here $e_{t'}$ denotes scoped evidence. The recurrent state may store sparse relations or compressed traces, but those are not by themselves canonical physical identity. A finite memory update can be irreversible even when $U$ is invertible. If $U$ respects admissibility and equivalence it descends to the physical quotient; if it is unitary it preserves the Hilbert pairing and quantum probabilities. In a time-dependent Hamiltonian system where a unitary propagator exists, it satisfies $U(t'',t')U(t',t)=U(t'',t)$ and $U(t,t)=\mathsf I$. Reversible witness encoding gives $\widehat U=EUE^{-1}$ and the same composition law. A gauge theory may require a constraint-preserving propagator rather than evolution in an arbitrary parameter. None of these facts proves that a computational witness memory is a physical degree of freedom.

# 1.4 Quantum fields and dynamical spacetime

Source coverage: [1], Chapter 1, Section 1.1, especially pp. 1–5. The following sections develop the introductory physics, witness arithmetic and preservation conditions.

## 1.4.1 Where the descriptions meet

Quantum field theory describes local fields, amplitudes and symmetry constraints. General relativity makes the spacetime metric dynamical. Dark matter evidence, accelerated expansion and quantum questions about black holes motivate investigations but correspond to different observables and assumptions. No general explanation of them follows from changing notation. Gravity can be quantized as an effective field theory at sufficiently low energy [15]; the short-distance question concerns the range of predictive control. A string changes the carrier of an elementary history from a worldline to a worldsheet. Whether this is useful follows from spectra, amplitudes, symmetries and suitable low-energy limits. The witness profile records which regime and which matter content a statement actually refers to.

## 1.4.2 Saddles, propagators and loop counting

Fix a regulator or formal perturbation prescription, boundary and gauge data, and the same measure for a source functional and its normalization. For a Lorentzian scalar functional write

$$\begin{aligned}
Z[J]&=\int\mathcal D\phi\,\exp\!\left[\frac{i}{\hbar}\left(S[\phi]+\int J\phi\right)\right],\\
\langle T\phi(x_1)\cdots\phi(x_n)\rangle&=\left.\frac{(\hbar/i)^n}{Z[\mathsf Z_J]}\frac{\delta^n Z[J]}{\delta J(x_1)\cdots\delta J(x_n)}\right|_{J=\mathsf Z_J}.
\end{aligned}\tag{1.12}$$

Differentiating the exponential produces $(i/\hbar)\phi(x)$ at each insertion; the prefactor cancels those factors. Here $T$ is chronological ordering. The neutral source is an occupied function object, not an absent source field. Normalization requires $Z[\mathsf Z_J]$ to be non-neutral in the declared prescription. Other operators may be inserted under the same measure. Euclidean integrals require convergence; a Lorentzian contour requires its own prescription. A formal expression is not an existence proof.

For $S[\phi]=\int d^dx(\tfrac12\phi K\phi-V(\phi,\partial\phi))$, let $\phi_\star$ solve the variational equation with prescribed boundary conditions. Expand $\phi=\phi_\star+\xi$:

$$S[\phi]=S[\phi_\star]+\tfrac12(\xi,K_\star\xi)+\sum_{n\geq3}\frac1{n!}S^{(n)}_\star[\xi^n].$$

The first variation vanishes on allowed variations. The Hessian controls the propagator, higher variations give vertices. After subtracting the background source contribution, complete the square: $\tfrac12(\xi,K_\star\xi)+(J,\xi)=\tfrac12(\xi+K_\star^{-1}J,K_\star(\xi+K_\star^{-1}J))-\tfrac12(J,K_\star^{-1}J)$. When the shift and measure are admissible this yields

$$\frac{Z_{\rm quad}[J]}{Z_{\rm quad}[\mathsf Z_J]}=\exp\!\left[-\frac{i}{2\hbar}(J,K_\star^{-1}J)\right].\tag{1.13}$$

Two source derivatives with the normalization in (1.12) give $i\hbar K_\star^{-1}$. A gauge Hessian can have null directions: the inverse is defined on the gauge-fixed or reduced carrier with the appropriate contour, and a collective coordinate requires a separate measure. One must not interpret a failed inverse as a vanishing propagator. The encoded functional uses $\widehat Z=E_Z\circ Z\circ D_J$, the transported source derivatives and operator inverses defined by (1.6). Explicitly, on a declared source test space $\mathcal J$ and differentiable functional $Z:\mathcal J\to\mathbb C$, the decoded directional derivative is $dZ_J[h]=\lim_{t\to\mathsf Z_{\mathbb R}}(Z[J+th]-Z[J])/t$. Encode $J,h$ in realized carriers and define $\widehat{dZ}(E_JJ,E_Jh)=E_{\mathbb C}(dZ_J[h])$ when the limit exists; the second derivative is transported on two test directions analogously. This is an abstract conjugation of a derivative, not a derivative of finite numeral strings. No effective representation of arbitrary sources or functional integration is inferred.

For a connected momentum graph with $I$ internal lines and $V$ vertices there are $L=I-V+1$ independent loop momenta. A spanning tree has $V-1$ edges, and each extra edge supplies a cycle. The vertex conservation laws leave one overall conservation delta. In an amputated graph each propagator contributes a power of $\hbar$, each action vertex a power of $\hbar^{-1}$; the graph has $\hbar^{I-V}=\hbar^{L-1}$, hence relative loop suppression $\hbar^L$ with respect to tree order. A witness carries the regulator, perturbative order, renormalization conditions, external normalizations and actual graph. Renormalizable models absorb divergences into finitely many independent defining parameters; in asymptotically free models the running coupling decreases at high energies and may become strong in the infrared. Both statements have model-specific hypotheses.

## 1.4.3 Perturbatively invisible contributions

For positive Euclidean action difference $A$ and positive $\hbar$ a saddle may contribute $e^{-A/\hbar}$. For each nonnegative integer $N$,

$$\lim_{\hbar\downarrow\mathsf Z_{\mathbb R}}\hbar^{-N}e^{-A/\hbar}=\mathsf Z_{\mathbb R}.\tag{1.14}$$

Set $y=A/\hbar$; the expression is $A^{-N}y^Ne^{-y}$ and tends to the additive identity by exponential dominance. Nevertheless it is strictly positive at finite positive $\hbar$. Thus the formal asymptotic series is neutral while the function need not be. The fluctuation determinant, phase and contour coefficient determine whether a particular saddle contributes. Instantons exemplify this difference. An absent saddle, a contribution beyond all orders and a coefficient proved to be neutral are distinct witnesses. Adding terms to a formal loop series does not establish its nonperturbative completion.

## 1.4.4 Einstein gravity as effective field theory

Take natural units $\hbar=c=1$ (decoded values), mostly-plus signature and four target coordinates with time first. Set $\kappa^2=8\pi G$. The Einstein–Hilbert action with cosmological constant is

$$S_{\rm EH}=\frac1{2\kappa^2}\int d^4x\sqrt{-g}(R-2\Lambda).\tag{1.15}$$

The identity $\delta\sqrt{-g}=-\tfrac12\sqrt{-g}g_{\mu\nu}\delta g^{\mu\nu}$ follows from the determinant variation. Variation of $R$ gives $R_{\mu\nu}\delta g^{\mu\nu}$ plus a divergence. With appropriate boundary conditions or boundary terms and the stress tensor defined by $\delta S_m=-\tfrac12\int\sqrt{-g}T_{\mu\nu}\delta g^{\mu\nu}$, stationarity gives

$$R_{\mu\nu}-\tfrac12g_{\mu\nu}R+\Lambda g_{\mu\nu}=\kappa^2T_{\mu\nu}.\tag{1.16}$$

The contracted Bianchi identity and metric compatibility imply $\nabla^\mu T_{\mu\nu}=\mathsf Z_{\mathrm{Ten}}$. The matter-free condition $T=\mathsf Z_{\mathrm{Ten}}$ is compatible with nontrivial Weyl curvature and, when applicable, a cosmological term. The tensor witness records the field, metric, units and boundary conditions. A concrete tensor implementation must separately establish that its encoding, decoding and operations preserve the declared origin, metric signature and equations (1.15–1.16).

In four dimensions $R$ has mass dimension two and the volume dimension minus four, so $\kappa$ has inverse-mass dimension. Expanding $g=\eta+\kappa h$ yields a gauge-fixed quadratic kinetic term of the form $(\partial h)^2$. An $r$-graviton Einstein vertex has two derivatives and coefficient scaling as $\kappa^{r-2}$. The superficial ultraviolet degree of a graph made of Einstein vertices is

$$\omega=4L-2I+2V=2+2L.\tag{1.17}$$

Substitute $I=L+V-1$. Symmetries and on-shell cancellations may improve the estimate. Pure four-dimensional gravity has the familiar one-loop on-shell cancellation about Ricci-flat backgrounds; the two-loop cubic-curvature divergence requires an additional term [16]. A generally covariant operator $\nabla^m R^p$ has engineering dimension $m+2p$, and its coefficient scales as $\kappa^{m+2p-4}$ if no other scale is used. Field redefinitions and total derivatives can relate bases. At fixed derivative order and momenta small compared with the matching scale, only finitely many coefficients are needed [15]. This is a low-energy statement, not a proof of ultraviolet completion.

As a separate illustration, a heavy exchange of mass $M_W$ yields $g^2/(M_W^2-p^2)$ in a declared momentum convention. For $|p^2|\ll M_W^2$, expand the geometric series to get

$$\frac{g^2}{M_W^2-p^2}=\frac{g^2}{M_W^2}\left(1+\frac{p^2}{M_W^2}+O\!\left(\frac{(p^2)^2}{M_W^4}\right)\right).$$

The leading contact term and higher derivatives illustrate matching: a low-energy description may discard massive propagating carriers yet retain their influence in Wilson coefficients. The corresponding witness is a reduction with a regime and error estimate, not an isomorphism of full theories.

## 1.4.5 Planck scales and localization

Restore $c$ and $\hbar$. The dimensional exponents of $G^a\hbar^bc^e$ are given by the product

$$M^{-a+b}L^{3a+2b+e}T^{-2a-b-e}.$$

 For a length, the mass and time exponents must equal their additive identities, giving $b=a$ and $e=-3a$; the length exponent is then $2a=1$. Repeating for mass and time yields

$$\ell_P=\sqrt{\frac{G\hbar}{c^3}},\quad m_P=\sqrt{\frac{\hbar c}{G}},\quad t_P=\sqrt{\frac{G\hbar}{c^5}}=\ell_P/c.\tag{1.18}$$

Their approximate conventional SI magnitudes are $1.6\times A^{-35}$ m, $2.2\times A^{-8}$ kg and $5.4\times A^{-44}$ s; $m_Pc^2\simeq1.2\times A^{19}$ GeV. These are rounded physical values with units, quoted from the literature and rendered in the book's convention. The reduced Compton length is $\overline\lambda_C=\hbar/(mc)$ and the four-dimensional Schwarzschild radius is $r_s=2Gm/c^2$. At $m=m_P$ the two are $\ell_P$ and $2\ell_P$. The unreduced wavelength is $2\pi\overline\lambda_C$ so $r_s=\lambda_C/\pi$ at $m_P$. Exact equality of the reduced Compton length and Schwarzschild radius gives $m=m_P/\sqrt2$, both lengths $\sqrt2\ell_P$. The normalization dependence is explicit, and the dimensional estimates are not universal operational lower bounds on measurable distances. Quantum localization and gravitational backreaction must be considered jointly for sufficiently concentrated energy.

# 1.5 The extended object and its observable spectrum

Source coverage: [1], Chapter 1, Section 1.2, pp. 5–A. The following discussion uses a flat target for explicit spectra, with general metric notation for the classical embedding.

## 1.5.1 Tension, embedding and endpoint data

In natural units the fundamental string tension and length are

$$T_s=\frac1{2\pi\alpha'},\qquad \ell_s=\sqrt{\alpha'}.\tag{1.19}$$

The Regge slope $\alpha'$ has length-squared dimension, and $T_s$ has mass-squared dimension. The relation between $\ell_s$ and $\ell_P$ depends on the gravitational coupling, dimension and compactification data. For a static straight segment of rest length $L$, the energy is $T_s L$. The length measured on a chosen simultaneity slice may transform under boosts; the tension is a parameter of the invariant action. Let the target manifold $M$ be time oriented, and $X:\Sigma\to M$ be a map of the two-dimensional worldsheet. The local coordinate pair $(\tau,\sigma)$ denotes temporal and spatial worldsheet roles; it does not imply a preferred target inertial frame. The induced metric is

$$\gamma_{ab}=\partial_a X^\mu G_{\mu\nu}(X)\partial_b X^\nu.$$

On the timelike, nondegenerate branch the Nambu–Goto action is

$$S_{\rm NG}=-T_s\int_\Sigma d^2\xi\,\sqrt{-\det\gamma}.\tag{1.20}$$

Under a worldsheet coordinate change the induced metric transforms as a covariant two-tensor. If $J$ is the Jacobian of old coordinates with respect to new coordinates, then $\det\widetilde\gamma=(\det J)^2\det\gamma$. The square root contributes $|\det J|$ and the integration measure compensates it. Thus two coordinate histories represent the same action on the appropriate domain. The witness bridge retains the map, boundary and orientation rather than merely comparing action values; two inequivalent histories can have the same action.

For a static straight string in a flat orthonormal chart take $X^{\mathrm t}=\tau$, $X^{\mathrm s_1}=\sigma$, with other coordinates fixed and $\sigma$ traversing length $L$. Then $\gamma=\operatorname{diag}(-1,1)$ and the action is $-T_s L\int d\tau$. The static energy is $T_s L$. This example is not an assertion that all oscillating worldsheets are planar.

Introduce an independent Lorentzian worldsheet metric $h_{ab}$. The Polyakov action is

$$S_{\rm P}=-\frac{T_s}{2}\int_\Sigma d^2\xi\sqrt{-h}\,h^{ab}\gamma_{ab}.\tag{1.21}$$

Varying $h^{ab}$ and using the determinant derivative gives

$$\gamma_{ab}-\tfrac12h_{ab}h^{cd}\gamma_{cd}=\mathsf Z_{T^*\Sigma\otimes T^*\Sigma}.\tag{1.22}$$

Write $\lambda=\tfrac12 h^{cd}\gamma_{cd}$; on the nondegenerate branch, $\gamma=\lambda h$. For $\lambda>\mathsf Z_{\mathbb R}$, $\sqrt{-\det\gamma}=\lambda\sqrt{-h}$ and substitution yields (1.20). On the other sign branch the square root contains $|\lambda|$; equivalence is not asserted without an appropriate branch choice. Degenerate induced metrics require separate treatment. Under Weyl rescaling $h_{ab}\mapsto e^{2\omega}h_{ab}$ in two dimensions, $\sqrt{-h}h^{ab}$ is invariant. This is classical Weyl invariance, distinct from the quantum anomaly condition below.

In a flat background varying $X$ gives the bulk equation $\partial_a(\sqrt{-h}h^{ab}\partial_b X^\mu)=\mathsf Z_{\mathrm{Fld}}$, and the boundary term is proportional to $\int_{\partial\Sigma} ds\, n^a\partial_aX_\mu\,\delta X^\mu$ with the corresponding induced measure and normal. A Neumann direction satisfies $n^a\partial_aX^\mu=\mathsf Z_{\mathrm{Fld}}$; a Dirichlet direction instead fixes the endpoint variation $\delta X^\mu=\mathsf Z_{\mathrm{Fld}}$. The boundary profile specifies which coordinates obey which condition. An absent endpoint is not a Dirichlet endpoint; a closed spatial slice is periodic and has no such boundary.

A D-brane specifies admissible endpoint positions and tangential directions. The two ends may lie on distinct branes; open string fluctuations along the brane and transverse modes encode different fields. Branes can emit or absorb closed strings and act as sources of the associated closed fields [3,5,6]. A confining gauge flux tube may also have approximately linear energy for large separation, leading to an effective string description. Holographic dualities such as Maldacena's example [17] concern specific systems and limits. The existence of a flux tube is not a proof that the microscopic theories are identical.

**Figure 1.1 (structural diagram).** The three elementary spatial configurations, presented schematically in source-compatible text:

```
Closed string          Brane emission           Open endpoints
    .----.                   .--.             |             |
   /      \                 (    )            | o~~~~~~~~~o |
   \      /                  '--'             | A         B |
    '----'                     ~              |             |
                         ======o======
```

The closed curve is a spatial slice, the emitted curve depicts a closed channel attached to a brane interaction, and the open curve terminates at specified branes. A full worldsheet describes their histories; the drawing does not specify a metric or interaction normalization.

## 1.5.2 Center motion, oscillator grades and mass shell

For a flat, noncompact direction in a periodic closed string, separate the affine center motion and nonstationary Fourier modes. In a convention with $\sigma$ of period $\pi$ one can write the solution to the conformal-gauge free wave equation as

$$\begin{aligned}
X^\mu(\tau,\sigma)={}&x^\mu+2\alpha'p^\mu\tau\\
&+i\sqrt{\frac{\alpha'}2}\sum_{n\in\mathbb Z\setminus\{\mathsf Z_{\mathbb Z}\}}\frac1n\left(\alpha_n^\mu e^{-2in(\tau-\sigma)}+\widetilde\alpha_n^\mu e^{-2in(\tau+\sigma)}\right).
\end{aligned}$$

Here the momentum term and position are the stationary data; the inverse grade only acts on the explicitly non-neutral oscillator grades. For real classical coordinates the negative-grade coefficients are complex conjugates of the corresponding positive-grade coefficients. Quantization adds the oscillator algebra, its representation and constraint quotient (Chapter 3). A periodic Fourier series with a reference coefficient is not a collection with an omitted entry. For a compact coordinate there may also be winding, which must be retained rather than forced into the noncompact expansion.

Let $N=\sum_{n\geq1}nN_n$ be the weighted excitation number, where $N_n$ counts occupations. The vacuum may have neutral excitation number while being an occupied quantum state. A witness numeral for each positive grade uses (1.3), the stationary mode is `REF`, and the state grade itself uses the signed or neutral profile of Section 1.2. At a fixed finite excitation level, partitions of that level constrain the possible creation modes. For open strings boundary reflection leaves a single oscillator tower; closed strings carry two towers.

In the flat uncompactified critical bosonic model the physical mass formulas are

$$\begin{aligned}
\alpha' M_{\rm open}^2&=N-1,\\
\alpha' M_{\rm closed}^2&=4(N_L-1)=4(N_R-1).
\end{aligned}\tag{1.23}$$

For the open string the stationary Virasoro generator in the matter representation is $L_{\mathsf{REF}}=\alpha'p^2+N$; for the closed left half it is $\alpha'p^2/4+N_L$. Enforcing stationary weight one in each applicable half and setting $M^2=-p^2$ derives (1.23). Level matching follows by subtracting the two closed conditions. The intercept and normalization are not adjustable properties of a storage encoding. The constraint, normal ordering, matter content and consistency determine them.

For clarity the transport of the open mass formula is explicitly

$$\widehat M^2=\widehat{\operatorname{div}}\bigl(\widehat{\operatorname{sub}}(E(N),E(1)),E(\alpha')\bigr).\tag{1.24}$$

At grade `REF` the decoded numerator is minus one; at positive grade one it is the typed additive identity; at grade two it is positive one. The signed encoding preserves the tachyonic, massless and massive cases. Positive codewords cannot be compared by ordinary order unless the code profile preserves the relevant ordering; the sign and decoded value determine the physical inequality.

For the critical bosonic open string, at level $N$ the highest first-row spin on the leading Regge trajectory is $N$, corresponding to the symmetric combination of $N$ lowest-grade vector creators after physical projection. A matched closed level $N$ has leading rank $2N$. Lower-spin components can occur at the same mass. The mass value alone cannot identify the state or determine multiplicity.

For parallel flat branes separated by transverse displacement $Y=y_B-y_A$, the static solution is $X^\perp(\sigma)=y_A+\sigma Y/\pi$ for an interval from the declared origin to $\pi$. The stationary gradient contributes $T_s^2\|Y\|^2$ to the mass-squared:

$$M^2=\frac{N-1}{\alpha'}+\frac{\|Y\|^2}{(2\pi\alpha')^2}.\tag{1.25}$$

An endpoint witness retains the ordered brane labels $A,B$. Coincident branes have neutral separation but retain distinct Chan–Paton labels, so the mass formula cannot reconstruct endpoint identity. The elementary matrices obey $E_{ij}E_{kl}=\delta_{jk}E_{il}$, where $\delta_{jk}$ is the scalar unit if $j=k$ and the additive identity otherwise. The equation preserves the orientation and compatibility of endpoint concatenation. The product of the wrong ordered endpoints vanishes as a calculated matrix, not an absent input. This is another direct application of non-collapse.

## 1.5.3 Representative-independent massless spectrum

Fix non-neutral null momentum $p$ in Minkowski spacetime with dimension $d\geq3$. For the open massless vector the polarization carrier is

$$V_p=\{\epsilon:p\cdot\epsilon=\mathsf Z_{\mathbb C}\}/\{\lambda p:\lambda\in\mathbb C\}.\tag{1.26}$$

The shift preserves transversality because $p^2=\mathsf Z_{\mathbb R}$. Choose an auxiliary null vector $q$ with $p\cdot q\ne\mathsf Z_{\mathbb R}$; the choice is part of the chart witness. The projection onto the transverse subspace is

$$P_q\epsilon=\epsilon-\frac{q\cdot\epsilon}{p\cdot q}p.\tag{1.27}$$

Contraction with $q$ gives the additive identity. Contraction with $p$ also does, on the admissible subspace. Substitution of $\epsilon+\lambda p$ yields the same projection because the quotient in (1.27) increases by $\lambda$. Since $q\cdot P_q\epsilon=\mathsf Z_{\mathbb C}$, applying $P_q$ twice equals applying it once. If two projected representatives are in the same class their difference is longitudinal and transverse to $q$; multiplying its coefficient by $p\cdot q$ forces it to be neutral. Thus every class has exactly one representative in $p^\perp\cap q^\perp$. A different allowed $q'$ changes the representative by an explicitly longitudinal difference, so (1.27) establishes a bridge of the same quotient. At neutral momentum this argument does not apply; the constraints and quotient must be evaluated directly.

In a null basis the two longitudinal directions form a nondegenerate Lorentzian plane. Its orthogonal complement is a real Euclidean space of dimension $r=d-2$; complexification gives the physical Hermitian polarization pairing. For the first matched closed level the polarization space is $V_p\otimes V_p$. Symmetric traceless, antisymmetric and trace sectors have dimensions

$$\frac{r(r+1)}2-1,\qquad\frac{r(r-1)}2,\qquad1,$$

summing to $r^2$. They are the graviton, antisymmetric two-form and scalar (dilaton) polarizations. For a metric fluctuation a longitudinal change is the linearized diffeomorphism $\delta h_{\mu\nu}=\partial_\mu\zeta_\nu+\partial_\nu\zeta_\mu$, whose Fourier representation has the same longitudinal tensor form. The low-energy interactions of closed massless fields include Einstein gravity with additional fields and derivative corrections; open massless vectors on a coincident brane stack give Yang–Mills interactions. These identifications rely on the spectrum and amplitude/background analyses, not on counting polarizations alone [5,6,A].

**Worked witness (null does not mean absent).** In four dimensions take $p=(1,1,\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$ and $\epsilon=(a,a,b,c)$, in time-first coordinates. Direct contraction gives $p^2=\mathsf Z_{\mathbb R}$ and $p\cdot\epsilon=\mathsf Z_{\mathbb C}$. Choose $q=(1,-1,\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$, so $p\cdot q=-2$ and $q\cdot\epsilon=-2a$. Equation (1.27) returns $(\mathsf Z_{\mathbb C},\mathsf Z_{\mathbb C},b,c)$. If $(b,c)$ is not the neutral pair, the class is nontrivial; otherwise the displayed gauge shift witnesses the trivial class. In unity-baseline signed coding, the two occupied momentum components one have code `POS:2` and the remaining components have `ADD_ID:R`. Contracting the encoded vectors by (1.6) yields `ADD_ID:R` for the norm while the momentum vector remains non-neutral. The exact gauge shift is recorded, not inferred from the equality of norms.

## 1.5.4 Quantum consistency and the superstring

The flat bosonic string has a tachyonic unexcited mode, indicating instability of that perturbative background. Its matter central charge per chiral half is $c_m=d$ and diffeomorphism ghosts give $c_{bc}=-26$. The anomaly condition is

$$c_m+c_{bc}=\mathsf Z_{\mathbb R}\quad\Longrightarrow\quad d=26.\tag{1.28}$$

In the flat Ramond–Neveu–Schwarz model each target boson contributes one and each real worldsheet fermion contributes one half. Diffeomorphism ghosts and superconformal ghosts contribute $-26+11=-15$, hence

$$c_{\rm tot}=\tfrac32d-15=\mathsf Z_{\mathbb R}\quad\Longrightarrow\quad d=A.\tag{1.29}$$

Under the signed encoding, (1.28) is cancellation of the distinct positive matter and negative ghost charges. The bijective word for the positive value twenty-six in our declared base ten is `26`. The word for ten is `A`, and the number of dimensions is ten, not the symbol `A` interpreted as a new dimension. In the unity-baseline profile a positive payload twenty-six is encoded as twenty-seven, serialized `27`. The exact sign-tagged ghost code decodes to minus twenty-six. Their transported sum is the scalar identity word. The anomaly condition is supplied by the physical operator algebra; a bijective encoding of its already-derived coefficient cannot change whether that coefficient vanishes. Proposition 1.3 makes only the latter representation statement.

The superstring has worldsheet spin structures; the periodic Ramond sector supplies spacetime spin representations after quantization. The GSO projection selects sectors and removes the perturbative tachyon in the flat Type II theories. Local anomaly cancellation and global sector projections are independent tests [8,6]. Spin structures, chiral labels and ghost carrier are not determined by the numerical count of states. Compactification, branes and other background data are required before a four-dimensional low-energy spectrum and interactions can be inferred. A statement about critical target dimension for a particular matter content is not a proof that nature has that many observable macroscopic dimensions.

# 1.6 Short distances, smearing and divergence witnesses

## 1.6.1 A local point interaction

Consider a Euclidean scalar with cubic coupling $g$ and propagator $(p^2+m^2)^{-1}$. Hold symmetry, $2\pi$ factors and external normalization fixed separately. The radial tadpole with cutoff $\Lambda$ is proportional to

$$A_{\rm point}(\Lambda)=gS_{d-1}\int_{\mathsf Z_{\mathbb R}}^{\Lambda}\frac{p^{d-1}}{p^2+m^2}\,dp,\qquad S_{d-1}=\frac{2\pi^{d/2}}{\Gamma(d/2)}.\tag{1.30}$$

Here the lower bound denotes the additive origin of the radial coordinate. The angular factor follows from the identity $\int_{\mathbb R^d} e^{-p^2}d^dp=\pi^{d/2}$: in radial coordinates the integral is $S_{d-1}\Gamma(d/2)/2$. At large $p$ the integrand behaves as $p^{d-3}$, giving a power divergence for $d>2$, logarithmic divergence for $d=2$ and ultraviolet convergence for $d<2$. For positive mass the small-$p$ scaling is $p^{d-1}$ and is integrable for positive $d$; for neutral mass the small-$p$ scaling is $p^{d-3}$ and is integrable there for $d>2$. These are separate endpoint tests.

In four dimensions substitute $u=p^2$ so that $p^3dp=u\,du/2$. Decomposing $u/(u+m^2)=1-m^2/(u+m^2)$ gives

$$\int_{\mathsf Z_{\mathbb R}}^{\Lambda}\frac{p^3}{p^2+m^2}dp=\frac12\left[\Lambda^2-m^2\log(1+\Lambda^2/m^2)\right],\qquad m>\mathsf Z_{\mathbb R}.\tag{1.31}$$

The regulator determines the local cutoff-dependent coefficient. The physical renormalization claim requires a prescription and counterterms, not merely an encoded finite number. A divergent limit is not `Unknown` if its divergence has been proved; a missing regulator is not a proof of convergence.

## 1.6.2 Smeared comparison model and an explicit ultraviolet tail bound

Replace each field at the vertex by $\widetilde\phi=e^{\alpha'\Delta}\phi$ with Euclidean Laplacian $\Delta$. A plane wave has eigenvalue $-p^2$, so the multiplier is $e^{-\alpha'p^2}$. Equivalently the field is convolved with the heat kernel $(4\pi\alpha')^{-d/2}e^{-x^2/(4\alpha')}$. Its integral is one by the Gaussian identity. The two contracted legs each supply this multiplier; translation invariance fixes the tadpole's external momentum to the neutral vector, so its factor is unity. With $a=2\alpha'>\mathsf Z_{\mathbb R}$,

$$A_{\rm smear}=gS_{d-1}\int_{\mathsf Z_{\mathbb R}}^\infty\frac{p^{d-1}e^{-ap^2}}{p^2+m^2}\,dp.\tag{1.32}$$

The ultraviolet endpoint is suppressed while the lower-end power is unchanged. For positive $m$, write the reciprocal propagator as $\int_{\mathsf Z_{\mathbb R}}^{\infty} e^{-u(p^2+m^2)}du$ and perform the Gaussian momentum integral. Absolute convergence (or nonnegative integration before multiplication by $g$) justifies the interchange:

$$A_{\rm smear}=g\pi^{d/2}\int_{\mathsf Z_{\mathbb R}}^\infty e^{-um^2}(u+a)^{-d/2}\,du.\tag{1.33}$$

As $a\downarrow\mathsf Z_{\mathbb R}$, short Schwinger time exposes the local ultraviolet divergence where $d\geq2$. As $m\downarrow\mathsf Z_{\mathbb R}$, large $u$ convergence requires $d>2$. One limit is not a certificate of the other. For positive cutoff and nonnegative $m^2$, the tail is bounded by replacing the denominator with $p^2$ and substituting $v=ap^2$:

$$\left|A_{\rm smear}-A_{\rm smear}^{(\Lambda)}\right|\leq\frac{|g|S_{d-1}}2a^{1-d/2}\Gamma\!\left(\frac{d-2}2,a\Lambda^2\right).\tag{1.34}$$

This expression bounds the ultraviolet tail even when the full lower endpoint is divergent; in that case the left-hand side denotes the omitted tail integral directly, not a difference of divergent quantities. The incomplete gamma integral is defined from positive lower endpoint $a\Lambda^2$. For $d=4$, $\Gamma(1,x)=e^{-x}$ and the bound is $|g|S_3e^{-a\Lambda^2}/(2a)$. Taking for example $a=1$, $\Lambda=4$, $|g|S_3=2$ in a common dimensionless normalization gives a tail at most $e^{-16}$, about $1.13\times A^{-7}$. Numerical evaluation must add rounding error if a certified decimal enclosure is claimed.

The witness includes the declared integration domain, measure, parameters, integrability checks, exact tail inequality and any interval rounding enclosure. An active baseline in the numeric implementation does not alter the heat kernel. The tail estimate is proved on the decoded integration domain; any numerical implementation must independently enclose its rounding and truncation errors. In particular an encoded baseline must not be integrated as though it were part of the physical integrand.

**Figure 1.2 (structural diagram).** A local cubic tadpole and its smeared comparison. The two ends of the contraction carry the same loop momentum; the smeared interaction multiplies each end by the heat-kernel factor.

```
       .-- p --.                  .-- p --.
      /         \                /         \
      '----o----'                '--[F]--[F]'
           |                            |
       local vertex                smeared vertex
                                   F = exp(-alpha' p^2)
```

This comparison is a scalar model, not a derivation of a Gaussian form factor for the complete string amplitude.

## 1.6.3 Worldsheet degeneration and physical channel tests

A string amplitude integrates over worldsheet moduli. Near a closed-string sewing degeneration take local coordinates $z,w$ with $zw=q=e^{-\ell+i\vartheta}$, where $\ell$ is the tube length in the sewing chart and $\vartheta$ the twist. With intercepts subtracted, an intermediate pair of weights $(\Delta_L,\Delta_R)$ contributes

$$e^{-\ell(\Delta_L+\Delta_R)}e^{i\vartheta(\Delta_L-\Delta_R)}.$$

If the difference is an integer $k$, integrating $e^{ik\vartheta}$ with normalized measure $d\vartheta/(2\pi)$ over a complete period yields one for reference grade $k=\mathsf Z_{\mathbb Z}$, and the additive identity for all other integers. This is level matching, independent of the mass-shell condition on the sum. For $\operatorname{Re}(\Delta_L+\Delta_R)>\mathsf Z_{\mathbb R}$ the length integral from $\ell_*>\mathsf Z_{\mathbb R}$ gives

$$\int_{\ell_*}^\infty e^{-\ell(\Delta_L+\Delta_R)}d\ell=\frac{e^{-\ell_*(\Delta_L+\Delta_R)}}{\Delta_L+\Delta_R}.\tag{1.35}$$

Analytic continuation displays a potential pole when the sum is neutral. Its physical residue comes from lower amplitudes joined through the appropriate intermediate-state pairing, and may vanish when the numerator cancels. BRST-exact contributions cancel only under the required gauge, boundary and sewing conditions [18]. The complete intermediate-state carrier is needed; missing terms can mimic an anomaly as in (1.7). A local twist integral cannot automatically replace integration on an arbitrary global moduli domain. At one loop modular identifications restrict the domain, and short open proper time can describe long closed propagation. Genuine infrared divergences and tachyon instabilities may persist. The scalar Gaussian model gives no proof of their absence.

A sewing bridge records local coordinates, measure, orientation, external states, admissible intermediate state sum, ghost insertion and pairing, and regulation of the degeneration. Different charts describe equivalent amplitudes only with the corresponding change of data. This is the operative application of the four pillars to worldsheet perturbation theory.

# 1.7 An amplitude with bounded channel data

This section derives the beta-function representation of the bosonic open-string four-point scalar amplitude, its pole residues and a recursive endpoint expansion. It proves a truncation-error bound away from poles under the stated hypotheses and exercises exact rational arithmetic and serialization in the worked example. The ordered momentum and Chan–Paton factors must remain part of the full scattering witness; they are not encoded in the beta function alone [1,5].

## 1.7.1 Kinematics, gauge fixing and integral

Take all four tachyon momenta incoming, with $p_i^2=1/\alpha'$ and $\sum_i p_i=\mathsf Z_V$. For a fixed cyclic ordering define $s=-(p_1+p_2)^2$ and $t=-(p_2+p_3)^2$. With $u=-(p_1+p_3)^2$ one has $s+t+u=-4/\alpha'$ by expanding the squares and using conservation. A real projective transformation fixes three disk-boundary positions at the origin, unity and infinity. The ordered fourth position $x$ ranges over the open interval from the origin to unity. These gauge choices carry a Faddeev–Popov normalization; it is held fixed in this scalar calculation.

The boundary coordinate contraction contributes the factor $x^{2\alpha' p_1\cdot p_2}$. Because $2p_1\cdot p_2=-s-2/\alpha'$, the exponent is $-\alpha's-2$. The other adjacent pair gives the factor $(1-x)^{-\alpha't-2}$. Factoring out the momentum-conservation distribution, coupling and ordered Chan–Paton trace yields

$$B(a,b)=\int_{\mathsf Z_{\mathbb R}}^1 x^{a-1}(1-x)^{b-1}\,dx,\qquad a=-1-\alpha's,\quad b=-1-\alpha't.\tag{1.36}$$

The integral is absolutely convergent for $\operatorname{Re}a,\operatorname{Re}b>\mathsf Z_{\mathbb R}$; the powers use real logarithms along this path. To evaluate it, start from the product of the gamma integrals for $a,b$. Set $y=rx$, $z=r(1-x)$ in the positive quadrant. The Jacobian is $r$, and the radial integration gives $\Gamma(a+b)$. Hence

$$B(a,b)=\frac{\Gamma(a)\Gamma(b)}{\Gamma(a+b)}.\tag{1.37}$$

Analytic continuation extends this equality meromorphically. The integral alone outside the initial convergence region is not the defining convergent integral. The bridge between representations records that continuation, its domain, momentum assignment and branch. A transformed amplitude witness must include any changed Jacobian, normalization or external-state labels.

## 1.7.2 Endpoint expansions as a recursive witness

Choose a real split $\rho$ strictly between the additive origin and unity. Define coefficients and channel functions by

$$\begin{aligned}
c_n(b)&=\frac{(1-b)_n}{n!},\quad c_{\mathsf{REF}}(b)=1,\\
c_{n+1}(b)&=\frac{n+1-b}{n+1}c_n(b),\\
F_\rho(a,b)&=\sum_{n\geq\mathsf Z_{\mathbb Z}}c_n(b)\frac{\rho^{a+n}}{a+n}.
\end{aligned}\tag{1.38}$$

The reference coefficient is addressed by the positive word `1`. The next coefficient occupies address `2`, and so on. The finite rising product defining $(1-b)_n$ is the unit at the reference grade, not an absent product. The recurrence follows by multiplying one factor onto the rising product and dividing by the corresponding factorial factor. Every division by $n+1$ is on a non-neutral denominator, irrespective of whether a coefficient vanishes.

On the first subinterval the binomial series for $(1-x)^{b-1}$ converges uniformly on compact subsets up to the split. For $\operatorname{Re}a>\mathsf Z_{\mathbb R}$ an integrable power bounds the lower endpoint, so termwise integration is allowed. On the second subinterval substitute $y=1-x$. The sum is

$$B(a,b)=F_\rho(a,b)+F_{1-\rho}(b,a).\tag{1.39}$$

Differentiating each subinterval with respect to $\rho$ yields equal and opposite integrand values at the split. Thus their sum is independent of the split wherever the defining integral converges, and the identity extends by continuation. The two channel records retain different endpoint data. In the witness implementation the recurrence is a graph of typed coefficient objects; the child interface passes decoded coefficients, not local positive-baseline codewords. A neutral coefficient and an absent coefficient have different consequences: the first can prove termination of this recurrence, the second cannot.

A channel record consists of the parameters $a,b,\rho$, the ordered occupied coefficient addresses and their exact values, the truncation grade, the branch of the power function, the excluded pole set, the residual error bound and an independent evaluation when available. The bridge for (1.39) states equality of the two-endpoint sum to the continued scalar amplitude. It is not equality of arbitrary color-ordered scattering processes with different trace factors.

## 1.7.3 Truncation bounds and normal convergence

Truncate each series through grade $N$, writing $F_{\rho,N}$. Assume

$$R=\rho\left(1+\frac{|b|}{N+2}\right)<1,\qquad D=N+1+\operatorname{Re}a>\mathsf Z_{\mathbb R}.\tag{1.40}$$

For $n\geq N+1$ the denominator satisfies $|a+n|\geq\operatorname{Re}a+n\geq D$. The successive coefficient ratio, where defined, is bounded using (1.38):

$$\frac{|c_{n+1}|\rho^{\operatorname{Re}a+n+1}}{|c_n|\rho^{\operatorname{Re}a+n}}=\rho\frac{|n+1-b|}{n+1}\leq R.$$

If a coefficient is neutral, all later ones vanish by the recurrence and the corresponding tail is exactly neutral. Otherwise bound the numerators by a geometric series. Thus

$$\big|F_\rho-F_{\rho,N}\big|\leq\frac{|c_{N+1}(b)|\rho^{\operatorname{Re}a+N+1}}{D(1-R)}.\tag{1.41}$$

Retained terms must avoid poles for direct numerical evaluation. On compact parameter sets away from poles, $N$ can be increased to ensure the hypotheses uniformly. This bounds the tails uniformly and establishes normal convergence there, giving the meromorphic extension in (1.39). The bound on the sum is the sum of the two bounds. If arithmetic uses finite precision, the computed error enclosure must also include rounding and the errors of input parameters. Unverified approximations do not become exact by replay.

### 1.7.3.1 Worked exact enclosure

Take $a=b=\rho=1/2$. In (1.36), substitute $x=\sin^2\theta$ on $\theta\in(\mathsf Z_{\mathbb R},\pi/2)$, so the transformed integrand is $2\,d\theta$ and the result is exactly $\pi$. Independently, the series (1.38) has positive coefficients $c_n=\binom{2n}{n}/4^n$; the two endpoint functions are equal. For $N=16$ (positive address seventeen for the last retained grade), the partial sum is

$$S=2\sqrt{\tfrac12}\sum_{n=\mathsf Z_{\mathbb Z}}^{16}\frac{c_n 2^{-n}}{n+1/2}.$$

Write $A_{\rm cert}=2\sum_{n=\mathsf Z_{\mathbb Z}}^{16}c_n 2^{-n}/(n+1/2)$ and $C=2c_{17}2^{-17}/[D(1-R)]$, where $D=35/2$, $R=37/72$. Both are positive rationals. The code below names the partial-sum coefficient `A_cert`; it is neither the admissibility predicate nor the numeral character. The exact interval is $A_{\rm cert}\sqrt{1/2}\leq B(1/2,1/2)\leq(A_{\rm cert}+C)\sqrt{1/2}$. Enclose the square root using rational bounds $6A6AA6781186547/A^{15}<\sqrt{1/2}<6A6AA6781186548/A^{15}$, proved by squaring positive endpoints. The resulting interval implies the certified decimal enclosure

$$3.14159249 < B(1/2,1/2) < 3.14159268.\tag{1.42}$$

These decimal endpoints are decoded rational values. Their actual serialized rational numerators and denominators use the canonical reduction and bijective digit rule of Section 1.2. For example the input $1/2$ is encoded with sign `POS`, magnitude rational `1/2` before the baseline (or shifted magnitude $3/2$ in the positive-baseline profile). The interval is a certificate of enclosure, not an assertion of literal equality between $\pi$ and a finite rational approximation.

The following self-contained exact reference check uses conventional Python integer and rational primitives as the decoded backend of the transport profile. It contains no floating-point arithmetic. The listing is written in the converted form recorded in Section 11.6.42: every identity in it is a typed binding defined inside the listing itself -- the rational identity from the carrier's empty construction, the counting identity as the length of the empty word, the numeral base as the alphabet's size -- the word reader is defined before its first use, the square-root bounds enter as bijective words read by it, and no bare identity literal appears in it. Each coefficient is occupied. `bijective` serializes positive integer words, and the neutral value has an explicit type token. The code is a reference verification procedure, not a proof that a general implementation of WST is correct.

```python
from fractions import Fraction as F

DIGITS = '123456789A'

# Typed identities (zero-consistency conversion, Section 11.6.42):
# BASE is the numeral base, the alphabet's size; ZN is the counting
# carrier's typed identity, the length of the empty word; ZQ is the
# rational carrier's typed identity, from its empty construction.
BASE = len(DIGITS)
ZN = len('')
ZQ = F()

def bijective(n):
    if n < ZN:
        raise ValueError('positive numeral required')
    if n == ZN:
        return 'ADD_ID:Z'
    out = []
    while n:
        n, r = divmod(n - 1, BASE)
        out.append(DIGITS[r])
    return ''.join(reversed(out))

def encode_q(x):
    if x == ZQ:
        return 'ADD_ID:Q'
    sign = 'POS' if x > ZQ else 'NEG'
    m = abs(x) + 1
    return (sign, bijective(m.numerator),
            bijective(m.denominator))

# The word reader is defined here, before its first use: the
# square-root bounds below enter as bijective words, read by it.
def read_word(word):
    if not isinstance(word, str) or not word or any(
            ch not in DIGITS for ch in word):
        raise ValueError('invalid positive word')
    n = ZN
    for ch in word:
        n = BASE*n + DIGITS.index(ch) + 1
    return n

N = 16
b = a = rho = F(1, 2)
c = F(1)
A_cert = ZQ
for n in range(N + 1):
    A_cert += 2 * c * rho**n / (a + n)
    c *= (n + 1 - b) / (n + 1)
R = rho * (1 + abs(b) / (N + 2))
D = N + 1 + a
assert R < 1 and D > ZQ
C = 2 * abs(c) * rho**(N + 1) / (D * (1 - R))
l = F(read_word('6A6AA6781186547'), BASE**15)
h = F(read_word('6A6AA6781186548'), BASE**15)
assert ZQ < l < h and l*l < F(1, 2) < h*h
lower, upper = A_cert*l, (A_cert+C)*h
assert F('3.14159249') < lower <= upper < F('3.14159268')
print(encode_q(lower), encode_q(upper))

# Exact finite complex profile: ordered rational real components.

def encode_r(x):
    return 'ADD_ID:R' if x == ZQ else encode_q(x)

def decode_r(code):
    if code == 'ADD_ID:R':
        return ZQ
    if not isinstance(code, tuple) or len(code) != 3:
        raise ValueError('invalid real component')
    sign, a, b = code
    if sign not in ('POS', 'NEG'):
        raise ValueError('invalid sign')
    m = F(read_word(a), read_word(b)) - 1
    if m <= ZQ:
        raise ValueError('nonpositive decoded magnitude')
    x = m if sign == 'POS' else -m
    if encode_r(x) != code:
        raise ValueError('noncanonical component')
    return x

def encode_c(x, y):
    if not isinstance(x, F) or not isinstance(y, F):
        raise TypeError('exact rational components required')
    if x == y == ZQ:
        return 'ADD_ID:C'
    return ('COMPLEX', encode_r(x), encode_r(y))

def decode_c(code):
    if code == 'ADD_ID:C':
        return ZQ, ZQ
    if (not isinstance(code, tuple) or len(code) != 3
            or code[ZN] != 'COMPLEX'):
        raise ValueError('invalid complex record')
    x, y = decode_r(code[1]), decode_r(code[2])
    if encode_c(x, y) != code:
        raise ValueError('noncanonical complex record')
    return x, y

samples = sorted({F(n, d) for n in range(-4, 5)
                  for d in range(1, 5)})
for x in samples:
    for y in samples:
        z = encode_c(x, y)
        assert decode_c(z) == (x, y)
        assert encode_c(*decode_c(z)) == z
        assert encode_c(x-x, y-y) == 'ADD_ID:C'
        assert decode_c(encode_c(x*x+y*y, x*y-y*x)) == (
            x*x+y*y, ZQ)
assert encode_c(ZQ, ZQ) == 'ADD_ID:C'
# The excluded glyph in one rejected tuple below is named by its
# code point, chr(48): the listing itself carries no bare form of it.
for bad in ('ADD_ID:Q', 'ADD_ID:R', 'REF', 'VAC',
            'Absent', 'Unknown', 'Invalid',
            ('COMPLEX', 'ADD_ID:R', 'ADD_ID:R'),
            ('COMPLEX', ('POS', '1', '1'), 'ADD_ID:R'),
            ('COMPLEX', ('POS', '4', '2'), 'ADD_ID:R'),
            ('COMPLEX', ('POS', chr(48), '1'), 'ADD_ID:R')):
    try:
        decode_c(bad)
    except ValueError:
        pass
    else:
        raise AssertionError(('accepted invalid code', bad))
print('PASS: complex round-trips, cancellation, conjugate',
      'products and 11 rejection cases;', len(samples)**2,
      'ordered rational pairs')
```

The enclosure proof is independent of the exact trigonometric evaluation; both certify the same scalar under compatible assumptions. The recurrence and interval procedure use exact rationals, so a deterministic replay can verify every coefficient and inequality, even on a different platform implementing rational arithmetic correctly. Merely comparing rounded outputs from the same algorithm would not constitute the same independent check.

## 1.7.4 Pole residues and intermediate-state information

Fix $b$ away from its nonpositive-integer poles. At $a=-n$ with $n$ a nonnegative excitation grade, the term $c_n(b)\rho^{a+n}/(a+n)$ has residue $c_n(b)$. The other terms are holomorphic nearby by the normal-convergence argument, as is the second endpoint function for this fixed $b$. Therefore

$$\operatorname*{Res}_{a=-n}B(a,b)=c_n(b)=\frac{(1-b)_n}{n!}.\tag{1.43}$$

At $n=\mathsf Z_{\mathbb Z},1,2$ these residues are $1$, $1-b$ and $(1-b)(2-b)/2$. In physical $s$ coordinates, $a+n=-\alpha'[s-(n-1)/\alpha']$, so

$$s_n=\frac{n-1}{\alpha'},\qquad \operatorname*{Res}_{s=s_n} B=-\frac{c_n(b)}{\alpha'}.\tag{1.44}$$

The pole locations match the **open** mass formula in (1.23). The residue has degree at most $n$ in the adjacent invariant and represents the net contribution of that intermediate level in the selected process. Resolving individual physical polarizations requires the constraint quotient, ghost sector and pairing. A neutral residue at special kinematics does not establish absence of the level from the theory. If $b=1$, all coefficients after the reference grade vanish and $B(a,1)=1/a$. If $b=2$, the recurrence gives $c_{\mathsf{REF}}=1$, $c_1=-1$, and $c_n=\mathsf Z_{\mathbb C}$ for all $n\geq2$, so $B(a,2)=1/a-1/(a+1)$. This agrees with direct integration of $x^{a-1}(1-x)$ on the initial domain. The two finite poles in that slice are not a truncation of the full spectrum.

Exchanging $(a,b,\rho)$ with $(b,a,1-\rho)$ swaps the endpoint functions and preserves their total. The full scattering witness must still transform the trace, momentum assignment and ordering. Pole equality is weaker than equality of amplitudes, and equality of scalar amplitudes is weaker than a full equivalence of physical descriptions.

# 1.8 From witness compatibility to physical dynamics

## 1.8.1 Equivalence versus a new physical postulate

Proposition 1.3 implies an exact limitation as well as a useful result: if the action, domain, observables and measure are all transported bijectively, the encoded theory predicts the same observables. A new notation, a recurrence record or a different ordering of coordinates cannot produce a new physical spectrum on its own. The compatibility sector of WST is therefore a rigorous representation framework; an independent physical dynamics must add an independently specified law and identify its consequences. This section establishes the conditions for that extension instead of declaring computational state transitions to be laws of nature.

In quantum mechanics suppose a self-adjoint Hamiltonian $H$ defines unitary evolution on a declared Hilbert space. In a time-independent case $U(t',t)=e^{-iH(t'-t)/\hbar}$; the witness transport satisfies

$$\widehat U(t',t)=E_V U(t',t)D_V.\tag{1.45}$$

Composition and inverse follow from the corresponding identities for $U$. Expectation values of transported observables, defined by the transported pairing, equal those of the decoded theory. For a constraint differential $Q$, evolution descends to $H(Q)$ if it maps closed states to closed states and exact states to exact states. A sufficient condition on a common invariant domain is $[H,Q]=\mathsf Z_{\mathrm{Op}}$, together with the domain assumptions needed for $UQ=QU$. The bracket alone, for arbitrary unbounded operators, is not a proof of that last identity. This is a substantive witness-dynamics compatibility criterion.

In an explicitly time-dependent Hamiltonian, energy need not be conserved; in a time-independent isolated quantum system the expectation of $H$ is preserved under its unitary propagator on its domain. For a symmetry generator $G$ with no explicit time dependence, $d\langle G\rangle/dt=(i/\hbar)\langle[H,G]\rangle$ under the required differentiability conditions. If the bracket is neutral, the corresponding expectation is conserved. This distinguishes a conservation law derived under the stated hypotheses from an accidentally unchanged finite sample. For constrained relativistic systems, gauge evolution and physical time evolution must be distinguished rather than identifying any sequence of recurrent records with time translations.

## 1.8.2 An explicit candidate for additional dynamics

A possible research hypothesis is to associate an additional physical relational variable $r$ with the canonical physical configuration $x$, rather than merely with its epistemic record. Such a variable would have to be a well-defined tensor, field, operator or other mathematical object with transformation rules and units, not an arbitrary hash or database identifier. For a declared action $S_{\mathsf Z_{\mathbb N}}[x]$, one could propose

$$S_\lambda[x,r]=S_{\mathsf Z_{\mathbb N}}[x]+S_r[r]+\lambda I[x,r].\tag{1.46}$$

This expression is a research ansatz only. A concrete hypothesis must choose the carrier of $r$, specify $S_r$ and $I$, and establish the Euler–Lagrange equations and their constraint algebra. Formally the variational equations are $\delta S_{\mathsf Z_{\mathbb N}}/\delta x+\lambda\delta I/\delta x=\mathsf Z_{\mathrm{Fld}}$ and $\delta S_r/\delta r+\lambda\delta I/\delta r=\mathsf Z_{\mathrm{Fld}}$. Decoupling $r$ at neutral coupling recovers the $x$ equations, but does not establish that the full new theory has the same spectrum, particularly if $S_r$ supplies propagating modes. In a worldsheet formulation an interaction must be compatible with the gauge symmetries (or specify a consistent replacement), and quantum consistency requires the appropriate Weyl/BRST tests, sewing, unitarity and modular constraints. Relativistic causality, Lorentz covariance and conservation laws require their own derivations. The form (1.46) does not prove any of them.

For a precise scalar test, take a smooth real function $f$ compactly supported inside the open interval between the origin and unity, with $f(x)=f(1-x)$. A concrete nonnegative witness is the standard smooth bump

$$f(x)=\begin{cases}\exp\!\left[-\dfrac{1}{1-16(x-1/2)^2}\right],& |x-1/2|<1/4,\\ \mathsf Z_{\mathbb R},& |x-1/2|\ge1/4.\end{cases}$$

Its support (the closure of its nonneutral set) is $[1/4,3/4]\subset(\mathsf Z_{\mathbb R},1)$. The positive interior denominator tends to the neutral limit at the support boundary; every derivative there tends to the additive identity because the exponential dominates every reciprocal power. Thus its extension by the real additive identity is smooth on the line. Reflection about $1/2$ preserves the square in its exponent. It is strictly positive on the interior, so it provides an explicit nontrivial deformation witness. Modify the integrand in (1.36) by a multiplier $1+\lambda f(x)$. Then

$$\delta B(a,b)=\lambda\int_{\mathsf Z_{\mathbb R}}^1 f(x)x^{a-1}(1-x)^{b-1}\,dx.\tag{1.47}$$

On the compact support both logarithms are bounded. Every complex derivative in $a,b$ inserts bounded logarithmic factors locally uniformly in the parameters. Integration therefore defines an entire function of the pair $(a,b)$. By the substitution $x\mapsto1-x$ it is symmetric in $a,b$. It changes finite values without changing any pole or residue of the scalar amplitude. If $f$ is nonnegative and non-neutral with $\lambda>\mathsf Z_{\mathbb R}$, the change at $a=b=1/2$ is strictly positive. This is a counterexample to the claim that the pole tower and that one channel symmetry uniquely determine the scalar amplitude. It does not define a consistent interacting string: the four-point modification has no demonstrated compatible higher-point family, external-state gauge decoupling, gluing or loop measure. A deformation reaching an endpoint could instead alter residues or poles, which must factorize through the admissible intermediate spectrum. Merely moving a coordinate chart cannot change the value if its measure is transformed correctly.

## 1.8.3 Falsifiability and validation gates

The WST compatibility claims are mathematically testable by the proofs and exact checks in this chapter. A new physical claim requires more: a specified action or evolution map, initial and boundary conditions, explicit physical degrees of freedom, a declared limit recovering established predictions where appropriate, derivation of constraints and observables, uncertainty estimates and comparison with independent observations. Distinct predictions are not required for a mathematically equivalent reformulation to be useful, but are required to empirically distinguish a new physical theory from the equivalent baseline.

The recurrent information state of (1.11) may support discovery of candidate physical relations; it cannot supply evidence for a law solely by repetition or training. Any proposed law has to pass the four foundations and the appropriate independent tests. This respects the evidence-gap axiom and the source contract's producer/verifier separation. The open program is not resolved by this chapter; the compatibility construction is fully specified here and the proposed dynamics are clearly marked as hypotheses.

## 1.8.4 Hypothesis H-MEAS: measurement as a projection defect (hypothesis only)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is a hypothesis. It is not a theorem, not a derivation, and not part of the proved content of the compatibility sector or of the Native Witness Evolution sector named in Section 1.2.5.1. It is recorded here, separately tagged, so that the analogy it rests on can be examined without being read as a result.

**The analogy.** Section 1.3.1 computes, for a projector $P$ and an operator $Q$, the reduction defect $PQ(\mathsf I-P)QP$: the projected square $Q_P^2$ differs from the projection of the full square by exactly the transitions through the discarded part of the carrier, and the four-vector example there shows the defect is real — a path through the omitted vector cancels in the full carrier and its loss changes the projected answer. The scalar projection $D_X$ of Section 1.2.5.1 discards in the same formal way: its fibres contain every typed lift of one scalar value, and a record kept only at the scalar level cannot distinguish them. Hypothesis H-MEAS is the proposal that a measurement record stands to an underlying typed description as such a projection stands to its full carrier: that what presents as collapse is the defect of a lossy scalar measurement quotient, and that the indeterminacy of the scalar record is the size of what the projection discarded. This is an analogy drawn from the reduction-defect criteria of Section 1.3.1. It is not a derivation of measurement: no step above identifies a physical measurement interaction with a projector $P$, a differential $Q$, or the projection $D_X$, and the defect formula computes nothing about any laboratory process.

**What the hypothesis would need, named as missing steps.** (M-MEAS-1) A definition of the measurement map itself: which typed carrier, which projection, and which physical interaction realises it, stated in the formalism rather than by analogy. (M-MEAS-2) The step named in the registration of this hypothesis: $r$ preserves cross-branch phase. In the candidate dynamics of Section 1.8.2 the relational variable $r$ is an ansatz whose carrier, action terms and constraint algebra are already unnamed there; the phrase "$r$ preserves cross-branch phase" is undefined in the current formalism — no carrier for $r$, no branch decomposition, and no phase variable it could preserve has been specified — so it stands here as a named missing step, not as a specifiable requirement and not as a property anything in this book has been shown to have. (M-MEAS-3) A derivation, from the hypothesised projection, of the quantitative content of measurement — outcome weights and an indeterminacy relation — rather than the qualitative shape of a defect term. (M-MEAS-4) An empirical witness record: an observation, with calibration, that a typed record predicts and a scalar record does not. The empirical witness records for this hypothesis are **Absent**: in the evidence discipline of Section 1.1.3, Absent is its own status — it is not Invalid and it is not False, and the hypothesis is neither confirmed nor refuted by the absence.

**Scope fence, stated once.** The scope sentence of Section 1.1.3 stands unchanged: the non-collapse axioms are requirements on the construction and interpretation of witnesses, and they are not axioms about wavefunction collapse or additional forces. This hypothesis does not amend that sentence and does not promote the axioms into a measurement theory; it proposes, at hypothesis strength only, that a future measurement theory might be built in which a projection defect plays the role the analogy suggests. Until missing steps M-MEAS-1 through M-MEAS-4 are supplied, the correct citation of this subsection is: an analogy, tagged as a hypothesis, with its empirical records Absent. The suite `verify_measurement_hypothesis.py` checks the finite content that can be checked: the reduction-defect identity of Section 1.3.1 on its four-vector example, the fact that a scalar record formed from branch weights alone does not determine the interference term that a relative phase controls, and the record discipline of this subsection, with every record claiming a derivation, a theorem, an empirical status other than Absent, or the deletion of the Section 1.1.3 scope sentence rejected.

## 1.8.5 The phase carrier the current formalism does not have (M-MEAS-2, sharpened)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Section 1.8.4. It sharpens one named missing step of that subsection — M-MEAS-2 — and supplies nothing toward M-MEAS-1, M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**What a carrier would have to supply.** The phrase "$r$ preserves cross-branch phase" is a checkable statement only about a record that supplies three components: (C1) a *branch decomposition* — the carrier presented with at least two distinguished labelled components; (C2) a *relative phase* — a unit-modulus complex quantity attached to a pair of branches, varying independently of the branch weights; and (C3) a *stated action* — the proposed map's action on that quantity written as an equation, so that "preserves" names an equality that could fail. A record lacking any one component does not make the phrase false; it makes it unstatable in that record type.

**The audit of the registered record types.** Each record type the formalism has registered fails at least one component, and the failures are of three different kinds. (i) The scalar record, the image of $D_X$: one scalar value, no branch labels — (C1) fails, and Section 1.8.4 already shows the phase varying while this record stands fixed. (ii) The interval record of the composition calculus: a pair of rational endpoints, no branch labels and no complex quantity — (C1) and (C2) fail by the record's own field list. (iii) The finite typed vanishing record: an integer order and a rational leading coefficient — again no branch labels and no unit-modulus quantity varying independently of the data carried — (C1) and (C2) fail by the field list. (iv) The reduction defect of Section 1.3.1 fails differently, and this is the sharpening: it has a decomposition (retained against discarded) but is *provably blind to the phase between them*.

**Proposition (defect phase-blindness, finite form).** Let $P$ be a projector on a finite complex carrier, let $\zeta$ be a unit-modulus complex number, and set $U_\zeta = P + \zeta(\mathsf I - P)$ and $Q_\zeta = U_\zeta Q U_\zeta^{-1}$ for an operator $Q$. Then the cross-branch blocks of $Q_\zeta$ carry the phase — $P Q_\zeta (\mathsf I-P) = \bar\zeta\, P Q (\mathsf I-P)$ and $(\mathsf I-P) Q_\zeta P = \zeta\,(\mathsf I-P) Q P$ — while the reduction defect is exactly unchanged: $P Q_\zeta (\mathsf I-P) Q_\zeta P = P Q (\mathsf I-P) Q P$. *Proof.* $U_\zeta$ acts as the identity on the retained part and as $\zeta$ on the discarded part, so $P U_\zeta = P$, $U_\zeta^{-1} (\mathsf I-P) = \bar\zeta\,(\mathsf I-P)$ and $(\mathsf I-P) U_\zeta^{-1} = (\mathsf I-P)$ up to the matching factors; multiplying the two cross-branch blocks, the factors $\bar\zeta$ and $\zeta$ cancel since $\bar\zeta\zeta = 1$. $\square$ The consequence for the analogy of Section 1.8.4 is exact: a defect record treats a changed cross-branch phase and an unchanged one identically, so the defect can witness neither preservation nor loss of phase. The one object in the formalism whose shape suggested a phase carrier is invariant under the very quantity it would have to carry.

**The variable $r$ itself.** Section 1.8.2 names $r$ as a research ansatz whose carrier, action terms and constraint algebra are unnamed there. It therefore supplies none of (C1), (C2) or (C3) — not a failed candidate but no candidate: there is no decomposition to label, no phase quantity to preserve, and no action whose preservation could be asserted or denied.

**Conclusion, at hypothesis strength.** M-MEAS-2 is sharpened from an undefined phrase to a typed absence: every registered record type fails at least one of the three components — by its field list, or, for the defect, by a proved invariance — and $r$ supplies none of them. Any future attempt at M-MEAS-1 must therefore introduce a *new primitive record* carrying (C1), (C2) and (C3) explicitly; such a record cannot be assembled from the scalar, interval, typed-vanishing or defect records already registered. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3.

*Status.* M-MEAS-2 sharpening, mechanically checked (checks in `verify_measurement_no_carrier.py`, local run; declared-environment rerun queued with the Rev 46 gate): the defect phase-blindness identity on exact Gaussian-rational matrices for a grid of unit phases, the cross-branch blocks genuinely acquiring the phase while the defect stands fixed, the field-list audit of the registered record types, and the record discipline of this subsection. A `wst-measurement-no-carrier-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, no carrier claimed in the current formalism, and a new primitive record named as required. The hypothesis H-MEAS itself remains an analogy with its empirical records Absent.

## 1.8.6 A primitive branch-phase record, defined but not registered (M-MEAS-1, attempted)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 and 1.8.5. It attempts missing step M-MEAS-1 in the only form the current formalism permits: it *defines* the new primitive record that Section 1.8.5 proved necessary, checks the definition on a finite model, and then proves that defining is not registering — the primitive cannot be entered into the formalism's registered record types, and the reason is named exactly. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**The primitive, as finite data.** A *branch-phase record* is the candidate primitive with four fields: (F1) a branch decomposition — two distinguished labelled branches; (F2) a branch-weight pair — two positive rationals summing to unity; (F3) a relative phase — a Gaussian rational $\zeta$ with $\zeta\bar\zeta = 1$; and (F4) a stated map action — a named rule for the proposed map's action on the phase, written as an equation. The fields are exactly the components (C1), (C2) and (C3) of Section 1.8.5, with the weights carried explicitly because the phase must be shown to vary independently of them.

**The finite model satisfies (C1)–(C3).** Take the weights $1/3$ and $2/3$ and the cross term $X(\zeta) = \tfrac{2}{9}(\zeta + \bar\zeta)$, the weight product times the phase pair. The weights stand fixed while the phase runs over a grid of unit-modulus Gaussian rationals, and the cross term takes distinct values: $X = 4/9$ at $\zeta = 1$; $X$ is the empty magnitude at $\zeta$ the imaginary unit, where $\zeta + \bar\zeta$ vanishes as a typed real vanishing with its factor carried; $X = -4/9$ at $\zeta = -1$; and $X = 4/15$ at $\zeta = (3 + 4i)/5$, since there $\zeta + \bar\zeta = 6/5$. So the phase varies independently of the weights (C2), over a labelled pair of branches (C1). The stated action is falsifiable in the sense (C3) requires: the preservation action $\Phi(\zeta) = \zeta$ and the squaring action $\Phi(\zeta) = \zeta^2$ are different rules, and they already differ on the grid — at the imaginary unit the squaring action gives $-1$, and at $(3 + 4i)/5$ it gives $(-7 + 24i)/25$ — so the sentence "the map preserves the phase" is an equality that can fail, stated about a quantity the record actually carries. The phrase of M-MEAS-2 is therefore *statable* about this primitive, and statability was the whole content of the sharpening in Section 1.8.5.

**Why definition is not registration.** A record type is registered in this formalism only when three further things exist, and the primitive has none of them. (R1) A *composition rule*: every registered record type is consumed by a rule of the composition calculus of Chapter 11, whose registered rules take scalar, interval and typed-vanishing records as inputs; no registered rule's input list carries a branch field, a phase field or an action field — the field-list audit of Section 1.8.5, read in the other direction. (R2) A *checker format*: every registered type carries a named wire format that a checker validates; no format name has been assigned to the branch-phase record, and assigning one by fiat would register a syntax, not a semantics — the record would be checkable as data and usable in no derivation. (R3) A *physical identification*: M-MEAS-1 asks not merely for a record shape but for which physical interaction the stated action describes; the finite model above is arithmetic, and no interaction is named by it or by anything else in this book. Two tempting shortcuts fail for proved reasons, not for lack of trying: projecting the primitive through the scalar quotient returns the weight pair alone, which is one and the same record at every point of the phase grid, so the primitive is not a refinement of a registered record; and routing it through the reduction defect fails by the phase-blindness proposition of Section 1.8.5, under which the defect is identical at every phase.

**Conclusion, at hypothesis strength.** M-MEAS-1 is attempted and its outcome is exact: the primitive record Section 1.8.5 required *can* be defined, and its defining properties are mechanically checked on the finite model; it *cannot* be registered in the current formalism, because registration needs a composition rule, a checker format with a semantics, and a physical identification, and the formalism has none of the three for it. The missing step is thereby sharpened from "introduce a new primitive record" to "supply (R1), (R2) and (R3) for the primitive defined here". Nothing here derives measurement, outcome weights or an indeterminacy relation, no physical interaction is identified, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent.

*Status.* M-MEAS-1 attempt, mechanically checked (checks in `verify_measurement_primitive_rev47.py`, local run; declared-environment rerun queued with the Rev 47 gate): the unit-modulus phase grid and the distinct cross-term values at fixed weights, the preservation and squaring actions distinguished on the grid, the scalar projection constant across the grid, the field-list audit read as a registration audit, and the record discipline of this subsection. A `wst-measurement-primitive-rev47-v1` record may assert this attempt only with the hypothesis tag, the empirical status Absent, the scope sentence kept, the primitive defined but not registered, and M-MEAS-1, M-MEAS-3 and M-MEAS-4 all recorded as not supplied.

## 1.8.7 Why (R1), (R2) and (R3) cannot be supplied from inside the current formalism (M-MEAS-1, second pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4, 1.8.5 and 1.8.6. It takes up the three registration requirements named there for the branch-phase primitive — (R1) a composition rule, (R2) a checker format with a semantics, (R3) a physical identification — attempts each in turn, and shows that each attempt fails for a reason sharper than the bare absence recorded in Section 1.8.6. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**(R1) Composition needs a branch-identification datum the primitive does not carry.** The relative phase of the primitive is defined relative to its ordered pair of branches: swapping the two branch labels sends the phase $\zeta$ to its conjugate $\bar\zeta$, while the weight pair, read in the swapped order, describes the same physical split. A composition rule consuming two branch-phase records must therefore align the branches of one record with the branches of the other before any composite phase can be formed, and the two alignments give different answers. At $\zeta = (3 + 4i)/5$ for both records, the aligned composite phase is $\zeta\zeta = (-7 + 24i)/25$, while the swapped composite is $\zeta\bar\zeta = 1$; the suite checks that the two alignments differ across the phase grid, not only at this point. Hence no composition rule is a function of the two records as typed: (R1) can be supplied only by adding a fifth field, (F5) a *branch-identification datum* stating how the branches of one record are to be matched to the branches of another. Supplying (R1) therefore changes the primitive it was meant to register; for the four-field primitive of Section 1.8.6 it is not supplied, and the obstruction is exact — a missing field, named, not a missing effort.

**(R2) A checker format needs a claim, and the primitive carries none — so (R2) is downstream, not independent.** Every registered checker format in this formalism validates a record by recomputing a claim the record asserts: a root interval, a value, a type. The branch-phase record asserts no value for any observable and carries no claim field, so there is nothing for a checker to recompute. What can be checked is well-formedness alone — weights positive and summing to unity, phase of unit modulus, action stated as an equation — and the suite checks that the preservation record and the squaring record of Section 1.8.6 both pass every such check while stating different actions. A format therefore cannot distinguish a true action statement from a false one. A semantics for the format would be an interpretation in which the action equation can be true or false, and in this formalism an interpretation is supplied only by a composition rule or by a physical model — that is, by (R1) or by (R3). (R2) is thus not a third gap standing beside the other two: it is downstream of both, and it cannot be supplied before at least one of them.

**(R3) A physical identification collapses the primitive to ordinary quantum data.** Suppose an interaction were named, from outside this book, under which the phase is the relative phase of two amplitudes $\alpha$ and $\beta$. Then the weights are forced to be the squared moduli $|\alpha|^2$ and $|\beta|^2$, and the record carries exactly the data of a two-branch quantum state up to a common phase: the suite checks, on a grid of rational amplitude pairs, that the map from an amplitude pair to its weight pair and relative phase is inverted exactly by the gauge-fixed reconstruction — first amplitude the positive square root of the first weight, second amplitude that root times the phase — recovering the original pair up to the common phase. Under such an identification the primitive's fields are a reparametrisation of amplitude data that the ordinary formalism already carries; the typed datum beyond the value, which is the whole reason a witness record exists, is not supplied by the identification but dissolved by it. And the prior point stands: no interaction named anywhere in this book performs such an identification, so (R3) is not supplied from inside the current formalism either — it is suppliable, if at all, only from outside, and at the price of the primitive ceasing to be a new record type.

**Conclusion, at hypothesis strength.** None of (R1), (R2) and (R3) can be supplied in the current formalism, and the three failures are of three different kinds: (R1) needs a field the primitive does not have, (R2) is downstream of (R1) and (R3) rather than independent, and (R3) dissolves the primitive into ordinary quantum data in the act of supplying it. M-MEAS-1 is thereby sharpened a second time: a future attempt must either extend the primitive by the branch-identification field (F5) and then face (R2) and (R3) for the extended record, or accept that the measurement hypothesis will be carried by ordinary quantum data with a witness reading, not by a new primitive. Nothing here derives measurement, outcome weights or an indeterminacy relation, no physical interaction is identified, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 second pass, mechanically checked (checks in `verify_measurement_registration_rev48.py`, local run; declared-environment rerun queued with the Rev 48 gate): the label-swap conjugation and the alignment dependence of the composite phase on the unit grid, the well-formedness checks passed alike by the preservation and squaring records, the exact gauge-fixed reconstruction of rational amplitude pairs from weights and phase, and the record discipline of this subsection. A `wst-measurement-registration-rev48-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1), (R2) and (R3) all recorded as not supplied, (R1) recorded as requiring the branch-identification field, (R2) recorded as downstream, (R3) recorded as collapsing the primitive, and M-MEAS-1 recorded as not supplied.

## 1.8.8 The fifth field and the named interaction (M-MEAS-1, third pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.7. It takes up the two routes Section 1.8.7 left open for the branch-phase primitive: supply (R1) by extending the primitive with the branch-identification field (F5), or supply (R3) by naming a physical interaction. Each route is attempted in its strongest form, and each fails for a reason sharper than the one recorded before. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**(F5) as a per-record field supplies nothing, for any such field.** A branch identification is a relation between two records, not a property of one record. Let (F5) be any field whose value is a function of the single record carrying it, over any value set whatever. Two composition situations can then present exactly the same pair of extended records — every field equal, the (F5) values included — while the physically correct matching of branches differs between them, identity in one situation and swap in the other, because the matching is a fact about which physical branch of one record is which physical branch of the other, and that fact is not a function of either record. The two matchings give different composite phases: at $\zeta = (3 + 4i)/5$ for both records the identity matching gives $(-7 + 24i)/25$ and the swap matching gives $1$, and the suite checks the ambiguity across the phase grid and across a spread of (F5) value sets. Hence the composite phase is not a function of the extended records either. Adding (F5) as a fifth field of the primitive, in any form that remains a field of one record, does not supply (R1); the obstruction of Section 1.8.7 is not an artefact of the four-field shape.

**The global-name route relocates the gap; it does not close it.** (F5) determines the matching only when it is not a datum about the record but a reference into a shared branch namespace: branches carry global names, and composition matches names by equality. That route changes the primitive twice over. First, it redefines (F1): the branch decomposition is no longer a pair of locally distinguished labels but a pair of globally named branches, so the record being registered is a different primitive from the one defined in Section 1.8.6. Second, it presupposes a *branch registry* — a shared naming infrastructure, external to both records, that assigns names to physical branches and keeps one name for one branch — and no registered record type in this formalism carries a global-name field, and no registry format is registered. Third, even granted the names, a checker can verify only string equality, and string equality does not check physical sameness: two situations with identical name strings and opposite physical matchings — the same string denoting different physical branches in different namespaces, a name collision — are indistinguishable to the matching rule, which returns the aligned composite in both while the correct composite in the swapped situation is the conjugate product; the suite checks this collision exactly. A semantics for global names is therefore downstream of a registry discipline the formalism does not have, in the same way (R2) was shown downstream in Section 1.8.7.

**A named interaction presupposes the amplitude carrier.** The strongest candidate for (R3) is the canonical two-branch mixing interaction, the beam-splitter, with mixing matrix having entries $t$ and $r$ with $t^2 + r^2 = 1$ in the real case. Name it, and compute: on input amplitudes $\alpha$ and $\beta$ its first output weight is the sum of the two amplitude weights it mixes, plus an interference term, twice the real part of the product of the conjugated first amplitude contribution with the second. The suite checks this identity exactly on the phase grid, with the output weights summing to unity, and checks that the interaction does read the phase — but only through that interference term, which is the amplitude product, the same cross term as in Section 1.8.6, scaled by the mixing entries. The interaction's own entries are amplitudes; its inputs and outputs are amplitude and weight data; no typed datum beyond amplitude data appears anywhere in it. Naming the interaction is therefore Section 1.8.7's collapse with an explicit unitary attached: it presupposes the amplitude carrier that the identification was supposed to supply, and under it the primitive is, again, a reparametrisation of ordinary quantum data. No interaction named in this book performs the identification either; the point here is the sharper one, that the canonical interaction named from outside does not escape the collapse.

**Conclusion, at hypothesis strength.** Neither route supplies its requirement. (R1) by a fifth field fails for every per-record field, and the global-name form of the route redefines the primitive and relocates the gap to an unregistered branch registry whose sameness a checker cannot verify. (R3) by a named interaction presupposes the amplitude carrier and dissolves the primitive, with the unitary written out. Acceptance is now stated exactly: an (R1) supply requires a registered branch-registry record kind — global branch identity with a checker semantics for physical sameness, not string equality — together with the redefinition of (F1) to carry global names; an (R3) supply requires an interaction whose phase identification does not factor through amplitude data, and none is named. (R2) remains downstream of both. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 third pass, mechanically checked (checks in `verify_measurement_f5_rev49.py`, local run; declared-environment rerun queued with the Rev 49 gate): the matching ambiguity for identical extended record pairs across (F5) value sets and the phase grid, the string-matching rule and its name-collision failure, the beam-splitter output-weight identity with the phase entering only through the interference term, and the record discipline of this subsection. A `wst-measurement-f5-rev49-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, a per-record (F5) recorded as insufficient, the global-name route recorded as requiring a registry and redefining (F1), string equality recorded as not checking physical sameness, a named interaction recorded as presupposing amplitude data, and M-MEAS-1 recorded as not supplied.

## 1.8.9 The registry record and the mixing dichotomy (M-MEAS-1, fourth pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.8. It takes up the two acceptance conditions stated at the close of Section 1.8.8 in their exact form: supply (R1) by a registered branch-registry record kind with a checker semantics for physical sameness, together with the redefinition of (F1) to carry global names; or supply (R3) by a named physical interaction whose phase identification does not factor through amplitude data. Each supply is attempted in its strongest form — the registry is granted as registered, and the interaction route is granted the whole linear class, not one named member of it — and each fails for a reason sharper than the one recorded before. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**The registry attempt, granted in full.** Register the record kind Section 1.8.8 demanded: a branch-registry record carrying (G1) a namespace identifier, (G2) an ordered pair of global branch names, (G3) a denotation entry pairing each name with a branch description, and (G4) a fingerprint entry pairing each name with the branch's recorded local data; and redefine (F1) so that a record's branches carry the global names. A checker semantics for physical sameness would be a rule that takes registry records and branch-phase records as its input and returns the matching of branches under which composition proceeds. The sharpening is that no such rule can decide what it is asked to decide, and the reason is not the poverty of any field list.

**Proposition (denotation is not record data, finite form).** Let $C$ be any rule whose inputs are finite record data — strings, rationals, and tuples of them, over any field sets whatever, a registry's fields included. Then two composition situations can present exactly the same inputs to $C$ — registry entries equal field by field, both branch-phase records equal field by field — while the physically correct matchings differ, identity in one situation and swap in the other. *Proof.* The denotation of a registry name is the relation between the name and a physical branch; it is not itself a field of any record. Hold every field fixed and let the denotation vary by the swap: the same strings and descriptions denote the exchanged branches. The inputs to $C$ are unchanged, so its verdict is unchanged; but the correct composite changes with the matching — at $\zeta = (3 + 4i)/5$ for both records the identity matching gives $(-7 + 24i)/25$ and the swap matching gives $1$, and the suite checks the ambiguity across the phase grid and across registries carrying arbitrary extra data fields. Hence $C$ errs in at least one of the two situations. $\square$ The name collision of Section 1.8.8 was therefore not an artefact of string matching: richer descriptions are data too, and the argument quantifies over all of them. A fingerprint entry changes nothing — a fingerprint is computed from recorded local data, two distinct physical branches can agree in every recorded local datum (the suite's pair agrees in weight, a half and a half in the two name slots, and in its recorded local moments), and a fingerprint fine enough to separate every pair of distinct branches is a name under another description, back under the proposition. What a checker *can* decide about a registry is its internal consistency: that the name assignment is injective, that no name is duplicated, that recorded sameness claims are transitive — and the suite checks that these hold identically in both situations of the proposition while physical sameness differs between them. Registering the registry therefore registers its syntax and its internal consistency, not its denotation. The supply condition for (R1) is restated exactly: a *denotation link* between registry names and physical branches that is not itself record data — physical access to the named branches — and physical access is an interaction, or an empirical record. (R1) is thus downstream of (R3) and of the empirical records that remain Absent, in the same way (R2) was shown downstream in Section 1.8.7. The missing input is named: the branch-registry denotation link.

**The admitted variation, stated once.** The two situations of the proposition differ by the denotation of one record varying while the other's is held fixed, every field of every record preserved. That independent variation is an assumption of the admitted model, and the conclusion has exactly its strength: a simultaneous relabelling of both records -- the same swap applied to both denotations -- preserves their relative matching and changes no correct composite, so it exhibits no ambiguity, and the suite checks the invariance. The fence is therefore against independent re-association. It leaves open, by name, protocols carrying a trusted cross-record physical reference that ties the two denotations together; such a reference is not record data but an interaction or an empirical record, and stands downstream of (R3) and of the Absent empirical records, not upstream of them.

**Proposition (mixing dichotomy, finite form).** Let $U$ be a unitary map on the two-branch carrier, with first-row entries $a$ and $b$, acting on input amplitudes $\alpha$ on the first branch and $\beta\zeta$ on the second, where $\zeta$ is the relative phase. Then the first output weight is $W = |a\alpha|^2 + |b\beta|^2 + 2\mathrm{Re}(\overline{a\alpha}\,(b\beta\zeta))$: the amplitude-weight base plus a single cross term. If either entry of the row vanishes, the cross term vanishes with it and $W$ is the same at every phase; if both entries are present, $W$ varies across the phase grid, and every part of its variation is the cross term. The same holds for the second row, and unitarity ties the rows together: the suite checks the identity, and the equivalence of phase-reading with mixing, exactly for a grid of unitaries — real rotations and reflections, diagonal phase maps, swaps plain and phased, and complex mixing. *Proof.* Expand the squared modulus of $a\alpha + b\beta\zeta$; the phase enters the expansion only inside the cross term, which carries the product of the two row entries as a factor and so vanishes when either factor does. $\square$

**Sensitivity is not identification.** Carry the input data of Section 1.8.6 forward at its stated strength: the input weights are positive and the input magnitudes are real. On that data the dichotomy's mixing side delivers sensitivity, not identification. With real mixing entries and real input magnitudes, the cross term is a real multiple of the real part of the relative phase, so conjugate phases present identical output weights at every output: at $\zeta = (3 + 4i)/5$ and at $\bar\zeta = (3 - 4i)/5$ the output weights of every real mixing agree exactly, and the suite checks the agreement across the phase grid. The output weights therefore read one real functional of the phase and identify the phase nowhere on this carrier: their fibres on the phase circle are the conjugate pairs. A supply of (R3) would have to separate those pairs; no output weight of a real mixing does, and a complex mixing reads the phase only through the same cross term, whose data are the amplitudes themselves.

**What the dichotomy closes.** Every linear interaction on this carrier falls on one side of it. A non-mixing interaction — the diagonal phase shifter is the canonical member — reads no phase at any output weight: it identifies nothing. A mixing interaction reads the phase, and reads it only as the amplitude cross term: its identification factors through amplitude data by construction, not by the accident of one example. The beam-splitter of Section 1.8.8 is the real member of the mixing side; factoring through amplitude data is a property of mixing itself. Hence no linear interaction on the two-branch carrier supplies (R3). The fence is stated plainly: the dichotomy is proved for interactions linear on this carrier, and an interaction on a different carrier presupposes that carrier — a new carrier is M-MEAS-1's original demand, not a supply of (R3) for this one.

**Conclusion, at hypothesis strength.** Neither acceptance condition of Section 1.8.8 is met, and both failures are now quantified over the whole class each route was allowed. (R1): the registry is granted, the (F1) redefinition is granted, and physical sameness remains undecidable from record data, because denotation is not record data; the named missing input is the branch-registry denotation link, and supplying it is an interaction or an empirical act, not a registration. (R3): for every linear interaction on the carrier, phase identification is either absent or the amplitude cross term. (R2) remains downstream of both. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 fourth pass, mechanically checked (checks in `verify_measurement_denotation.py`, local run; declared-environment rerun queued with the current revision's gate): identical registry and record data with opposite denotations and differing correct composites, across arbitrary extra registry fields and the phase grid; registry-internal consistency holding identically in both situations; the fingerprint collision of two distinct branches; the output-weight identity and the mixing equivalence for the unitary grid; the simultaneous-relabelling invariance of the relative matching; the conjugate-phase agreement of the output weights under real mixing; and the record discipline of this subsection. A `wst-measurement-denotation-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, a registry alone recorded as not supplying (R1), a checker semantics recorded as not deciding physical sameness, denotation recorded as not record data, registry-internal consistency recorded as checkable, fingerprint equality recorded as not deciding sameness, a linear phase reading recorded as factoring through amplitude data, a non-mixing interaction recorded as reading no phase, the independent variation of one denotation recorded as the admitted assumption, a simultaneous relabelling recorded as preserving the relative matching, phase sensitivity recorded as distinct from phase identification, conjugate phases recorded as indistinguishable by output weights under real mixing, and M-MEAS-1 recorded as not supplied.

## 1.8.10 The denotation link delivers data or a coupling; the quadratic dichotomy (M-MEAS-1, fifth pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.9. It takes up the two supplies Section 1.8.9 left named, in their exact form: supply (R1) by the branch-registry denotation link, a link that is not itself record data; or supply (R3) by an interaction outside the linear two-branch carrier of Sections 1.8.8 and 1.8.9. Each supply is attempted in its strongest form, and each fails for a reason sharper than the one recorded before. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**Proposition (a data-delivering link is a trusted leaf, finite form).** Grant the denotation link in its strongest form: a link whose delivered verdict names the matching, identity or swap, for the composition at hand. If the verdict is finite data delivered to a checker, consider three situations sharing every record field: the honest identity situation (denotation identity, verdict identity), the honest swap situation (denotation swap, verdict swap), and the mislinked swap situation (denotation swap, verdict identity — the link errs, or its verdict denotes the other pair). Every rule from delivered verdicts to matchings — there are four, and the suite enumerates all four — errs in at least one of the three situations: the rule that trusts the verdict is correct on both honest situations and errs on the mislinked one, at $\zeta = (3 + 4i)/5$ for both records returning $(-7 + 24i)/25$ where the correct composite is $1$, and the ambiguity is generic across the phase grid. No rule does better, because the correctness of the delivered verdict is itself decidable from no data: the mislinked situation is indistinguishable from the honest identity situation by every field the checker receives, the verdict included. A data-delivering link therefore enters the evidence system exactly as a trusted leaf enters it — as an assumption with a name, checkable in its internal consistency and not in its denotation — and not as a checker semantics for physical sameness. A link that delivers no data, but an ongoing physical coupling between the named branches, escapes this proposition only by being an interaction, and stands under (R3) and the two propositions that follow. The denotation link thus splits in two: data, which is a trusted leaf; or a coupling, which is an interaction. Neither half is a registration, and (R1) is supplied by neither.

**Proposition (quadratic dichotomy, finite form).** Section 1.8.9 proved the mixing dichotomy for unitary maps. Unitarity is inessential. Let a row have arbitrary Gaussian-rational entries $a$ and $b$, with no norm condition, acting on input amplitudes $\alpha$ on the first branch and $\beta\zeta$ on the second. Then the output weight is again the amplitude-weight base plus the single cross term, $W = |a\alpha|^2 + |b\beta|^2 + 2\mathrm{Re}(\overline{a\alpha}\,(b\beta\zeta))$, and $W$ varies across the phase grid if and only if both entries are present; the suite checks the identity and the equivalence exactly across the grid of such rows. The same holds in the measurement form: let an outcome weight be given by a Hermitian quadratic form $M$ in the input amplitudes — the form a Kraus or measurement interaction presents — with diagonal entries fixing the base and off-diagonal entry $M_{12}$; then the weight is its base plus $2\mathrm{Re}(\overline{\alpha}\,M_{12}\,\beta\zeta)$, it varies across the phase grid if and only if the off-diagonal entry is present, and under a real form conjugate phases present identical outcome weights, as in Section 1.8.9. *Proof.* Expand the squared modulus, resp. the Hermitian form; the phase enters only inside the cross term, which carries the product of the two branch entries, resp. the off-diagonal entry, as a factor and so vanishes when that factor does. $\square$ Dissipative, non-unitary and measurement-shaped linear interactions therefore fall under the same dichotomy as unitary ones: phase reading is pair mixing, and pair mixing reads the phase only as the amplitude cross term.

**Proposition (phase reading on an enlarged carrier, finite form).** Let the carrier carry a third branch, with amplitude $\gamma$ at a fixed phase, and let a row $(a, b, c)$ of an arbitrary linear map — or of a unitary on the enlarged carrier, plane rotations and permutations included — act on $(\alpha, \beta\zeta, \gamma)$. Then every part of the output weight's variation with $\zeta$ is the single cross term $2\mathrm{Re}(\overline{(a\alpha + c\gamma)}\,(b\beta\zeta))$: the phased branch's amplitude against the combined amplitude of the other branches in the row. The weight varies if and only if $b$ is present and the combined amplitude $a\alpha + c\gamma$ is present; the suite checks the identity and the equivalence exactly across its row grid, and checks the degenerate subcase separately — if the combined amplitude cancels exactly, the weight reads nothing despite every entry being present. *Proof.* Expand the squared modulus of $a\alpha + b\beta\zeta + c\gamma$; the terms carrying $\zeta$ are exactly that cross term. $\square$ Reading a phase through a reference branch is therefore not a new route: the reference branch enters only inside the combined amplitude, and the reading is the same amplitude cross term, against the pair or against the reference. Enlarging the carrier supplies no phase identification except by mixing the phased branch with another branch, through amplitude data. An interaction on a different carrier, granted in full, mixes the phased branch, or it does not read its phase at all.

**Conclusion, at hypothesis strength.** Neither supply named at the close of Section 1.8.9 is met, and both failures are now quantified over wider classes than either route was allowed before. (R1): the denotation link, granted, delivers data — and is then a trusted leaf whose correctness no checker decides — or delivers a coupling — and is then an interaction, under the dichotomy. (R3): for every linear interaction, unitary or not, measurement-shaped or not, on the two-branch carrier or on an enlarged one, a branch's phase is read only by mixing that branch with another, and then only as the amplitude cross term, against the pair or against a reference branch; real readings do not separate conjugate phases. (R2) remains downstream of both. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 fifth pass, mechanically checked (checks in `verify_measurement_link_rev51.py`, local run; declared-environment rerun queued with the Rev 51 gate): the three-situation enumeration of every verdict rule, with the trusting rule correct on both honest situations and erring on the mislinked one; the output-weight identity and the mixing equivalence for general linear rows with no norm condition; the Hermitian-form identity, its off-diagonal equivalence, and the conjugate agreement under real forms; the phase-reading identity and equivalence on the three-branch carrier for arbitrary and unitary rows, with the exact-cancellation subcase; and the record discipline of this subsection. A `wst-measurement-link-rev51-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, a data-delivering link recorded as not a checker semantics, link correctness recorded as not decidable from data, a link delivering a coupling recorded as an interaction, a general linear phase reading recorded as factoring through amplitude data, a Hermitian form's phase reading recorded as requiring its off-diagonal entry, conjugate phases recorded as not distinguished by a real form's outcome weights, phase reading on an enlarged carrier recorded as requiring mixing of the phased branch with another branch, and M-MEAS-1 recorded as not supplied.

## 1.8.11 Nonlinear interactions read a phase by mixing, or against a phase standard carried in their own coefficients (M-MEAS-1, sixth pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.9. It takes up the one route the fifth pass left standing in its exact form: supply (R3) by an interaction outside the linear class — a nonlinear interaction, whose output weight need not be a squared modulus or a Hermitian form in the amplitudes. The strongest finite form of that route is attempted here: an interaction whose output weight is a polynomial in the branch amplitudes and their conjugates, of total degree at most three, with Gaussian-rational coefficients — the shape an intensity-dependent coupling presents at this order. Each such interaction fails to supply (R3), for a reason sharper than linearity's: its phase reading splits, monomial by monomial, into mixing and self harmonics, and the self harmonics read the phase only against a phase standard carried in the interaction's own coefficients. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**Proposition (harmonic decomposition, finite form).** Let an output weight $W$ be a polynomial in the amplitudes $\alpha$, $\beta\zeta$ and $\gamma$ of the three branches and their conjugates, of total degree at most three, real-valued on the phase grid. On the unit circle the conjugate phase is the inverse phase, so $W$ is a finite harmonic sum in $\zeta$: each monomial carries a net exponent, the number of its $\beta\zeta$ factors minus the number of its conjugate factors, and grouping the monomials by that exponent writes $W(\zeta)$ as a sum of terms $C_k \zeta^k$ with $k$ ranging over the integers from minus three to three, the $C_k$ independent of $\zeta$. Monomials of net exponent nil — the intensity monomials, built from a phased factor and its conjugate together — never vary with the phase. The suite checks the decomposition exactly across its monomial census and its battery of weights, and checks the constancy of every net-nil weight. *Proof.* Substitute the inverse phase for the conjugate phase and collect like powers; a monomial of net exponent nil contains the phase and its inverse equally often and so contains no phase at all. $\square$

**Proposition (the two kinds of varying monomial, finite form).** Every monomial of nonzero net exponent is of exactly one of two kinds. Either it contains another branch's amplitude — $\alpha$, $\gamma$, or a conjugate of either — and is a *mixing monomial*: the cross-term kind of the earlier passes, with the reference branch of the fifth pass included as the case where the other amplitude is a fixed one. Or it contains no other branch's amplitude at all, and is a *self monomial*: a product of the phased branch's own amplitude and its conjugate, times a fixed coefficient of the interaction. A self monomial registers nothing about any pair: its value factors through the phased branch alone, and removing the other branches from the record leaves it unchanged. Its phase reading, where it has one, is a reading of the phase against the fixed coefficient — a phase standard supplied in the interaction's own coefficients, not a datum delivered by the branches. *Proof.* The dichotomy is the presence or absence of another branch's amplitude among the monomial's factors, and the factorisation of a self monomial is its definition read back. $\square$

**Proposition (what a self harmonic reads, finite form).** Let a real weight be built from a self monomial and its conjugate. If the coefficient is real, conjugate phases present identical weights, exactly as under the real forms of the fifth pass: a real self harmonic is conjugate-blind. If the monomial's net exponent has magnitude two, opposite phases present identical weights at any coefficient, real or not: an order-two self harmonic reads the phase only up to the half-turn, and so does not register even a single phase in full. If the coefficient is complex, a self harmonic can separate a pair of conjugate phases — but conjugating the coefficient exchanges the two verdicts exactly, suite-checked across the grid: the datum that separates the phases is the coefficient's own phase. Granting a complex coefficient therefore grants a phase standard, an external reference delivered as data inside the interaction; it stands in the same position as the delivered verdict of the fifth pass — a trusted datum whose correctness no checker decides — and not as a registration the pair supplies about itself. *Proof.* With every other datum real, conjugating the phase conjugates the monomial's value, and a real coefficient is fixed by conjugation, so the real weights agree; an order-two harmonic is a function of the squared phase, which the half-turn fixes; and the coefficient exchange is the same conjugation applied to the coefficient instead of the phase. $\square$

**Conclusion, at hypothesis strength.** The nonlinear route closes in the same place as the linear one, with the boundary now drawn inside the monomials. (R3): for every polynomial interaction of degree at most three on this carrier, a branch's phase is read only by a mixing monomial — the amplitude cross-term kind, against the pair or against a reference branch — or by a self harmonic, which reads the phase only against a phase standard carried in fixed coefficients, is conjugate-blind when those coefficients are real, and at order two is blind to the half-turn besides. Neither kind is a registration of the pair by the pair: the first factors through amplitude data, and the second presupposes a supplied reference. (R1) is untouched and remains not supplied; (R2) remains downstream of both. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 sixth pass, mechanically checked (checks in `verify_measurement_nonlinear_rev52.py`, local run; declared-environment rerun queued with the Rev 52 gate): the harmonic decomposition of every battery weight, exact across the phase grid; the constancy of every net-nil monomial weight in the census; the conjugate agreement and half-turn agreement of the real and order-two self harmonics; the exact exchange of conjugate verdicts under conjugation of a complex self coefficient; the factorisation of a self monomial through the phased branch alone; the recovery of the linear cross term as the degree-two mixing case; and the record discipline of this subsection. A `wst-measurement-nonlinear-rev52-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, a nonlinear phase reading recorded as either mixing or a self harmonic, a self harmonic recorded as reading against a fixed coefficient phase, conjugate phases recorded as not distinguished by a real self harmonic, opposite phases recorded as not distinguished by an order-two self harmonic, a complex coefficient's verdict recorded as not a datum of the pair, and M-MEAS-1 recorded as not supplied.

## 1.8.12 The polynomial class closes at every degree; the remaining route is non-polynomial (M-MEAS-1, seventh pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.11. It takes up the one bound the sixth pass left in its own statement: Section 1.8.11 closed polynomial interactions of total degree at most three, and its proofs — grouping monomials by net exponent, and the presence or absence of another branch's amplitude among a monomial's factors — never used the bound. This pass removes it: the polynomial class is closed at every degree, in the same finite form. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**Proposition (harmonic decomposition at every degree, finite form).** Let an output weight be a polynomial in the branch amplitudes and their conjugates, of any total degree, real-valued on the phase grid, with Gaussian-rational coefficients. Grouping its monomials by net exponent writes it as a finite harmonic sum in the phase, with harmonic coefficients independent of the phase, and monomials of net exponent nil never vary. The suite checks the decomposition exactly for a battery of weights of total degree four and five, and checks the constancy of every net-nil monomial weight in a census of every monomial of total degree at most five in the three branch amplitudes and their conjugates. *Proof.* The substitution and grouping of Section 1.8.11, read without its degree bound: a monomial of net exponent nil contains the phase and its inverse equally often at any degree, and the grouping collects like powers at any degree. $\square$

**Proposition (the two kinds of varying monomial, at every degree).** Every monomial of nonzero net exponent, of any degree, is a mixing monomial — it contains another branch's amplitude — or a self monomial — it contains none, and its value factors through the phased branch alone. The census finds both kinds and no third kind, at every degree it covers. *Proof.* The dichotomy is the presence or absence of another branch's amplitude among the factors, a question asked of each monomial singly, at any degree. $\square$

**Proposition (self harmonics at every order, finite form).** Let a real weight be built from a self monomial and its conjugate. With a real coefficient, conjugate phases present identical weights at every order: a real self harmonic is conjugate-blind at every degree, not only in the degrees the sixth pass covered. If the net order is even, opposite phases present identical weights at any coefficient: an even-order self harmonic reads the phase only up to the half-turn, at every even order, and the earlier order-two blindness was the first case of this, not a special fact about order two. If the net order is odd, some opposite pair on the grid is separated, so the half-turn blindness is exactly the even orders. With a complex coefficient, at orders three and four as at order two, conjugating the coefficient exchanges the conjugate verdicts exactly: the datum that separates conjugate phases is the coefficient's own phase, a phase standard carried in the interaction's coefficients. The suite checks each clause exactly, at net orders one through five, for the pure self shape and for the self shape carrying an intensity factor. *Proof.* Conjugating the phase conjugates a self monomial's value at any order, and a real coefficient is fixed by conjugation; the half-turn sends a harmonic of net order $k$ to itself multiplied by the parity sign of $k$, which is trivial exactly at even $k$; and the coefficient exchange is the same conjugation applied to the coefficient instead of the phase. $\square$

**The remaining route, named.** What this pass does not close is the non-polynomial route: an interaction whose output weight is a rational function of the amplitudes, or a transcendental one, need not have a terminating harmonic sum, and the finite-form classification above — a finite grouping, a finite census — does not apply to it as stated. A future pass must either give the non-polynomial class a finite form of its own or fence it; until then it stands as the named remaining route for (R3), beside (R1), which is untouched and remains not supplied, and (R2), which remains downstream of both.

**Conclusion, at hypothesis strength.** (R3): for every polynomial interaction, at every degree, a branch's phase is read only by a mixing monomial — the amplitude cross-term kind, against the pair or against a reference branch — or by a self harmonic, which reads the phase only against a phase standard carried in fixed coefficients, is conjugate-blind when those coefficients are real, and at every even order is blind to the half-turn besides. The degree bound of the sixth pass is gone; the boundary of the finite form is now the polynomial/non-polynomial boundary, stated exactly. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 seventh pass, mechanically checked (checks in `verify_measurement_degree_rev53.py`, local run; declared-environment rerun queued with the Rev 53 gate): the harmonic decomposition of the degree-four and degree-five battery, exact across the phase grid; the monomial census at total degree at most five, with net-nil weights constant and every varying monomial mixing or self; conjugate agreement of real self harmonics at net orders one through five; half-turn agreement at the even orders and separation at the odd orders; the exact exchange of conjugate verdicts under conjugation of a complex coefficient at orders three and four; and the record discipline of this subsection. A `wst-measurement-degree-rev53-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, the polynomial class recorded as closed at every degree, an even-order self harmonic recorded as not distinguishing opposite phases, a real self harmonic recorded as not distinguishing conjugate phases, a complex coefficient's verdict recorded as not a datum of the pair, the non-polynomial route recorded as not closed, and M-MEAS-1 recorded as not supplied.

## 1.8.13 The rational route: non-terminating harmonics, grid aliasing, and the cross-term factorisation (M-MEAS-1, eighth pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.12. It takes up the route the seventh pass left named and unclosed: an interaction whose output weight is a rational function of the amplitudes, whose harmonic sum need not terminate. This pass gives the rational class a finite form of its own — not a finite harmonic sum, which it proves the class does not have, but an exact aliasing and factorisation discipline — and closes the rational half of the route in the same senses as the polynomial passes. The transcendental half stands open and is named as such below. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**Proposition (the geometric rational weight has no finite harmonic form).** Let $G(t) = 1/(1 - rt)$ with $r$ the rational one half and $t$ the phase of the phased branch, a point of the unit circle. The harmonic expansion of $G$ has coefficients $r^n$ at every order $n$, and no coefficient vanishes: each is a positive rational. Hence no finite harmonic sum equals $G$ as a function. The failure of every finite truncation is exact, not asymptotic: at $t = 1$ the truncation through order $K$ falls short of the value $G(1) = 2$ by exactly $r^{K+1}/(1-r)$, a positive rational at every $K$, and the suite checks this shortfall identity at a range of truncation orders, together with the exact values $G(1) = 2$, $G(-1) = 2/3$, and $G(i) = (4 + 2i)/5$ in Gaussian-rational arithmetic. *Proof.* The expansion is the geometric series, whose coefficients are the powers of $r$; a power of a positive rational is a positive rational, never the typed vanishing record; and the tail of a geometric series at its unit point is the stated closed form. $\square$

**Proposition (finite grids alias the rational class).** On the four-point phase grid $\{1, i, -1, -i\}$, the rational weight $G$ agrees at every grid point with the finite harmonic sum whose coefficients are the aliased coefficients $A_k = r^k/(1 - r^4)$, one at each residue class of orders modulo four — each the sum of the harmonic coefficients at its residue class. Yet the two are different rational functions: read formally at the point three, off the circle, they differ by exactly $32/3$. *Proof.* On the grid the fourth power of the phase is unity, so harmonic orders in one residue class present a single grid value, and summing the geometric coefficients over a residue class gives the stated aliased coefficient; the formal evaluation is direct rational arithmetic. $\square$ The consequence is a checker fence, stated plainly: no finite phase grid, and no finite harmonic census of the kind the polynomial passes ran, can certify the harmonic form of a non-polynomial weight — on any such grid a rational weight and a finite sum are indistinguishable, while as functions they differ. A future checker for the rational class must carry the rational function itself, or its aliased coefficients together with the grid, as its datum.

**Proposition (rational self weights are conjugate-blind at real coefficients).** Let $W(t) = 1/(3 - t - t^{-1})$, a rational self weight: it depends on the phased branch alone, through the symmetric combination $t + t^{-1}$. With its real coefficients as written, $W$ presents identical values at conjugate phases, at every grid point the suite checks — the values at the grid and at a conjugate pair off the grid axes are $1$, $1/3$, $1/5$ and $5/9$ in the suite's exact arithmetic, each shared by the conjugate pair. *Proof.* Conjugation exchanges $t$ and $t^{-1}$ and fixes the symmetric combination and every real coefficient. $\square$ A rational self weight therefore reads the phase, if at all, only against a phase standard carried in its own coefficients, exactly as a polynomial self harmonic does; with a complex parameter in place of $r$, conjugating the parameter exchanges the conjugate verdicts of $G$, so the separating datum is again the parameter's own phase, a standard the weight carries, not a datum of the branch pair.

**Proposition (rational mixing weights factor through the cross term).** Let $s$ be the amplitude cross term of the branch pair — the product of one branch's amplitude with the conjugate of the other's — and let $M(s) = s/(1 - rs)$, with $r$ as above. Then $M$ is a sum over all orders of the single quantity $s$: its truncation through any order, plus its exact tail, the truncation remainder being $r^K s^{K+1}/(1 - rs)$ at truncation order $K$, an identity the suite checks exactly at Gaussian-rational cross terms. Every term of the expansion is a power of the same cross term, so a rational mixing weight reads the pair's phase only through the cross term itself — the amplitude product of the polynomial passes, now raised to every power — and through no datum beyond amplitude data. *Proof.* The expansion is the geometric series in $rs$ multiplied by $s$; its terms are the stated powers, and the tail is the geometric tail. $\square$

**The remaining route, named.** What this pass does not close is the transcendental route: an interaction whose output weight is a transcendental function of the amplitudes — an exponential of a self monomial is the first shape — is neither polynomial nor rational, and neither the finite harmonic form of the seventh pass nor the aliasing discipline of this pass applies to it as stated. It stands as the named remaining route for (R3), beside (R1), which is untouched and remains not supplied, and (R2), which remains downstream of both.

**Conclusion, at hypothesis strength.** (R3): the rational class joins the polynomial class in the same fences. A rational self weight with real coefficients is conjugate-blind; a rational mixing weight factors through the amplitude cross term at every order; a complex parameter's verdict is the parameter's own phase standard, not a datum of the pair; and no finite grid census can certify a non-polynomial weight's harmonic form in the first place, by aliasing. The boundary of the finite forms is now the rational/transcendental boundary, stated exactly. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 eighth pass, mechanically checked (checks in `verify_measurement_nonpoly_rev54.py`, local run; declared-environment rerun queued with the Rev 54 gate): the non-vanishing of the geometric harmonic coefficients and the exact truncation shortfall at the unit point; the aliased finite sum agreeing with the rational weight on the four-point grid and differing from it as a rational function; the conjugate agreement of the real rational self weight; the exchange of conjugate verdicts under conjugation of a complex parameter; the cross-term expansion with its exact tail at Gaussian-rational cross terms; and the record discipline of this subsection. A `wst-measurement-nonpoly-rev54-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, the rational class recorded as closed in the stated senses, a finite grid census recorded as not certifying a non-polynomial harmonic form, a real rational self weight recorded as not distinguishing conjugate phases, a rational mixing weight recorded as factoring through the cross term, the transcendental route recorded as not closed, and M-MEAS-1 recorded as not supplied.

## 1.8.14 The transcendental route: the exponential class has a finite form, and its self weights read a phase only against a coefficient standard (M-MEAS-1, ninth pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.13. It takes up the route the eighth pass left named and unclosed: an interaction whose output weight is a transcendental function of the amplitudes, the exponential of a self monomial being the first shape named there. This pass gives the exponential class a finite form of its own — not a finite harmonic sum, which it proves the class does not have in polynomial or rational dress either, but the same three fences the earlier passes drew, now checked for exponential weights: a self exponential with real coefficients is conjugate-blind, an order-two self exponential is blind to the half-turn besides, a complex coefficient's verdict is the coefficient's own phase standard, and a mixing exponential factors through the amplitude cross term at every order. What remains open after this pass is named exactly below: transcendental weights outside the exponential class, for which no finite form is asserted here. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**Proposition (the exponential is neither polynomial nor rational, finite form).** Let $E(t) = \exp(a t)$ with $a$ a nonzero rational, the suite working at $a$ the rational one half and at $a$ the rational one third. The harmonic coefficients of $E$ are $a^n/n!$ at every order $n$: each is a positive rational, none vanishes, and consecutive coefficients stand in the exact ratio $a/(n+1)$. Further, the differential equation $P' = aP$ has no nonzero polynomial solution of any degree: comparing coefficients writes a triangular system whose diagonal is $a$ at every row — the top coefficient is forced first, each next coefficient after it — with determinant $a^{d+1}$ at degree $d$, a nonzero rational, so the only solution is the identically vanishing one; the suite verifies the determinant identity at every degree through eight and at both values of $a$. A rational solution reduces to the polynomial case: writing a reduced fraction $P/Q$ in the same equation forces $Q$ to divide its own derivative, which a nonconstant polynomial cannot do on degree grounds, and then forces $P$ the same way. Hence no polynomial and no rational function equals $E$ on any arc, and the finite forms of the seventh and eighth passes cannot be extended to the exponential class by re-dressing it as a rational weight. *Proof.* The series is the exponential series; the triangularity is the coefficient comparison read from the top degree down; and the rational reduction is the divisibility step stated. $\square$

**Proposition (a real self exponential is conjugate-blind, and an order-two one is half-turn-blind besides).** Let $W(t) = \exp(\lambda (t + t^{-1}))$ with $\lambda$ the rational one half and $t$ the phase of the phased branch, a point of the unit circle: an exponential of a self monomial, since its exponent depends on the phased branch alone, through the symmetric combination $t + t^{-1}$. That combination is real on the circle and is shared exactly by conjugate phases, so the exponent of $W$ at a phase and at its conjugate is one and the same rational — the suite checks the exponent values $1$, the empty magnitude's value, $-1$ and $3/5$ at its grid points in exact rational arithmetic — and a function of one argument presents one value: $W$ is conjugate-blind at every grid point, exactly as a polynomial or rational self weight is. The values at distinct exponents are themselves distinct, the exponential being strictly increasing on the reals, and the suite cross-checks the induced ordering at high precision. The order-two shape $\exp(\lambda (t^2 + t^{-2}))$ shares its exponent at a phase and at the phase half a turn away, exactly, at every grid point: an order-two self exponential reads the phase only up to the half-turn, the transcendental instance of the even-order blindness of the seventh pass. *Proof.* Conjugation exchanges $t$ and $t^{-1}$ and fixes the symmetric combination and every real coefficient; the half-turn fixes the squared phase; and strict increase is the real exponential's defining order property. $\square$

**Proposition (a complex coefficient's verdict is its own phase standard).** Let the exponent instead be $c t + \bar c t^{-1}$ with $c$ the Gaussian rational $(1+i)/4$. Conjugating the coefficient exchanges the conjugate verdicts exactly: the exponent at the conjugate phase under the conjugated coefficient is the conjugate of the exponent at the phase under $c$, a Gaussian-rational identity the suite checks at every grid point, and at the phase $i$ the two exponents genuinely differ, as do their exponentials. The datum that separates a pair of conjugate phases is therefore the coefficient's own phase — a phase standard carried inside the interaction, in the same position as the delivered verdict of the fifth pass and the complex self coefficient of the sixth: a trusted datum whose correctness no checker decides, not a registration the pair supplies about itself. *Proof.* The exchange is the same conjugation applied to the coefficient instead of the phase, read at the level of the exponent, and the exponential carries conjugate exponents to conjugate values. $\square$

**Proposition (a mixing exponential factors through the cross term).** Let $s$ be the amplitude cross term of the branch pair and $M(s) = \exp(\mu s)$ with $\mu$ the rational one half. Every term of the expansion of $M$ is a scalar multiple of a power of the single quantity $s$, the scalar at order $n$ being $\mu^n/n!$; the partial sums are exact Gaussian-rational at the suite's cross terms, and the remainder past the checked orders sits below a very small stated tolerance at high precision. Two amplitude pairs with different amplitudes but one and the same cross term therefore present one and the same mixing weight, by construction, and a mixing exponential reads the pair's phase only through the cross term itself — the amplitude product of the polynomial passes, now exponentiated — and through no datum beyond amplitude data. *Proof.* The expansion is the exponential series in the single variable $\mu s$; its terms are the stated powers, and a function of $s$ alone cannot separate pairs that share $s$. $\square$

**Proposition (finite grids alias the transcendental class too).** On the four-point phase grid $\{1, i, -1, -i\}$ a finite harmonic sum reproduces the values of $E$ exactly — the Lagrange interpolant through the four grid values, checked symbolically with the exponential values carried as symbols — while differing from $E$ off the grid, and the aliased coefficients of the exponential series, each the sum of the coefficients $a^n/n!$ over one residue class of orders modulo four, have the roots-of-unity closed form the eighth pass gave the rational class, checked here at high precision. The checker fence of the eighth pass therefore stands for the transcendental class in the same words: no finite phase grid, and no finite harmonic census, can certify a transcendental weight's harmonic form; a checker for this class must carry the weight itself, or its aliased coefficients together with the grid, as its datum. *Proof.* Interpolation on a finite grid is exact at its nodes by construction and says nothing off them; the aliased form is the residue-class sum of the series, summed by the roots-of-unity filter. $\square$

**The remaining route, named.** What this pass does not close is the class of transcendental weights outside the exponential class: a weight built from a logarithm, from an exponential of a rational or polynomial expression in several amplitudes beyond the self and mixing shapes separated here, or from any other transcendental function, is neither in the exponential class nor covered by the polynomial and rational fences, and no finite form is asserted for it here. Any such weight, to supply (R3), would still have to register a pair's phase by the pair — not through amplitude data, and not against a phase standard carried in its own coefficients — and naming a shape that does so remains the open content of the route. It stands as the named remaining route for (R3), beside (R1), which is untouched and remains not supplied, and (R2), which remains downstream of both.

**Conclusion, at hypothesis strength.** (R3): the exponential class joins the polynomial and rational classes in the same fences. A real self exponential is conjugate-blind; an order-two self exponential is blind to the half-turn besides; a complex coefficient's verdict is the coefficient's own phase standard, not a datum of the pair; a mixing exponential factors through the amplitude cross term at every order; and no finite grid census can certify a transcendental weight's harmonic form, by aliasing. The boundary of the finite forms is now the exponential/general-transcendental boundary, stated exactly. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 ninth pass, mechanically checked (checks in `verify_measurement_transcendental_rev55.py`, local run; declared-environment rerun queued with the Rev 55 gate): the positivity and exact ratios of the exponential series coefficients at two rational rates; the triangular determinant identity for the polynomial differential equation at every degree through eight; the exact conjugate sharing of the real self exponent and the induced value ordering; the exact half-turn sharing of the order-two self exponent; the exact exchange of conjugate verdicts under conjugation of a complex coefficient, with genuinely differing verdicts at the phase $i$; the cross-term series of the mixing exponential with its high-precision remainder; the symbolic grid interpolant and the roots-of-unity aliased coefficients; and the record discipline of this subsection. A `wst-measurement-transcendental-rev55-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, an exponential weight recorded as neither polynomial nor rational, a real self exponential recorded as not distinguishing conjugate phases, an order-two self exponential recorded as not distinguishing opposite phases, a complex coefficient's verdict recorded as not a datum of the pair, a mixing exponential recorded as factoring through the cross term, a finite grid census recorded as not certifying a transcendental harmonic form, the transcendental route recorded as closed in the stated senses with the general-transcendental remainder named, and M-MEAS-1 recorded as not supplied.

## 1.8.15 The transcendental route, second class: the trigonometric class has a finite form, and its self weights read a phase only against a coefficient standard (M-MEAS-1, tenth pass)

**Status tag: hypothesis / proposed_dynamics.** Everything in this subsection is at hypothesis strength, exactly as in Sections 1.8.4 through 1.8.14. It takes up the first class the ninth pass left named and unclosed: transcendental weights outside the exponential class. This pass gives the trigonometric class a finite form of its own — not a finite harmonic sum, which it proves the class does not have in polynomial or rational dress either, but the same fences the earlier passes drew, now checked for trigonometric weights: a self trigonometric weight with real coefficients is conjugate-blind, an order-two self trigonometric weight is blind to the half-turn besides, a complex coefficient's verdict is the coefficient's own phase standard, and a mixing trigonometric weight factors through the amplitude cross term at every order. What remains open after this pass is named exactly below: transcendental weights outside both the exponential and the trigonometric classes, for which no finite form is asserted here. It supplies nothing toward M-MEAS-3 or M-MEAS-4. The empirical witness records remain **Absent**, and the scope sentence of Section 1.1.3 stands unchanged.

**Proposition (the cosine is neither polynomial nor rational, finite form).** Let $C(t) = \cos(a t)$ with $a$ a nonzero rational, the suite working at $a$ the rational one half and at $a$ the rational one third. The series coefficients of $C$ vanish at every odd order and at even order $2k$ are $(-1)^k a^{2k}/(2k)!$: infinitely many are nonzero rationals, and consecutive nonzero coefficients stand in the exact ratio $-a^2/((2k+1)(2k+2))$. Further, the differential equation $P'' + a^2 P = $ the identically vanishing polynomial has no nonzero polynomial solution of any degree: comparing coefficients writes a triangular system whose diagonal is $a^2$ at every row — each coefficient is forced by the rows above it in turn — with determinant $a^{2(d+1)}$ at degree $d$, a nonzero rational, so the only solution is the identically vanishing one; the suite verifies the determinant identity at every degree through eight and at both values of $a$. A rational solution reduces to the polynomial case by the divisibility step of the ninth pass. Hence no polynomial and no rational function equals $C$ on any arc, and the finite forms of the seventh and eighth passes cannot be extended to the trigonometric class by re-dressing it as a rational weight. *Proof.* The series is the cosine series; the triangularity is the coefficient comparison read along the diagonal; and the rational reduction is the divisibility step stated. $\square$

**Proposition (a real self trigonometric weight is conjugate-blind, and an order-two one is half-turn-blind besides).** Let $W(t) = \cos(\lambda (t + t^{-1}))$ with $\lambda$ the rational one half and $t$ the phase of the phased branch, a point of the unit circle: a trigonometric function of a self monomial combination, since its argument depends on the phased branch alone, through the symmetric combination $t + t^{-1}$. That combination is real on the circle and is shared exactly by conjugate phases, so the argument of $W$ at a phase and at its conjugate is one and the same rational — the suite checks the resulting argument values $1$, the empty magnitude, $-1$ and $3/5$ at its grid points in exact rational arithmetic — and a function of one argument presents one value: $W$ is conjugate-blind at every grid point, exactly as a polynomial, rational or exponential self weight is. The cosine is even and strictly decreasing on the first half of its period, so the values at distinct absolute arguments among the grid values are themselves distinct, and the suite cross-checks the induced identifications and distinctions at high precision. The order-two shape $\cos(\lambda (t^2 + t^{-2}))$ shares its argument at a phase and at the phase half a turn away, exactly, at every grid point: an order-two self trigonometric weight reads the phase only up to the half-turn, the trigonometric instance of the even-order blindness of the seventh pass. *Proof.* Conjugation exchanges $t$ and $t^{-1}$ and fixes the symmetric combination and every real coefficient; the half-turn fixes the squared phase; and evenness with strict decrease on the half-period is the real cosine's defining shape. $\square$

**Proposition (a complex coefficient's verdict is its own phase standard).** Let the argument instead be $c t + \bar c t^{-1}$ with $c$ the Gaussian rational $(1+i)/4$, and the weight the cosine of that argument. Conjugating the coefficient exchanges the conjugate verdicts exactly: the cosine at the conjugate phase under the conjugated coefficient is the conjugate of the cosine at the phase under $c$, since the cosine series has real coefficients — the suite checks the identity on exact Gaussian-rational partial sums at every grid point — and the two arguments are exact negatives at the phase $i$ — where the evenness of the cosine identifies their cosines besides, a blindness the exponential class does not have — while at the phase with rational coordinates $3/5$ and $4/5$ the two arguments are exactly the negative of one tenth and seven tenths, and their cosines genuinely differ. The datum that separates a pair of conjugate phases is therefore the coefficient's own phase — a phase standard carried inside the interaction, in the same position as the delivered verdict of the fifth pass and the complex coefficients of the sixth and ninth passes: a trusted datum whose correctness no checker decides, not a registration the pair supplies about itself. *Proof.* The exchange is the same conjugation applied to the coefficient instead of the phase, read through a power series with real coefficients, and the cosine carries conjugate arguments to conjugate values. $\square$

**Proposition (a mixing trigonometric weight factors through the cross term).** Let $s$ be the amplitude cross term of the branch pair and $M(s) = \cos(\mu s)$ with $\mu$ the rational one half. Every term of the expansion of $M$ is a scalar multiple of an even power of the single quantity $s$, the scalar at order $k$ being $(-1)^k \mu^{2k}/(2k)!$; the partial sums are exact Gaussian-rational at the suite's cross terms, and the remainder past the checked orders sits below a very small stated tolerance at high precision. Two amplitude pairs with different amplitudes but one and the same cross term therefore present one and the same mixing weight, by construction — and the evenness of the cosine identifies the cross term with its negative besides — so a mixing trigonometric weight reads the pair's phase only through the cross term itself, and through no datum beyond amplitude data. *Proof.* The expansion is the cosine series in the single variable $\mu s$; its terms are the stated even powers, and a function of $s$ alone cannot separate pairs that share $s$. $\square$

**Proposition (finite grids alias the trigonometric class too).** On the four-point phase grid $\{1, i, -1, -i\}$ a finite harmonic sum reproduces the values of $C$ exactly — the Lagrange interpolant through the four grid values, checked symbolically with the cosine values carried as symbols — while differing from $C$ off the grid, checked at high precision at a fifth phase. The checker fence of the eighth pass therefore stands for the trigonometric class in the same words: no finite phase grid, and no finite harmonic census, can certify a transcendental weight's harmonic form; a checker for this class must carry the weight itself, or its aliased coefficients together with the grid, as its datum. *Proof.* Interpolation on a finite grid is exact at its nodes by construction and says nothing off them; the aliased form is the residue-class sum of the series, summed by the roots-of-unity filter. $\square$

**The remaining route, named.** What this pass does not close is the class of transcendental weights outside both the exponential and the trigonometric classes: a weight built from a logarithm, from a Bessel or error function, from an exponential of a rational or polynomial expression in several amplitudes beyond the self and mixing shapes separated here and in the ninth pass, or from any other transcendental function, is in neither closed class nor covered by the polynomial and rational fences, and no finite form is asserted for it here. Any such weight, to supply (R3), would still have to register a pair's phase by the pair — not through amplitude data, and not against a phase standard carried in its own coefficients — and naming a shape that does so remains the open content of the route. It stands as the named remaining route for (R3), beside (R1), which is untouched and remains not supplied, and (R2), which remains downstream of both.

**Conclusion, at hypothesis strength.** (R3): the trigonometric class joins the exponential, polynomial and rational classes in the same fences. A real self trigonometric weight is conjugate-blind; an order-two self trigonometric weight is blind to the half-turn besides; a complex coefficient's verdict is the coefficient's own phase standard, not a datum of the pair; a mixing trigonometric weight factors through the amplitude cross term at every order; and no finite grid census can certify a transcendental weight's harmonic form, by aliasing. The boundary of the finite forms is now the boundary of the exponential and trigonometric classes together, stated exactly. Nothing here derives measurement, outcome weights or an indeterminacy relation, and nothing amends the scope sentence of Section 1.1.3. The hypothesis H-MEAS remains an analogy whose empirical records are Absent, and M-MEAS-1 remains not supplied.

*Status.* M-MEAS-1 tenth pass, mechanically checked (checks in `verify_measurement_trig_rev56.py`, local run; declared-environment rerun queued with the Rev 56 gate): the exact cosine series coefficients at two rational rates, with their vanishing at odd orders and their exact ratios; the triangular determinant identity for the polynomial differential equation at every degree through eight; the exact conjugate sharing of the real self argument and the induced value identifications and distinctions; the exact half-turn sharing of the order-two self argument; the exact exchange of conjugate verdicts under conjugation of a complex coefficient, with genuinely differing verdicts at the phase $i$; the cross-term series of the mixing cosine with its high-precision remainder; the symbolic grid interpolant, differing from the cosine off the grid; and the record discipline of this subsection. A `wst-measurement-trig-rev56-v1` record may assert this sharpening only with the hypothesis tag, the empirical status Absent, the scope sentence kept, (R1) and (R3) recorded as not supplied, a trigonometric weight recorded as neither polynomial nor rational, a real self trigonometric weight recorded as not distinguishing conjugate phases, an order-two self trigonometric weight recorded as not distinguishing opposite phases, a complex coefficient's verdict recorded as not a datum of the pair, a mixing trigonometric weight recorded as factoring through the cross term, a finite grid census recorded as not certifying a transcendental harmonic form, the general-transcendental route recorded as closed in the stated senses for the trigonometric class with the beyond-both-classes remainder named, and M-MEAS-1 recorded as not supplied.

# 1.9 How the rest of the course builds on this chapter

The relativistic particle supplies the simplest gauge quotient. Worldline reparametrization imposes a mass-shell condition; BRST introduces a graded differential with its carrier, constraints, homotopy and physical pairing. The next chapter uses the temporal witness and the cohomology reconstruction theorem of this chapter. The free string adds the worldsheet metric, two-dimensional gauge symmetry, oscillator modules, boundary sectors, covariant constraints and lightcone gauge. The reference oscillator and occupation grade follow the arithmetic profile above, while the quotient retains complete intermediate levels and accounts for truncation defects.

Worldsheet conformal theory connects the operator-state correspondence, radial coordinates, operator products, Virasoro algebra and BRST descent. Boundary conformal theory ties left and right modes together and supplies the gluing structure for open strings. Complex, graded and operator transport, including their domains and topology, apply there. Perturbation theory then joins local products to integrals on moduli space. Tree amplitudes connect to effective interactions; loop channels to degenerations; equality of chart descriptions must retain the integration domains, ghost insertions, regulators and normalization. The two-endpoint amplitude in Section 1.7 is the introductory model for this work.

The superstring adds spin structures, superghosts and the GSO projection. Its Ramond–Ramond form fields couple to branes. Spin-structure sums, chirality, pictures and carrier restrictions are independent witness information; a vanishing supertrace need not indicate an empty spectrum. Compactification and duality compare complete descriptions with different momenta, winding, backgrounds and coupling. The canon's bridge types separate exact perturbative circle T-duality, low-energy action relations, conjectural or protected strong-coupling evidence and the eleven-dimensional limit. The time-first convention alone changes none of these dimension counts.

The original lecture [1] provides the organization and established formulas. Polchinski and Blumenhagen, Lüst and Theisen give detailed worldsheet and brane treatments [4–6]; Green, Schwarz and Witten give the classical superstring development [7]. Di Francesco, Mathieu and Sénéchal provide CFT background; Friedan, Martinec and Shenker develop the RNS and ghost formalism [8,9]. Tong and Zwiebach provide complementary introductions [A,11], with duality and background material in [12,13]. The Witness Contract references supply the representation, evidence and recurrence interface; they are not substituted for physical derivations.

## 1.9.1 Reader's Roadmap: the three load-bearing threads

A reader who wants the book's own contributions, rather than its reconstruction of established string theory, should follow three threads, in this order.

**The zero-type calculus.** Chapter 1 states the discipline in its general form: the non-collapse axioms of Section 1.1.3 and the reduction-defect and quotient criteria of Section 1.3.1. Chapter 11 makes it a calculus: zero types as typed vanishing data and the collapse map (Section 11.1.3), the no-collapse criterion and the audit of the composition rules (Section 11.1.4), the detection pass (Section 11.1.5), its Lean formalization (Sections 11.1.6 and 11.1.8), and the extension of the decidable fragment (Section 11.1.9). The bridge claim of Section 11.1.7 states, at exactly the strength proved, what the preserved type data decide.

**Quotient reconstruction.** Sections 1.3.1–1.3.3 state when a quotient of descriptions may be inverted or reconstructed and what a reduction must retain; Section 1.5.3 applies the same discipline to the massless spectrum, where the physical content is representative-independent. Every later use of a quotient in the book is answerable to those criteria: a reduction that discards what its own reconstruction needs is a defect, not a simplification.

**The obstructions of Chapters 8–11.** The novel physics is fenced by proved obstructions, and the fences are the results: the balanced-radius ansatz S and the trial potential D of Chapter 8 (Sections 8.7 and 8.8), read against the closure conditions of Section 10.9; the Sigma record for the first massive level, whose supply constraint is stated once in Sections 11.3.8 and 11.3.11 and whose continuum computation is fully specified in Section 11.3.13; the dilaton no-go and its racetrack boundary (Sections 11.4.3 and 11.4.4); the closed Type II gates (Section 11.5.5); and the eleven-field fluctuation record (Sections 11.6.8 and 11.6.9). The appendix to Chapter 11 inventories these threads, names the section that is authoritative for each, and lists the single missing input each still awaits.

# 1.10 Worked checks and conformance criteria

**Identity and non-collapse.** The null polarization calculation in Section 1.5 constructs a non-neutral null momentum, an admissible polarization and its explicit gauge shift. Verify that the projection is idempotent and invariant under longitudinal changes; verify that its transverse pair is non-neutral when the physical class is nontrivial. A gauge quotient may identify representatives, while an absent polarization remains a different record type. The example is an exact proof on the declared finite carrier.

**Planck normalization.** At $m=m_P/\sqrt2$, $\overline\lambda_C=\sqrt2\ell_P$ and $r_s=\sqrt2\ell_P$. At $m_P$ the reduced length is $\ell_P$ and the gravitational radius $2\ell_P$. No new physical length scale has been introduced.

**Twist and shell.** Let $k=\Delta_L-\Delta_R\in\mathbb Z$. For non-neutral $k$, direct integration of the phase yields $(e^{2\pi ik}-1)/(2\pi ik)=\mathsf Z_{\mathbb C}$. At the reference grade, the integrand is identically unity and its normalized integral equals unity. If the sum of weights is non-neutral, the length integral can be regular there even at matched grade. This supplies separate witnesses of level matching and mass shell; it does not authorize a global twist projection on a curved modular domain.

**Residue cancellation.** At $b=2$ the explicit recurrence gives two non-neutral coefficients and all subsequent coefficients neutral. The scalar slice has exactly the two poles of $1/a-1/(a+1)$. A witness claiming that a higher string level is absent fails the scope test: this is one amplitude and kinematic slice, not the physical Hilbert space. At $a=b=1/2$ the independently computed enclosure (1.42) provides an exact rational verification target.

**Arithmetic round-trip and baseline leakage.** In the nonnegative unity-baseline profile, payloads two and three encode as three and four. Transported addition returns six, whose decoded payload is five. Ordinary addition of codewords gives seven, which decodes to six if treated as the output codeword, or to the erroneous payload seven if consumed directly by a parent. Those are distinct implementation mistakes; neither is the correct result. In the signed profile $(-3)+3$ transports to `ADD_ID:R`, not an absent record. Componentwise tensor encoding preserves the null momentum calculation. The abstract algebraic transport identity follows from Proposition 1.3. Correctness of a particular implementation requires an independent proof or checked certificate for its specified input and output; these examples alone do not provide a universal implementation warranty.

**Temporal gap.** Suppose a clock expects five distinct ticks and observes the first, second and fifth. The third has an explicit missing-source record; the fourth has no record. There are three observations, one typed absence and one unresolved gap. The canonical timeline remains five expected tick positions; it is not proof of five physical observations. A reconstructed trajectory must identify the interpolation model and uncertainty at the missing samples.

**Omitted intermediate path.** In the toy complex of (1.7), the full differential squares to the neutral endomorphism. A grade-preserving projection deleting $w$ has non-neutral defect on $u$. Verify the defect algebraically, then restore the missing direction and verify cancellation. This distinguishes an actual anomaly from a representation defect. A cohomology certificate must verify the homotopy identity and physical pairing, not only the squared operator.

For each calculation, a conforming physics witness has the following minimum contents. This is a proposed WST conformance profile drawing on [C1–C7]; it is not a claim of passing all contract runtime gates.

| Verification layer | Required record |
|---|---|
| Domain | Carrier, metric/signature, units, branch, assumptions, boundary conditions. |
| Representation | Canonical identity mode, numeric/notation profile, occupied reference and explicit absence tags. |
| Admissibility | Constraints, actual domain of each inverse or operation, allowed equivalences. |
| Transformation | Source and target, explicit map, preserved quantities, known loss, proof status. |
| Reconstruction | Inverse or preimage when applicable; quotient pairing or error bounds for reductions. |
| Replay | Inputs, ordered operations, regulator, precision, exact checks, independent reference where available. |
| Status | Separate proof, computation, physical observation, inherited law and conjecture; no automatic promotion. |

## 1.10.1 An effective continuum evidence fragment

The abstract semantics of Section 1.1.5 applies to real-valued functions through their ordinary mathematical interpretation, not through an arbitrary checker name. Here is a restricted analytic inference system with a terminating rational checker. Its judgment is an enclosure of a Riemann integral on a compact rational interval. A record specifies the function expression, interval, partition, derivative bound and enclosure. Use the grammar of polynomials $p(x)=\sum_{j=\mathsf Z_{\mathbb N}}^d a_jx^j$ with rational coefficients, rational $a<b$, and positive integer $N$. The interpreted function is the ordinary real polynomial. For $M=\max(|a|,|b|)$ a valid derivative bound is $L=\sum_{j=1}^d j|a_j|M^{j-1}$, where $M^{\mathsf Z_{\mathbb N}}=1$. The mean-value theorem establishes $|p(x)-p(y)|\le L|x-y|$ on this interval. With $h=(b-a)/N$, set $m_i=a+(i+1/2)h$ and $S=h\sum_{i=\mathsf Z_{\mathbb N}}^{N-1}p(m_i)$.

**Proposition 1.5 (effective integral enclosure).** On the declared polynomial carrier the exact rational record $(a_j,a,b,N,L,S,e)$, with $e=L(b-a)^2/(4N)$, establishes

$$S-e\le\int_a^b p(x)\,dx\le S+e.\tag{1.48}$$

*Proof.* On cell $i$ the pointwise error is bounded by $L|x-m_i|$. Its integral is at most $Lh^2/4$. Sum the $N$ bounds and use the triangle inequality. All record fields can be recomputed using terminating rational operations; the checker rejects any mismatched field, malformed type or domain. The analytic soundness step is the mean-value theorem and integration of the pointwise inequality; it is not inferred from successful samples. For any rational tolerance $\epsilon>\mathsf Z_{\mathbb R}$, choosing $N>L(b-a)^2/(4\epsilon)$ yields $e<\epsilon$. This gives effective convergence in the ordinary absolute-value metric, not a metric defined by pulling back a code. $\square$

For example, $p(x)=x^2$, $[a,b]=[\mathsf Z_{\mathbb R},1]$, $N=4$ gives $L=2$, $S=21/64$, $e=1/8$, enclosing $1/3$. This deliberately loose certificate is independently replayable. The checker may accept an enclosure wider than needed; it may not accept a false equality merely because the interval contains a proposed number. The claim kind is an inequality, not exact evaluation. The same proof extends conditionally to a differentiable function supplied with a separately justified derivative bound and rational point enclosures: add $h\sum_i\delta_i$ for point errors $\delta_i$. No automatic procedure for arbitrary analytic functions or unbounded domains is asserted. For an improper integral, an independently proved tail bound must be added to the compact-interval enclosure. Unsupported continuum proof methods remain unknown to this checker. The accompanying analytic-fragment verifier tests the exact polynomial certificates, not the validity of all analytic derivations.

## 1.10.2 Rational-function integration with a checked nonvanishing denominator

An integral certificate for a polynomial does not automatically extend through division: a pole between sample points can invalidate the integral. Here is a larger decidable certificate fragment that checks the missing denominator obligation. Let $p,q$ be rational polynomials on a compact rational interval $[a,b]$, $a<b$. Use a uniform partition into $N$ cells of width $h=(b-a)/N$ and midpoints $m_i$. Compute global rational bounds $P\ge |p|$, $P_1\ge |p'|$, $Q_1\ge |q'|$ from the absolute coefficient sums at $M=\max(|a|,|b|)$ as in Section 1.10.1 (for the zeroth derivative use $\sum_j|a_j|M^j$).

Define the verified margin and midpoint rule by

$$\eta=\min_i |q(m_i)|-Q_1h/2,\qquad S=h\sum_i\frac{p(m_i)}{q(m_i)}.$$

Require $\eta>\mathsf Z_{\mathbb R}$ *before* forming the quotients. For every point in cell $i$, the reverse triangle inequality and the mean-value theorem give $|q(x)|\ge |q(m_i)|-Q_1h/2\ge\eta$. Thus the integrand is differentiable everywhere on the interval, and

$$\left|\left(\frac pq\right)'\right|\le \frac{P_1}{\eta}+\frac{P Q_1}{\eta^2}=L_f.$$

Integration of the midpoint pointwise error as in Proposition 1.5 proves the enclosure

$$S-\frac{L_f(b-a)^2}{4N}\le\int_a^b\frac{p(x)}{q(x)}\,dx\le S+\frac{L_f(b-a)^2}{4N}.$$

The certificate includes both coefficient lists, $a,b,N,\eta,L_f,S$ and the error radius. Every field is recomputed in rational arithmetic and bound to that same input. Rejection of a nonpositive margin establishes only that this certificate failed; it does not establish that the denominator has a zero. Conversely, if $q$ has no zero on $[a,b]$, compactness gives a true lower bound $m=\min |q|>\mathsf Z_{\mathbb R}$. For all sufficiently large $N$, $Q_1h/2<m/2$, so the checked margin exceeds $m/2$. The resulting $L_f$ is uniformly bounded and the enclosure width tends to zero. Doubling $N$ therefore terminates for every positive requested rational tolerance on this promised domain. If a zero is present, the checker cannot falsely accept a positive margin; a search without a resource bound need not terminate. This is effective convergence in the ordinary real metric without assuming the unknown integral value. The claim is an enclosure, not an exact evaluation or a decision procedure for general improper integrals.

For $p=1$, $q=1+x$ on $[\mathsf Z_{\mathbb R},1]$ with $N=2$, $Q_1=1$, $\eta=1$, $S=24/35$, $L_f=1$, and the error radius is $1/8$. The interval contains $\log 2$; no transcendental comparison is needed by the checker. For $q=x-1/2$ on the same interval the computed margin cannot be positive at any partition, even when no midpoint hits the pole. A valid certificate records a justified inequality for the entire domain, not merely a collection of sampled nonzero denominators.

# 1.11 Equation and source concordance

The source concordance below identifies the subject locations in the external lecture [1]. It is a navigation aid, not an independent audit of every printed source equation.


| External lecture reference [1] | Subject location |
|---|---|
| Sec. 1.1; Eqs. (1.1–1.3) | Quantum and gravity motivations, normalized functional, saddle and loop hierarchy, Einstein action and low-energy matching. |
| Sec. 1.1.3; Eqs. (1.4–1.9) | Planck units by dimensional analysis and both Compton conventions. |
| Sec. 1.2; Eqs. (1.10–1.15) | String scale, open/closed configurations, Regge trajectories, polarization quotient and low-energy fields. |
| Sec. 1.2; Eqs. (1.16–1.19) | Local/smeared tadpoles, radial behavior, Schwinger parameter, cutoff bound and degeneration test. |
| Figs. 1.1–1.3 | Two structural diagrams retaining the endpoint, closed-emission and tadpole configurations. |
| Secs. 1.3–1.5 | Course sequence and reading guide. |

## 1.11.1 Contract source concordance

The related Witness Contract specification is identified in the bibliography. File digests and historical source provenance are recorded in the separate release records. A digest is not a proof of mathematical equality or physical truth.




| Contract reference | Source provisions used | Sections |
|---|---|---|
| C1 | Four pillars; evidence grammar and claim classes; pragmatic scope; replay manifest and verification grammar | 1.1, 1.3, 1.7, 1.10 |
| C2 | CanonicalMathObject, AmbientContext, special states, equality modes, MathBridgeRecord, computation/notation profiles | 1.1–1.3, 1.5–1.7 |
| C3 | Twenty-one primitive categories; non-collapse, evidence gap, layered verification | 1.1, 1.3, 1.5, 1.7–1.10 |
| C4 | Four-layer model, bijective numeration, positive baseline, transported operations, decoded child interface, limitations | 1.2, 1.5–1.7, 1.10 |
| C5 | Typed baseline integration and evidence emission | 1.2, 1.7, 1.10 |
| C6 | TemporalWitness, AbsenceWitness, gap accounting, decay intent | 1.3, 1.10 |
| C7 | Separation of canonical, recurrent and attestation layers; producer/verifier boundary | 1.3, 1.8 |

The signed, complex, distribution, tensor, graded and Hilbert-space profiles, bridge and quotient propositions, conformance profile and prospective dynamics are mathematical constructions and applications of the witness framework. They are not quotations of a completed physics standard. The mathematical canon and non-collapse provisions are used in their relevant mathematical scope. The external specification and its formal models have not been independently audited in full.

# 1.12 References

## 1.12.1 Pinned Witness Contract sources

All internal paths below are relative to the root directory of the supplied Witness Contract v1.6 Draft 5.3.18 archive.

[C1] H. Armstrong, *Four Pillar Corpus Map v1.0*, `complete_corpus/FOUR_PILLAR_CORPUS_MAP_v1_0.md`; *Syntax of Evidence Contract v1.0*, `authority/syntax_of_evidence_contract_v1_0.md`; *Pragmatics of Authority Contract v1.0*, `authority/pragmatics_of_authority_contract_v1_0.md`; *Semiotics of Replay Contract v1.0*, `authority/semiotics_of_replay_contract_v1_0.md`.

[C2] H. Armstrong, *Duotronic Mathematical Canon Contract v1.0*, `duotronic_mathematical_canon_contract_v1_0.md`.

[C3] H. Armstrong, *Metaphysics of Non-Collapse Contract v1.0*, `authority/metaphysics_of_non_collapse_contract_v1_0.md`.

[C4] H. Armstrong, *Duotronic Positive-Baseline Polygonal Computation: A Rigorous Framework for Bijective Symbol Systems, Recursive Hexagonal Aggregation, and Always-On Physical Encoding*, v1.2, `mathematics/Duotronic_Positive_Baseline_Polygonal_Computation_v1.2.md`, especially Sections 2–6, 9, 12 and 14.

[C5] H. Armstrong, *Positive-Baseline Polygonal Witness Integration Profile v1.0*, `mathematics/positive_baseline_witness_integration_profile_v1_0.md`.

[C6] H. Armstrong, *Duotronic Temporal Witness and Absence Profile v1.0*, `duotronic_temporal_witness_and_absence_profile_v1_0.md`.

[C7] H. Armstrong, *Research alignment*, `RESEARCH_ALIGNMENT.md`.

## 1.12.2 Physical and mathematical references

The bibliography identifies scientific background and related project manuscripts. Citation does not imply an independent review of every external publication.

[1] C. Maccaferri, F. Marino and B. Valsesia, *Introduction to String Theory*, arXiv:2311.18111v2 [hep-th], 14 January 2024. <https://arxiv.org/abs/2311.18111v2>.

[2] H. Armstrong, *Duotronics Unity-Bijective Autonomous Discovery, Recurrent Memory, Exact Sieve, and Certified Computation Reference Specification*, DUO-Math 14.1, project manuscript, especially U and Sections 2, 3, 14, 20H and 20AC.

[3] J. Polchinski, Dirichlet Branes and Ramond–Ramond Charges, *Phys. Rev. Lett.* **75** (1995), 4724–4727. <https://doi.org/10.1103/PhysRevLett.75.4724>.

[4] R. Blumenhagen, D. Lüst and S. Theisen, *Basic Concepts of String Theory*, Springer, 2013.

[5] J. Polchinski, *String Theory*, Vol. 1, Cambridge University Press, 1998.

[6] J. Polchinski, *String Theory*, Vol. 2, Cambridge University Press, 1998.

[7] M. B. Green, J. H. Schwarz and E. Witten, *Superstring Theory*, Vols. 1–2, Cambridge University Press, 1987.

[8] D. Friedan, E. Martinec and S. Shenker, Conformal invariance, supersymmetry and string theory, *Nucl. Phys. B* **271** (1986), 93–165.

[9] P. Di Francesco, P. Mathieu and D. Sénéchal, *Conformal Field Theory*, Springer, 1997.

[10] D. Tong, *String Theory*, arXiv:0908.0333. <https://arxiv.org/abs/0908.0333>.

[11] B. Zwiebach, *A First Course in String Theory*, Cambridge University Press, 2009.

[12] E. Kiritsis, *String Theory in a Nutshell*, 2nd ed., Princeton University Press, 2019.

[13] K. Becker, M. Becker and J. H. Schwarz, *String Theory and M-Theory*, Cambridge University Press, 2007.

[14] H. Armstrong, *DUO-MATH, Witness Contracts, and Witness-Gated Recurrent Neural Networks: A Zeroless Architecture for Auditable Augmented Intelligence*, project paper, 2026.

[15] J. F. Donoghue, General Relativity as an Effective Field Theory: The Leading Quantum Corrections, <https://arxiv.org/abs/gr-qc/9405057>.

[16] M. H. Goroff and A. Sagnotti, The ultraviolet behavior of Einstein gravity, *Nucl. Phys. B* **266** (1986), 709–736.

[17] J. Maldacena, The Large N Limit of Superconformal Field Theories and Supergravity, <https://arxiv.org/abs/hep-th/9711200>.

[18] B. Zwiebach, Closed String Field Theory: Quantum Action and the Batalin–Vilkovisky Master Equation, <https://arxiv.org/abs/hep-th/9206084>.
