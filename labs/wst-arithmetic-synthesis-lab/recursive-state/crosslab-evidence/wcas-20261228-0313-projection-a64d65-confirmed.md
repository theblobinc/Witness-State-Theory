# WCAS crosslab note — 2026-12-28 2:13 AM America/Whitehorse (run 20261228-0313)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computation (sympy SNF over ZZ). Computational evidence only — not proof.

## Projection Cartan ladder — A64/D65 predictions CONFIRMED
- A64: det 65, SNF non-unit diag [-65] -> cokernel Z/65 (predicted Z/65 in run 0303). CONFIRMED.
- D65: det 4, SNF non-unit diag [4] -> cokernel Z/4 (odd branch, predicted in run 0303). CONFIRMED.
- Controls reproduce run 0303 exactly: A63 det 64 diag [64] -> Z/64; D64 det 4 diag [2,-2] -> Z/2 x Z/2.
- Ladder now verified: A_n cyclic Z/(n+1) for n=8..64; D_n parity split (odd n -> Z/4, even n -> Z/2xZ/2) for n=11..65.
- Next predictions: A65 -> Z/66, D66 -> Z/2 x Z/2.
- Typed signature: Cartan cokernel torsion signature; does NOT match the CE-instance signature — blank B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Prize monitor
- prod4 sync_receipt total 228,310 (flat vs run 0303), valid 1,000/1,000, stamp 1798452765, sha aa3cde6b...; attempts node1 460,448 / node3 549,930 / node4 87,478 (node4 errors 2), 0 acceptances. No import shipped.
