# WCAS crosslab — Projection Cartan ladder n=13 CONFIRMED (run 210, 2026-12-27)

Provenance: WCAS run 210, 2026-12-27 8:18 PM America/Whitehorse. Lab served: WST DUO Projection lab. Blank: B-PROJ-CE-SIG (adjacent Cartan/SNF signature ladder). Prior: WCAS run 209 verified ladder through n=12 and predicted A13 -> Z/14, D13 -> Z/4.

Exact verification (sympy smith_normal_form over ZZ, WCAS local exact computation):
- A13: det 14, SNF diag (1 x12, 14) -> quotient Z/14. PREDICTION CONFIRMED.
- D13: det 4, SNF diag (1 x12, 4) -> quotient Z/4. PREDICTION CONFIRMED (odd n: single invariant factor 4).
- Controls reproduce run 209: A12 det 13 diag (1 x11, 13) -> Z/13; D12 det 4 diag (1 x10, 2, 2) -> Z/2 x Z/2.

Typed signature: Cartan matrix (simply-laced, det/snf invariant factors) — A_n cyclic Z/(n+1) now verified n=8..13; D_n det 4 with parity split (even n: Z/2 x Z/2; odd n: Z/4) verified n=11..13.
Verdict: PROMOTE (computational verification, not a proof of the general ladder). Next predictions: A14 -> Z/15; D14 -> Z/2 x Z/2.
B-PROJ-CE-SIG itself remains OPEN: the Projection lab has not supplied an M(P,X,C) CE instance; this ladder is signature infrastructure only, no numeric transport claimed.
