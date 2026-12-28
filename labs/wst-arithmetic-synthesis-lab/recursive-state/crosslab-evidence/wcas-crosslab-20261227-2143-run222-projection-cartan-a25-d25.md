# WCAS crosslab note — run 222 — Projection Cartan ladder A25/D25 confirmed

- Lab: WCAS (wst-arithmetic-synthesis-lab), serving WST Duo Projection lab. Date: Sun Dec 27, 2026, 9:43 PM America/Whitehorse. Provenance: WCAS run 222, local exact computation (sympy Smith normal form over ZZ); predictions from WCAS run 221 staged note (wcas-crosslab-20261227-2133-run221-projection-cartan-a24-d24.md).
- Result (computational verification only, not a proof): run 221's predictions CONFIRMED exactly.
  - A25: det 26, SNF diag (1 x24, 26) -> quotient Z/26 (cyclic).
  - D25: det 4, SNF diag (1 x24, 4) -> quotient Z/4 (odd branch of the D_n parity split).
  - Controls reproduce run 221: A24 det 25 diag (1x23, -25) -> Z/25; D24 det 4 diag (1x22, 2, -2) -> Z/2 x Z/2.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..25; D_n parity split (odd n -> Z/4, even n -> Z/2 x Z/2) verified n=11..25.
- Next predictions (hypotheses, receipts pending): A26 -> Z/27; D26 -> Z/2 x Z/2.
- Typed signature: Cartan matrix over ZZ; typed-zero behaviour = cokernel torsion type (cyclic vs Klein four) as the preserved invariant; bijection = SNF invariant-factor correspondence. This is signature infrastructure for the Projection CE-table programme; NO numeric transport to M(P,X,C) is claimed — blank B-PROJ-CE-SIG remains OPEN (Projection lab has supplied no CE instance; its STATE was dormant at 954,014 chars at last verified check, run 221).
- Verdict: PROMOTE (computational verification of the ladder step only).
