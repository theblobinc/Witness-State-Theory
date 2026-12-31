# Fermat-114 bridge obligation — Amendment 1: step 1 re-based to the γλ target (2026-12-30)

Author: Muse (verification lane), work_id `leaf92-gammalambda-rebase-20261230`.
Status: AMENDMENT. This document amends
`docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230.md` (the SPEC, sha256
`3cedf3143ebc03e69d7e08620c81236673c787ce53c5d99f1e89a5cfa3a4353f`) in one
respect only: the target of step 1 of the narrowed leaf-92 Fermat-114 gap.
The SPEC itself is **not** modified; this amendment is appended alongside it
and supersedes its step-1 target from this date. Every other section of the
SPEC — the objects of its §1, the gate placement of its §2, check C7, the
Kang section, and the acceptance protocol of its §5 — stands unchanged,
except as expressly restated below.

Sources (all verified in tree, sha256 recomputed at landing):

- SPEC: `docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230.md`, sha256
  `3cedf3143ebc03e69d7e08620c81236673c787ce53c5d99f1e89a5cfa3a4353f`.
- Pham adjudication: `docs/FERMAT-114-PHAM-MARKING-20261230.md`, sha256
  `2296415144b36139d395be8135c8fc0d45e9b5d7a0450f353d2b6ee5129e98e6`
  (cited below as PHAM, by section).
- Bridge construction: `docs/FERMAT-114-BRIDGE-CONSTRUCTION-20261230.md`,
  sha256 `111e4a93e3151da10f667a39ba4ea2e08bef4896e789b9b0949ab7080f4d1548`
  (cited below as CONSTR, by section).
- Witness W: `witnesses/fermat114-rank38-37.json`, sha256
  `000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e`.

## 1. The decision taken

The Pham adjudication (PHAM §6) recorded that step 1 as posed in the SPEC —
"identify λ with a classical rational diagonal η" — is mis-posed, and left
the re-basing as a drafting decision for the Hodge lane: restate step 1 with
target γλ, or transport λ through the conductor-3 quotient before asking
for a Betti functional. **This amendment takes the first of those options.**
Step 1 is re-based to the γλ target, effective for all lab bookkeeping from
this date. The conductor-3-quotient alternative is not taken and is not
needed: the γλ form is the object the verified construction actually
produces, stated exactly, with no quotient construction interposed.

## 2. Step 1 in its original λ form is REFUTED

The original target is not merely undischarged; it is impossible, and the
impossibility is a finite proof (PHAM §5), recorded here so the λ form is
never re-posed:

- Let η′ be any rational Betti class and Φ its pairing functional. The
  pairing is defined over ℚ and η′ is Galois-fixed, while the character
  components satisfy E_{u·a}δ = σ_u(E_a δ) coefficient-wise; hence for every
  unit u mod 114, Φ(E_{u·a}δ) = σ_u(Φ(E_a δ)).
- If Φ induced λ, then Φ(E_a δ) = λ(p(a)) = 2 on a representative — a
  rational value, fixed by every σ_u — forcing Φ(E_{u·a}δ) = 2 for all u.
- But λ(p(u·a)) = 2χ₃(u) in all 108 cases (PHAM §3, claim (1), VERIFIED),
  and χ₃(u) = −1 for exactly 18 of the 36 units in each orbit, where λ
  takes the value −2. Contradiction.
- Equivalently: every rational pairing functional satisfies the
  conjugate-symmetry Φ(E_{−a}δ) = conjugate(Φ(E_a δ)), while
  λ(p(−a)) = −λ(p(a)) with −a in the same orbit.

The sign pattern of λ is exactly the conductor-3 character χ₃, and
γ = ζ₁₁₄³⁸ − ζ₁₁₄⁷⁶ is exactly the cyclotomic element carrying it:
σ_u(γ) = χ₃(u)·γ for all units u, and γ² = −3, so γ ∉ ℚ (PHAM §§2–3,
VERIFIED). The signed profile λ is a level-(i) object whose Betti
realization is γλ; no untwisting exists inside ℚ.

**Recorded verdict: SPEC step 1 with target λ — REFUTED (PHAM §5).**

## 3. Step 1 restated — the γλ target

**Step 1 (as amended).** *Exhibit a rational Betti Hodge class η on the
Fermat fourfold X of degree 114 in P⁵, at level (iii) of the four-level
admission gate, whose induced pairing functional Φ_η, under the character
identification of the primitive (2,2) subspace V with the profile model
(sextuple span modulo the quadruple span Q4), corresponds orbit by orbit to
the functional γλ, where λ is the integer functional recorded in W and
γ = ζ₁₁₄³⁸ − ζ₁₁₄⁷⁶ (γ² = −3). Explicitly, the required value table is*

  Φ_η(E_{u·a}δ) = γ · λ(p(u·a)) = 2χ₃(u)·γ

*for every exceptional sextuple a in E and every unit u mod 114 — in
particular Φ_η(E_a δ) = 2γ on each of the three orbit representatives —
and Φ_η's profile correspondent annihilates every one of the 146 quadruple
first-difference generator profiles recorded in W.*

**Discharge.** The Pham-cycle marked Betti construction, as adjudicated in
PHAM, discharges step 1 in this corrected form at the Betti level: the
class m = Σ_O s_O(g₀)z_O is honestly rational, η = PD(m) is a rational
Betti Hodge class, and its values, annihilations, and type are exactly
those required above (PHAM §§1–4; the dual formula s = −2|G|γ/w_a and the
pairing identity are VERIFIED there). This discharge is at level (iii)
only. It supplies nothing at level (iv): the Pham cycles are real cycles on
the affine part, the construction expressly disclaims algebraic cycle
support, and no algebraic cycle is named by it.

## 4. The acceptance checks, carried over to the γλ target

Checks C1–C6 of SPEC §3 are carried over with λ replaced by γλ as the
target functional. Their standing under the Pham adjudication:

- **C1 — Rationality and Galois stability of η: PASS, discharged.**
  Restated form: η's character coefficients μ_b satisfy the covariance
  μ_{u·b} = σ_u(μ_b), and η is a rational combination of complete orbit
  components. PHAM §4: PASS for the class the construction produces — η is
  honestly rational, built from rational data applied to the rational
  classes z_O.
- **C2 — Vanishing on the quadruple span: PASS, discharged, with the
  standing caveat.** Restated form: the correspondent functional γλ takes
  value 0 on each of the 146 quadruple generator profiles. Since λ
  annihilates all 146 (recomputed, maximum |λ·g| = 0), so does γλ
  (PHAM §4). The caveat carried from PHAM stands alongside and remains
  open for cycle-side use: the generators are arithmetic profile data, and
  no identification of them with geometric support maps is established.
  C2 as scoped by the SPEC is a check on the functional's values, and
  those vanish.
- **C3 — Exceptional values, member by member: PASS in the restated
  (γλ) form; the original λ form is the REFUTED statement of §2 above.**
  Restated form: Φ_η(E_{u·a}δ) = γ·λ(p(u·a)) for all 108 members. PHAM §4:
  verified member by member for all 108 via the pairing, with
  Φ_η(E_a δ) = 2γ on representatives and the ± pattern carried by χ₃
  exactly as §3 requires. No representative-only shortcut was taken; the
  covariance used is itself verified (PHAM §§2–3).
- **C4 — Pure (2,2) type: PASS, discharged.** Unchanged in form: η is
  supported exactly on the three selected orbits, and every character in
  the support satisfies the balance condition under all 36 units —
  3,888 checks, 0 failures, recomputed (PHAM §4).
- **C5 — Normalization: the defect is now the target; no defect remains.**
  In the SPEC's original framing, the Pham construction landed on c·λ with
  c = γ ≠ 1 and would have been recorded HOLDS WITH CORRECTION with γ
  carried as the normalization discrepancy. Under this amendment that
  disposition is superseded: γ is the stated, pinned scalar of the target
  itself, computed exactly (γ = ζ₁₁₄³⁸ − ζ₁₁₄⁷⁶, γ² = −3, γ ∉ ℚ). A
  future construction landing on c·λ for any computed c ≠ γ fails C5
  against the amended target; an unspecified c is not an identification,
  exactly as before. There is no remaining C5 defect to carry.
- **C6 — Negative control (Fermat quintic Σ): PASS, discharged.**
  Unchanged in form and in outcome: the same Pham marking is defined for
  the quintic Σ character (1,2,2,2,4,4) — the marking alone is indifferent
  and confers no promotion — and the pipeline excludes Σ at C4, because
  its translate under the unit 2 has residue sum 20 ≠ 15 and its orbit is
  not confined to the (2,2) locus (PHAM §4). The discriminating check is
  C4, not the marking.
- **C7 — Support constraint: NOT TRIGGERED by the Pham construction;
  carried over unchanged.** No divisor-supported detector is offered; the
  constraint binds step 2 and any future cycle-side material exactly as
  the SPEC states it.

**What remains open under step 1 after this amendment:** nothing among
C1–C6 as restated — the γλ identification stands discharged at the Betti
level on the Pham adjudication's receipts. Two items adjacent to step 1
remain open and are not discharged by it: (i) the C2 caveat above (the
generators' identification with geometric support maps), which matters
only when the functional is used cycle-side; and (ii) the γλ-span
question of §5 below, which concerns the profile model, not the Betti
realization.

## 5. The bridge-construction obstruction, explained; the γλ-span question

CONSTR established, by exact rational arithmetic reproduced cross-node,
that λ does not lie in the rational span of the pairing functionals
induced by the families of known algebraic classes whose profiles the tree
carries at degree 114: the quadruple family spans rank 37 of the
38-dimensional K*, the divisor classes induce the zero functional, the
Aoki–Shioda family is empty at degree 114, and the obstruction is
certified by the explicit vector z_λ ∈ K — the dot-product representative
of λ|_K, z_λ = (1/9)·n for the recorded integer vector n — which satisfies
z_λ ⊥ Q4 and λ(z_λ) = z_λ·z_λ = 40/9 ≠ 0, while every assembled family's
functional vanishes on z_λ. Hence span{Φ_z} = {φ ∈ K* : φ(z_λ) = 0}
exactly, the quotient K*/span ≅ ℚ via φ ↦ φ(z_λ), and λ's component
outside the span is λ itself, with quotient coordinate 40/9 (CONSTR §3).

**This amendment records that obstruction as EXPLAINED, and indeed as
necessary, in light of §2.** CONSTR asked whether a level-(i) functional
could be assembled from carried rational algebraic data. PHAM §5 proves
the stronger statement that λ is not induced by *any* rational Betti
class whatsoever — the carried families are a fortiori excluded. The
span failure is therefore not evidence of a missing clever combination
within the carried families; it is the profile-model shadow of the
conductor-3 sign obstruction. No rescaling repairs it (CONSTR §4, C5:
c·λ lies in the span iff λ does), and no further search inside those
families is warranted for the λ target.

**The corresponding γλ-span question, stated for the record and OPEN:**
does γλ lie in the span — necessarily taken over ℚ(ζ₁₁₄), since
γλ ∉ K* over ℚ — of the pairing functionals induced by classes whose
profiles the tree carries, once the Pham-marking classes are themselves
carried in profile form? Equivalently, with z_{γλ} = γ·z_λ: exhibit one
carried class profile z′ with Φ_{z′}(z_{γλ}) ≠ 0, i.e. z′·z_λ ≠ 0 (the
pairing value on the z_λ direction being γ·40/9 ≠ 0). CONSTR §5 names the
candidate families — linear split-plane cycle classes (profiles computed
nowhere in the tree), the carrier-certificate classes, and the
Pham-marking classes — and a single exact pairing test against z_λ
decides any one candidate. The Pham adjudication answers the Betti-level
existence of η; it does not land η's profile-model coefficients among the
carried families, so this span question remains open in the profile
model, and it is now a question about realizing the *correct* functional,
not about rescuing λ.

## 6. Step 2 restated unchanged, with the seed criterion in γλ terms

**Step 2 (unchanged).** *Realize one λ-nonzero profile by an algebraic
surface cycle on X, or by an H₄ class on a proper support that is not a
smooth divisor: a named algebraic cycle Z whose profile z′ satisfies
λ(z′) ≠ 0.*

Nothing in the Pham adjudication, the bridge construction, or this
amendment discharges, weakens, or re-scopes step 2. The seed criterion in
γλ terms is the same condition, stated against the amended target
functional: since γ ≠ 0,

  (γλ)(z′) ≠ 0  ⟺  λ(z′) ≠ 0  ⟺  z′·z_λ ≠ 0,

so a seed cycle is exactly a carried algebraic class whose profile pairs
non-trivially with z_λ — the same single exact test named in §5. Detection
values scale by γ; nonvanishing, which is all step 2 asks for, is
unchanged. Divisor-supported cycles remain inadmissible as detectors
(SPEC C7): they pair to zero with every primitive class and cannot
satisfy the criterion.

## 7. Consequences for the R3.H2 / leaf-92 books, stated precisely

- **Step 1 of the narrowed leaf-92 Fermat-114 gap: DISCHARGED IN
  CORRECTED FORM at the Betti level (level (iii))** — target γλ, on the
  Pham construction, per §§3–4. The original λ form of step 1 is
  **REFUTED** (§2) and is struck as a target; it is retained in the
  record, here and in PHAM, as a refuted statement with its refuting
  proof, not silently replaced.
- **Leaf 92: OPEN.** It remains open on (a) step 2 (§6) — one seed cycle,
  not supplied by any construction adjudicated to date; and (b) the
  shell-formalism proof: leaf 92's full assembled path, including the
  formalization inside the LeftToSolve shell formalism of the classical
  comparisons the instance rests on, is not in place. A Betti-level
  identification in a different formalism discharges no leaf by itself.
- **R3.H2: OPEN. The Hodge root: OPEN.** Nothing in this amendment is a
  proof of any case of the Hodge conjecture; it is an exact finite
  re-basing of one obligation, with its discharge and its residue named.
- **Kang: unchanged.** The Kang existence route remains withdrawn (see
  `docs/FERMAT-114-KANG-EXISTENCE-ADJUDICATION-20261230.md`); this
  amendment relies on nothing from it, and the SPEC's conditional Kang
  section is unaffected.
- **Level (iv) is untouched throughout:** no algebraic cycle class is
  produced, claimed, or implied by the γλ identification.

## 8. Amendment discipline

This amendment changes exactly one thing: the target functional of step 1,
from λ to γλ, with the consequences recorded in §§4–7. The SPEC file is
byte-unchanged. Any future change to the γλ target, to step 2, or to the
checks as carried over here requires a further dated amendment, landed
the same way; the original texts are never rewritten in place.
