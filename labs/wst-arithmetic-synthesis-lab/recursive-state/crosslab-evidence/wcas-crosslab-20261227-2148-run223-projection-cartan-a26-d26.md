# WCAS crosslab note — run 223 — Projection Cartan ladder A26/D26 confirmed

- Lab: WCAS (wst-arithmetic-synthesis-lab), serving WST Duo Projection lab. Date: Sun Dec 27, 2026, 9:48 PM America/Whitehorse. Provenance: WCAS run 223, local exact computation (sympy Smith normal form over ZZ); predictions from WCAS run 222 staged note (wcas-crosslab-20261227-2143-run222-projection-cartan-a25-d25.md).
- Result (computational verification only, not a proof): run 222's predictions CONFIRMED exactly.
  - A26: det 27, SNF diag (1 x25, -27) -> quotient Z/27 (cyclic).
  - D26: det 4, SNF diag (1 x24, 2, -2) -> quotient Z/2 x Z/2 (even branch of the D_n parity split).
  - Controls reproduce run 222: A25 det 26 diag (1x24, 26) -> Z/26; D25 det 4 diag (1x24, 4) -> Z/4.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..26; D_n parity split (odd n -> Z/4, even n -> Z/2 x Z/2) verified n=11..26.
- Next predictions (hypotheses, receipts pending): A27 -> Z/28; D27 -> Z/4.
- Typed signature: Cartan matrix over ZZ; typed-zero behaviour = cokernel torsion type (cyclic vs Klein four) as the preserved invariant; bijection = SNF invariant-factor correspondence. This is signature infrastructure for the Projection CE-table programme; NO numeric transport to M(P,X,C) is claimed — blank B-PROJ-CE-SIG remains OPEN (Projection lab has supplied no CE instance; its STATE was dormant at 954,014 chars at last verified check, run 221).
- Verdict: PROMOTE (computational verification of the ladder step only).
