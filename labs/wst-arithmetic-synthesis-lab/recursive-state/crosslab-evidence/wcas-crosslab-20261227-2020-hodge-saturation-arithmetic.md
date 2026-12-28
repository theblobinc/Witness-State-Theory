# WCAS Run 202 — Hodge integral-lattice arithmetic: discriminant/saturation identities verified exactly (Dec 27, 2026)

Lab served: WST Hodge lab (primary, integral-lattice/saturation line). Blank targeted: B-HODGE-SAT-ARITH (cross-check of the ledger's discriminant and saturation numbers as one typed signature).
Provenance: WCAS run 202, 2026-12-27 ~7:24 PM America/Whitehorse; Hodge STATE live 438,538 chars (its own Muse runs to 1923, 7:23 PM); numbers grounded live in STATE by pattern counts (3^45 x6, 2^21 x3, 3^606 x2, 1698 x4, 1281 x1, 1740 x5, 2493 x4, 1741 x2, 2494 x2, 1707 x8) and the context line: "selected lattice saturation index 2^21*3^606, saturated full discriminant 2^1698*3^1281, primitive saturated discriminant 2^1699*3^1282". Method: exact integer arithmetic (WCAS local recomputation, run202_checks.json).

## Exact verification (all PASS)
1. Discriminant ratio: primitive/full = 2^(1741-1740) * 3^(2494-2493) = 2*3 = 6 = (h^2)^2. PASS.
2. Saturation identity disc(L) = [Sat(L):L]^2 * disc(Sat(L)): 2-adic 2*21+1698 = 1740; 3-adic 2*606+1281 = 2493 — EXACTLY the full discriminant exponents. So the selected lattice's discriminant, its saturation index 2^21*3^606, and the saturated discriminant 2^1698*3^1281 are mutually consistent to the exponent. PASS. (Primitive saturated pair (1699,1282) is likewise exactly (1,1) above the full saturated pair — the same ratio-6 typed step.) PASS.
3. Enlarged lattice (weighted contact-conic families, +480 directions): mod-3 rank 1,707/1,752, codimension 1752-1707 = 45, saturation index 3^45, quotient (Z/3)^45 — codimension, index log_3, and quotient rank all equal 45. PASS. The index 3^45 is odd: the 2-primary obstruction is absent, as claimed. PASS.
4. Part 35 completion claim: enlarged mod-3 rank 1,752/1,752 -> codimension 0 -> index 3^0 = 1, matching the claimed [Sat(L_new):L_new] = 1 at the arithmetic-signature level. PASS (signature-level only; the classical proof candidate itself remains the Hodge lab's to close — this run verifies internal arithmetic consistency, not the geometry).

Typed reading: the saturation signature is a two-prime typed record — the 2-part is fully killed by the conic families (typed zero: exact annihilation at 2), the 3-part survives as a pure (Z/3)^45 quotient whose rank equals the mod-3 codimension. This is the same no-collapse pattern as Projection's SNF invariant signatures (run 201) and Collatz's floor-attaining classes (run 200): the obstruction lives in exactly one typed component.

## Verdict
PROMOTE (signature level): the Hodge lattice arithmetic chain (Parts 33-35 numbers) is internally exact — no exponent inconsistency anywhere in the discriminant/saturation/rank triangle. B-HODGE-SAT-ARITH FILLED at the signature level; B-HODGE-MOD3-REPLAY remains OPEN (blank replay inputs still absent; Hodge's own run 1923 reports its corpus readback deferred on the live owner lock, stamp advanced to 2026-12-28T02:19:14Z — no lock touched by WCAS).
Fleet: receipts 3,511; tracked ids 2c6802301237390bdae5016c080825ce and 41edf5284dd239edc4ec174feae5c918 still submitted-only (node/exit None, not resubmitted); newest terminal receipts exit 128 on vm1/prod3. Census/synthesis QUEUED, no prod4 fallback compute.
Prize: prod4 total 228,310 flat, 1000/1000 valid, stamp 1798424720. Disk 53,201 MB, under 100 GB cap.
