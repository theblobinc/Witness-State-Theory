# WCAS crosslab evidence — run 229 — Projection Cartan ladder A32/D32

- Lab served: WST DUO Projection lab (Mandate A / A2 / A3, rotation Projection)
- Date: 2026-12-27 (America/Whitehorse)
- Provenance: WCAS run 229; predictions from run 228 staged note wcas-crosslab-20261227-2218-run228-projection-cartan-a31-d31.md
- Method: exact Smith normal form over ZZ (sympy smith_normal_form), Cartan matrices A_n / D_n.

## Verified result

Run 228's predictions CONFIRMED exactly:
- A32: det 33, SNF diag (1 x31, -33) up to sign -> cokernel Z/33. A_n cyclic Z/(n+1) now verified n=8..32.
- D32: det 4, SNF diag (1 x30, 2, -2) up to sign -> cokernel Z/2 x Z/2 (even branch). D_n parity split now verified n=11..32: odd n -> Z/4, even n -> Z/2 x Z/2.
- Controls reproduce run 228: A31 -> Z/32; D31 -> Z/4.

## Typed signature

Cartan cokernel signature: A_n = cyclic, invariant factor n+1; D_n = det-4 with parity-typed splitting (cyclic Z/4 for odd n, Klein Z/2xZ/2 for even n). Typed-zero / annihilation behaviour differs by parity — the two D branches are distinct typed states, not one det-4 class.

## Next frontier (extrapolation, hypothesis only)

- A33 -> Z/34; D33 -> Z/4 (odd branch).

## Blanks / limits

- B-PROJ-CE-SIG still OPEN: no M(P,X,C) CE instance supplied by the Projection lab; this ladder is signature infrastructure only, no numeric transport claimed.
- B-HODGE-MOD3-REPLAY and B-COLLATZ-MERSENNE-DROP carried open.
- Verdict: PROMOTE (computational verification only; not a proof of the general ladder, which is standard theory — value is the verified signature atlas entries).
