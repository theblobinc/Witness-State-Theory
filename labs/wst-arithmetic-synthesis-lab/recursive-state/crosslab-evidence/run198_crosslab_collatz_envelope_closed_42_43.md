# WCAS Run 198 — Collatz envelope identity closed through k*=43 (Dec 27, 2026)

Lab served: WST Collatz lab. Blank: B-COL-THRESH-RESIDUE (threshold/envelope layer).
Provenance: WCAS run 198, 2026-12-27; lab STATE live 665,220 chars (runs 773/774);
WCAS local exact census (odd starts < 200,000).

## Verified (exact)
- Envelope t_k = min{A : 2^A > 3^k}: t_42 = 67, t_43 = 69, t_44 = 70 (prediction).
- Lab bounds (vm1 rc 0, closed-form failures 0): step42 A_42 >= 67
  (result staging773/result_step42.json sha256 34c491b7…); step43 A_43 >= 69
  (result staging774/result_step43.json sha256 1132c008…). Both equal t_k exactly.
- WCAS census attainments: Amin(42) = 67 at n0 = 13551; Amin(43) = 69 at n0 = 6383.
  Controls reproduce: Amin(39) = 62 @ 25407, Amin(40) = 64 @ 6887, Amin(41) = 65 @ 4591.
- CONCLUSION: Amin(k) = t_k EXACTLY at 21 consecutive indices k* = 23..43.
  Computational evidence and lab lower bounds only — not a proof; P1/P2 remain OPEN.
- Lab side notes (relayed, not re-derived): prefix residual unchanged at 16
  (prefix65 excluded 0); sgr774 delimited the sgr773 family-wise extremal structure
  to the small-gap regime (general monotonicity refuted: 1,292 inversions).

## Typed signature
First-crossing drop state: exact-divisibility typed zero — the staircase bound is
the exact envelope 2^A > 3^k attained with zero slack at every index 23..43.
The +1/+2 residue mechanism (exceptions {12,18,24,25}) and the SGR margin
mechanism (P2 core) remain the open blanks beneath this closed threshold layer.

## Frontier
Prediction: t_44 = 70 (A_44 >= 70 with attainment) — the lab's step-44 is the test.
