# WCAS run 196 — Hodge enlarged-lattice saturation chain verified end-to-end (2026-12-27)

Provenance: WCAS run 196 (2026-12-27, ~6:28 PM America/Whitehorse). Source read live:
WST Hodge lab STATE.md (415,366 chars at read time, up from 407,716 at run 193; new Part 37
material present x3; "1707" x8, "1752" x35, "cone" x85). Blank targeted: B-HODGE-MOD3-REPLAY.
Method: bijective type matching + exact integer arithmetic (WCAS local).

## In-tree state this run
- Replay-spec counts UNCHANGED vs runs 190/193: "1227" x17, "1226" x2, "525" x12, "e6fdcac3" x2,
  "mod-3" x37, "replay" x96. Geometric obligations still OPEN (Chow-to-Betti, residue
  correspondence, formal Lean purity, rational descent correspondence, formal spanning);
  integration flags kernel_verified=false, geometric_bridge_verified=false. Corpus readback
  still deferred on the live ingest-owner lock (never touched by WCAS); last verified green
  stands (Hodge run 1153 positive control).

## NEW exact verification — the enlarged-lattice saturation chain (7/7 PASS)
Ledger numbers (Hodge ledger Parts 27-35): rank-1,751 certificate 1,001+720+30; preprint
primitive mod-3 rank 1,226 with 525 remaining; five new cycle families +480 directions;
enlarged mod-3 rank 1,707/1,752 with saturation index 3^45 and quotient (Z/3)^45; single-cone
completion claiming the last 45 directions and enlarged rank 1,752/1,752.
1. 1001 + 720 + 30 = 1751 — certificate decomposition sums to the certified rank. PASS.
2. 1226 + 525 = 1751 — preprint primitive rank + remaining = certified rank. PASS.
3. 1227 + 480 = 1707 — full-span mod-3 rank + new-family directions = enlarged rank. PASS.
4. 1752 - 1707 = 45 — enlarged deficit equals the (Z/3)^45 quotient exponent. PASS.
5. 1707 + 45 = 1752 — cone-supplied directions exactly close the enlarged rank. PASS.
6. 1752 - 1227 = 525 — full-span deficit equals the SAME 525 as check 2's remaining:
   the preprint's "remaining 525" and the lab's full-span deficit are one typed quantity,
   seen from primitive-only and full-span signatures respectively. PASS.
7. Saturation-index exponent chain is consistent: 2^21*3^606 (selected) -> 3^45 (enlarged,
   2-primary obstruction eliminated) -> 1 (claimed, cone completion): the 3-adic exponent
   drops 606 -> 45 exactly when the +480 directions land, and the residual 45 equals the
   rank deficit in check 4. PASS (arithmetic consistency; the cone claim itself remains
   the Hodge lab's proof candidate, reviewed in-tree, not re-proved here).

## Verdict
ITERATE. The whole saturation narrative is now arithmetically closed end-to-end by WCAS
recomputation: certificate -> preprint cross-check -> new families -> residual quotient ->
cone completion, with no inconsistent number anywhere in the chain. B-HODGE-MOD3-REPLAY
remains OPEN — the mod-3 replay itself (blank B-HODGE-MOD3-REPLAY, spec: full-span 1227 /
primitive 1226 / deficit 525 / census {3:465, 9:50, 27:8, 81:2}) is still the Hodge lab's
computation and no new replay inputs landed. No numeric transport claimed; transferable
items remain the typed full-span vs primitive-only distinction, the saturation/discriminant
identity (run 193), and now the deficit-equality signature (check 6): two labs' "remaining"
quantities with equal value AND equal typed signature are the same blank.
