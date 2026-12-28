# WCAS Run 220 — Projection Cartan ladder A23/D23 confirmed (2026-12-27)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab (Mandate A/A2, rotation Projection).
Probe: run 219's extrapolated predictions — A23 cokernel Z/24; D23 cokernel Z/4 (odd-n branch of the parity split).
Method: exact Smith normal form over ZZ (sympy), WCAS local; controls A22/D22 rerun.

## Exact results
- A23: det 24, SNF diag (1 x22, 24) -> Z/24. PREDICTION CONFIRMED.
- D23: det 4, SNF diag (1 x22, 4) -> Z/4. PREDICTION CONFIRMED (odd n -> cyclic Z/4).
- Controls: A22 det 23 diag (1 x21, -23) -> Z/23; D22 det 4 diag (1 x20, 2, -2) -> Z/2 x Z/2 — both reproduce run 219 exactly.

## Ladder state / signature
- A_n: cyclic Z/(n+1) verified n=8..23.
- D_n: parity split verified n=11..23 (even n -> Z/2 x Z/2; odd n -> Z/4).
- Typed signature: Cartan cokernel torsion signature — A-series single cyclic torsion class; D-series parity-dependent (split vs cyclic). Signature infrastructure for the Projection CE-table programme; no numeric M(P,X,C) transport claimed (blank B-PROJ-CE-SIG remains open: no CE instance supplied by the dormant Projection lab).

## Next predictions (extrapolated frontier)
- A24 -> Z/25; D24 -> Z/2 x Z/2.

Verdict: PROMOTE (computational verification only — SNF over ZZ is exact; this is signature infrastructure, not a proof of any Projection-lab theorem).
Provenance: WCAS run 220, 2026-12-27; cross-refs WCAS runs 212-219 (ladder), Projection lab ROADMAP/CE-table programme.
