# Fermat-114: carrier-certificate classes vs the obstruction vector z_λ — the carrier-route seed test (Dec 31, 2026)

- work_id: `fermat114-carrier-seed-20261231`
- Lane: Muse (tbi), carrier-route seed test, Dec 31, 2026 (America/Whitehorse)
- Question (leaf 92, γλ-span question, obligation-spec amendment §5): the amendment names the carrier-certificate classes as one of the candidate families for the still-open profile-model span question — exhibit one carried class profile z′ with z′·z_λ ≠ 0, "a single exact pairing test against z_λ decides any one candidate." This run performs that test for the carrier family.

## Verdict

**The carrier data DOES determine profiles in the tree's signed-profile model, and the pairing test returns non-zero — the seed exists at profile level.** Every admissible ℓ=19 standard element s₁₉(a) (all 72 pairs) has profile in K with pairing z′·z_λ ∈ {+8, +4, −4, −8} — none is zero. The carrier sum β also pairs non-trivially: β·z_λ = +2. The ℓ=2 and ℓ=3 standard elements (128 pairs) all pair to zero.

**Carried-status scoping (the conditional part, stated exactly).** The pairing computation is exact and complete; what it does not by itself settle is whether these profiles count as *carried* in the amendment's sense. That status rests on inputs this run did not verify:

1. For the standard elements s_ℓ(a): their algebraicity is MMRV's Proposition 3.7 — recorded in the carrier adjudication (item V2) as cited literature input, not recomputed by us. The source (MMRV, arXiv:2609.27301) is unrefereed; our Kang adjudication found its Theorem 1.1 inherits the Kang gap through its Proposition 4.3 for ξ₃₅, ξ₅₅, ξ₅₇ — Proposition 3.7 is a different statement and was not flagged as Kang-dependent, but it is unverified by us. **The γλ-span question is therefore answered affirmatively for the carrier family conditional on MMRV Proposition 3.7.**
2. For β: β's algebraicity is the weaker link — it is paper 117's uniruledness criterion applied to the point-level configuration whose per-factor balance and freeness are NOT reconstructible from published data (carrier adjudication item V6; the supplement `tmp/pq/certTc_R3.json` was never published fetchably). β is therefore NOT the seed of record; the s₁₉(a) elements are.

Nothing here produces an algebraic cycle, and nothing discharges leaf 92 step 2 (realize one λ-nonzero profile by an algebraic surface cycle / proper-support H₄ class), R3.H2, or the root. All remain OPEN.

## Inputs (tree records, sha-verified)

- `docs/FERMAT-114-CARRIER-CERTIFICATE-ADJUDICATION-20261230.md` — the carrier reconstruction: Λ = span of admissible s_ℓ(a), ℓ ∈ {2,3,19} (200 generators, rank 38, Hermite determinant 4 in saturation); r_k − β ∈ Λ for the three orbit representatives.
- `witnesses/fermat114-rank38-37.json` (sha256 `000ce8ca…`) — the model's λ and the 108 exceptional characters.
- `witnesses/fermat114-bridge-construction-20261230.json` (sha256 `783d01b7…`) — z_λ in full; z_λ·z_λ = 40/9.
- `src/fermat114_rank38_37.py` — the profile machinery (signed profile, Stickelberger matrix S, K = ker S of dimension 38).
- Carrier lane's machine receipts on the recurrence share: `fermat114-carrier-verify-20261230.json` (sha256 `329b22a7…`), including its stored HNF relations.

## Method

Exact integer/rational arithmetic (Python standard library, `fractions`), script `src/fermat114_carrier_seed_test.py` (sha256 `4479c0e6…`), run on prod3 and on vm1 by the carrier pattern; the two output files are byte-identical (25,593 B, sha256 `32c14896…`, landed as `results/fermat114-carrier-seed-test-20261231.json`). No computation ran on prod4.

Profiles: the carrier adjudication's character work is done in R₁₁₄/D₁₁₄, free abelian on e₁,…,e₅₆ with e_{−a} = −e_a and e₅₇ = 0 — and a sextuple's coordinate vector in that quotient is exactly its signed profile in the tree's model. The profile of a formal sum (a standard element, or β) is the sum of the coordinate vectors of its symbols, using the tree script's own `profile` convention. Standard elements and admissibility are paper 184's, as recorded in the adjudication: s_ℓ(a) = Σ_{j<ℓ} e_{a+114j/ℓ} + e_{−ℓa}; admissible iff, writing a = i·g with g = gcd(a,114) and e = 114/g: ℓ | e, ℓ ∤ i, e/ℓ ≥ 3. β = χ₁+χ₂+χ₃+χ₄ for the Hodge four-tensor characters χ₁=(5,1,108), χ₂=(25,57,32), χ₃=(39,109,80), χ₄=(43,82,103) (adjudication item V1); ρ = (23,41,64,66,71,77) is MMRV's representative.

Convention validation (the profile identification is checked, not assumed):
- Theorem B of paper 184 holds as an exact vector identity in ℤ⁵⁶: profile(β) − profile(ρ) equals the recorded fifteen-term combination of standard elements (coefficients +1,+1,+1,+2,+1,−1,−1,−1 for the s₂ terms; +1,−1,+1,+1,−1,+1 for the s₃ terms; +1 for s₁₉(2)).
- The carrier lane's four stored HNF relations re-verify term-by-term in profile coordinates: β − ρ (62 terms), r₀ − β (63 terms), r₁ − β (59 terms), r₂ − β (59 terms) — all exact.
- Controls: the three orbit representatives have λ = pairing = +2, as recorded; z_λ·z_λ = 40/9 reproduced; generator counts reproduce the adjudication exactly (200 admissible pairs for ℓ ∈ {2,3,19}; 272 for all ℓ; 96 distinct elements among the 200).

## Results (all exact; pairings over ℚ, values in ℤ)

- β profile: e₁ − e₆ − e₁₁ + e₂₅ − e₃₄ + e₃₉ + e₄₃. β ∈ K; λ(β) = β·z_λ = **+2**.
- ρ ∈ K; λ(ρ) = ρ·z_λ = −2 (ρ is an exceptional-orbit member on the −2 side; consistent).
- Every carrier class tested lies in K: β, ρ, and all 200 standard-element pairs.
- s₂(a) (56 admissible pairs): pairing 0 for every a.
- s₃(a) (72 admissible pairs): pairing 0 for every a.
- s₁₉(a) (72 admissible pairs): pairing **non-zero for every a** — +8 for 18 values of a, +4 for 18, −4 for 18, −8 for 18. Examples: s₁₉(1) ↦ +8; s₁₉(2) ↦ +4; s₁₉(4) ↦ −4; s₁₉(5) ↦ −8. (Full per-pair table in the results JSON.)

So the exceptional direction is detected exclusively by the ℓ=19 standard elements — the prime 19 being the one with 114 = 2·3·19 and ξ₅₇ supported on the 19-part (57 = 3·19) — while the ℓ=2 and ℓ=3 elements, like the quadruple family before them, annihilate z_λ. Since r_k − β ∈ Λ and β − ρ ∈ Λ with the relations now verified in profile coordinates, the representatives' pairings (+2) are consistent with β's (+2) plus the standard-element combination the relations use.

## The seed, recorded

Seed candidates of record: the profiles of the admissible s₁₉(a), any single one of which satisfies z′·z_λ ≠ 0 over ℚ — first example s₁₉(1), pairing +8. Conditional on MMRV Proposition 3.7 (standard elements are algebraic), any one of them is a carried profile answering the γλ-span question affirmatively for the carrier family. If Proposition 3.7 is not admitted, the carrier route's status is: profiles determined, pairings non-zero, carried status resting on exactly that one cited proposition for the standard elements (and, for β, additionally on the unpublished point-level supplement). No datum was fabricated; the unpublished supplement is not needed for anything computed here — it gates only β's algebraicity, not the profiles or the pairings.

## Standing state

Leaf 92 step 1 stands discharged at the Betti level in the γλ form (Pham adjudication, per the amendment); this run answers the adjacent profile-model γλ-span question for the carrier family, conditionally as scoped above. Step 2 (algebraic realization of one λ-nonzero profile) remains OPEN, as do R3.H2 and the root. Computational evidence in the profile model; not a proof of any geometric statement.
