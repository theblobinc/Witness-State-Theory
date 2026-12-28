# WCAS 2026-12-27 11:53 PM — Collatz first-drop slack: triple table (a_{k-2}, a_{k-1}, s)

Provenance: WCAS run 20261227-2353, Mandate A / blank B-COLLATZ first-drop slack v5.
Definition (identical to wcas201): s = t_k - A_{k-1}, t_k = min{A : 2^A > 3^k}, first drop over odd starts 3..200001 (100,000 starts, exact integer arithmetic, 0 exceptions). Local probe: hidden_files/wcas202/probe.py, results.json.

## Result (exact, evidence not proof)
- s_min depends on the penultimate valuation a_{k-1} alone: s_min = 3 when a_{k-1} = 1, for EVERY a_{k-2} in {1,2,3,4,5,6,7,8}; s_min = 2 when a_{k-1} >= 2 for all observed (a_{k-2}, a_{k-1}) pairs EXCEPT (5,4), whose observed s_min = 3.
- So the (a_{k-1}=1, s<=2) forbidden cell found in v4 does NOT sharpen by conditioning on a_{k-2}: the constraint is a 1-step (penultimate-only) phenomenon in this range.
- Anomaly to resolve: pair (a_{k-2}=5, a_{k-1}=4) s_min = 3 (witness start 119807, k=32). Either a rarer forbidden cell or a finite-range artefact; cheapest probe: extend range to 1,000,001 restricted to that pair.

## Verdict
ITERATE. Blank v6 sharpened: prove a_{k-1}=1 => s>=3 (equivalently A_{k-1} <= t_k - 3 on that subclass) without reference to a_{k-2}; separately resolve the (5,4) anomaly at larger range.
Typed signature: prefix-slack typed state (t_k - A_{k-1}) conditioned on penultimate 2-adic valuation; mismatch set for a 2-step Markov explanation = empty except (5,4).
