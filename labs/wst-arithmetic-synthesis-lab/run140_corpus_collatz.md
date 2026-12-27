# WCAS run140 - Collatz threshold signature + related work (2026-12-27)
Provenance: WCAS run 140, 2026-12-27 11:26 AM America/Whitehorse; lab wst-arithmetic-synthesis-lab; sources: Collatz lab STATE (prod4 light read), verified run receipts 722-740 (MEMORY/state-dec25), corpus queries QCOL/QR139/QR132 this run (see run140 log).
Mandate A rotation: Collatz. Item: step-threshold signature structure + (63,34) tight-class mechanism.
Typed signature: threshold function A(k*) = minimal A attaining first-crossing at step threshold k*; typed-zero behaviour: exact divisibility / first-crossing residual (witness layer, no bare zero). Verified values: A4>=7, A5>=8, A6>=10, A7>=12, A8>=13, A13>=21, A14>=23, A15>=24, A16>=26 (global form, runs 722-740).
Exact increment check (this run, integer arithmetic on the verified values): consecutive increments are only +1 or +2 (4-8: +1,+2,+2,+1; 13-16: +2,+1,+2). No +3 increment in any verified consecutive pair. This SHARPENS blank B-COL-THRESH: the cheapest probe is A9/A10 consecutive values - a +3 there would break the {1,2}-increment pattern; {1,2} there extends it. Pattern is a hypothesis from verified data, NOT a theorem.
Minimal-A lemma: REFUTED as stated (run739), refined (run740): argmin of R_g/U_Q at A in {A_min, A_min+1}, exceptions exactly k* in {12,18,24,25}, decided by word-shape term S/D (exceptions: best A_min class S/D >= ~1.19, winning A_min+1 class S/D <= ~0.44). (63,34): hdual tight class, min ratio R_g/U_Q ~= 1.74724 over 362 residual starts (run731).
Cross-domain: threshold-signature shape (minimal realizer + {1,2} increments) is the Collatz instance of the shared minimum framework R(T,S) (Prize) / M(P,X,C) (Projection) - signature MATCH at framework level (minimal-cost realizer, exact verification); no numeric transport claimed.
Blank B-HODGE-MOD3-REPLAY: OPEN (prerequisite working fleet path; fleet census id 2c6802301237390bdae5016c080825ce still submitted-only per run140 receipt check).
Blank B-PROJ-CE-SIG: OPEN (run138).
Retrieval verification: QR139/QR132 queried this run - see log lines; a no-hit is recorded as a defect, not a silent drop.
Prize live total/disk: see run140 log.
