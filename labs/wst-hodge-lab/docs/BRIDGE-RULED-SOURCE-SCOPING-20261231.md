# Bridge ruled-source scoping — the F05 shape as a construction problem for Ũ_(39,57,63,80,103) (Dec 31, 2026)

Work identity: `hodge-bridge-ruled-scoping-20261231`. Typed outcome:
**SPECIFIED** — the construction problem for an F05-shaped bespoke ruled
source for the bridge quotient is stated exactly: the complete α1
specification is extracted from the records with every item sourced
(§1), each item is translated to the bridge character (§2), the
57-certificate that closed the cylinder shape is shown not to bear on
the ruled shape (§3), and the problem is given as unknowns U1–U6 with
acceptance conditions C1–C8 in the same form F05's were verified (§4),
with an honest difficulty assessment (§5). This lane scoped the missing
input; it did **not** construct a source, and no part of this record is
a domination or a certificate. GAP-PS-3's bridge host remains
OBSTRUCTED; leaf 92 and obligation (b)'s universal form remain OPEN.

Sources read in full: `docs/F05-ALPHA1-RULED-SOURCE-VERIFICATION-20261231.md`
(cited as F05), `docs/U15-DIAGONAL-DISCHARGE-20261231.md` (U15),
`docs/BRIDGE-DOMINATION-HUNT-20261231.md` (the hunt),
`docs/PROP-SUPPORT-RESIDUE-20261231.md` (the residue record). Host
naming follows U15 §0: X = X³_114 ⊂ P⁴ is the degree-114 Fermat
threefold, G = {g ∈ (Z/114)⁵ : Σgᵢ = 0} its diagonal group, K_v =
ker χ_v ≤ G with |K_v| = 114³, Q_v = X/K_v, and Ũ_v a smooth projective
resolution of Q_v. The bridge character is v = (39,57,63,80,103) (F07's
control A; U13's "Q_a"); α1 = (1,25,43,57,102). The missing witness,
exactly as U15 §6 names it: a dominant rational map to the quotient (or
a resolution) from Z × P¹ with dim Z ≤ 2, or any other explicit
CH₀-support bound of dimension ≤ 2.

## 1. The α1 ruled source — the complete specification, item by item

Every item below is a datum of the verified α1 construction; the source
record is cited per item. The verification receipts are F05's own
cross-node byte-identical receipt `results/f05-alpha1-verification-20261231.json`
(sha256 `cd494695a5d5d8e42df21142f993751c05f6de2ec8006469fcf15d5e179481f2`,
driver sha256 `070128b8…`) and U15's independent recomputation (driver
sha256 `f6ad3d14…`, prod3 + vm1 byte-identical).

- **S1 — Ambient stack.** The host is Q_α1 = Y1 = X³_114 / ker χ_α1
  with the group data above; the certificate host is the resolution
  U_α1. [U15 §0]
- **S2 — Birational torus model of the target.** Y1 carries an explicit
  birational torus model: the claimed Laurent inverse satisfies
  inverse·forward = I₄ exactly; the determinant of the first four
  forward exponent rows is −114 exactly; and the Kummer relation
  w¹¹⁴ = x₀x₁²⁵x₂⁴³x₃⁵⁷ holds as the exponent identity (114,114,0,114)
  on both sides. The model's coordinates are the (A,B,C,Y) in which the
  target equation and its partials (e.g. F_B = AC⁵ + 5A²B⁴ + C) are
  written, and the image of the marked point is a smooth torus point of
  this model. [F05 §3]
- **S3 — The curve polynomial and its coefficient system.** Four
  polynomials a,b,c,y in one variable T, of degrees at most (7,2,3,12)
  respectively — 8+3+4+13 = 28 coefficients. With
  P = a³c + abc⁵ + a²b⁵ + y² + T⁵bc one has deg_T P ≤ 24, and the 25
  equations [Tⁱ]P = 0 for 0 ≤ i ≤ 24 force P ≡ 0 identically. The
  monomials of P are the target equation's monomials read through the
  substitution S7: P is the one-variable shadow of the Fermat equation
  in the torus coordinates of S2. [F05 §2]
- **S4 — Marks and the surface S.** Three marks are imposed:
  a(1) = −1, c(1) = −1, y(1) = 3. The source surface S is the component
  through the marked point of the locus retaining only the mark
  c(1) = −1 — 25 + 1 = 26 equations in the 28 coefficients, so
  dim S = 28 − 26 = 2 at the marked point, with local parameters
  a(1), y(1). [F05 §2]
- **S5 — The marked point.** Supplied modulo 3 by the digit strings
  a=`21220100`, b=`212`, c=`1211`, y=`1101100200120` (constant term
  first), with evaluations (a(1),b(1),c(1),y(1)) ≡ (2,2,2,0) mod 3, as
  the marks require. [F05 §§2–3; U15 §2 Part 2]
- **S6 — Finite certificates at the marked point.** (i) All 28
  residuals — the 25 coefficient equations plus the 3 marks — vanish
  modulo 3. (ii) The augmented 28×28 Jacobian (25 equations + 3 marks)
  has determinant ≡ 1 mod 3 exactly: a 3-adic unit, the Hensel unit.
  (iii) The Hensel lift is carried explicitly to 3¹² = 531441:
  residuals vanish mod 3¹², the marks are exact in Z/3¹²
  (a(1) = c(1) = −1, y(1) = 3), the derived identity b(1)⁵ + 10 ≡ 0
  (mod 3¹²) holds, b(1) ≡ 2 mod 3, and y(1) ≡ 3 mod 9, so every
  coordinate at the mark is nonzero in characteristic zero and the
  curve is not confined to a boundary stratum; existence of the lift to
  all orders is Hensel's lemma applied to the unit determinant — a
  theorem step, not an extrapolation of the finite lift. (iv) The
  26×28 Jacobian of the S-system (25 equations + retained mark) has
  rank 26 mod 3, and augmenting it with the a(1) and y(1) evaluation
  rows gives determinant ≡ 2 ≢ 0 mod 3; hence S is smooth of dimension
  2 at the marked point with local parameters a(1), y(1). [F05 §3;
  independently recomputed by U15 §2 Part 2 in a different
  implementation: 26×26 Jacobian rank 26 mod 3, augmented determinant
  exactly 1 mod 3, all 25 residuals vanishing, deg P = 24 exactly]
- **S7 — The weighted substitution identity.** For
  (A,B,C,Y) = (t⁻³⁵a(t¹⁹), t⁻¹⁰b(t¹⁹), t⁻¹⁵c(t¹⁹), t⁻⁶⁰y(t¹⁹)) the
  identity F = t⁻¹²⁰P(t¹⁹) holds exactly over ℚ — verified by F05 on 20
  random integer polynomial tuples within the degree bounds and by U15
  at 5 random rational points. This is the mechanism of the source:
  whenever a coefficient point satisfies S3's equations, P ≡ 0, hence
  F = 0, so the coefficient point yields a P¹-curve in Y1, i.e. the map
  Φ: S × P¹ ⇢ Y1. The weights (−35,−10,−15,−60), the stretch 19 and
  the clearing exponent −120 are read off the torus model S2. [F05
  §§2–3; U15 §2 Part 3]
- **S8 — Transversality and the rank-3 differential.** The
  t-velocities 19p′(1) − 5m·p(1) at the mark are exactly (0,0,1,0)
  mod 3 for (A,B,C,Y): the C-velocity is a 3-adic unit. And
  F_B = AC⁵ + 5A²B⁴ + C ≡ 2 mod 3 at the mark, so (A,C,Y) are local
  coordinates on Y1 at the image point. The differential of Φ at the
  marked point therefore has rank 2 inside the C = −1 slice (the
  S-directions) plus the t-direction leaving the slice — rank 3 in
  total; source and target are threefolds, the marked point is smooth
  on the source and maps to a smooth point where Φ is defined, so by
  the standard differential criterion Φ is dominant and generically
  finite. [F05 §§3–4]
- **S9 — Field of definition.** S is defined over a finite extension of
  ℚ (the minimal field is undetermined — upstream's own note, recorded
  by F05), embedded in ℂ. S is not asserted rational, and rationality
  is not needed for a ruled source. [F05 §4]
- **S10 — Consumption (what the source buys).** Given Φ dominant and
  generically finite, U15 §3 produces the certificate: Φ lifts to the
  resolution, indeterminacy is resolved by blowups of the smooth
  threefold S × P¹ to a smooth projective W with Ψ: W → U_α1
  generically finite of degree m = deg Φ (the value of m is not
  computed and is not needed); the generic-point relation
  div(u − t) = [t] − [∞] on P¹ over K = ℂ(S)(t), pushed forward by the
  norm/correspondence along Ψ, gives N[Δ_U] = [A] + [B] in
  CH₃(U × U)_ℚ with N = m, |A| ⊂ U × D for a proper closed D, and
  |B| ⊂ Z × U with Z the image of the S × {∞} strict transform plus
  exceptional images, dim Z ≤ 2 — the r = 2 diagonal certificate. The
  remaining hypothesis is the falsification precheck h^{3,0}(U) = 0.
  [U15 §§1, 3]

## 2. Translation to the bridge character, item by item

Character arithmetic used below was verified by this lane on prod3
(exact integer arithmetic, this run): Σvᵢ = 342 = 3·114 for the bridge
(α1: 228 = 2·114; α2: 342 = 3·114); gcd(114, all entries) = 1 for all
three (all are primitive characters, |K_v| = 114³); entry gcds with 114
are (3,57,3,2,1) for the bridge, (1,1,1,57,6) for α1, (3,3,2,2,2) for
α2; additive orders of the entries in Z/114 are (38,2,38,57,114) for
the bridge, (114,114,114,2,19) for α1, (38,38,57,57,57) for α2.

- **T1 (for S1) — ambient stack: IDENTICAL, fully constrained.** Same
  X, same G; K_bridge ≤ G with |K_bridge| = 114³; the host is
  Ũ_(39,57,63,80,103). No unknown.
- **T2 (for S2) — torus model: ABSENT in-tree; the first unknown.**
  Nothing in the tree gives a birational torus model of Q_bridge: the
  residue record's tree-wide search found every occurrence of the
  bridge tuple outside U15 and the F114 review to be a character
  listing or a finite check for a different purpose, and this lane's
  grep confirms the tuple occurs in 13 docs, all listings, audits or
  reviews; the records that address supply (U15 §6, F114 review §D,
  the hunt §6) state the absence. The bridge analogue must supply its
  own Laurent parametrization with exact inverse, an exponent matrix
  whose relevant determinant is ±114 (α1's was −114), and a Kummer
  relation w¹¹⁴ = ∏xᵢ^{eᵢ} whose exponents derive from the bridge
  character as α1's (1,25,43,57) derive from α1's first four entries.
  Whether the bridge's Kummer exponents are literally its first four
  entries (39,57,63,80) in the same positions is part of the
  construction, not a record. Everything downstream (T3, T7) is read
  off this model, so T2 is upstream of the whole package.
- **T3 (for S3) — curve polynomial: shape fixed, content unknown.**
  The bridge needs a polynomial P_bridge(a,b,c,y; T) whose monomials
  are the bridge target equation F_bridge's monomials read through the
  bridge substitution, four degree bounds (d_a,d_b,d_c,d_y), a
  coefficient count n = Σ(dᵢ+1), and a top T-degree D with D+1
  coefficient equations [Tⁱ]P_bridge = 0 forcing P_bridge ≡ 0. None of
  F_bridge, the bounds, n or D is in-tree or derivable from in-tree
  data: they are determined by T2. (α1's values — bounds (7,2,3,12),
  n = 28, D = 24 — are data of α1's model only.)
- **T4 (for S4) — marks and S: same shape.** Three marks, one retained,
  S_bridge the component through the marked point of the locus
  retaining it: (D+1)+1 equations in n unknowns, with the dimension
  identity n − ((D+1)+1) = 2 required. The mark values are part of the
  marked point (T5), not independent choices.
- **T5 (for S5) — marked point: unknown, prime included.** A point of
  the bridge coefficient system over F_p (lifting p-adically) at which
  every certificate of T6 holds. Neither a point nor a prime is
  in-tree. See §5 for what the arithmetic does and does not force
  about p.
- **T6 (for S6) — certificates: identical in form.** Residuals vanish
  mod p; augmented Jacobian determinant a p-adic unit; an explicit
  lift to a recorded p^k with marks exact in Z/p^k, the derived
  identities at the mark (whatever T3's equation forces — α1's was
  b(1)⁵ + 10 ≡ 0) holding mod p^k, and every coordinate nonzero in
  characteristic zero (the curve not confined to a boundary stratum);
  S-system Jacobian of full rank (D+1)+1 mod p with the
  local-parameter augmentation nonsingular mod p. These are the
  acceptance tests C3–C7 of §4.
- **T7 (for S7) — substitution identity: same shape, values unknown.**
  Weights (w_a,w_b,w_c,w_y), a stretch s ≥ 1 and a clearing exponent e
  with F_bridge = t^{e}·P_bridge(t^{s}) identically over ℚ under
  (A,B,C,Y) = (t^{w_a}a(t^{s}), t^{w_b}b(t^{s}), t^{w_c}c(t^{s}),
  t^{w_y}y(t^{s})). In α1 the weights are the monomial curve's
  exponents in the torus model; the bridge's are determined by T2 and
  are unknown until it exists.
- **T8 (for S8) — transversality: same shape.** The t-velocity vector
  at the mark must have its C-component ≢ 0 mod p, the relevant
  F_bridge partial (α1's F_B) must be ≢ 0 mod p at the mark, and the
  image point must be a smooth torus point, giving differential rank 3
  and hence dominance and generic finiteness by the same criterion
  F05 used.
- **T9 (for S9) — field: same latitude.** A finite extension of ℚ with
  the minimal field undetermined is acceptable by the F05 §4
  precedent; S_bridge need not be rational.
- **T10 (for S10) — consumption: ALREADY IN-TREE, host-independent.**
  U15 §3's Bloch–Srinivas argument consumes any verified domination
  Φ: S × P¹ ⇢ Q_v (dim S = 2) and produces the r = 2 certificate for
  Ũ_v with N = deg Φ uncomputed; its only other hypothesis, the
  precheck h^{3,0}(Ũ_v) = 0, is already verified for the bridge: the
  K_bridge-invariant H^{3,0} count is 0 (U15 §2 Part 1; residue record
  §2, cross-node byte-identical on prod3 and vm1). So the entire
  remaining content of the bridge problem is T2–T8: one finite package
  of the F05 shape.

In-tree data constraining the bridge problem, complete list: the
character and K_bridge (U15 §0); the precheck value 0 above; the
degree-222 (2,1)-profile invariant count 52 for the bridge character
(residue record §§1–2; α1: 48, join-b: 46, the (51,21,86,14,56)
character: 46) — a profile-level datum that no record connects to the
ruled-source skeleton, and this record does not invent a connection;
and the character arithmetic table above. Nothing else: no torus
model, no candidate F_bridge, no marked point, no weights.

## 3. The 57-certificate does not bear on the ruled shape

The hunt's certificate is a statement about one fixed finite admissible
set: the F114 Kummer system's solution line A(k) = (114−9k, 3k,
114−4k, 2k, 8k), k = 1..12, whose coordinate value sets exclude 57,
while 57 — the unique element of order 2 in Z/114 — is fixed by every
unit (u·57 ≡ 57 mod 114 for all 36 units), so every unit multiple and
every permutation of any character containing 57 still contains 57 and
cannot meet the admissible set. This lane re-verified the arithmetic on
prod3: 57 is the unique order-2 element; no coordinate of any A(k)
equals 57; all 36 unit multiples of the bridge character contain 57.

The decisive comparison: **all 36 unit multiples of α1 also contain
57** (verified by this lane, same run). α1 carries 57 at position 3,
with the same local arithmetic as the bridge's position-1 entry
(additive order 2, gcd(114,57) = 57); α1 fails the cylinder pattern by
the identical certificate (the hunt §5); and α1 has a verified ruled
source (F05, §1 above). Therefore the 57-entry obstructs exactly those
shapes whose character-dependence factors through the unit orbit into
a fixed admissible set that excludes 57 — the cylinder's Kummer
identity (K2) is the only such step on record — and it does not touch
the ruled shape, where the character enters through the torus model's
exponents and the weights, marks and point derived from them: no step
of the F05 verification tests a unit multiple of the character against
a precomputed list. The obstruction profile of the ruled shape is of a
different kind entirely — existence of a marked point at which a
Jacobian is a unit (§§4–5) — and effort spent re-checking 57-type
obstructions against the ruled shape would be spent on a closed
question.

## 4. The construction problem, stated exactly

**Unknowns.**
- **U1** — a birational torus model of Q_(39,57,63,80,103): Laurent
  forward/inverse parametrizations and Kummer exponents (T2).
- **U2** — the target equation F_bridge(A,B,C,Y): the Fermat equation
  rewritten in U1's torus coordinates (T3).
- **U3** — degree bounds (d_a,d_b,d_c,d_y) ∈ Z≥0⁴, hence the
  coefficient count n = Σ(dᵢ+1) and the top degree D (T3).
- **U4** — weights (w_a,w_b,w_c,w_y) ∈ Z⁴, stretch s ∈ Z≥1, clearing
  exponent e ∈ Z for the substitution identity (T7).
- **U5** — a prime p and a marked point: a coefficient vector in
  (Z/p^k)ⁿ, for the lift height k the construction records, satisfying
  the coefficient system and the marks (T5).
- **U6** — the mark values (m_a, m_c, m_y) (α1's were (−1,−1,3)); part
  of U5's data (T4).

**Acceptance conditions** — in the form F05's were verified; a
candidate source is verified exactly when all of C1–C8 hold.
- **C1** (locus): the D+1 coefficient equations [Tⁱ]P_bridge = 0,
  0 ≤ i ≤ D, hold at U5's coefficient vector — the point lies on the
  coefficient locus, so P_bridge ≡ 0 along it.
- **C2** (substitution identity): F_bridge(t^{w_a}a(t^{s}),
  t^{w_b}b(t^{s}), t^{w_c}c(t^{s}), t^{w_y}y(t^{s})) =
  t^{e}·P_bridge(t^{s}) as an exact identity over ℚ (F05 checked 20
  random tuples; U15, 5 rational points — the same finite protocol
  applies).
- **C3** (residuals): all n_eq + 3 residuals — the coefficient
  equations plus the three marks — vanish mod p at the marked point.
- **C4** (Hensel unit): the augmented Jacobian determinant (coefficient
  equations + 3 marks) is ≢ 0 mod p (α1: ≡ 1 mod 3).
- **C5** (lift and stratum): residuals vanish mod p^k with the marks
  exact in Z/p^k; the derived identities at the mark forced by U2 hold
  mod p^k; every coordinate at the mark is nonzero in characteristic
  zero — in α1's form, one mark has p-adic valuation exactly 1
  (y(1) = 3, y(1) ≡ 3 mod 9), keeping the curve off the boundary
  strata.
- **C6** (smoothness of S): the S-system Jacobian (coefficient
  equations + the retained mark) has rank (D+1)+1 mod p at the point,
  and its augmentation by the two local-parameter evaluation rows has
  determinant ≢ 0 mod p (α1: rank 26; augmented determinant ≡ 2 mod 3).
- **C7** (transversality): the t-velocity vector at the mark has
  C-component ≢ 0 mod p, and the F_bridge partial in the B-direction
  is ≢ 0 mod p at the mark, whose image is a smooth torus point.
- **C8** (consumption): C6 + C7 give differential rank 3, hence Φ
  dominant and generically finite by the differential criterion; the
  precheck is already verified (§2, T10); U15 §3 then yields the r = 2
  certificate for Ũ_(39,57,63,80,103) with N = deg Φ, whose value need
  not be computed.

## 5. The prime, and an honest difficulty assessment

**Was 3 forced for α1?** No record says so, and this record does not
upgrade the observation into a claim. What the records show: the
marked point was supplied modulo 3 inside upstream's SOURCE.md; the
mark y(1) = 3 is a value of 3-adic valuation exactly 1, and the
"not confined to a boundary stratum" certificate is phrased through
y(1) ≡ 3 mod 9 — the α1 construction exploits the prime 3 at the mark
specifically. The other prime in the construction, the stretch 19, is
the large prime factor of 114 = 2·3·19. No record supplies an α1
marked point at any other prime, and no record proves another prime
impossible. The prime is a datum of the α1 construction, plausibly
tied to the mark's valuation — not a proved necessity.

**What the bridge's arithmetic forces.** The prime for the bridge is
an unknown (U5), and the specification C3–C7 is prime-agnostic. The
constraints that do exist: the marked point must be a smooth point of
the coefficient system mod p with unit augmented Jacobian — an
F_p-point existence question that varies with p and cannot be settled
before U1–U3 exist. The natural candidate set, by analogy with α1 and
by the structure of the group, is the prime divisors of 114 — 2, 3,
19 — since the character arithmetic degenerates mod p exactly at
p | 114. The residue patterns (verified by this lane on prod3) are
recorded as data, with no forcing conclusion drawn: mod 3 the bridge
is (0,0,0,2,1) — three vanishing entries, against α1's (1,1,1,0,0),
two — mod 19 the bridge is (1,0,6,4,8), one vanishing entry (the 57),
as is α1's (1,6,5,0,7); mod 2 the bridge is (1,1,1,0,1). The default
candidate by analogy is 3; 2 and 19 remain open choices of the
construction.

**Smallest search/construction space the specification implies.** The
discrete skeleton U1–U4 and U6 is not a finite search space: U1–U2 are
derivations from the bridge quotient's torus geometry, no torus model
exists in-tree to derive them from, and producing them is paper-level
construction work — that derivation is the first task the
specification implies, and it is not enumerable. Conditional on a
skeleton of α1's size (n = 28 coefficients, 25 coefficient equations +
3 marks), the marked-point problem U5 is: find an F_p-point of 28
polynomial equations in 28 unknowns — the equations have
coefficient-degree ≤ 7 (α1's P has the degree-7 terms abc⁵ and a²b⁵ in
coefficient space) — subject to C4 and C6. Naïve enumeration is p²⁸
points: at p = 3 that is 3²⁸ = 22,876,792,454,961 ≈ 2.3×10¹³ (this
lane's computation), infeasible as brute force — and not how α1's
point was produced: it arrived inside an upstream document, by
construction. Structured routes exist in principle — the coefficient
equations are triangular in T-degree (the equation [Tⁱ]P = 0 involves
only coefficient index-sums ≤ i, so the system can be attacked
coefficient-by-coefficient), and Gröbner or SAT methods over F_p are a
further option — but honestly sizing them requires U2–U3, which do not
exist. The flagged assumption: α1-size. The bridge's degree bounds are
unknown and could be larger, which would scale every number in this
paragraph.

**Difficulty verdict.** The verification side is cheap, finite and
fully specified: C1–C8 mirror F05's receipt item for item, and U15 §3
consumes the result without further hypotheses. The construction side
is a genuine construction problem in two steps of different kinds: a
geometric derivation (U1–U2, with U3–U4 read off it) for which no
in-tree starting point exists, followed by a structured nonlinear
solve over F_p (U5–U6) at α1-like size if the skeleton lands there.
That is the exact content of the hunt's closing remark — for α1 the
source arrived as an explicit upstream construction; for the bridge,
producing one is a construction problem, not a search — now with the
problem's unknowns, conditions and first step named.

## 6. Standing after this record

Typed outcome SPECIFIED. The F05-shaped construction problem for
Ũ_(39,57,63,80,103) is stated exactly (U1–U6, C1–C8); the
57-certificate is recorded as bearing on the cylinder shape only; the
consumption step and the precheck are already in-tree. The host
remains OBSTRUCTED at GAP-PS-3 — the missing witness of U15 §6 stands,
now with its F05-shaped form fully specified and the cylinder family
removed from the search space by the hunt. Nothing in this record is a
domination, a certificate, or a proof. Leaf 92, R3.H2 and the root
remain OPEN.

Verification performed by this lane: the character arithmetic of §2
and the 57-facts of §3 were computed exactly (Python stdlib integer
arithmetic) on prod3, rc 0; all other content is extracted from the
four records cited, each quoted item carrying its source.
