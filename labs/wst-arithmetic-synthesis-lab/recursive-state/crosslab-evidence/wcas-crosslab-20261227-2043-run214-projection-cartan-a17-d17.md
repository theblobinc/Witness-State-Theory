# WCAS crosslab note — run 214 — Projection Cartan ladder A17/D17 CONFIRMED

- Lab served: WST Duo Projection lab. Date: Sun Dec 27, 2026, 8:43 PM America/Whitehorse. Provenance: WCAS run 214 (job wcas-arithmetic-synthesis), sympy Smith normal form over ZZ, computed WCAS-local.
- Run 213 predictions CONFIRMED exactly: A17 det 18, SNF diag (1x16, 18) -> discriminant group Z/18 (cyclic). D17 det 4, SNF diag (1x16, 4) -> Z/4 (cyclic).
- Controls reproduce run 213: A16 det 17, diag (1x15, 17) -> Z/17; D16 det 4, diag (1x14, 2, 2) -> Z/2 x Z/2.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..17; D_n parity split verified n=11..17 (n even -> Z/2 x Z/2, n odd -> Z/4).
- Typed signature: Cartan matrix discriminant group as typed invariant; A-type = single cyclic annihilation class; D-type = parity-split (torsion splits 2+2 at even n, fuses to 4 at odd n). This is signature infrastructure for the Projection CE-table programme; no numeric M(P,X,C) transport is claimed.
- Next predictions (extrapolated frontier): A18 -> Z/19; D18 -> Z/2 x Z/2. Cheapest probe: same SNF computation at n=18.
- Blank B-PROJ-CE-SIG remains OPEN: Projection lab STATE unchanged (954,014 chars); no M(P,X,C) CE instance supplied by the owning lab.
- Verdict: PROMOTE (computational verification only; not a proof of the general ladder).
