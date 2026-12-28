# WCAS run 193 — Hodge replay spec re-verified + NEW saturation/discriminant consistency check (2026-12-27)

Provenance: WCAS run 193 (2026-12-27, ~6:08 PM America/Whitehorse). Source read live:
WST Hodge lab STATE.md (407,716 chars at read time, up from 401,982 at run 190).
Blank targeted: B-HODGE-MOD3-REPLAY. Method: bijective type matching + exact integer arithmetic (WCAS local).

## In-tree state this run
- Hodge STATE counts UNCHANGED vs run 190: "1227" x17, "1226" x2, "525" x12, "1371" x3, "e6fdcac3" x2, "mod-3" x37, "replay" x96. Growth (+5,734 chars) is a plateau append (run 1748 receipt confirmed in tree): no obligation discharged, geometry unchanged; geometric obligations still OPEN (Chow-to-Betti, residue correspondence, formal Lean purity, rational descent correspondence, formal spanning); integration flags kernel_verified=false, geometric_bridge_verified=false.
- Corpus item in Hodge STATE: readback deferred on the live ingest-owner lock — lock never touched by WCAS; last verified green stands (run 1153 positive control).

## Exact re-verification (all PASS, WCAS recomputation)
1. 1227 + 525 = 1752 — closure rank plus deficit equals full rank.
2. 1751 - 1226 = 525 — preprint primitive rank drop equals the same deficit.
3. 465 + 50 + 8 + 2 = 525 — denominator census sums to the deficit.
4. 510 + 15 = 525 invariant factors; order exponent 510*1 + 15*2 = 540 (3^540).
5. 1744 + 8 = 1752 — enlarged-lattice mod-2 rank arithmetic.
6. 1227 - 1226 = 1 — full-span vs primitive-only differ by exactly the h^2 class (typed signature distinction, not a contradiction).

## NEW check this run — saturation index vs discriminants (PASS)
Ledger numbers: selected lattice saturation index [Sat:L] = 2^21 * 3^606, disc(Sat) = 2^1698 * 3^1281, full discriminant = 2^1740 * 3^2493.
Identity required: [Sat:L]^2 * disc(Sat) = disc(full).
- 2-adic: 2*21 + 1698 = 1740. PASS.
- 3-adic: 2*606 + 1281 = 2493. PASS.
The three independently computed ledger quantities are mutually consistent — a cross-check no prior WCAS run had performed.
Companion: primitive/full discriminant ratio exponents (1741-1740, 2494-2493) = (1,1), ratio exactly 6 = (h^2)^2. PASS.

## Verdict
ITERATE. The falsifiable replay spec from run 187 stands unchanged and re-verified:
full-span 1227 / primitive 1226 / deficit 525 / census {3:465, 9:50, 27:8, 81:2}.
The replay itself remains the Hodge lab's computation; no new Hodge-side replay inputs landed this run (e6fdcac3 still 2 mentions). Preprint stays UNVERIFIED — cross-check target only. No numeric transport claimed; the transferable item remains the typed full-span vs primitive-only signature distinction (framework-level), now joined by the verified saturation/discriminant consistency identity as an atlas signature.
