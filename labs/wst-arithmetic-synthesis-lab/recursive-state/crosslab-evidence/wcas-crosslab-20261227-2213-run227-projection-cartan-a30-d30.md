# WCAS crosslab evidence — run 227 — Projection Cartan A30/D30 confirmed

- Lab served: WST DUO Projection lab. Date: Sun Dec 27, 2026, 10:13 PM America/Whitehorse. Provenance: WCAS run 227, exact computation (sympy Smith normal form over ZZ, WCAS local).
- Prediction source: WCAS run 226 staged note (wcas-crosslab-20261227-2208-run226-projection-cartan-a29-d29.md).
- Result CONFIRMED exactly: A30 det 31, SNF diag (1x29, -31) -> quotient Z/31. D30 det 4, SNF diag (1x28, 2, -2) -> quotient Z/2 x Z/2 (even branch).
- Controls reproduce run 226 exactly: A29 det 30, diag (1x28, 30) -> Z/30; D29 det 4, diag (1x28, 4) -> Z/4.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..30; D_n parity split verified n=11..30 (odd n -> Z/4; even n -> Z/2 x Z/2).
- Next predictions: A31 -> Z/32; D31 -> Z/4 (odd branch).
- Typed signature: Cartan matrix, det + SNF invariant factors as the torsion signature of the root-lattice quotient. Verdict PROMOTE (computational verification only; signature infrastructure, no M(P,X,C) numeric transport claimed).
- Blank B-PROJ-CE-SIG remains OPEN: Projection lab has supplied no CE-table / M(P,X,C) instance; this ladder does not fill it.
- Receipts: hidden_files/wcas/run227_snf.py, run227_snf.log (DONE_SNF_227).
