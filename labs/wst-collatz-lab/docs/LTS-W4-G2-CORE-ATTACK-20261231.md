# W4 G2-CORE attack — census to length 22, CF/lattice bound-form tests

Work identity: `collatz-w4-g2-core-attack-20261231`. Date: 2026-12-31
(America/Whitehorse). Lab: WST Collatz lab. Recovery class: **(b) — partial
work landed; the brief was completed from that state.**

## Lane history and recovery

This work item was dispatched twice (the original lane and a re-dispatch at
Dec 31, 2026, 3:06 AM); both agent lanes ended without a final report. The
re-dispatch's detached server-side drivers survived it, and this recovery
lane collected and completed their work rather than re-running it:

- Staging (recurrence share, `w4g2core-20261231/`): `driver.py` — an exact
  stdlib reimplementation of the W4 candidate-bound sweep classification
  (identical definitions to `tools/w4_sweep_20261231.py`), with modes
  roots / shard / run / merge / analyze.
- A length-≤18 replication run on prod3 was already complete
  (`rep18-prod3-receipt.json`, rc 0).
- The beyond-18 census (`driver.py run 12 22 4`, root length 12, word
  lengths to 22, overshoot 4; 8,046 root shards) was still running detached
  on prod3 and vm1 when the recovery began. Both runs were left alone and
  collected on completion.

No file in the lab tree carried this work_id before this record; the
obstruction record it attacks is
`docs/LTS-W4-CANDIDATE-BOUND-ATTACK-20261231.md` (sha `1f537d99…`), and the
WCAS avenue is COLLATZ-W4-G2-CORE (note
`wcas-crosslab-20261231-w4-g2-core.md`, sha `732a1522…`).

## Replication control (driver fidelity)

The length-≤18 replication reproduces the original W4 sweep exactly on
every recorded field (merged sha `a6a0f57977e4395bcf34b44aefe4ed8be3d6ac411a0874d18969ebfdb02b5acb`):
5,830,290 first-crossing words; 0 violations of the candidate bound
N ≥ E; core class empty; exactly one residual word, (2) (E = 1, discharged
by the length-1 theorem); minimum N/E = 64/23 at word (1,4); minimum margin
Rg·E/S = 329/73 at word (1,1,2,3); minimum v₂(N) for k ≥ 2 is 6 at (1,4),
exactly the quantization lemma's prediction. The beyond-18 results below
therefore rest on a verified-faithful instrument.

## Census of first-crossing words to length 22

Complete census, exact integer arithmetic, every realizer verified by
orbit simulation inside the driver. Total: **312,346,960 first-crossing
words** of lengths 1–22 (prod3 merged sha
`4a8ab4939bef4bfdb5ff9d90fea8f2dd730c6f637a0bedd9d035d5ca2373c062`).

New lengths (the t₀-gate fires for **every** word at each of these
lengths; the h-gate is never needed; residual and core counts are zero):

| length k | words | t₀-gate | residual | core | violations |
|---|---|---|---|---|---|
| 19 | 9,502,350 | 9,502,350 | 0 | 0 | 0 |
| 20 | 29,683,365 | 29,683,365 | 0 | 0 | 0 |
| 21 | 67,361,480 | 67,361,480 | 0 | 0 | 0 |
| 22 | 199,969,475 | 199,969,475 | 0 | 0 | 0 |

Over the full range 1–22: candidate-bound violations **0**; the residual
class (neither gate fires) contains exactly one word in total, (2), with
E = 1 — the core-class window statistic `resid_window_min` is empty and
`resid_below_count` is 1 (that same word). The **core class is empty at
every length ≤ 22** (it was empty ≤ 18; the gate-silent core enumeration
probe the WCAS avenue called for is now discharged to depth 22).

Global extrema are unchanged from the ≤18 sweep — no new near-miss
appears at lengths 19–22:

- minimum N/E = 64/23 ≈ 2.7826 at (1,4) (k = 2);
- minimum margin Rg·E/S = 329/73 ≈ 4.5068 at (1,1,2,3) (k = 4);
- minimum v₂(N): 3 at k = 1 (word (2), N = 8); 6 for k ≥ 2 (word (1,4));
- minimum drop Rg − m = 2 at (2).

Near-miss characterization: the near-miss set of the candidate bound is
exactly the small extremal words above. At lengths 19–22 the t₀-gate is
not merely sufficient but universal — every word's least displacement
residue t₀ exceeds H = ⌊(k−1)/6⌋ — so in this range the interlock the
avenue recorded (smallest relative residues occurring where the t₀-gate
is overwhelming) is total rather than statistical: there are no
gate-silent words at all beyond length 1's degenerate E = 1 case.

## Continued-fraction / lattice bound-form tests

`driver.py analyze` on the merged census (analysis sha
`616c8e82dc7e811a944c916e11cb76ddeab3a6c40635bd559d05a7ef6da4faee`):
the deterministic sample (FNV-1a(word) ≡ 0 mod 2047) of 152,935 words
plus all 52 special words (residual, band, core, and minimum-margin
records) — 152,987 words tested. For each word the test computes the
continued-fraction denominators of P/(2D) = 3^k/2^{A_k+1} and two
sufficient exclusion conditions: condA (D·E > |c_p|·S, with c_p the least
absolute residue of D − S mod 2D) and condB (no convergent denominator
q ≤ S/E has a multiple in [r_p, S/E], r_p the longest proper prefix's
least realizer — the Lemma 4 exclusion form), plus Gaussian reduction of
the graph lattice of x ↦ xP mod 2D.

- **CF-conclusive: 152,987 of 152,987.** condA holds for 123,836;
  condB-only for 29,151; the CF-core (neither condition) is **empty** —
  on this sample, no word survives both convergent-denominator tests, so
  the CF bound form excludes every sampled word from the core class
  independently of the displacement gates.
- The Gauss-reduced shortest basis vector's first component x₁ is a
  continued-fraction denominator of P/(2D) in **all 152,987** cases
  (x1_is_denominator) — the lattice and CF pictures coincide on the
  sample, as the avenue's approach 1/2 framing predicts.
- The naive shortest-vector bound form does **not** carry by itself:
  λ₁² > Rg² for 17 sampled words (naive_lambda_fails) — a plain
  λ₁-based lower bound on Rg is refuted as a universal instrument on
  this data; the conclusive instrument is the convergent-denominator
  conditions, not λ₁ alone.
- Legendre-regime self-checks pass throughout (legendre_bad = 0);
  the minimum condA ratio D·E/(|c_p|·S) over the sample is
  681499238072320/35816974561651703 ≈ 0.01903, attained at a length-17
  word (that word is conclusive via condB).

## Cross-node verification

- Six census shards recomputed independently on vm1 (indices 1, 999,
  2500, 4321, 6000, 8045) are **byte-identical** to the prod3 shard
  files (sha256 compared per shard; `finish-receipt.json` in staging).
- The independent full census on vm1 (same driver invocation, 64
  workers) was still running when this record landed — 6,755 of 8,046
  shards complete, running total 269,507,725 words, converging on the
  prod3 total — and its merged-sha comparison is QUEUED under this
  work_id: the run merges itself and writes `censusA-vm1-receipt.json`
  in the staging folder, to be collected by the lab's next run. The
  cross-node verification in hand for this record is the byte-identical
  shard subset above plus the exact length-≤18 replication.

## Verdict

**W4-G2-CORE remains OPEN.** Nothing here discharges the universal
least-residue bound: the census is finite (lengths ≤ 22) and the CF
tests are a deterministic sample, not an exhaustion of lengths 19–22 at
the per-word level (the census itself is exhaustive at those lengths,
and its gate classification is per-word exact — what remains unproved
is the bound for arbitrary length). What this lane established, all by
exact computation with receipts in the staging folder
`w4g2core-20261231/` on the recurrence share:

1. The core class is empty for every first-crossing word of length
   ≤ 22 (306,516,670 words beyond the previous length-18 frontier),
   with the t₀-gate universal at lengths 19–22.
2. The candidate bound N ≥ E has zero violations in 312,346,960 words.
3. The near-miss set is unchanged and consists of the known small
   extremal words; no new near-miss structure appears at lengths 19–22.
4. The continued-fraction bound form (condA/condB) is conclusive on
   every one of 152,987 sampled/special words, and the Gauss-reduced
   lattice's shortest vector always lands on a CF denominator — while
   the naive λ₁ bound form is refuted on 17 words. The avenue's
   remaining route is therefore a proof that condA or condB must hold
   for every word (a statement about the CF of 3^k/2^{A_k+1} under the
   non-crossing prefix constraints), not a shortest-vector estimate.

Computational evidence only; nothing in this record is labelled proof.
