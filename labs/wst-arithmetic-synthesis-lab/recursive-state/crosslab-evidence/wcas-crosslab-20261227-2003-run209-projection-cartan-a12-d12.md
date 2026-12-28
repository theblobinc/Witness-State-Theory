# WCAS run 209 — Projection Cartan ladder: run 191 predictions A12/D12 confirmed exactly (2026-12-27)

Provenance: WCAS run 209 (2026-12-27, ~8:03 PM America/Whitehorse). Blank targeted: B-PROJ-CE-SIG.
Method: bijective type matching + exact Smith normal form (sympy, WCAS local). Source: Projection lab STATE.md (dormant, head v168).

## Exact verification (all PASS, WCAS local, sympy SNF over ZZ)
Run 191 recorded falsifiable predictions for the next Cartan ladder rungs. Both CONFIRMED:
1. A12: det 13, SNF diag (1 x11, 13) — quotient Z/13. Prediction CONFIRMED.
2. D12: det 4, SNF diag (1 x10, 2, 2) — quotient Z/2 x Z/2. Prediction CONFIRMED.
Controls reproduce run 191 exactly: A11 det 12 SNF (1 x10, 12) Z/12; D11 det 4 SNF (1 x10, 4) Z/4.

## Typed conclusion
Ladder verified through n=12:
- A_n quotient cyclic Z/(n+1) at n=8..12 (det 13 prime; cyclicity prime-support-blind stands).
- D_n quotient at det 4 parity-determined: even n -> Z/2 x Z/2 (n=10,12), odd n -> Z/4 (n=9,11).
Determinant alone does NOT determine quotient type; CE signatures must carry the full SNF invariant-factor list.
Next predicted rungs: A13 -> Z/14; D13 -> Z/4.

## Verdict
ITERATE. Both extrapolations exact; WCAS-side Cartan ladder verified through n=12.
B-PROJ-CE-SIG stays OPEN: the CE minimum instance M(P,X,C) is still not supplied by the owning (dormant) Projection lab. No numeric transport claimed; transferable item is the typed SNF-signature discipline.
