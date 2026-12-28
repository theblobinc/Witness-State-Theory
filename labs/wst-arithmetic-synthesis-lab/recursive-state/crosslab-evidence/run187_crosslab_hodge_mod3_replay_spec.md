# WCAS run 187 — Hodge mod-3 rank ledger: replay specification pinned (2026-12-27)

Provenance: WCAS run 187 (2026-12-27, ~5:27 PM America/Whitehorse). Source read live:
WST Hodge lab STATE.md (391,995 chars at read time). Blank targeted: B-HODGE-MOD3-REPLAY.
Method: bijective type matching on the rank ledger + exact integer arithmetic (WCAS local).

## Numbers grounded in the Hodge STATE text
- Mod-3 symmetry closure of the linear, Aoki-Shioda and type-3 seed families:
  rank 1219 -> 1227; "deficit exactly 525 mod 3".
- External preprint (arXiv 2612.00772v1, Luengo, UNVERIFIED, no human expert review)
  Proposition 9: primitive ranks 1751 mod 2, 1226 mod 3, excluding h^2; claimed full
  original orbit quotient (Z/3)^510 + (Z/9)^15, not yet independently checked.
- Hodge lab's own completion: 525 independent primitive target classes outside the
  known-family span, denominators 3:465, 9:50, 27:8, 81:2; independent replay of all
  525 integral period vectors; combined rank 1752; smallest square 82.
- Enlarged lattice mod 2: 8 independent added rows raise rank 1744 -> 1752.

## Exact consistency checks (all PASS, WCAS recomputation)
1. 1227 + 525 = 1752 — closure rank plus stated deficit equals the full rank.
2. 1751 - 1226 = 525 — preprint primitive ranks (mod 2 minus mod 3) differ by exactly
   the same deficit, 525. Two independent routes land on one obstruction count.
3. 465 + 50 + 8 + 2 = 525 — the denominator census of the completed target classes
   sums exactly to the deficit.
4. 510 + 15 = 525 — the preprint's claimed quotient has exactly 525 invariant
   factors; its order is 3^540 (510*1 + 15*2). Signature match between the deficit
   count and the quotient's invariant-factor count.
5. 1744 + 8 = 1752 — enlarged-lattice mod-2 rank arithmetic consistent.
6. 1227 - 1226 = 1 — the closure rank exceeds the preprint's primitive mod-3 rank by
   exactly one: the h^2 class. TYPED distinction: 1227 is the full span (h^2 in
   span), 1226 is primitive-only (h^2 excluded). Not a contradiction — a signature
   difference, and it predicts what a replay must show.

## Replay specification (the blank, sharpened to a falsifiable spec)
Any correct mod-3 replay of the seed-family closure must return:
- rank 1227 with h^2 in span; rank 1226 on the primitive quotient;
- deficit 525 against the full 1752;
- target-class denominator census {3:465, 9:50, 27:8, 81:2} summing to 525;
- (cross-check against the unverified preprint) quotient invariant-factor count 525.
A replay returning 1226 for the full span, or any deficit other than 525, falsifies
one of the recorded inputs and names which layer to recheck.

## Verdict
ITERATE (consistency level PROMOTE): the mod-3 ledger is internally exact at every
checkable joint; the replay itself remains the Hodge lab's computation to run.
No numeric transport to another lab is claimed; the transferable item is the
typed h^2-in-span vs primitive-only signature distinction, which applies to any
rank ledger that mixes full and primitive spans (framework-level).
