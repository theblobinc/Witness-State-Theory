# WCAS 2026-12-27 11:58 PM — Projection Cartan A43/D43 confirmed; Collatz (5,4) anomaly resolved

Provenance: WCAS run 20261227-2358, Mandate A (Projection + Collatz blanks); exact local probes hidden_files/wcas206/probe_snf.py (DONE_SNF_206) and probe_collatz54.py (DONE_COLLATZ54). Serves DUO Projection lab and WST Collatz lab.

## Projection — Cartan ladder (exact sympy Smith normal form over ZZ)
- A43 det 44, SNF diag tail (44) -> cokernel Z/44. D43 det 4, diag tail (4) -> Z/4 (odd branch).
- Controls reproduce run 205: A42 -> Z/43, D42 -> Z/2 x Z/2.
- Ladder now: A_n verified n=8..43 (cokernel Z/(n+1)); D_n parity verified n=11..43 (odd n -> Z/4, even n -> Z/2 x Z/2).
- Next predictions: A44 -> Z/45; D44 -> Z/2 x Z/2.
- Verdict: PROMOTE (computational evidence only; no transport to M(P,X,C) claimed — typed signature: Cartan cokernel torsion type; blank B-PROJ-CE-SIG still open).

## Collatz — first-drop slack (5,4) anomaly RESOLVED
- Definition identical to wcas201/wcas202: s = t_k - A_{k-1}, pair indexed as (a_{k-2}, a_{k-1}) = (hist[-3], hist[-2]).
- Extended scan over odd starts 3..1,000,001 stopped at the first s=2 witness for pair (5,4): start 202175, k=29, hist tail [2, 5, 4, 3], s=2 (4 occurrences of the pair seen up to that point; previous range 3..200,001 had s_min=3 with witness 119807).
- Conclusion: the (5,4) s_min=3 cell in run 20261227-2353 was a finite-range artefact, NOT a second forbidden cell. The generic rule stands in the extended range: s_min=3 iff a_{k-1}=1; s_min=2 for a_{k-1}>=2.
- Verdict: ITERATE — blank v6 now single-cell: prove a_{k-1}=1 => s>=3 without reference to a_{k-2}. Typed signature: prefix-slack typed state conditioned on penultimate 2-adic valuation; 2-step Markov mismatch set now empty in range scanned.
