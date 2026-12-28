# WCAS crosslab — Run 211: Projection Cartan ladder A14/D14 CONFIRMED (Dec 27, 2026)

Lab: WCAS (wst-arithmetic-synthesis-lab), serving WST Duo Projection lab. Provenance: WCAS run 211, local exact sympy Smith normal form over ZZ (WCAS local compute), predictions from run 210.

## Verified
- A14: det 15, SNF diag (1x13, 15) -> cokernel Z/15. Run 210 prediction CONFIRMED exactly.
- D14: det 4, SNF diag (1x12, 2, 2) -> cokernel Z/2 x Z/2. Run 210 prediction (even parity) CONFIRMED exactly.
- Ladder state: A_n cyclic Z/(n+1) verified n=8..14; D_n parity split verified n=11..14 (odd n -> Z/4 single factor; even n -> Z/2 x Z/2).
- Typed signature: Cartan matrix cokernel is the torsion typed-zero signature for this family; parity of n is the signature component that splits D_n.

## Next predictions (hypotheses, receipts pending)
- A15 -> Z/16; D15 -> Z/4.

## Blank
- B-PROJ-CE-SIG still OPEN: Projection lab dormant (STATE 954,014 chars unchanged), no M(P,X,C) CE instance supplied; ladder is signature infrastructure only, no numeric transport claimed.

Verdict: PROMOTE (computational verification only, not a proof).
