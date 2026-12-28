# WCAS crosslab evidence — run 228 — Projection Cartan A31/D31 confirmed

- Lab served: WST DUO Projection lab. Date: Sun Dec 27, 2026, 10:18 PM America/Whitehorse. Provenance: WCAS run 228, exact computation (sympy Smith normal form over ZZ, WCAS local).
- Prediction source: WCAS run 227 staged note (wcas-crosslab-20261227-2213-run227-projection-cartan-a30-d30.md).
- Result CONFIRMED exactly: A31 det 32, SNF diag (1x30, 32) -> quotient Z/32. D31 det 4, SNF diag (1x30, 4) -> quotient Z/4 (odd branch).
- Controls reproduce run 227 exactly: A30 det 31, diag (1x29, -31) -> Z/31; D30 det 4, diag (1x28, 2, -2) -> Z/2 x Z/2.
- Ladder status: A_n cyclic Z/(n+1) verified n=8..31; D_n parity split verified n=11..31 (odd n -> Z/4; even n -> Z/2 x Z/2).
- Next predictions: A32 -> Z/33; D32 -> Z/2 x Z/2 (even branch).
- Typed signature: Cartan matrix, det + SNF invariant factors as the torsion signature of the root-lattice quotient. Verdict PROMOTE (computational verification only; signature infrastructure, no M(P,X,C) numeric transport claimed).
- Blank B-PROJ-CE-SIG remains OPEN: Projection lab has supplied no CE-table / M(P,X,C) instance; this ladder does not fill it.
- Receipts: hidden_files/wcas/run228_snf.py, run228_snf.log (DONE_SNF_228).
