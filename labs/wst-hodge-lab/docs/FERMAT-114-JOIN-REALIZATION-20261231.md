# Fermat-114: the join-route realization test — Bhattacharjee's β carried in profile form (2026-12-31)

Author: Muse (construction lane), work_id `fermat114-join-realization-20261231`.
Status: EXACT COMPUTATION, cross-node verified (prod3 and vm1 byte-identical).
**Verdict: the join class detects the obstruction.** The profile of
Bhattacharjee's joined multiset β satisfies λ(profile(β)) = 2 ≠ 0, and in
each of the three γ certificates the descended profile identity reads

  profile(a) = s + profile(β),   with s ∈ Q4 and λ(s) = 0,

so profile(β) ≡ profile(a) (mod Q4) with ratio exactly 1 for every
exceptional representative a: at profile level the join construction
realizes the same obstruction component that the Pham witness c_O detects.
Against profile(c_O) itself the verdict is DIFFERENT as vectors (the
difference is recorded in full below), and EQUAL in the quotient K/Q4 up to
the named scalar γ/108 ∈ ℚ(ζ₁₁₄) (equivalently 1/36 against the rational
core V_O). Scope is stated plainly in §5: this is a profile-level
realization by the named construction; leaf 92 remains OPEN.

## 1. The question

The Pham seed test (`docs/FERMAT-114-PHAM-SEED-TEST-20261231.md`) showed
that the marked Betti class c_O = (g₀⁷⁶ − g₀³⁸) z_O has
profile(c_O) = −γ·V_O with V_O rational, V_O·z_λ = 72, so γλ lies in the
ℚ(ζ₁₁₄)-span of the carried functionals. But c_O is marked Betti data, not
an algebraic cycle. Leaf 92's step 2 asks for one algebraic cycle whose
profile is c_O, or a nonzero multiple or Galois conjugate with the same
z_λ-component. This run tests the JOIN route: the one algebraicity
construction in Bhattacharjee's paper (Zenodo DOI 10.5281/zenodo.23401546,
v1.8.0, UNREFEREED) that produces the class β on which the whole degree-114
argument rests.

## 2. Which algebraic cycle the join construction produces

From the paper's LaTeX source (sections/s3d_fermat114.tex), the chain is:

- `lem:twochars`: α₁ = (1,25,43,57,102) and α₂ = (39,63,68,80,92) are
  characters of the Fermat threefold X³₁₁₄, with ⟨tα₁⟩, ⟨tα₂⟩ ∈ {2,3} and
  ⟨tα₁⟩ + ⟨tα₂⟩ = 5 for every unit t (re-verified in-run for all 36 units).
  The ten entries form the balanced multiset β = {1,25,39,43,57,63,68,80,92,102},
  with ν₁₉([β]) = 1 (the only order-19 entry is 102) and no pair
  (both re-verified in-run).
- `cor:patterns` + `thm:uniruled`: M_{α₁} and M_{α₂} lie in the coniveau
  piece N¹H³(X³₁₁₄, ℚ), via the block patterns (P1)–(P3), whose finite
  content we verified exactly on Dec 30, 2026.
- `prop:joindivisor`(a): the (3,3) Hodge classes L_ℚ ⊆ M_{α₁}⊗M_{α₂} are
  pushforwards (ι×ι′)_* of algebraic (1,1)-classes on a product of surfaces
  D̃×D̃′ (via `lem:lift` and Lefschetz (1,1)), and Shioda's inductive
  structure with r = s = 4 carries them to the line
  V(α₁*α₂) = f(V(α₁)⊗V(α₂)), f = ψ_* j_* ϖ^*, on the Fermat eightfold
  X⁸₁₁₄. **The joined cycle is the character α₁*α₂, the juxtaposition,
  i.e. the multiset β itself, realized on X⁸₁₁₄.**
- `cor:B114`: B₁₁₄ = S₁₁₄ + ℤ[β], since 𝒬(114) = {57} is a singleton and
  ν₁₉ vanishes on S₁₁₄ but not on [β].
- `lem:transfer`: every balanced even multiset is algebraic. For the three
  exceptional sextuples the explicit witnesses are the γ certificates
  (`docs/BHATTACHARJEE-GAMMA-WITNESSES-20261230.json`): [a] = Σᵢ γᵢ gᵢ in
  R₁₁₄ over the 113 pairs, the 98 standard multisets, (57) and [β]. This
  run re-verified all three identities exactly in R₁₁₄. In each,
  γ_β = +1, and γ_(57) ∈ {−2, 0, 0} is even, so every (57)-term is a pair
  term (−2·(57) = −[pair{57,57}] ∈ D₁₁₄): each certificate has the clean
  transfer shape [a] ∈ D₁₁₄ + Σ_standards ℤ[σ] + ℤ[β].

## 3. The profile computation

The tree's signed-profile map extends to a homomorphism
prof: R₁₁₄ → ℤ⁵⁶, (y) ↦ fold(y), and it kills every pair and (57)
(verified in-run for all 113 pairs and for (57), whose fold is 0). Each γ
identity therefore descends to an exact profile identity. Writing
s = Σ_standards γ_σ prof(σ):

- profile(β) = e₁ − e₁₂ − e₂₂ + e₂₅ − e₃₄ + e₃₉ + e₄₃ − e₄₆ − e₅₁
  (coordinates 1..56; the entry 57 of β folds to 0, and
  profile(β) = profile(α₁) + profile(α₂) exactly).
- profile(β) ∈ K (S·profile(β) = 0), and **λ(profile(β)) = 2** — the same
  value λ takes on each exceptional representative. Hence
  profile(β) = (9/20)·z_λ + q_β with q_β ∈ Q4, q_β confirmed in the
  quadruple span by a direct exact solve (33 nonzero coefficients;
  q_β is recorded in full in the results JSON).
- All three descended identities profile(a) = s + profile(β) verify
  exactly. In each certificate **λ(s) = 0 and s ∈ Q4** (kernel criterion
  and direct span solve), so the β-term carries the entire λ-charge of
  each certificate: 2 = 0 + 2. Equivalently
  profile(β) − profile(a) = −s ∈ Q4 for all three representatives.
- Standards detail: every σ₂ and σ₃ standard profile has λ = 0. The five
  σ₁₉ profiles (20-multisets, not fourfold classes; their profiles are
  formal images) have λ ∈ {8, 4, 0, −4, −8} individually, but in each
  certificate's combination they cancel to λ(s) = 0.
- Galois conjugates: the 36 profiles prof(u·β) are distinct, all in K,
  with λ histogram {+2: 18, −2: 18} — every conjugate detects the
  obstruction direction up to sign.

## 4. Comparison against profile(c_O)

profile(c_O) was recomputed in-run over ℚ(ζ₁₁₄) and reproduces the Pham
receipts exactly: profile(c_O) = −γ·V_O componentwise,
profile(c_O)·z_λ = −72γ (power-basis coefficients 72 at ζ⁰, −144 at ζ¹⁹),
profile(c_O)·(γ z_λ) = 216; cross-checked field-by-field against
`results/fermat114-pham-seed-test-20261231.json`. One recorded sharpening:
**V_O is the same vector for all three orbits**,

  V_O = [8,2,0,−2,−8,0, 8,2,0,−2,−8,0, 8,2,0,−2,−8,0, 0,2,0,−2,−8,0,
         8,2,0,−2,−8,0, 8,2,0,−2,−8,0, 8,0,0,−2,−8,0, 8,2,0,−2,−8,0,
         8,2,0,−2,−8,0, 8,2],

so the comparison below is orbit-independent. As vectors:

- profile(β) ≠ V_O, and profile(β) is **not** a rational scalar multiple
  of V_O: the λ-values would force the scalar 2/72 = 1/36, and the
  full-vector test profile(β) = (1/36)·V_O fails. No Galois conjugate of
  profile(β) is a scalar multiple of V_O either (tested for all 36 units).
- The difference is recorded exactly:
  profile(β) − V_O = [−7,−2,0,2,8,0, −8,−2,0,2,8,−1, −8,−2,0,2,8,0,
  0,−2,0,1,8,0, −7,−2,0,2,8,0, −8,−2,0,1,8,0, −8,0,1,2,8,0, −7,−2,0,1,8,0,
  −8,−2,−1,2,8,0, −8,−2], with λ of the difference = −70.
- In the quotient K/Q4 ≅ ℚ the three vectors represent the same line with
  named coordinates: [profile(β)] = (9/20)[z_λ], [V_O] = (81/5)[z_λ],
  [profile(c_O)] = −(81γ/5)[z_λ] over ℚ(ζ₁₁₄). Hence
  profile(β) − (1/36)·V_O ∈ Q4 (verified), i.e.
  **[profile(β)] = (γ/108)·[profile(c_O)] in K/Q4 ⊗ ℚ(ζ₁₁₄)**.

In the task's trichotomy the verdict is: DIFFERENT as vectors, with the
difference vector recorded; EQUAL in K/Q4 up to the named scalar γ/108
(and up to the scalar 1, ratio exactly 1, against the exceptional classes'
own profiles). The join profile is not the Pham witness vector, but it is
a nonzero-λ profile carried by a class that is algebraic by an explicit
construction — which is what step 2 asks the seed to be.

## 5. Scope — what this does and does not discharge

- REALIZED, at profile level: the missing seed's obstruction component.
  The class [β] ∈ R₁₁₄ is algebraic by the join construction of §2
  (paper-level), and its profile is an explicit vector in K with
  λ = 2 ≠ 0, congruent modulo the assembled families' span Q4 to each
  exceptional fourfold class's own profile. The descended γ identities —
  the exact profile shadow of the paper's transfer — are verified in
  full, and in them the β-term is the sole carrier of the λ-charge.
- NOT discharged: profile(β) is the image of the eightfold class under
  the model's profile homomorphism, not a cycle on the fourfold, and no
  Betti-level realization map for X⁸₁₁₄ classes exists in the tree's
  data. The one step of the route that is not profile-computable from
  tree data is the Betti-level algebraicity of V(α₁*α₂) itself
  (prop:joindivisor(a), resting on thm:uniruled's Batyrev criterion,
  lem:lift, Lefschetz (1,1) and Shioda's inductive structure): typed
  CLASSICAL-INPUT — paper-level, verified at read-through level
  (`docs/BHATTACHARJEE-S9III-READTHROUGH-20261231.md`), its finite
  patterns (P1)–(P3) verified exactly, the paper UNREFEREED. Every
  quantity the tree's data does determine has been computed exactly.
  Leaf 92's formal discharge still requires the desk-side chain; leaf 92
  remains OPEN, and nothing here is a Hodge-conjecture proof.

## 6. Receipts

- Script: `src/fermat114_join_realization.py`,
  sha256 `1adfb031a5bc65b82d26ecc9d4250d4149bdc9fe0144b85dcace816f1e3d26b0`.
- Results: `results/fermat114-join-realization-20261231.json`,
  sha256 `0dfd4240631f9bdc64a004c6e6bec415ae0eaa345c93db515910303f689575cc`,
  byte-identical on prod3 (tbi-production-3) and vm1.
- Inputs (sha256 recorded in the results JSON): the rank-38/37 model
  output `witnesses/fermat114-rank38-37.json` (`000ce8ca…`), the bridge
  witness `witnesses/fermat114-bridge-construction-20261230.json`
  (`783d01b7…`), the γ certificates
  `docs/BHATTACHARJEE-GAMMA-WITNESSES-20261230.json` (`339f9ded…`), and
  the Pham results `results/fermat114-pham-seed-test-20261231.json`
  (`f292c18e…`). No decisive compute on prod4.
