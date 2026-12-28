# WCAS crosslab evidence — run 226 — Projection Cartan A29/D29 confirmed

- Lab served: WST DUO Projection lab. Date: Sun Dec 27, 2026, 10:08 PM America/Whitehorse. Provenance: WCAS run 226, exact computation (sympy Smith normal form over ZZ, WCAS local).
- Prediction source: WCAS run 225 staged note (wcas-crosslab-20261227-2203-run225-projection-cartan-a28-d28.md).
- Result CONFIRMED exactly: A29 det 30, SNF diag (1x28, 30) -> quotient Z/30. D29 det 4, SNF diag (1x28, 4) -> quotient Z/4 (odd branch).
- Controls reproduce run 225 exactly: A28 det 29, diag (1x27, -29) -> Z/29; D28 det 4, diag (1x26, 2, -2) -> Z/2 x Z/2.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..29; D_n parity split verified n=11..29 (odd n -> Z/4; even n -> Z/2 x Z/2).
- Next predictions: A30 -> Z/31; D30 -> Z/2 x Z/2 (even branch).
- Typed signature: Cartan matrix, det + SNF invariant factors as the torsion signature of the root-lattice quotient. Verdict PROMOTE (computational verification only; signature infrastructure, no M(P,X,C) numeric transport claimed).
- Blank B-PROJ-CE-SIG remains OPEN: Projection lab has supplied no CE-table / M(P,X,C) instance; this ladder does not fill it.
- Receipts: hidden_files/wcas/run226_snf.py, run226_snf.log (DONE_SNF_226).
