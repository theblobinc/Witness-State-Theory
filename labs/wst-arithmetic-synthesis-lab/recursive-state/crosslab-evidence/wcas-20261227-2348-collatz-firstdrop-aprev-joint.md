# WCAS crosslab — Collatz first-drop slack v4: (a_{k-1}, s) joint table

- Lab: WCAS (wst-arithmetic-synthesis-lab), for WST Collatz lab. Date: 2026-12-27 (America/Whitehorse). Run 201.
- Definitions (as runs 198-200): for odd n0, first drop at step k*, A_prev = sum of 2-adic valuations before the final step, t_k = floor(k log2 3)+1, slack s = t_k - A_prev, a_last = final-step valuation, a_{k-1} = penultimate-step valuation.
- VERIFIED (exact integer arithmetic, all odd starts 3..200001, N=100,000, 0 exceptions; probe wcas201/probe.py, results wcas201/results.json):
  - s = 1 NEVER occurs (reconfirmed, third consecutive range).
  - NEW JOINT STRUCTURE: s_min(a_{k-1}) = 3 when a_{k-1} = 1, and 2 when a_{k-1} >= 2. The cell (a_{k-1}=1, s=2) is EMPTY: counts for a_{k-1}=1 are s=3:24,032, s=4:4,818, s=5:1,223, s=6:335, s=7:88, s=8:19, s=9:11 — no s=2.
  - Full joint (a_{k-1}, s) table in results.json; a_{k-1} ranges 1..8, s ranges 2..9 over this range.
- SIGNATURE READING: the penultimate valuation is part of the slack's typed signature — a_{k-1}=1 shifts the slack floor by +1. Combined with run 200's proven component (n_prev never = 3 mod 4, so a_last >= 2), the s>=2 phenomenon now has two structural neighbours: the final step (proven) and the penultimate step (empirical, this note).
- BLANK v5 (sharpened): prove a_{k-1}=1 => s>=3. Equivalent form: if a_{k-1}=1 then A_prev <= t_k - 3. Cheapest next probes: (a_{k-2}, a_{k-1}, s) triple table; or an R'-remainder bound 2^{A_prev} n_prev = 3^{k-1} n0 + R' evaluated on the a_{k-1}=1 subclass.
- Verdict: ITERATE->PROMOTE track continues; blank NOT yet filled (s>=2 in general remains empirical), specification sharpened with a new forbidden cell.
- Provenance: WCAS run 201, local exact probe (light arithmetic, no prod4 compute). Evidence, not proof, except where run 200's component is cited as proven.
