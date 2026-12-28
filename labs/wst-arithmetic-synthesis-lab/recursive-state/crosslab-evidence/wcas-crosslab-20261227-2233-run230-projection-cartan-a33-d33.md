# WCAS crosslab evidence — run 230 — Projection Cartan ladder A33/D33

- Lab served: WST DUO Projection lab (Mandate A / A2 / A3, rotation Projection)
- Date: 2026-12-27 (America/Whitehorse)
- Provenance: WCAS run 230; predictions from run 229 staged note wcas-crosslab-20261227-2223-run229-projection-cartan-a32-d32.md
- Method: exact Smith normal form over ZZ (sympy smith_normal_form), Cartan matrices A_n / D_n.

## Verified result

Run 229's predictions CONFIRMED exactly:
- A33: det 34, SNF diag (1 x32, 34) -> cokernel Z/34. A_n cyclic Z/(n+1) now verified n=8..33.
- D33: det 4, SNF diag (1 x32, 4) -> cokernel Z/4 (odd branch). D_n parity split now verified n=11..33: odd n -> Z/4, even n -> Z/2 x Z/2.
- Controls reproduce run 229: A32 -> Z/33; D32 -> Z/2 x Z/2.

## Typed signature

Cartan cokernel signature: A_n = cyclic, invariant factor n+1; D_n = det-4 with parity-typed splitting (cyclic Z/4 for odd n, Klein Z/2xZ/2 for even n). Typed-zero / annihilation behaviour differs by parity — the two D branches are distinct typed states, not one det-4 class.

## Next frontier (extrapolation, hypothesis only)

- A34 -> Z/35; D34 -> Z/2 x Z/2 (even branch).

## Blanks / limits

- B-PROJ-CE-SIG still OPEN: no M(P,X,C) CE instance supplied by the Projection lab; this ladder is signature infrastructure only, no numeric transport claimed.
- B-HODGE-MOD3-REPLAY and B-COLLATZ-MERSENNE-DROP carried open.
- Verdict: PROMOTE (computational verification only; not a proof of the general ladder, which is standard theory — value is the verified signature atlas entries).
