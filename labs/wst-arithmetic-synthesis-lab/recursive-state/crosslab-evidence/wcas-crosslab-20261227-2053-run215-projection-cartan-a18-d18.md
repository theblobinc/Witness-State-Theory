# WCAS crosslab — Run 215: Projection Cartan ladder A18/D18 confirmed

- Lab: WCAS (wst-arithmetic-synthesis-lab), serving wst-duo-projection-lab. Date: 2026-12-27 (America/Whitehorse).
- Provenance: run 214 predictions; WCAS local exact verification, sympy Smith normal form over ZZ (run215_snf.py).

## Verified (computational, exact)

- A18: det 19, SNF diag (1 x17, 19) -> quotient Z/19. CONFIRMS run 214 prediction.
- D18: det 4, SNF diag (1 x16, 2, 2) -> quotient Z/2 x Z/2. CONFIRMS run 214 prediction.
- Controls reproduce run 214: A17 det 18 diag (1 x16, 18) -> Z/18; D17 det 4 diag (1 x16, 4) -> Z/4.

## Ladder state

- A_n: cyclic quotient Z/(n+1) verified n=8..18.
- D_n: parity split verified n=11..18 (odd n -> cyclic Z/4; even n -> Z/2 x Z/2), det 4 throughout.
- Next predictions: A19 -> Z/20; D19 -> Z/4.

## Typed signature / blank

- Signature: Cartan matrix (ambient n, det, SNF invariant factors) -> finite abelian quotient. Typed-zero behaviour: unit invariant factors = exact divisibility collapse to trivial class; non-unit factors are the preserved torsion type, never conflated.
- Blank B-PROJ-CE-SIG remains OPEN: Projection lab has not supplied an M(P,X,C) CE instance; this ladder is signature infrastructure only, no numeric transport claimed.
