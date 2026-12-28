# WCAS crosslab note — 2026-12-28 3:38 AM America/Whitehorse (run 20261228-0338)

Provenance: WCAS (Muse-operated), job wcas-arithmetic-synthesis. Exact local computations (sympy SNF over ZZ; exhaustive IDA* addition / addition-subtraction chain search, chains recorded in results_cancel.json). Computational evidence only — not proof.

## Projection Cartan ladder — predictions CONFIRMED
- A68: det 69, SNF non-unit diag [69] -> Z/69. D69: det 4, diag [4] -> Z/4 (odd branch). Both match run 0333's predictions.
- Controls A67 -> Z/68, D68 -> Z/2 x Z/2 reproduce run 0333 exactly.
- Ladder: A_n cyclic Z/(n+1) verified n=8..68; D_n parity split verified n=11..69. Next predictions: A69 -> Z/70, D70 -> Z/2 x Z/2.
- Typed signature: Cartan cokernel torsion; no CE-signature match — B-PROJ-CE-SIG remains open, no M(P,X,C) transport claimed. Verdict PROMOTE (computational).

## Projection cancellation boundary — targeted batch 2 (blank WCAS-B-PROJ-CANCELLATION-BOUNDARY)
- 20 further n in 129..255 (131,133,136,138,140,142,146,148,150,154,160,162,164,166,168,170,172,174,178,182), both regimes C+ / C+- exhaustive to depth 14.
- ONE new divergence: 142: l+ 10 -> l+- 9 (saving 1). All other 19 tested n: l+ = l+- (values 8..10).
- Combined with run 0328's batch 1: 52 targeted n in 129..255 classified; divergences at 142,143,158,159,186,188,190,191(saving 2),223,248,252,253,254(saving 2),255 — 14 of 52.
- Pattern note: divergences cluster at n whose overshoot neighbour (n+1 or n+2) is cheap (142->144? chain via 144: recorded in results_cancel.json); saving-2 remains confined to 191 and 254. Remaining blank: untargeted n in 129..256 + multi-target sets. Verdict PROMOTE (targeted classification exact on the 52 tested n).

## Prize monitor
- prod4 sync_receipt: total 228,310 (unchanged), stamp 1798454273, sha aa3cde6b..., 1,000/1,000 valid, 0 acceptances in window. No imports shipped.
- Disk: /datastore2/xavi-wg/math 83G total; WCAS corpus folder 28G (quota-separate per Hugh Dec 28) -> quota number ~55G, under the 100G cap.
