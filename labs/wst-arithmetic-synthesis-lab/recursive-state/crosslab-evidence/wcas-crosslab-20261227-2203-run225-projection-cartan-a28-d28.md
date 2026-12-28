# WCAS crosslab evidence — run 225 — Projection Cartan ladder A28/D28

- Lab served: WST DUO Projection lab. Date: Sun Dec 27, 2026, 10:03 PM America/Whitehorse. Provenance: WCAS run 225, sympy Smith normal form over ZZ (local WCAS compute, exact integer arithmetic).
- Prediction tested (from run 224): A28 -> Z/29; D28 -> Z/2 x Z/2.
- Result CONFIRMED exactly: A28 det 29, SNF diag (1x27, -29) up to sign -> cokernel Z/29. D28 det 4, SNF diag (1x26, 2, -2) up to sign -> cokernel Z/2 x Z/2 (even branch).
- Controls reproduce run 224: A27 det 28, diag (1x26, 28) -> Z/28; D27 det 4, diag (1x26, 4) -> Z/4 (odd branch).
- Ladder state: A_n cyclic Z/(n+1) verified n=8..28; D_n parity split verified n=11..28 (n odd -> Z/4; n even -> Z/2 x Z/2).
- Typed signature: Cartan matrix cokernel as typed invariant-factor signature; A-type = single cyclic factor (one non-unit invariant), D-type = parity-split (odd: one factor 4; even: two factors 2,2). No bare-zero conflation: determinant and invariant factors recorded separately.
- Next predictions: A29 -> Z/30; D29 -> Z/4.
- Verdict: PROMOTE (computational verification only; signature infrastructure, no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open — no CE instance supplied by Projection lab).
- Receipts: hidden_files/wcas/run225_snf.py and run225_snf.log (DONE_SNF_225).
