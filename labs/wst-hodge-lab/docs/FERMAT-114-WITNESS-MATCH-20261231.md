# Fermat-114: the witness-match check — is c_O a multiple of MMRV's length-6 representative of ξ₅₇ in B₁₁₄/(D₁₁₄ + S₁₁₄)?

- work_id: `fermat114-witness-match-20261231`
- Date: Dec 31, 2026 (America/Whitehorse)
- Question: item 2 of `docs/FERMAT-114-SHIODA-IDENTIFICATION-20261231.md` — the one finite check the identification lane named but had not run. Our witness is the Pham-marking class c_O = (g₀⁷⁶ − g₀³⁸) z_O per exceptional orbit O (`docs/FERMAT-114-PHAM-SEED-TEST-20261231.md`). The literature side is MMRV's length-6 representative of ξ₅₇ at degree 114.

## Verdict

**MATCH.** For every one of the three exceptional orbits O,

  profile(c_O) − 36γ · profile(ρ) = −γ · W ∈ Q4 ⊗ ℚ(ζ₁₁₄) = (D₁₁₄ + S₁₁₄) ⊗ ℚ(ζ₁₁₄),

where ρ = (23,41,64,66,71,77) is MMRV's representative of ξ₅₇ (record of §1), γ = ζ₁₁₄³⁸ − ζ₁₁₄⁷⁶ = 2ζ₁₁₄¹⁹ − 1 (γ² = −3), the scalar is μ = 36γ = −36 + 72ζ₁₁₄¹⁹ ≠ 0, and W is one explicit integer vector (§3), the same for all three orbits, certified as a quadruple-span element by an explicit rational expression in the recorded generator basis (§3). Hence [c_O] = 36γ · [ρ] in B₁₁₄/(D₁₁₄ + S₁₁₄) over ℚ(ζ₁₁₄), for each orbit O. The same scalar μ works for every Galois conjugate: σ_w(c_O) − 36γ · profile(w·ρ) ∈ Q4 ⊗ ℚ(ζ₁₁₄) for all 36 units w and all three orbits (verified individually, §4).

**Scope.** This MATCH identifies our witness with the literature's representative at the level of characters. It does **not** prove algebraicity of either class: the algebraicity of the length-6 representative is MMRV's Proposition 4.3, whose printed proof rests on Kang's gapped Corollary 3.2 (identification report §3, item 3). Leaf 92's remaining premise is unchanged and OPEN; nothing here discharges leaf 92, R3.H2, or the root.

## 1. The representative of record

ρ = (23,41,64,66,71,77), recorded verbatim in `docs/FERMAT-114-CARRIER-CERTIFICATE-ADJUDICATION-20261230.md`, item V2: "ρ = (23,41,64,66,71,77) is MMRV's representative of ξ₅₇" (paper 184, Theorem B; the identity β − ρ ≡ (fifteen standard elements) mod D₁₁₄ was verified exactly there). The carrier seed test's results JSON records the same class's summary values (λ = −2, in K, pairing with z_λ = −2), all reproduced in this run. ρ has length 6 (all six entries nonzero mod 114), matching MMRV's Table 4 length for ξ₅₇ at d = 114. In this run: ρ is a member of the complete census of 43,677 Hodge sextuples at degree 114; ρ ∈ K; λ(profile(ρ)) = −2; profile(ρ) = e₂₃ + e₄₁ − e₃₇ − e₄₃ − e₄₈ − e₅₀ in the signed-profile coordinates; and ρ lies in the **first** exceptional orbit, the orbit of the representative (1,7,78,79,86,91).

## 2. The quotient, computed in the signed-profile model

Definitions as recorded in the identification report: B₁₁₄ is the span of the Hodge characters (sextuples); D₁₁₄ is the span of the linear (Ran/Shioda — decomposable) characters; S₁₁₄ is the span of the standard (Aoki) characters. In the tree's signed-profile model (`src/fermat114_rank38_37.py`, definitions used verbatim), B₁₁₄ maps to the sextuple span K (dimension 38 over ℚ). This run computed the D and S spans directly from the complete census:

- Decomposable sextuples (the tree's census definition, `docs/FERMAT-114-Q10-ZLAMBDA-TEST-20261230.md` §2: a proper nonempty sub-multiset of residues summing to 114 or 228 — the support condition for product/join images): **40,941** words (Q10's count reproduced exactly). Their profiles span rank **37**.
- Standard sextuples (Aoki lifts: gcd of the six entries and 114 exceeds 1): **6,627** words; their profiles span rank 19.
- Every decomposable and every standard profile lies in K and is killed by λ (λ = 0), i.e. lies in Q4 = K ∩ ker λ.
- Conversely, each of the 146 recorded quadruple first-difference generator profiles is itself the profile of a decomposable sextuple: padding the generator's 4-word with the pair (1,113) (profile contribution zero) gives a Hodge sextuple of the census which is decomposable by the sub-multiset criterion and has the same profile. All 146 paddings verified individually.

Hence span(D₁₁₄ + S₁₁₄) = Q4 exactly (rank 37), and B₁₁₄/(D₁₁₄ + S₁₁₄) is the recorded one-dimensional rational quotient, detected by λ. Robustness: with the stricter block-Hodge definition of decomposable (a split into Hodge blocks of even length: a (1,113)-type pair plus a Hodge 4-word, or three pairs each summing to 114), the count is 40,831 words and span(D + S) is still rank 37 = Q4. The verdict does not depend on which of the two recorded decomposability notions is used. (The carrier family's standard *elements* s_ℓ(a) of paper 184 are curve-level elements of R₁₁₄, not fourfold sextuples; they are not part of S₁₁₄ and play no role here.)

## 3. The match, with certificates

For each orbit representative a, profile(c_O) was computed over ℚ(ζ₁₁₄) directly from the Pham definition, profile(c_O) = Σ_{u ∈ U} (ζ⁷⁶ᵘ − ζ³⁸ᵘ) p(u·a), in the power basis of ℚ[x]/(Φ₁₁₄) (Φ₁₁₄ computed by Möbius recursion; controls: ζ has exact order 114, γ = ζ³⁸ − ζ⁷⁶ = 2ζ¹⁹ − 1, γ² = −3). The Pham identity profile(c_O) = −γ·V_O, with V_O = Σ_u χ₃(u) p(u·a) the χ₃-signed orbit sum, was re-verified over the field, as were λ(profile(c_O)) = −72γ and profile(c_O) ∈ K ⊗ ℚ(ζ₁₁₄).

The scalar is forced by the quotient coordinate: μ = λ(profile(c_O)) / λ(profile(ρ)) = (−72γ)/(−2) = 36γ. The difference is

  profile(c_O) − 36γ · profile(ρ) = −γ · W,   W = V_O + 36 · profile(ρ),

and W is the same integer vector for all three orbits (so V_O itself is orbit-independent — the χ₃-signed orbit sum does not depend on which of the three exceptional orbits is chosen):

  W = (8, 2, 0, −2, −8, 0, 8, 2, 0, −2, −8, 0, 8, 2, 0, −2, −8, 0, 0, 2, 0, −2, 28, 0, 8, 2, 0, −2, −8, 0, 8, 2, 0, −2, −8, 0, −28, 0, 0, −2, 28, 0, −28, 2, 0, −2, −8, −36, 8, −34, 0, −2, −8, 0, 8, 2).

W ∈ K and λ(W) = 72 + 36·(−2) = 0, so W ∈ Q4 by the dimension identity; and the membership is certified directly, not by dimension alone: W is the following combination of the 37 quadruple first-difference generators selected by the rank witness's recorded minor (`quadruple_minor.row_indices` of `witnesses/fermat114-rank38-37.json`), with coefficients

  (10, −20, −12, 14, 2, −6, −4, −16, 0, 0, 18, −2, −8, 0, 22, −6, −2, 0, 8, 0, 12, −28, −20, 12, 2, 2, 0, −20, 16, 28, 2, −22, 18, −8, 18, 8, 0),

verified by exact multiplication on all 56 coordinates (in the results JSON, per orbit). Since −γ ≠ 0 and Q4 is a rational subspace, −γ·W ∈ Q4 ⊗ ℚ(ζ₁₁₄), which is the claim. Note the contrast that makes the γ-twist essential: the rational orbit sum z_O itself lies in Q4 (λ(z_O) = 0 by the 54/54 χ₃ split), so only the twisted class c_O detects the quotient, and it detects exactly the representative's direction.

## 4. Galois conjugates

For every unit w ∈ (ℤ/114)× and every orbit O, the conjugate comparison was checked over ℚ(ζ₁₁₄): σ_w(profile(c_O)) − 36γ · profile(w·ρ) lies in K ⊗ ℚ(ζ₁₁₄) and is killed by λ, hence lies in Q4 ⊗ ℚ(ζ₁₁₄). The scalar is the *same* μ = 36γ for all 108 (orbit, unit) pairs: λ(σ_w c_O) = σ_w(−72γ) = −72χ₃(w)γ and λ(w·ρ) = −2χ₃(w) (the rule λ(p(u·b)) = χ₃(u)·λ(p(b)) was verified for all 108 exceptional characters and all 36 units in-run), so the χ₃(w) factors cancel in the ratio. Orbit correspondence: ρ belongs to orbit 1 (representative (1,7,78,79,86,91)); each c_O, and each of its Galois conjugates, is 36γ times the class of ρ resp. of the corresponding conjugate w·ρ.

## 5. Controls (all exact, all re-verified in-run)

- Census: 43,677 distinct Hodge sextuple multisets, every one Hodge by the age test; exceptional set = exactly the 108 recorded witness members; λ histogram {+2: 54, −2: 54}.
- Spans: sextuple profiles rank 38 (= dim K); quadruple generator profiles rank 37; D + S rank 37; D alone rank 37; block-Hodge D + S rank 37; S alone rank 19.
- Field: Φ₁₁₄ of degree 36; ζ⁵⁷ = −1; ζ¹¹⁴ = 1; γ = 2ζ¹⁹ − 1; γ² = −3; μ = 36γ ≠ 0.
- ρ: in census, in K, λ = −2, ρ·z_λ = −2 (z_λ from `witnesses/fermat114-bridge-construction-20261230.json`), length 6, orbit matched to representative (1,7,78,79,86,91).
- Per orbit: profile(c_O) = −γ·V_O over the field; λ(profile(c_O)) = −72γ; W ∈ K; λ(W) = 0; certificate identity exact on all 56 coordinates; field difference equals −γ·W.

## 6. Receipts

- Script: `src/fermat114_witness_match.py` (sha256 `f1dad7acd3e56cd5fc13dcf3b0fafe4ba120b1996a731a87d1a016a9db821849`), pure Python standard library, exact arithmetic only. No part of the computation ran on prod4; input files were staged to the recurrence share (sha-verified against the tree records) and read from there.
- Runs: prod3 (host `tbi-production-3`, detached PID 1903423) and vm1 (detached PID 343840), in parallel; outputs **byte-identical**: `results/fermat114-witness-match-20261231.json`, sha256 `837a9cbf395d567a9543c1c3f7dc2fbe3e8af9787d1c50e99b7d2ba0af03f9c1`. (A first run under script sha `4c6ee597…` returned the same MATCH with byte-identical outputs, sha `e9e3d6e9a…`; it differed only in one mis-specified cross-check field, which read the carrier JSON's ρ summary as if it were the tuple. The rerun checks the summary values and the adjudication-doc tuple separately; the mathematical content is unchanged.)
- Inputs (tree records, sha-verified at staging): `witnesses/fermat114-rank38-37.json` (`000ce8ca…`), `witnesses/fermat114-bridge-construction-20261230.json` (`783d01b7…`), `results/fermat114-pham-seed-test-20261231.json` (`f292c18e…`), `results/fermat114-carrier-seed-test-20261231.json` (`32c14896…`), `docs/FERMAT-114-CARRIER-CERTIFICATE-ADJUDICATION-20261230.md`.
