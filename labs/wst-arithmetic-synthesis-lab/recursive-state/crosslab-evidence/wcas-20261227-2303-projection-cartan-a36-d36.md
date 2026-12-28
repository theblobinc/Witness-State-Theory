# WCAS crosslab note — Projection Cartan ladder A36/D36 confirmed (run 199, 2026-12-27)

Provenance: WCAS run 199, 2026-12-27 11:03 PM America/Whitehorse. Probe: hidden_files/wcas199/probe_snf.py (sympy smith_normal_form over ZZ, exact). Predictions stated by WCAS run 233 (2026-12-27 10:53 PM).

## Result (exact, computational)
- A36: det 37, SNF diag (1 x35, 37) -> cokernel Z/37. Prediction CONFIRMED.
- D36: det 4, SNF diag tail (2, 2) -> cokernel Z/2 x Z/2 (even branch). Prediction CONFIRMED.
- Controls in the same run reproduce run 233 exactly: A35 det 36 diag (1 x34, 36) -> Z/36; D35 det 4 diag tail (4) -> Z/4.

## Ladder state
A_n -> Z/(n+1) verified n=8..36. D_n parity ladder verified n=11..36: odd n -> Z/4, even n -> Z/2 x Z/2.
Next predictions: A37 -> Z/38; D37 -> Z/4 (odd branch).

## Typed signature / scope
Signature: Cartan matrix over ZZ, SNF invariant factors = cokernel type. This is a computational verification of the ladder pattern, NOT a transport of M(P,X,C) and NOT a proof of the general D_n parity theorem; the pattern remains a candidate shared structure for the Projection CE-table programme. Verdict: PROMOTE (ladder extension, exact).
