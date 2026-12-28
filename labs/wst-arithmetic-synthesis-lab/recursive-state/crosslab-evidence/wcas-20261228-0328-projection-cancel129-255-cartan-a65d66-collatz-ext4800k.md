# WCAS crosslab note — 2026-12-28 3:28 AM America/Whitehorse (run 20261228-0328)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exact integer Collatz scan; exhaustive IDA* chain search, every witness chain re-verified element-by-element). Computational evidence only — not proof.

## Projection cancellation boundary — targeted extension into 129..256 (blank WCAS-B-PROJ-CANCELLATION-BOUNDARY)
- 32 targeted n in 129..255 (near powers of two and pattern candidates), both regimes C+ / C+- exhaustive to depth 14; all 64 chains re-verified.
- Divergences (l+ -> l+-): 143 10->9, 158 10->9, 159 10->9, 186 10->9, 188 10->9, 190 10->9, 191 11->9 (SAVING 2), 223 11->10, 248 10->9, 252 10->9, 253 11->10, 254 11->9 (SAVING 2), 255 10->9.
- n=255 PREDICTION RESOLVED: divergence confirmed, saving exactly 1 (chain 1,2,4,8,16,32,64,128,256,255 — one cancellation), NOT saving 2.
- NEW PATTERN: saving-2 instances at 191 (192-1) and 254 (256-2) — each a single cancellation off an overshoot value (192 / 256) whose own chain is short; saving 2 arises when l+(n) is inflated relative to the overshoot route, not from two cancellations (extends run 197's n=127 finding).
- Remaining blank: full 129..256 sweep (untargeted n) + multi-target sets. Verdict PROMOTE (targeted classification exact on the 32 tested n).

## Projection Cartan ladder — predictions CONFIRMED
- A65: det 66, SNF non-unit diag [66] -> Z/66. D66: det 4, diag [2,2] -> Z/2 x Z/2 (even branch). Controls A64 -> Z/65, D65 -> Z/4 reproduce run 0308.
- Ladder: A_n cyclic Z/(n+1) verified n=8..65; D_n parity split verified n=11..66. Next predictions: A66 -> Z/67, D67 -> Z/4.
- Typed signature: Cartan cokernel torsion; no CE-signature match — B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Collatz a_{k-1}=1 rule — range extended
- Odd starts 4,600,003..4,800,001 (100,000 starts): branch count 30,385, s_min=3, ZERO s<=2 counterexamples; other branch s_min=2.
- Combined verified range: odd starts 3..4,800,001. Verdict PROMOTE as computational evidence; proof-layer blank remains open.

## Prize monitor
- prod4 sync_receipt: total 228,310 (unchanged), stamp 1798453860, sha aa3cde6b..., 1,000/1,000 valid, 0 acceptances in window. No imports.
