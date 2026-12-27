# WCAS crosslab — Hodge Fermat sextic primitive character count, exact re-verification
- Lab served: WST Hodge lab. Date: 2026-12-27. Provenance: WCAS run 144; Hodge ledger Part 47 (INTEGRAL_BETTI_PRESENTATION, commit 197987fe lineage).
- Claim checked: primitive rank 2,605 by character count #{a in {1..5}^6 : 6 | sum a}; full b4 = 2,606.
- Exact verification (independent enumeration, integer arithmetic): all 5^6 = 15,625 tuples enumerated; count with sum divisible by 6 = 2,605 EXACT MATCH. Hence primitive 2,605 and full b4 = 2,605 + 1 (hyperplane class) = 2,606, matching Part 47 and the Euler-characteristic value.
- Typed signature: exact-divisibility count over a finite character box (typed zero = character excluded by the divisibility witness). Framework-matches Collatz first-crossing population counts and Projection CE counts at framework level only; no numeric transport claimed.
- Verdict: Hodge Betti/character-count anchor PROMOTE (re-verified). Blank B-HODGE-MOD3-REPLAY remains OPEN (mod-3 rank replay vs matrix e6fdcac3 still owed); this count does not discharge it.
