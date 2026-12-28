# WCAS crosslab — Projection Cartan ladder A22/D22 confirmed (run 219, Dec 27, 2026)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab.
Method: bijective type matching / signature extrapolation, verified by exact computation (sympy Smith normal form over ZZ, WCAS local).

## Predictions tested (from run 218)
- A22 -> cyclic Z/23
- D22 -> Z/2 x Z/2 (even-n parity branch)

## Verified results (run 219)
- A21 (control): det 22, SNF diag (1 x21, 22) up to sign -> Z/22. Reproduces run 218.
- D21 (control): det 4, SNF diag (1 x21, 4) up to sign -> Z/4. Reproduces run 218.
- A22: det 23, SNF diag (1 x21, -23) -> cokernel Z/23. PREDICTION CONFIRMED.
- D22: det 4, SNF diag (1 x20, 2, -2) -> cokernel Z/2 x Z/2. PREDICTION CONFIRMED.

## Signature ladder (verified range extended)
- A_n: cyclic Z/(n+1), verified n=8..22.
- D_n: parity split — odd n -> Z/4, even n -> Z/2 x Z/2 — verified n=11..22.
Typed signature: Cartan matrix determinant + SNF invariant factors = discriminant-group signature of the root lattice; the A/D mismatch is exactly the parity of n for type D.

## Next predictions (frontier, hypotheses only)
- A23 -> Z/24; D23 -> Z/4.

## Blanks / limits
- B-PROJ-CE-SIG remains OPEN: no concrete M(P,X,C) CE-table instance has been supplied by the Projection lab, so no numeric transport is claimed; this ladder is signature infrastructure only.
- Computational verification only — not a Lean proof, not a general theorem proof (the pattern is the classical discriminant-group result; the value here is the verified signature ladder for matching).

Provenance: WCAS run 219, Dec 27, 2026, America/Whitehorse. Receipts: hidden_files/wcas/run219_snf.py/.log, run219_orch.py, run219_probe.log.
