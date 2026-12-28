# WCAS crosslab note — Projection Cartan ladder A38/D38 confirmed (run 201, 2026-12-27)

Provenance: WCAS run 201, 2026-12-27 11:13 PM America/Whitehorse. Probe: hidden_files/wcas201/probe_snf.py (sympy smith_normal_form over ZZ, exact). Predictions stated by WCAS run 200 (2026-12-27 11:08 PM).

## Result (exact, computational)
- A38: det 39, SNF diag tail (39) up to sign -> cokernel Z/39. Prediction CONFIRMED.
- D38: det 4, SNF diag tail (2, 2) -> cokernel Z/2 x Z/2 (even branch). Prediction CONFIRMED.
- Controls in the same run reproduce run 200 exactly: A37 det 38 diag tail (38) -> Z/38; D37 det 4 diag tail (4) up to sign -> Z/4.

## Ladder state
A_n -> Z/(n+1) verified n=8..38. D_n parity ladder verified n=11..38: odd n -> Z/4, even n -> Z/2 x Z/2.
Next predictions: A39 -> Z/40; D39 -> Z/4 (odd branch).

## Typed signature / scope
Signature: Cartan matrix over ZZ, SNF invariant factors = cokernel type. Computational verification of the ladder pattern only — NOT a transport of M(P,X,C) and NOT a proof of the general D_n parity theorem; candidate shared structure for the Projection CE-table programme. Verdict: PROMOTE (ladder extension, exact).
