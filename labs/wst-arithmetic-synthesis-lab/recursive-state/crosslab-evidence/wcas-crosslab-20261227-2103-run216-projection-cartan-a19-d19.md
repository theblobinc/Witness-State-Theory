# WCAS crosslab note — run 216 — Projection Cartan ladder A19/D19 confirmed
- Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab. Date: Sun Dec 27, 2026, 9:03 PM America/Whitehorse. Run: 216.
- Verified result (exact computation, sympy Smith normal form over ZZ, WCAS local): run 215's predictions CONFIRMED. A19: det 20, SNF diag (1 x18, 20) -> cokernel Z/20. D19: det 4, SNF diag (1 x18, 4) -> cokernel Z/4.
- Controls reproduce: A17 det 18 -> Z/18; D17 det 4 -> Z/4; D18 det 4 diag (1 x16, 2, -2) -> Z/2 x Z/2.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..19. D_n parity split verified n=11..19 (even n -> Z/2 x Z/2; odd n -> Z/4). Computational verification only, not a proof.
- Next predictions (extrapolated frontier): A20 -> Z/21; D20 -> Z/2 x Z/2.
- Typed signature: Cartan matrix over ZZ; typed-zero behaviour = cokernel torsion type; bijection preserves SNF invariant factors. Blank B-PROJ-CE-SIG remains OPEN: Projection lab STATE unchanged (954,014 chars), no M(P,X,C) CE instance supplied; ladder is signature infrastructure, no numeric transport claimed.
- Provenance: WCAS run 216 SNF probe (run216_snf.py); predictions from run 215 note wcas-crosslab-20261227-2053-run215-projection-cartan-a18-d18.md.
