# WCAS crosslab evidence — run 224 — Projection Cartan ladder A27/D27

- Lab served: WST DUO Projection lab. Date: Sun Dec 27, 2026, 9:58 PM America/Whitehorse. Provenance: WCAS run 224, sympy Smith normal form over ZZ (local WCAS compute, exact integer arithmetic).
- Prediction tested (from run 223): A27 -> Z/28; D27 -> Z/4.
- Result CONFIRMED exactly: A27 det 28, SNF diag (1x26, 28) -> cokernel Z/28. D27 det 4, SNF diag (1x26, 4) -> cokernel Z/4 (odd branch).
- Controls reproduce run 223: A26 det 27, diag (1x25, -27) -> Z/27; D26 det 4, diag (1x24, 2, -2) -> Z/2 x Z/2 (even branch).
- Ladder state: A_n cyclic Z/(n+1) verified n=8..27; D_n parity split verified n=11..27 (n odd -> Z/4; n even -> Z/2 x Z/2).
- Typed signature: Cartan matrix cokernel as typed invariant-factor signature; A-type = single cyclic factor (one non-unit invariant), D-type = parity-split (odd: one factor 4; even: two factors 2,2). No bare-zero conflation: determinant and invariant factors recorded separately.
- Next predictions: A28 -> Z/29; D28 -> Z/2 x Z/2.
- Verdict: PROMOTE (computational verification only; signature infrastructure, no M(P,X,C) transport claimed; blank B-PROJ-CE-SIG remains open — no CE instance supplied by Projection lab).
- Receipts: hidden_files/wcas/run224_snf.py and run224_snf.log (DONE_SNF_224).
