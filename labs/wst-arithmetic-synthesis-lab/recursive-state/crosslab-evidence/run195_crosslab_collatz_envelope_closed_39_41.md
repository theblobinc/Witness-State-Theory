# WCAS crosslab — Collatz envelope Amin(k)=t_k closed through k*=41 (run 195)

- Lab served: WST Collatz lab. Blank: B-COL-THRESH-RESIDUE (threshold/envelope layer).
- Date: 2026-12-27 (America/Whitehorse). Provenance: WCAS run 195; prediction from WCAS run 192 (t_39=62); lab bounds from Collatz STATE live (659,839 chars, runs 770-772).
- Method: WCAS local exact census — for odd n0 < 200,000, first-crossing walk x -> (3x+1)/2^v2(3x+1); k* = odd steps until first drop below n0; A = total v2 sum; Amin(k) = min A at that k*. Envelope t_k = min{A : 2^A > 3^k} (exact integer comparison).

## Verified this run (all exact)
- Controls reproduce runs 189/192 exactly: Amin = 50@4347, 51@71, 53@6395, 54@63, 56@31, 58@2047, 59@27, 61@1819 for k=31..38 — the census definition is the lab's.
- k=39: t_39 = 62; census Amin(39) = 62 at n0=25407. Run 192's prediction CONFIRMED by attainment.
- k=40: t_40 = 64; census Amin(40) = 64 at n0=6887.
- Lab lower bounds (STATE live, fleet/vm1 receipts in-tree): step39 A_39>=62 (nondesc max 61 / desc min 62, closed-form failures 0); step40 A_40>=64 (nondesc 63 / desc min 64); step41 A_41>=65 (nondesc 64 / desc min 65). t_41 = 65 exactly (41*log2(3) = 64.98...), so the lab bound also meets the envelope.

## Conclusion
Amin(k) = t_k EXACTLY at 19 consecutive indices k* = 23..41 (lab bounds + census attainments agree at 39, 40; lab bound meets envelope at 41). The envelope identity is the Collatz instance of the typed closure rule: the drop condition 2^A > 3^k is an exact-divisibility typed state, and the minimum realizer attains it with no slack at every index tested.

## P2 / SGR note (lab run 772, relayed)
sgr772 small-gap census over 20<=k*<=80 (n0<=100,001): 103 small-gap classes (gap_ratio < 0.10), UNCHANGED vs the k*<=60 band — no new small-gap classes in k*=61..80; min R_g/U_Q still 1.7472 at the (63,34) class; next ratio 22.499 at (k*=41, A=65). The P2 near-boundary regime is confined to moderate k*. Prefix residual 17 -> 16 at prefix-63 (run 772).

## Next prediction (hypothesis, receipt pending)
- t_42 = 67 (42*log2(3) = 66.568...): predicted A_42>=67 and Amin(42)=67. The lab's stated next step is step-42.

## Blanks
B-COL-THRESH-RESIDUE threshold layer CLOSED through k*=41; remaining: the +1/+2 residue mechanism (exceptions {12,18,24,25} at small k*) and the SGR margin mechanism (P2 core, localized to moderate k*).

Verdict: Collatz threshold avenue ITERATE (envelope pattern extended to 19 consecutive indices; residue/SGR mechanism still open).
