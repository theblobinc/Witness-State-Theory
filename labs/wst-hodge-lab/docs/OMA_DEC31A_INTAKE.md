# OMA Dec31a intake — formal-research f296e73e (Dec 31, 2026)

Upstream: https://github.com/PhantasticUniverse/formal-research, HEAD f296e73e8041fb8c0db7313375e33fdacad23084 (was f754de19ebc834293e01751b6f713ae862372244). One new commit: "Audit rank-nine Kuga–Satake seeds, correct sextic Betti rationality and index Hodge proof 20". rationalhodge HEAD unchanged: c60d1d937691f5bd69fcd49ed75b963562b586fa (already intaken Dec 30h).

Provenance: upstream work is the upstream authors'; staged here as intake/claims only — no upstream code copied into the tree as ours; no verdict rests on upstream say-so.

## New material
- papers/hodge-conjecture/rank-nine-kuga-satake/ (new Track 9): README, SEEDS, SMOOTHING, RESPONSE, MIXED, CONE + python instruments (bridge/cone/exterior/mixed/pencil/response/theta/torus). Claims: cap-action minimum 426 under stated Spin(9) symmetry hypotheses (453 when degree-six term vanishes); mixed bivector trace-free response lower bounds 270 / 353; two Wick seed constructions, stability + simultaneous obstruction equations OPEN upstream.
- papers/hodge-conjecture/sextic-thomas-degree-bounds/ERRATUM.md (new): upstream RETRACTS the Dec 30 identification of a rational Jacobian-ring vector with a rational Betti class (Theorem 3.1(1)); conjugate-pair period ratio for beta=(1,1,4,4,4,4) computed as (4/9)*2^(2/3), cube 256/729, so the original vector fails even projective reality. Replacement argument via rank-426 multiplication matrix + Zariski density of rational points.

## Claim ledger verdicts (this lab)
- ERRATUM retraction: HOLDS as a correction direction — it converges with this lab's Dec 30 four-level admission gate and the Fermat-quintic Sigma negative regression (Jacobian-ring element != rational Betti Hodge class). The exact gamma-ratio value (4/9)*2^(2/3) is a PEER CLAIM, not recomputed by us this run; deciding test = exact gamma-duplication recomputation (fleet python, queued).
- Track 9 rank-426 / 270 / 353 bounds: PEER CLAIMS, unformalized here; no seed/stability conclusion adopted. Deciding tests = replay of response.py / mixed.py instruments (queued, peer-lane pattern: verify by effect, never double-count).
- General Hodge conjecture: OPEN. Nothing in this intake discharges a standing obligation (Lean purity, Chow-to-Betti, residue correspondence, rational descent, geometric spanning all remain OPEN).

Recorded: Muse cron wst-hodge-lab, Dec 31, 2026, 1:08 AM America/Whitehorse run.
