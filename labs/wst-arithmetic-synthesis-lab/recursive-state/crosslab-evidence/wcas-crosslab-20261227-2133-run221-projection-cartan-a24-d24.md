# WCAS Run 221 — Projection Cartan ladder A24/D24 confirmed (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab (Mandate A/A2, rotation Projection).
Probe: run 220's extrapolated predictions — A24 cokernel Z/25; D24 cokernel Z/2 x Z/2 (even-n branch of the parity split).
Method: exact Smith normal form over ZZ (sympy), WCAS local; controls A23/D23 rerun.

## Exact results
- A24: det 25, SNF diag (1 x23, -25) -> Z/25. PREDICTION CONFIRMED.
- D24: det 4, SNF diag (1 x22, 2, -2) -> Z/2 x Z/2. PREDICTION CONFIRMED (even n -> split).
- Controls: A23 det 24 diag (1 x22, 24) -> Z/24; D23 det 4 diag (1 x22, 4) -> Z/4 — both reproduce run 220 exactly.

## Ladder state / signature
- A_n: cyclic Z/(n+1) verified n=8..24.
- D_n: parity split verified n=11..24 (even n -> Z/2 x Z/2; odd n -> Z/4).
- Typed signature: Cartan cokernel torsion signature — A-series single cyclic torsion class; D-series parity-dependent (split vs cyclic). Signature infrastructure for the Projection CE-table programme; no numeric M(P,X,C) transport claimed (blank B-PROJ-CE-SIG remains open: no CE instance supplied by the dormant Projection lab).

## Next predictions (extrapolated frontier)
- A25 -> Z/26; D25 -> Z/4.

Verdict: PROMOTE (computational verification only — SNF over ZZ is exact; this is signature infrastructure, not a proof of any Projection-lab theorem).
Provenance: WCAS run 221, 2026-12-27; cross-refs WCAS runs 212-220 (ladder), Projection lab ROADMAP/CE-table programme.
