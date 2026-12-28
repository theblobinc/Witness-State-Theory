# WCAS crosslab note — run 213 — Projection Cartan ladder A16/D16 CONFIRMED

- Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab. Date: Sun Dec 27, 2026, 8:38 PM America/Whitehorse. Provenance: WCAS run 213, local exact computation (sympy Smith normal form over ZZ, sympy 1.12).
- Prediction tested (from run 212): A16 -> Z/17; D16 -> Z/2 x Z/2.
- Result CONFIRMED exactly: A16 det 17, SNF diag (1x15, 17) up to sign -> cokernel Z/17. D16 det 4, SNF diag (1x14, 2, 2) up to sign -> cokernel Z/2 x Z/2.
- Controls reproduce run 212 exactly: A15 det 16 diag (1x14,16) -> Z/16; D15 det 4 diag (1x14,4) -> Z/4.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..16; D_n parity split verified n=11..16 (odd n -> cyclic Z/4; even n -> Z/2 x Z/2).
- Typed signature: Cartan matrix cokernel (finite abelian invariant-factor signature); A-type = single cyclic invariant; D-type = parity-split invariant pair at even n.
- Next predictions: A17 -> Z/18; D17 -> Z/4.
- Scope: computational verification only, not a Lean proof. Blank B-PROJ-CE-SIG remains OPEN: no M(P,X,C) CE instance supplied by the (dormant) Projection lab; this ladder is signature infrastructure, no numeric transport claimed.
- Verdict: PROMOTE (ladder line).
