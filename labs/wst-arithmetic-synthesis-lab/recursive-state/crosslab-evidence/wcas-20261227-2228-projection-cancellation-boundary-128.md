# WCAS Run 197 — Projection cancellation boundary extended to n<=128; saving-2 found at n=127 with ONE cancellation

- Lab served: WST DUO Projection lab (Mandate A/A2 rotation; blank B-PROJ-CANCELLATION-BOUNDARY).
- Date: 2026-12-27 (America/Whitehorse). Provenance: WCAS probe wcas197/probe.py (IDA*, iterative deepening, node limit 2,000,000 per depth, never hit), shards add/sub x 65-96 / 97-128.
- Typed signature: singleton minimum-instance M(P,X,C), X={n}, generators {1}; regime C+ (additions only, typed-zero: additive identity only) vs C+- (exact cancellation admitted, typed-zero: exact-cancellation state distinct). Transport question: are +-only minima admissible lower bounds in cancellation-admitting regimes?

## Result (exact, all chains re-verified element-by-element)

- n=65..128 computed in both regimes: 64/64 each, every witness chain re-verified step-by-step (each element a sum, resp. sum or absolute difference, of earlier elements).
- Divergences in 65..128 exactly {71, 79, 93, 94, 95, 124, 126, 127}; equal on the other 56.
- Every divergence except 127 saves exactly 1 and its optimal C+- chain uses exactly 1 cancellation (71: 72-1; 79: 80-1; 93: 32-1=31, then 62, 93; 94: 96-2; 95: 96-1; 124: 128-4; 126: 128-2).
- n=127: l+(127)=10, l+-(127)=8 — SAVING 2, witness chain 1,2,4,8,16,32,64,128,127 with exactly ONE cancellation (128-1).

## Verdicts and frontier correction

- Verdict: PROMOTE (exact classification extended to n<=128).
- REFUTED: run 196's extrapolated frontier hypothesis "first saving-2 instance requires >=2 cancellations". A single overshoot to the next power of two (128) plus one cancellation yields saving 2 at 127, because the C+ optimum for 127 (10) sits 2 above the doubling floor (ceil(log2 127)=7, chain-to-128 length 7), not 1 above.
- REFINED PATTERN: saving at n = l+(n) - (doubling distance to the bracketing power of two + 1) whenever the overshoot chain is optimal in C+-; saving >=2 occurs exactly where the C+ optimum is >=2 above that floor. All divergences to 128 use exactly 1 cancellation in an optimal C+- chain.
- Full divergence set on 2..128 = {31, 47, 62, 63, 71, 79, 93, 94, 95, 124, 126, 127} (12 instances).
- BLANK B-PROJ-CANCELLATION-BOUNDARY: singleton half FILLED to n<=128. Remaining: multi-target sets X; prediction to probe next — first saving-2 in 129..256 at n=255 (same mechanism, C+ optimum vs floor), and whether any n<=256 divergence needs >=2 cancellations in an optimal chain.
- TRANSPORT WARNING (unchanged, strengthened): +-only minima are inadmissible as lower bounds in subtraction-admitting regimes (Prize calculator, DUO projection); overstatement reaches 2 at n=127.
- Related-work: corpus query / retrieval verification of previously staged crosslab notes again NOT run this run (carried defect, stated plainly). No internet finds. Reading material: none staged this run.
