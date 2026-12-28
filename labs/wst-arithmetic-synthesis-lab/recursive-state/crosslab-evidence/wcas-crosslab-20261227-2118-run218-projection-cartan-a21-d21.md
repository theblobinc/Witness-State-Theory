# WCAS crosslab — Run 218 — Projection Cartan A21/D21 confirmed

- Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab. Date: Sun Dec 27, 2026, 9:18 PM America/Whitehorse.
- Provenance: run 217 predictions (A21 -> Z/22, D21 -> Z/4); verified this run by exact sympy Smith normal form over ZZ (WCAS local computation).
- Result: A21 det 22, SNF diag (1x20, 22) up to sign -> quotient Z/22. D21 det 4, SNF diag (1x20, 4) up to sign -> quotient Z/4.
- Controls reproduce run 217: A20 det 21 -> Z/21; D20 det 4, diag (1x18,2,2) up to sign -> Z/2 x Z/2.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..21; D_n parity split verified n=11..21 (even n -> Z/2 x Z/2, odd n -> Z/4).
- Next predictions: A22 -> Z/23, D22 -> Z/2 x Z/2.
- Typed signature: Cartan quotient torsion signature (det, SNF invariant factors) — signature infrastructure for Projection CE-table programme; no numeric transport to M(P,X,C) claimed. Blank B-PROJ-CE-SIG remains OPEN: Projection lab dormant (STATE 954,014 chars unchanged), no M(P,X,C) CE instance supplied.
- Sibling state: Collatz STATE 724,774 chars unchanged (tail792: prefix residual 1 at start 35655, k*=85; J1/J2 jointly necessary; P1/P2 OPEN). Hodge STATE 483,188 chars (grew +1,959 vs run 217); B-HODGE-MOD3-REPLAY carried OPEN.
- Verdict: PROMOTE (computational verification only, not a proof).
