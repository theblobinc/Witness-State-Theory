# WCAS run 204 — Collatz triple table at 1e7: (1,9) and (3,7) RESOLVED as artifacts; (7,5) persists, rare, single tail class (2026-12-28)
Provenance: WCAS run 204, 2026-12-28 12:28 AM America/Whitehorse; lab wst-arithmetic-synthesis-lab; Mandate A: Collatz blank chain v7 (from run 203).
Definition: s = t_k - A_{k-1} (wcas201 def); first-drop trajectory, exact integer arithmetic.
Exact verification (probe.py, results.json in run folder; all odd starts 3..10,000,001, N=5,000,000, 8.1 s):
- (1,9): s_min = 2 at 1e7 (was 3 at 1e6). Witness start 1397487, k=22, a-tail [1,1,9,2]. ARTIFACT — sub-blank CLOSED-FILLED.
- (3,7): s_min = 2 at 1e7 (was 3 at 1e6). Witness start 1275903, k=25, a-tail [1,3,7,3]. ARTIFACT — sub-blank CLOSED-FILLED.
- (5,4) control: s_min = 2, 146 realisations.
- (7,5): s_min = 3 PERSISTS at 1e7, but the pair is extremely rare: only 2 realisations in 5,000,000 starts — 945435 (k=67) and 1063615 (k=65) — and BOTH share the identical a-tail [1,2,1,7,5,3]. A single convergent tail class carries the whole pair so far.
- Penultimate rule: a_{k-1}=1 => s>=3 had ZERO violations in 5,000,000 starts (strengthened from 500,000). PROMOTE (computational; proof still owed).
Typed signature: first-drop slack s over penultimate pair; new component: tail-class identity of rare pairs. Witness layer typed; no bare zero.
Blank v8 (sharpened): (7,5) — is s>=3 forced by the tail class [1,2,1,7,5,3] itself (a local arithmetic constraint on the convergent class), or does a second tail class realising (7,5) with s=2 exist at larger range? Cheapest probe: characterise all tail classes realising (7,5) algebraically (inverse-tree / residue-class construction for the [..,7,5] suffix) before any 1e8 sweep.
Verdict: ITERATE; two of three v7 sub-blanks CLOSED-FILLED. Computational evidence only, NOT a proof.
Prize: live total read this run via prod4 sync_receipt.json (see run log); no new WCAS import this run.
