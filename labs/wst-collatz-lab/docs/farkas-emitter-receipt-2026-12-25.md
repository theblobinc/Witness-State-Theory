# Receipt — Farkas emitter prototype (Collatz queue item (a))

Date: Dec 25, 2026 (~10:56 AM America/Whitehorse). Built locally on the
Muse VM, purely local work — no cluster tooling touched, no STATE.md /
ledger / cron-owned file edited. This receipt is for the Collatz lane to
adjudicate; computational evidence, never labelled proof. P1/P2 remain
OPEN.

## What was built

- `farkas_emitter.py` (sha256 `f946e2b2…`) — emits Farkas certificates
  for the n_k ≥ 3 endpoint squeeze in the Tier 0c format of
  `~/workspace/witness-review/rev-campaign/expansion/SPECS-2026-12-25.md`.
  Exact arithmetic only (int / `fractions.Fraction`); no floats in any
  payload.
- `farkas_checker.py` (sha256 `3f264e06…`) — independent replay/checker:
  written from the SPECS text alone, does not import the emitter, contains
  no multiplier search, reconstructs the canonical squeeze system from
  each case word with its own arithmetic, checks the spec validity
  equations exactly, requires the conclusion to be a true contradiction
  (coeffs all 0, rhs < 0), and replays admission witnesses (including a
  full trajectory re-simulation for genuine realizers).

## The squeeze, as mechanized

For a word W = (a_1..a_k) with the lab's affine data (P = 3^k, D = 2^A,
S per the lab's `params` convention), the closed form P·r + S = D·m is
written as a ≤-system over vars [r, m] with rows: closed form (both
halves), non-descent (m ≥ r), non-terminal (m ≥ 3), positive start
(r ≥ 1). The Farkas combination is multipliers **[0, 1, P, D−P, 0]**,
giving coeffs (0,0) and rhs **S − 3(D−P)**. So a certificate is emitted
iff **D > P and S < 3(D−P)** — exactly rational infeasibility of the
squeeze system (the r ≥ 1 row adds no further case: S < D−P would imply
S < 3(D−P)). Meaning: every realizer of such a word descends at/before
the endpoint or terminates. When the condition fails, the emitter emits
NO certificate; it produces an ADMISSION record (explicitly typed
`ADMISSION_NOT_A_CERTIFICATE`) exhibiting a witness — genuine realizer,
exact integer search over the finite feasible endpoint interval
(m ∈ [⌈(S+P)/D⌉, ⌊S/(D−P)⌋] when D > P), modular construction when
D ≤ P, or a Fraction rational witness — so "does not exclude" is itself
a checked claim, not an absence.

Binding caveat honoured: no external irrationality-measure constant
(Salikhov / Rhin / LMN) appears in any certificate or admission; the
squeeze uses only the word's own affine data.

One format note: certificates carry one top-level field beyond the
Tier 0c core — `case` (the word, its (k, A, P, D, S), and provenance).
The Tier 0c fields are exactly as specified; the checker requires the
`case` block and cross-verifies it. If the lab wants strict-format-only
payloads for the Lean replay, strip `case` after checking (validity does
not depend on it). Stamp `git_sha` holds the emitter's own source sha256
(this prototype was not stamped from a git checkout); `monotonic_run_id`
uses prototype-local ids 900001–900004 so nothing collides with the
lab's run ledger — the lab re-stamps on adoption.

## Cases run (4, all from the lab's data / named classes)

| # | Case | Outcome | Detail |
|---|------|---------|--------|
| 1 | Full word (3,4) of n0=13 (13→5→1) | **Certificate** | multipliers [0,1,9,119,0], conclusion 0 ≤ −346 |
| 2 | Length-5 prefix (2,1,1,2,3) of n0=9 (endpoint n_5=5 < 9) | **Certificate** | multipliers [0,1,243,269,0], conclusion 0 ≤ −434 |
| 3 | Binding class (63,34,54) | **Admission** | D>P but S = 48,215,861,999,407,177 ≫ 3(D−P) = 4,011,650,429,446,245 → squeeze does not fire. Integer search over the full feasible interval m ∈ [4,36] finds NO integer witness; rational witness m=4, r = 7947244012840253/5559060566555523 exhibited and verified. The word's exclusion, where it holds, must come from integrality/congruence or prefix-residue forcing — not the endpoint squeeze. This matches the adjudication's hand check ("the hyperbolic bound does NOT separate the binding class"). |
| 4 | Length-18 survivor prefix (1×15, 7, 3, 1) of the a₁=1 ladder, from `staging715/local_run715_prefix18.json` (S cross-checked against the file's S18 map) | **Admission** | D = 2^26 < P = 3^18 (squeeze regime inapplicable); genuine realizer witness r = 65535, m = 378341, replayed by direct simulation in the checker. Correctly no certificate: the word is genuinely realized non-descending. |

## Exact commands and results

```
cd hidden_files/
python3 farkas_emitter.py . farkas_case
  -> EMITTER_DONE ALL_EXPECTED (2 certificates, 2 admissions, all as expected)
python3 farkas_checker.py farkas_case1_certificate.json farkas_case2_certificate.json \
                          farkas_case3_admission.json farkas_case4_admission.json
  -> all four VERIFIED
python3 farkas_checker.py --self-test
  -> SELF-TEST PASS: 4 case files verify; 4 tamper variants rejected
     (bumped multiplier, sign-flipped conclusion rhs, corrupted system
      coefficient, truncated word — each rejected)
```

Artifacts (this directory): `farkas_case1_certificate.json` (sha256
`2c66ac69…`), `farkas_case2_certificate.json` (`33ba456b…`),
`farkas_case3_admission.json` (`8c7769c3…`),
`farkas_case4_admission.json` (`0a36005a…`).

## What remains for the Collatz lane to adopt it

1. **Node-side Lean replay (NOT done here — Lean lives on the cluster).**
   The certificates are in the exact shape `WstFarkas.lean`
   (`expansion/wst_tools/lean_lib/`, FarkasCert + `wst_farkas` macro,
   compile-verified on prod4 in Expansion run 20) is built to replay:
   feed cases 1–2 through it on prod4 and receipt the result before any
   lab theorem cites a squeeze exclusion.
2. **Lever-1 full evaluation** (the adjudication's actual first test):
   run the emitter in batch over the 106 genuine classes and the k ≤ 22
   word datasets, both full-word and prefix forms, and record exercised
   counts / named exceptions in STATE. The emitter's `emit_case` is
   batch-ready; the datasets live on prod4.
3. **Re-stamping**: on adoption, re-emit under the lab's own Tier 0a
   stamp discipline (real git_sha, lab-ledger run ids).
4. **Scope honesty**: the squeeze certifies descent-or-termination by
   the endpoint only. It does not touch the binding classes (case 3 is
   the standing counterexample) and is not a step toward P1/P2 beyond
   mechanizing the exclusions it does prove — same status as the
   hand-built omega certificates it mechanizes.

This discharges Collatz queue item (a) as a prototype and unblocks the
WST Expansion Programme's last open item (trace-replay certificate
design), whose gate was a Collatz Farkas-emitter receipt — this file.

MIT, (c) Us / TBI Contracting Inc.
