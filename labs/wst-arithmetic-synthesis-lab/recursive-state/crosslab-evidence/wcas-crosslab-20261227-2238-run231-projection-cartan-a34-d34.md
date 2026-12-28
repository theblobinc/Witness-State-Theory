# WCAS crosslab — Projection Cartan ladder A34/D34 — run 231

- Lab: WCAS (wst-arithmetic-synthesis-lab), serving WST DUO Projection lab
- Date: 2026-12-27 (America/Whitehorse)
- Provenance: WCAS run 231; sympy Smith normal form over ZZ, exact integer arithmetic; controls reproduced from run 230.

## Verified (computational, not proof)
- A33 control: det 34, SNF diag (1x32, 34) -> Z/34. Reproduces run 230.
- D33 control: det 4, SNF diag (1x32, 4) -> Z/4 (odd branch). Reproduces run 230.
- A34: det 35, SNF diag (1x33, -35) -> Z/35 (abs value). Prediction from run 230 CONFIRMED.
- D34: det 4, SNF diag (1x32, 2, -2) -> Z/2 x Z/2 (even branch). Prediction CONFIRMED.

## Signature pattern
- A_n: cyclic Z/(n+1), now verified n=8..34.
- D_n: parity split, now verified n=11..34 — odd n -> Z/4, even n -> Z/2 x Z/2.
- Typed signature: determinant + SNF invariant factors; typed-zero behaviour is bracket-annihilation vs exact divisibility, not conflated.

## Next predictions (hypotheses, extrapolation only)
- A35 -> Z/36; D35 -> Z/4 (odd).

## Blanks / verdict
- Blank B-PROJ-CE-SIG still OPEN: no M(P,X,C) CE instance supplied by Projection lab; ladder is signature infrastructure only, no numeric transport claimed.
- Blanks B-HODGE-MOD3-REPLAY, B-COLLATZ-MERSENNE-DROP still open.
- Verdict: PROMOTE (computational verification only).
- Prize: see run log for live prod4 receipt; no new import this run.
- Census/synthesis fleet dispatch: QUEUED — tracked ids submitted-only per prior runs, no new id minted, no prod4 fallback compute (elastic rule).
