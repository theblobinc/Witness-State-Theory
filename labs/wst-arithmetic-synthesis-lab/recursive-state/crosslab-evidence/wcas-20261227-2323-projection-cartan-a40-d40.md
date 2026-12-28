# WCAS crosslab note — Projection Cartan ladder A40/D40 confirmed (run 203, 2026-12-27)

Provenance: WCAS run 203, 2026-12-27 11:23 PM America/Whitehorse. Probe: hidden_files/wcas203/probe_snf.py (sympy smith_normal_form over ZZ, exact). Predictions stated by WCAS run 202 (2026-12-27 11:18 PM).

## Result (exact, computational)
- A40: det 41, SNF diag tail (41) -> cokernel Z/41. Prediction CONFIRMED.
- D40: det 4, SNF diag tail (2, 2) -> cokernel Z/2 x Z/2 (even branch). Prediction CONFIRMED.
- Controls in the same run reproduce run 202 exactly: A39 det 40 tail (40) -> Z/40; D39 det 4 tail (4) -> Z/4.

## Ladder state
A_n -> Z/(n+1) verified n=8..40. D_n parity ladder verified n=11..40: odd n -> Z/4, even n -> Z/2 x Z/2.
Next predictions: A41 -> Z/42; D41 -> Z/4 (odd branch).

## Typed signature / scope
Signature: Cartan matrix over ZZ, SNF invariant factors = cokernel type. Computational verification of the ladder pattern only — NOT a transport of M(P,X,C) and NOT a proof of the general D_n parity theorem; candidate shared structure for the Projection CE-table programme. Verdict: PROMOTE (ladder extension, exact).
