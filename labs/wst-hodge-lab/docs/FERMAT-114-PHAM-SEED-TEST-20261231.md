# Fermat-114: the Pham-marking classes carried in profile form — the γλ-span test (2026-12-31)

Author: Muse (construction lane), work_id `fermat114-pham-seed-20261231`.
Status: EXACT COMPUTATION, cross-node verified. **Verdict: AFFIRMATIVE.** The
Pham-marking classes, carried in profile form, DO detect the obstruction
direction: for each of the three exceptional orbits, the marked class
c_O = (g₀⁷⁶ − g₀³⁸) z_O has profile pairing

  profile(c_O) · z_λ = −72γ ≠ 0   in ℚ(ζ₁₁₄),  γ = ζ₁₁₄³⁸ − ζ₁₁₄⁷⁶, γ² = −3,

so γλ lies in the ℚ(ζ₁₁₄)-span of the pairing functionals of the carried
families once the Pham-marking classes are carried — the γλ-span question of
the Amendment (§5) is answered YES in the profile model. Scope is stated
plainly in §5 below: the Pham classes are marked Betti data, not algebraic
cycles; this discharges the profile-model span question only. Step 2 (one
seed algebraic cycle) and leaf 92 remain OPEN.

## 1. The question

`docs/FERMAT-114-BRIDGE-OBLIGATION-SPEC-AMENDMENT-20261230.md` §5 leaves one
question open in the profile model: does γλ lie in the span — necessarily
over ℚ(ζ₁₁₄) — of the pairing functionals induced by classes whose profiles
the tree carries, once the Pham-marking classes are themselves carried in
profile form? Equivalently: exhibit one carried class profile z′ with
z′·z_λ ≠ 0 (z_λ the obstruction vector of the bridge construction,
z_λ·z_λ = λ(z_λ) = 40/9, z_λ ⊥ Q4). The Pham adjudication
(`docs/FERMAT-114-PHAM-MARKING-20261230.md`, cited as PHAM) verified the
Betti-level existence of η with Φ_η = γλ, but did not land η's profile-model
coefficients among the carried families. This run lands the marked classes'
profiles and runs the pairing test directly.

## 2. How a Pham-marked class becomes a profile

The profile model (`src/fermat114_rank38_37.py`, definitions used verbatim)
assigns to a sextuple word w the signed profile p(w) ∈ ℚ⁵⁶, and its
functionals act by the dot product. The character→profile map is extended
linearly: the profile of a character component E_a δ is p(a), and the
profile of a combination of character components is the same combination of
their profiles, with coefficients in ℚ(ζ₁₁₄) where the class forces them.
The marked classes of PHAM §1, per exceptional orbit O with representative
a (a₀ = 1 for all three representatives):

- the rational orbit component z_O = P_O δ, with profile
  profile(z_O) := Σ_{u ∈ U} p(u·a)  (unnormalized orbit sum; any nonzero
  rational normalization gives the same vanishing verdict);
- the rational class c_O = (g₀⁷⁶ − g₀³⁸) z_O, where g₀ (first-coordinate
  rotation) acts on the character line of a character b with eigenvalue
  ζ^{b₀}, hence with eigenvalue ζ^{u} on E_{u·a} for our representatives, so
  profile(c_O) := Σ_{u ∈ U} (ζ^{76u} − ζ^{38u}) p(u·a).

The g₀ sign convention is fixed by the consistency check of §4: with this
convention profile(c_O) · (γ z_λ) = +216, the same integer PHAM records for
ℓ_O(c_O) = Tr(2γ(−γ)) = 216. The conjugate convention negates the pairing
values below (−72γ ↦ +72γ, 216 ↦ −216); nonvanishing is convention-free.

Field of definition: profiles of z_O and the signed orbit sum V_O below
live over ℚ; profile(c_O) lives over ℚ(ζ₁₁₄) and is exactly γ times a
rational profile (C_O = −γ·V_O, verified componentwise).

## 3. Results (exact; all three orbits agree)

- profile(z_O) · z_λ = **0** for all three orbits. The rational orbit
  components do not detect z_λ — necessarily so: their pairing is the orbit
  sum Σ_u 2χ₃(u) = 2(18 − 18).
- V_O := Σ_u χ₃(u) p(u·a) (rational) satisfies V_O · z_λ = **72** over ℚ.
- profile(c_O) · z_λ = **−72γ ≠ 0** for all three orbits, over ℚ(ζ₁₁₄).
  In the power basis γ = 2ζ₁₁₄¹⁹ − 1, so the pairing is the field element
  with coefficients 72 at ζ⁰ and −144 at ζ¹⁹ (full coefficient lists in the
  results JSON).
- profile(c_O) · (γ z_λ) = **216** exactly (a rational integer), for all
  three orbits — the PHAM ℓ_O(c_O) value, reproduced inside the profile
  model.
- Decomposition over ℚ(ζ₁₁₄): profile(c_O) = t·z_λ + (−γ)·q_O with
  t = −81γ/5 and q_O = V_O − (81/5) z_λ ∈ Q4 over ℚ (verified: S·q_O = 0
  and λ·q_O = 0, and Q4 = K ∩ ker λ). Hence, as functionals on K,
  Φ_{profile(c_O)} = −(81/5)·γλ + Φ_{−γ q_O} with the second term in the
  ℚ(ζ₁₁₄)-span of the 146 quadruple functionals: **γλ lies in the
  ℚ(ζ₁₁₄)-span of the carried functionals together with Φ_{profile(c_O)}**,
  with quotient coordinate −81γ/5 ≠ 0.
- Functional side, for completeness: z_{γλ} := γ z_λ satisfies
  z_{γλ}·z_λ = 40γ/9 and induces exactly γλ on K (verified on test vectors:
  the three representative profiles, quadruple profiles, and z_λ itself).

## 4. Controls (all re-verified in-run, exact)

- Field: ζ₁₁₄ has exact order 114 in ℚ[x]/(Φ₁₁₄) (Φ₁₁₄ coefficients from
  SymPy 1.12 `cyclotomic_poly(114)`; ζ⁵⁷ = −1, ζ³⁸ satisfies ω² + ω + 1 = 0,
  ζ^d ≠ 1 for every proper divisor d of 114); γ² = −3; σ_u(γ) = χ₃(u)γ for
  all 36 units; Tr(γ) = 0; Tr(6) = 216; Tr(w_a) = 152 for each orbit
  representative (PHAM claim (2)'s trace, reproduced in this implementation).
- Profile model: z_λ ∈ K (S·z_λ = 0), z_λ·z_λ = λ(z_λ) = 40/9; λ kills all
  146 quadruple generator profiles; all 146 lie in K; the recorded
  signed_profile of each representative equals p(rep); each orbit's member
  set equals {u·rep : u ∈ U}; λ(p(u·a)) = 2χ₃(u) for all 108 (member, unit)
  pairs (PHAM claim (1)), histogram {+2: 54, −2: 54}; the g₀ eigenvalue
  identity ζ^{76u} − ζ^{38u} = −χ₃(u)γ holds for all 36 units.

## 5. Scope — what this does and does not discharge

- DISCHARGED: the γλ-span question of Amendment §5, in the profile model,
  over ℚ(ζ₁₁₄). The obstruction of the bridge construction is now matched
  from the other side: the one functional the assembled algebraic families
  could not induce is induced, over ℚ(ζ₁₁₄), by a Pham-marking class
  carried in profile form, with the explicit witness profile(c_O) and the
  exact quotient coefficient −81γ/5.
- NOT discharged: step 2 of the narrowed gap. profile(c_O) is the profile
  of a marked Betti class produced by the Pham construction on the affine
  Fermat variety; c_O is not an algebraic cycle on X, and no algebraic
  cycle with λ-nonzero profile is supplied. The seed criterion
  (Amendment §6) still asks for a named algebraic cycle Z with
  profile(Z)·z_λ ≠ 0. Leaf 92, R3.H2, and the Hodge root remain OPEN.
  Nothing here is a proof of any case of the Hodge conjecture; it is an
  exact finite computation in the profile model.

## 6. Receipts

- Script: `src/fermat114_pham_seed_test.py` (12,136 B, sha256
  `29a3120e4de46d886e5414f44338e901d27ee58c8db4be4351163b8dd753e6f5`),
  pure Python stdlib (fractions), exact arithmetic only.
- Inputs: extracted from `witnesses/fermat114-rank38-37.json` (λ, the
  Stickelberger matrix, the 146 quadruple generator profiles, the three
  exceptional orbits) and `witnesses/fermat114-bridge-construction-20261230.json`
  (z_λ); extraction sha256
  `81a6e994df0f3bd96659b224fc5aab8de418b6ad8d1580270af7c65cc3429d58`.
- Results: `results/fermat114-pham-seed-test-20261231.json`, sha256
  `f292c18ee3c249c8a13012b770ee594ef960d4dd0fd5610fca1c3009483eae5c` —
  byte-identical across three runs: prod3 (tbi-production-3), vm1, and the
  authoring workstation, all exit code 0. No part of the decisive
  computation ran on prod4.
