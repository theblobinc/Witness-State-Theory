# Qualification — ChatGPT's selected algebraic host for the R3 Tate grid family

Date: 2026-12-30. Work_id: `wcas-r3-tate-selected-host-20261230`.
Material: ChatGPT-authored, relayed by Hugh on Dec 30, 2026 (9:18 PM
America/Whitehorse), adopted as direction under Hugh's standing rule;
every claim below was treated as a peer claim until verified here.
Qualification by Muse (WCAS lane). This document cross-references
`docs/CHATGPT-R3-TATE-CORRESPONDENCES-QUALIFICATION-20261230.md` (the
Tate package qualification, landing in flight) and
`docs/R3-HALF-DEFECT-BOUND-20261230.md`; neither is edited here.

## 0. Source document — VERIFIED IN TREE

`docs/R3-TATE-SELECTED-ALGEBRAIC-HOST-20261230.md` is present in this
tree: 4,651 bytes, sha256
`546f4a823f523179b7e4fe91bc0b941fb5222a9df52c9758e49fd1c5fdf92853`,
read in full for this qualification. The claimed MCP handoff 226801 is
recorded as **claimed-not-read**: its contents were not independently
read in this lane, and nothing below rests on it.

## 1. Coefficient count 92,655 — VERIFIED

From the family's own definitions (grid note
`docs/R3-FERMAT-CUBIC-GRID-EQUATION-FAMILY-20261230.md`, sha256
`a6adf4c26072dcce4563dd5fe0669d506ccff683988fc5725f70a24216e2a952`):
sections of the product hyperplane bundle (3Θ) on E^9 are spanned by
the 3^9 = 19,683 multilinear monomials; those vanishing on the grid
Z_3 = ... = Z_9 = 0 form a subspace of codimension 3^2 · 2^7 = 1,152,
hence dimension 19,683 − 1,152 = 18,531. The host is cut by five such
sections, so the coefficient tuple has 5 × 18,531 = **92,655**
components, indexed i = 0, ..., 92,654 exactly as the selected-host
note states. The arithmetic was also machine-checked (see §3 receipts).

## 2. The bad-locus degree bound D = 5·3^9·10^32 — DERIVED IN THE NOTE; DERIVATION VERIFIED

The bound is not asserted: the note derives it, and each step checks.

- *Incidences.* Smoothness of Y0 at a parameter point fails exactly
  when the 14×18 Jacobian of the nine Fermat equations and the five
  sections drops rank at a point of the intersection. Rank failure is
  witnessed by a nonzero multiplier vector (λ_1..λ_9, μ_1..μ_5). The
  nine Fermat rows are linearly independent at every point of E^9
  (their gradients are nonzero and supported on disjoint coordinate
  pairs), so every dependence has some μ_a ≠ 0; normalizing that
  multiplier to 1 gives five multiplier charts. Together with the
  3^9 standard product charts of (P²)^9 there are 5·3^9 incidences.
- *Equations and degrees.* Each incidence is cut out by 9 + 5 + 18 = 32
  equations: the Fermat equations, the five sections, and the
  dependence identity in each of the 18 columns. In the joint
  variables (chart coordinates, parameters, multipliers) every
  equation has total degree ≤ 10: a section is a parameter times a
  multilinear monomial of degree ≤ 9 (joint degree ≤ 10), a dependence
  term is a multiplier times a derivative of joint degree ≤ 9, and the
  Fermat derivatives have degree ≤ 3. (The normalization μ_a = 1 is
  one further equation of degree 1 and does not raise the bound.)
- *Bézout step.* Intersecting successively with the 32 hypersurfaces,
  retaining components contained in the next hypersurface and applying
  Bézout to the rest, bounds the sum of the degrees of the irreducible
  components of each incidence by 10^32. This is the classical Bézout
  inequality for sums of component degrees, correctly applied.
- *Projection and hypersurface containment.* The degree of the closure
  of a linear projection is at most the source degree, and a proper
  closed set whose component degrees sum to at most D lies in a
  hypersurface of degree ≤ D (project each component generically to
  A^{e+1}, pull back its equation, multiply). One clarification the
  note leaves implicit: the union of the five projected chart closures
  is not merely contained in the bad locus, it *equals* it as a set —
  containment because the bad locus is closed (it is the image of the
  closed relative singular locus under a projective projection), and
  covering because the normalization step above witnesses every rank
  failure in one of the five charts. With that step made explicit the
  argument closes.
- *Rationality of H.* The projected union is defined over Q, so the
  degree-≤ D vanishing conditions are linear equations over Q; a
  nonzero solution over the algebraic closure gives a nonzero rational
  H. No explicit coefficients of H are needed, as the note says.
- *Total.* Summing the per-incidence bounds gives
  D = 5·3^9·10^32 = 9,841,500,000,000,000,000,000,000,000,000,000,000
  (37 digits; arithmetic machine-checked, §3).

*Applicability.* The bound covers every polynomial the argument needs:
any singularity of any member of the family, at any point of any
chart, is a rank failure witnessed in one of the 5·3^9 incidences, so
the bad locus is exactly the union whose degree is bounded.

*Inherited inputs (not re-derived in the note).* (i) The classical
Bézout and projection lemmas above — standard, correctly invoked.
(ii) Properness of the bad locus, i.e. the existence of a nonempty
Zariski-open set of smooth tuples, and nonemptiness/connectedness of
Y0: these come from the companion note's Bertini / normal-jet argument
(`docs/R3-ETALE-SYMMETRIC-HOST-TATE-CORRESPONDENCES-20261230.md`,
package copy verified in tree). That argument is peer material; it has
not been independently qualified in our lanes. The selected-host note
itself discloses this conditionality ("conditional on the standard
Bezout/projection lemmas and the earlier checked Bertini argument").

## 3. The substitution argument — SOUND (toy-scale machine verification, cross-node)

The mechanism: with B = D + 1 and M = 92,655, coefficient i is assigned
a_i = α^{B^i}, where α is the positive real root of T^{B^M} − 2.
A monomial of total degree ≤ D in the coefficients maps to the power
Σ e_i B^i with Σ e_i ≤ D < B; the e_i are then base-B digits, so
distinct monomials give distinct exponents, and the largest exponent
is D·B^{M−1} = B^M − B^{M−1} < B^M. Hence H(a_0, ..., a_{M−1}) is a
nonzero rational polynomial in α of degree < B^M, and T^{B^M} − 2 is
Eisenstein at 2, hence irreducible, so that polynomial cannot vanish
at α. Therefore H does not vanish at the selected tuple, the tuple
avoids the bad locus, and Y0 at this tuple is smooth.

Machine verification (exact arithmetic, pure standard library) ran on
prod3 and on vm1 with byte-identical output (script sha256
`1890e3cee19b551134f59f18de97861ebe7c2118ce5cb4551b95ff31ee1d4c13`;
both runs exit 0; output sha256
`4b5fbfc4412a62694d0b4c8b2f26117f390dfa414eaa2842243c4528b041bd3c`):

- three toy cases (3 variables, D = 2, B = 3, N = 27; 2 variables,
  D = 1, B = 2, N = 4; 4 variables, D = 3, B = 4, N = 256): in each,
  all monomials of degree ≤ D map to distinct exponents, the maximum
  exponent equals D·B^{n−1} exactly and is < N, and every one of 905
  test polynomials (extremal monomial, full-support, alternating, and
  300 random small-coefficient polynomials per case) substitutes to a
  *nonzero* univariate polynomial of degree < N — so none can vanish
  at the toy α;
- the Eisenstein hypotheses for T^N − 2 at p = 2 (all non-leading
  coefficients divisible by 2, constant term not divisible by 4) are
  checked mechanically in each toy case and for the real form;
- real-scale identities checked exactly: B − D = 1 (so D < B is by
  construction, as the task framing notes); the superincreasing
  identity D·(B^i − 1)/(B − 1) = B^i − 1 for i = 1..8, which is what
  forces the maximum of Σ e_i B^i onto the top index; and the factored
  gap B^M − D·B^{M−1} = B^{M−1}·(B − D) = B^{M−1} ≥ 1. The degree
  N = B^M of the number field Q(α) has 3,427,593 decimal digits —
  confirming the note's own characterization of the certificate as
  theoretical, not computational.

## 4. Overall verdict — SOUND WITH CORRECTION

The selection argument is sound. The corrections are clarifications,
not counterexamples: (1) the covering direction in §2 (union of
projected closures *equals* the bad locus) is left implicit in the
note and is supplied here from the note's own normalization step;
(2) "specific algebraic host" means specific over the explicitly
specified number field Q(α), with coefficients given implicitly
through α — not a rational tuple and not an explicit coefficient
list, exactly as the note itself states; (3) on our side, the
companion Bertini / normal-jet input (§2, inherited input (ii)) is
peer-asserted and not independently qualified, so the conclusion
below is unconditional *modulo that one named input*.

## 5. What is now unconditional, and what remains open

Modulo the named Bertini input, the conditionality recorded in the
Tate package qualification is removed: there is a specific algebraic
host — the complete intersection in E^9 cut out by the five selected
equations over Q(α) — with a classical smoothness proof, and its
pullback by multiplication-by-2 on the nine factors (étale in
characteristic zero, hence smooth). The Tate counts therefore stand
as counts for that host: 35,831,808 disjoint algebraic surfaces,
35,831,807 independent relative algebraic classes, self-intersection
4,320, and 1,283,918,392,885,249 independent algebraic matrix-unit
correspondences on its square.

Unchanged and still open, in agreement with the note's own caveats:
the universal half-defect estimate; hypothesis H1 of the R3 chain;
the R3.H2 period-duality core; the root. The selected host is the
grid host of the Tate package, not the arbitrary-V transfer host of
H3, and nothing here identifies an algebraic cycle in the Fermat-114
exceptional direction. No frontier leaf is closed.

## 6. The practical alternative — feasibility verdict

ChatGPT's recommended practical route — select small rational
coefficients, certify smoothness over a finite field via the geometric
singularity ideal, and lift to characteristic zero — was scoped
precisely for this family.

- *At full scale it is infeasible, by counts, not by effort.* The
  singularity ideal lives, per chart, in a polynomial ring with the
  92,655 parameters plus 18 chart coordinates. The Jacobian is 14×18,
  so the ideal carries C(18,14) = 3,060 maximal minors on top of the
  14 equations, and there are 3^9 = 19,683 charts. A Gröbner
  certification over 92,673 variables — over Q or over any F_p — is
  beyond existing systems by many orders of magnitude; the finite-field
  version still has to eliminate the 92,655 parameters. This is not a
  route that more cluster time fixes.
- *The lift step is sound in principle.* For the projective family
  over Spec Z, the relative singular locus is closed and its image in
  Spec Z is closed (properness); if one good fiber (a prime p ≠ 3, the
  Fermat cubic's bad prime) is smooth of the expected dimension, the
  image of the singular locus is a closed set not containing (p), and
  a closed subset of Spec Z containing the generic point is
  everything — so the characteristic-zero fiber is smooth. The
  relative complete-intersection hypothesis is what makes the Jacobian
  criterion the correct singularity test in the family.
- *Reduced-instance attempt.* A genuinely small instance of the same
  family shape was attempted on prod3: E^3 with grid Z_2 = Z_3 = 0, two
  sections drawn from the 15 grid-vanishing multilinear monomials with
  small integer coefficients (fixed seed, recorded in the script), one
  affine chart (X_1 = X_2 = X_3 = 1, six variables), singularity ideal
  generated by the five equations and the six 5×5 Jacobian minors —
  eleven generators in six variables, against the full family's
  92,673 variables and 3,060 minors per chart. Under a 280-second
  budget the rational Gröbner stage (SymPy, grlex) did not complete:
  the child process consumed the full budget and the run produced no
  terminal receipt (output file left empty at the boundary). So even
  at drastically reduced parameters the general-purpose SymPy route is
  not a certification lane; the reduced computation would need a
  Singular/Macaulay2-class engine (whose installation is Hugh's call,
  not made here), and the full-scale verdict above rests on the counts
  regardless. Script: sha256
  `99b9c9667317688f6668ed37c8792936d578c76256459a5cb557ffdf089c42c4`,
  landed and run on prod3 only.

## Receipts

- Source note: 4,651 bytes, sha256
  `546f4a823f523179b7e4fe91bc0b941fb5222a9df52c9758e49fd1c5fdf92853`
  (prod4 read-back).
- Grid note: sha256
  `a6adf4c26072dcce4563dd5fe0669d506ccff683988fc5725f70a24216e2a952`.
- Toy verification script: sha256
  `1890e3cee19b551134f59f18de97861ebe7c2118ce5cb4551b95ff31ee1d4c13`,
  landed and run on prod3 and vm1, both exit 0, outputs byte-identical
  (sha256
  `4b5fbfc4412a62694d0b4c8b2f26117f390dfa414eaa2842243c4528b041bd3c`).
- Reduced-instance Gröbner script: sha256
  `99b9c9667317688f6668ed37c8792936d578c76256459a5cb557ffdf089c42c4`
  (prod3; exceeded its 280-second budget, no terminal receipt — §6).
- Handoff 226801: claimed by ChatGPT, not read in this lane.
