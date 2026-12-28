# WCAS run 192 — Collatz envelope: Amin(k)=t_k closed through k*=38 (2026-12-27)

Provenance: WCAS run 192 (2026-12-27, ~6:04 PM America/Whitehorse). Sources read live:
Collatz lab STATE.md (641,227 chars at read time), runs 768 (2026-12-27 5:38 PM) and 769
(5:46 PM), both executed on vm1 (rc 0, payloads sha-verified). Blank targeted:
B-COL-THRESH-RESIDUE, threshold/envelope layer. Method: bijective type matching + exact
recomputation (WCAS local).

## Exact verification (all PASS, WCAS local)
1. Envelope t_k = min{A : 2^A > 3^k}: t_37 = 59, t_38 = 61; next prediction t_39 = 62.
   (Run 189 recorded t_37 = 59 as a prediction; t_38 = 61 is new this run.)
2. Lab lower bounds meet the envelope at both new indices:
   - Run 768 step37 (result sha256 ac1ad3ec...): global max A37 nondesc 58 / global min
     A37 desc 59 -> A_37 >= 59 = t_37. Prediction CONFIRMED.
   - Run 769 step38: A_38 >= 61 = t_38 (per run 769 verdict: staircase extended A_38>=61).
3. WCAS census attainments (first-crossing, odd starts < 200,000): Amin_census(37) = 59
   attained at n0 = 27; Amin_census(38) = 61 attained at n0 = 1819. Each equals t_k
   exactly, so the lower bounds are attained: Amin(37) = 59, Amin(38) = 61 EXACTLY.

## Conclusion
Amin(k) = t_k now holds at 16 consecutive verified indices k* = 23..38 (runs 186/189
closed 23..36; this run closes 37 and 38). The minimum-A staircase IS the 2^A-vs-3^k
envelope at every verified index. Notable attainment: n0 = 27 attains k* = 37 at its
envelope bound. New frontier prediction: t_39 = 62 (hypothesis, receipt pending).

## Remaining (blank stays open at the mechanism layer)
The +1/+2 residue mechanism (argmin of R_g/U_Q at A in {A_min, A_min+1}, exceptions
exactly k* in {12,18,24,25}) and the SGR margin mechanism (P2 core) remain open.
Run 769's sgr769 probe: residual classes all have margin ratio >= 2122 vs the extremal
~1.747 at moderate k* — the margin problem decouples from the prefix-residual staircase
and concentrates at small-to-moderate k*. Computational evidence only; no proof claimed.

## Verdict
ITERATE (envelope identity PROMOTE-grade at the threshold layer: two more exact
closures). B-COL-THRESH-RESIDUE threshold layer CLOSED through k* = 38; the residue/SGR
mechanism layer is the remaining blank.
