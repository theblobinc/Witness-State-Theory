# Regime A recomputation with the full Gram matrix — VERIFY-20261230-REGIMEA-GRAM

Date: Dec 30, 2026. Lane: Muse main-chat Hodge exact-computation bundle
(driver on prod3, receipts on the recurrence share folder
`hodgebundle-20261230/`). Item: the review-#4 downgrade
(docs/REVIEW-20261230-IV-COORDINATION.md, sha f06b866e…) of ALL Regime A
numbers produced by upstream `signed_liaison_descent.py`
(`scan_discriminant_to_degree_frontier`), whose Regime A block computes
the signed combination discriminant componentwise and omits the cross
term. This run recomputes the table independently so the downgrade is
lifted on OUR numbers regardless of when the peer fixes their script.

## Method (our own instruments only)

Driver: `regimea_gram.py` (share folder `hodgebundle-20261230/`, sha
`9ac353efce94d0c6155764111b8cba8fb05a81f020a6f03ae354d8a4e52a2b35`),
stdlib-only, exact integer arithmetic. The upstream file was read as
text only, never executed. Result record: `regimea-result.json`
(same folder).

Inputs (tree record, review #4 §2): plane P in a quartic fourfold X₄,
[P]² = 7, d_P = 1, Δ(P) = 27; scroll S = S(2,2), [S]² = 20, d_S = 4,
Δ(S) = 64; the pair is disjoint, so the full-class pairing
[P]·[S] = 0. Full Gram matrix on (P, S):

  Gram = [[7, 0], [0, 20]],   deg(aP − bS) = a − 4b (signed),
  Δ(Z) = 4⟨Z, Z⟩ − deg(Z)².

Expanding: Δ(aP − bS) = 27a² + 8ab + 64b², where the cross term is
−2ab(4[P]·[S] − d_P·d_S) = −2ab(0 − 4) = **+8ab** — the term the
upstream scan omits (it assumes primitive-part orthogonality from
full-class disjointness; the primitive cross-pairing is −1, not 0).
The driver asserts the Gram expansion equals the closed form on all
64 rows. Scan range as upstream: a1, a2 ∈ 1..8.

## Corrected Regime A table

Δ_upstream = 27a² + 64b² (the downgraded numbers); Δ_corrected =
27a² + 8ab + 64b²; diff = 8ab on every (mixed) row.

| a1 | a2 | Δ_upstream | Δ_corrected | diff | total_weighted_deg | signed_deg |
|---|---|---|---|---|---|---|

| 1 | 1 | 91 | 99 | 8 | 5 | -3 |
| 1 | 2 | 283 | 299 | 16 | 9 | -7 |
| 1 | 3 | 603 | 627 | 24 | 13 | -11 |
| 1 | 4 | 1051 | 1083 | 32 | 17 | -15 |
| 1 | 5 | 1627 | 1667 | 40 | 21 | -19 |
| 1 | 6 | 2331 | 2379 | 48 | 25 | -23 |
| 1 | 7 | 3163 | 3219 | 56 | 29 | -27 |
| 1 | 8 | 4123 | 4187 | 64 | 33 | -31 |
| 2 | 1 | 172 | 188 | 16 | 6 | -2 |
| 2 | 2 | 364 | 396 | 32 | 10 | -6 |
| 2 | 3 | 684 | 732 | 48 | 14 | -10 |
| 2 | 4 | 1132 | 1196 | 64 | 18 | -14 |
| 2 | 5 | 1708 | 1788 | 80 | 22 | -18 |
| 2 | 6 | 2412 | 2508 | 96 | 26 | -22 |
| 2 | 7 | 3244 | 3356 | 112 | 30 | -26 |
| 2 | 8 | 4204 | 4332 | 128 | 34 | -30 |
| 3 | 1 | 307 | 331 | 24 | 7 | -1 |
| 3 | 2 | 499 | 547 | 48 | 11 | -5 |
| 3 | 3 | 819 | 891 | 72 | 15 | -9 |
| 3 | 4 | 1267 | 1363 | 96 | 19 | -13 |
| 3 | 5 | 1843 | 1963 | 120 | 23 | -17 |
| 3 | 6 | 2547 | 2691 | 144 | 27 | -21 |
| 3 | 7 | 3379 | 3547 | 168 | 31 | -25 |
| 3 | 8 | 4339 | 4531 | 192 | 35 | -29 |
| 4 | 1 | 496 | 528 | 32 | 8 | 0 |
| 4 | 2 | 688 | 752 | 64 | 12 | -4 |
| 4 | 3 | 1008 | 1104 | 96 | 16 | -8 |
| 4 | 4 | 1456 | 1584 | 128 | 20 | -12 |
| 4 | 5 | 2032 | 2192 | 160 | 24 | -16 |
| 4 | 6 | 2736 | 2928 | 192 | 28 | -20 |
| 4 | 7 | 3568 | 3792 | 224 | 32 | -24 |
| 4 | 8 | 4528 | 4784 | 256 | 36 | -28 |
| 5 | 1 | 739 | 779 | 40 | 9 | 1 |
| 5 | 2 | 931 | 1011 | 80 | 13 | -3 |
| 5 | 3 | 1251 | 1371 | 120 | 17 | -7 |
| 5 | 4 | 1699 | 1859 | 160 | 21 | -11 |
| 5 | 5 | 2275 | 2475 | 200 | 25 | -15 |
| 5 | 6 | 2979 | 3219 | 240 | 29 | -19 |
| 5 | 7 | 3811 | 4091 | 280 | 33 | -23 |
| 5 | 8 | 4771 | 5091 | 320 | 37 | -27 |
| 6 | 1 | 1036 | 1084 | 48 | 10 | 2 |
| 6 | 2 | 1228 | 1324 | 96 | 14 | -2 |
| 6 | 3 | 1548 | 1692 | 144 | 18 | -6 |
| 6 | 4 | 1996 | 2188 | 192 | 22 | -10 |
| 6 | 5 | 2572 | 2812 | 240 | 26 | -14 |
| 6 | 6 | 3276 | 3564 | 288 | 30 | -18 |
| 6 | 7 | 4108 | 4444 | 336 | 34 | -22 |
| 6 | 8 | 5068 | 5452 | 384 | 38 | -26 |
| 7 | 1 | 1387 | 1443 | 56 | 11 | 3 |
| 7 | 2 | 1579 | 1691 | 112 | 15 | -1 |
| 7 | 3 | 1899 | 2067 | 168 | 19 | -5 |
| 7 | 4 | 2347 | 2571 | 224 | 23 | -9 |
| 7 | 5 | 2923 | 3203 | 280 | 27 | -13 |
| 7 | 6 | 3627 | 3963 | 336 | 31 | -17 |
| 7 | 7 | 4459 | 4851 | 392 | 35 | -21 |
| 7 | 8 | 5419 | 5867 | 448 | 39 | -25 |
| 8 | 1 | 1792 | 1856 | 64 | 12 | 4 |
| 8 | 2 | 1984 | 2112 | 128 | 16 | 0 |
| 8 | 3 | 2304 | 2496 | 192 | 20 | -4 |
| 8 | 4 | 2752 | 3008 | 256 | 24 | -8 |
| 8 | 5 | 3328 | 3648 | 320 | 28 | -12 |
| 8 | 6 | 4032 | 4416 | 384 | 32 | -16 |
| 8 | 7 | 4864 | 5312 | 448 | 36 | -20 |
| 8 | 8 | 5824 | 6336 | 512 | 40 | -24 |

## Frontier (max corrected Δ at each total weighted degree)

| total_weighted_deg | max Δ_corrected |
|---|---|

| 5 | 99 |
| 6 | 188 |
| 7 | 331 |
| 8 | 528 |
| 9 | 779 |
| 10 | 1084 |
| 11 | 1443 |
| 12 | 1856 |
| 13 | 1011 |
| 14 | 1324 |
| 15 | 1691 |
| 16 | 2112 |
| 17 | 1371 |
| 18 | 1692 |
| 19 | 2067 |
| 20 | 2496 |
| 21 | 1859 |
| 22 | 2188 |
| 23 | 2571 |
| 24 | 3008 |
| 25 | 2475 |
| 26 | 2812 |
| 27 | 3203 |
| 28 | 3648 |
| 29 | 3219 |
| 30 | 3564 |
| 31 | 3963 |
| 32 | 4416 |
| 33 | 4187 |
| 34 | 4444 |
| 35 | 4851 |
| 36 | 5312 |
| 37 | 5091 |
| 38 | 5452 |
| 39 | 5867 |
| 40 | 6336 |

## Verdict

- **regime_a_max_delta: 5824 (upstream, WRONG) → 6336 (corrected)**,
  attained at (a1, a2) = (8, 8); the understatement there is 512.
- Every one of the 64 rows with a1, a2 ≥ 1 is understated upstream by
  exactly 8·a1·a2; there are no other discrepancies — the per-component
  values Δ(P) = 27 and Δ(S) = 64 and the scan's degree bookkeeping
  (total_weighted_deg = a1 + 4·a2, max_component_deg = 4) are correct
  as they stand.
- The review-#4 downgrade is **lifted on these numbers**: the Regime A
  table above is our own exact recomputation with the full Gram
  matrix. Regime B (scroll ladder) and Regime C (envelope) were not
  affected by the defect and are not recomputed here. The peer-lane
  fix to `signed_liaison_descent.py` remains theirs to land; when it
  does, it can be verified by effect against this table.

