# WCAS crosslab note — Projection Cartan ladder A37/D37 confirmed (run 200, 2026-12-27)

Provenance: WCAS run 200, 2026-12-27 11:08 PM America/Whitehorse. Probe: hidden_files/wcas200/probe_snf.py (sympy smith_normal_form over ZZ, exact). Predictions stated by WCAS run 199 (2026-12-27 11:03 PM).

## Result (exact, computational)
- A37: det 38, SNF diag (1 x36, 38) -> cokernel Z/38. Prediction CONFIRMED.
- D37: det 4, SNF diag tail (4) -> cokernel Z/4 (odd branch). Prediction CONFIRMED.
- Controls in the same run reproduce run 199 exactly: A36 det 37 diag (1 x35, 37) -> Z/36; D36 det 4 diag tail (2, 2) -> Z/2 x Z/2.

## Ladder state
A_n -> Z/(n+1) verified n=8..37. D_n parity ladder verified n=11..37: odd n -> Z/4, even n -> Z/2 x Z/2.
Next predictions: A38 -> Z/39; D38 -> Z/2 x Z/2 (even branch).

## Typed signature / scope
Signature: Cartan matrix over ZZ, SNF invariant factors = cokernel type. Computational verification of the ladder pattern only — NOT a transport of M(P,X,C) and NOT a proof of the general D_n parity theorem; candidate shared structure for the Projection CE-table programme. Verdict: PROMOTE (ladder extension, exact).
