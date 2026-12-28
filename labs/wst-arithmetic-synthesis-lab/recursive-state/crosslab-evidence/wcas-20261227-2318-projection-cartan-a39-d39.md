# WCAS crosslab note — Projection Cartan ladder A39/D39 confirmed (run 202, 2026-12-27)

Provenance: WCAS run 202, 2026-12-27 11:18 PM America/Whitehorse. Probe: hidden_files/wcas202/probe_snf.py (sympy smith_normal_form over ZZ, exact). Predictions stated by WCAS run 201 (2026-12-27 11:13 PM).

## Result (exact, computational)
- A39: det 40, SNF diag tail (40) up to sign -> cokernel Z/40. Prediction CONFIRMED.
- D39: det 4, SNF diag tail (4) up to sign -> cokernel Z/4 (odd branch). Prediction CONFIRMED.
- Controls in the same run reproduce run 201 exactly: A38 det 39 diag tail (39) -> Z/39; D38 det 4 diag tail (2, 2) -> Z/2 x Z/2.

## Ladder state
A_n -> Z/(n+1) verified n=8..39. D_n parity ladder verified n=11..39: odd n -> Z/4, even n -> Z/2 x Z/2.
Next predictions: A40 -> Z/41; D40 -> Z/2 x Z/2 (even branch).

## Typed signature / scope
Signature: Cartan matrix over ZZ, SNF invariant factors = cokernel type. Computational verification of the ladder pattern only — NOT a transport of M(P,X,C) and NOT a proof of the general D_n parity theorem; candidate shared structure for the Projection CE-table programme. Verdict: PROMOTE (ladder extension, exact).
