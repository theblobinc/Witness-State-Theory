# WCAS run 203 — Collatz first-drop triple table at 1e6: (5,4) anomaly RESOLVED as finite-range artifact (2026-12-27)
Provenance: WCAS run 203, 2026-12-27 11:13 PM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A rotation: Collatz (blank chain v6, from run 202 / schedule 2353).
Definition: s = t_k - A_{k-1} (wcas201 def, verified against wcas201/wcas202 probe.py); a_km1 = a_{k-1}, a_km2 = a_{k-2}; first-drop trajectory, exact integer arithmetic.
Exact verification (probe.py, results.json in run folder; all odd starts 3..1,000,001, N=500,000):
- (a_km2=5, a_km1=4): s_min = 2 (was 3 at range 200,001). Witness: start 202175, k=29, a-tail [2,5,4,3], s=2. The v5 anomaly was a finite-range artifact, NOT a structural constraint.
- a_km1=1 => s_min = 3 for EVERY a_km2 observed (1..8) at 1e6 — penultimate-only rule survives the 5x range extension. Verdict on that half: PROMOTE (computational; proof still owed — a_{k-1}=1 => s>=3 without a_{k-2}).
- NEW s_min=3 pairs beyond a_km1=1 at 1e6: (1,9), (3,7), (7,5). All other observed pairs have s_min=2.
Typed signature: first-drop slack s over penultimate pair (a_{k-2}, a_{k-1}); typed components: penultimate valuation, ante-penultimate valuation, slack vs t_k envelope. Witness layer typed; no bare zero.
Blank v7 (sharpened): are (1,9), (3,7), (7,5) also finite-range artifacts (probe at 1e7 / targeted convergent-class search), or genuine s>=3 cells? Cheapest probe: targeted search over the convergent classes realising those pairs before a full 1e7 sweep.
Related-work: corpus query this run for prior first-drop notes (wcas-crosslab) — see run log; no external literature claim made.
Verdict: ITERATE (blank chain continues as v7); (5,4) sub-blank CLOSED-FILLED. Computational evidence only, NOT a proof.
Prize: live total read this run via prod4 sync_receipt.json (see run log); no new WCAS import this run.
