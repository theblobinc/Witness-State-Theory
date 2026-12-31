# Obligation drafts — landing verification and independent re-qualification (Dec 31, 2026)

work_id: `hodge-obligation-drafts-land-20261231`. Lane: main-chat subagent,
formal-obligation lane A. All heavy compute on prod3 (podman carrier,
`docker.io/library/wst-lean:v4.35.0`, podman digest
sha256:8495e38c8a8a9410d16e5ffa351f05d9508bbc0f148d013929c58b5200931a42 —
the Dec 27 fleet build; Lean 4.35.0, Mathlib 56a00585). prod4 carried
coordination and light reads only. vm1 was not used (its podman lacks the
wst-lean image; prod3 alone carried the pass, as in the Dec 30 pass).

## Landing state found (verified by sha, Dec 31, 2026)

The four Dec 27, 2026 goal-workspace drafts were already in tree `lean/`
when this lane checked — landed by the Dec 30, 2026 main-chat lane, whose
full record is the "Qualification update — Dec 30, 2026" section of
`docs/proof-obligations.md`. This lane re-verified every landed file by
sha256 against the goal-workspace drafts; it did not re-land or overwrite
anything.

| Module | Draft sha256 (goal workspace) | Tree sha256 (verified Dec 31) | State |
|---|---|---|---|
| HodgeDescent.lean | 05a6fa271c5cb066204c066c1152b39f1509e50cf895823ad3f9f3e7e0205d36 (4,254 B) | 05a6fa271c5cb066204c066c1152b39f1509e50cf895823ad3f9f3e7e0205d36 | landed as-is |
| HodgeResidue.lean | 4149f9b453921dd11ca6736f6fb8a9500ef7e9b34e428f2d25029e3629c55237 (3,430 B) | 4149f9b453921dd11ca6736f6fb8a9500ef7e9b34e428f2d25029e3629c55237 | landed as-is |
| HodgeCycleClass.lean | 8da3652e23a8f09dd4a4997e1fd1ac6401ab141d45a626c45331b252387ee872 (4,174 B) | 8da3652e23a8f09dd4a4997e1fd1ac6401ab141d45a626c45331b252387ee872 | landed as-is |
| HodgeSpanning.lean | 2d4df106bf966993c5146588e52d71cb610476d70f38513194fed3405b4ed45b (2,724 B) | 7a0aacb301150c7956e757eef6a9c6a427815bc39ddec5689571eb116498ed83 (2,822 B) | landed, then two statement-preserving fix cycles by the Dec 30 lane (comment-only `+/-1` → `±1` at lines 24 and 33 — the `/-` opened a nested block comment; three narrow imports added: `Mathlib.Algebra.GroupWithZero.Basic`, `Mathlib.Tactic.NormNum`, `Mathlib.Tactic.Ring`). No statement changed. |

## Independent re-qualification (this lane, prod3, Dec 31, 2026)

Byte-identical copies of the four tree files (shas above, re-verified on
the staging share) were compiled fresh in the pinned fleet image.
Staging: recurrence share `oblig-qual-20261231/` (driver `driver.py`
sha256 647fab225065959d745d3ceb6d8459f0cf41e536256bd00e812aadcffc199225;
per-file logs under `logs/`). Axiom audit = the modules' own
`#print axioms` lines in each compile log. No `native_decide` occurs in
any of the four modules (grep-verified on the drafts), so no
native-evaluation trust arises anywhere in this set.

| Module | rc | Time | Compile-log sha256 | Axiom audit (from the log's `#print axioms`) | Verdict |
|---|---|---|---|---|---|
| HodgeDescent.lean | 0 | 33.2 s | d451c134acd3296d8931910c87c1c29d4d699966622f5f7c813983cedbfd8dc3 | negDigit_involutive, fixedCount, lexSmallerCount, lexGreaterCount, galoisOrbitCount, censusSplit: no axioms; negSum_preserves: [propext, Quot.sound]; sorryAx absent | **QUALIFIED** (independent confirmation) |
| HodgeSpanning.lean | 0 | 13.3 s | 5d1aa2ed2d9eeeabbb8ae0e6f2f53a1ba12926c691f11aec606d95072f147317 | traceDigit_pm_one, blockDet1_ne_zero, spanningRankTotal: no axioms; blockDet2, blockDet2_at_pm_one: [propext, Quot.sound]; blockDet2_ne_zero: [propext, Classical.choice, Quot.sound]; sorryAx absent | **QUALIFIED** (independent confirmation) |
| HodgeResidue.lean | 0 | 81.2 s | edd0ad4fbace7fed1edc58b99a78ad68b3922fb1686c54064520c3540c121b36 | partnerDigit_involutive, partnerFixedMiddle, partnerCensusSplit: no axioms; partnerSum: [propext, Quot.sound]; sorryAx absent | **QUALIFIED** (independent confirmation) |
| HodgeCycleClass.lean | 1 | 11.8 s | 95edf69d036797322d67343f5f29704d1fde1a60cb4e5488c00d47ba3efd564c (this lane; the Dec 30 lane's error log sha 925aef5b… differs in text, same verdict) | audit not reachable — compile fails. First error: 36:39 "expected token" (the `=ᶠ[t]` notation in `negTuple_involutive`'s proof fails to parse; the constants it names do not exist in the pinned Mathlib) | **FAILED** — exact obstruction in the staging section below |

For the three qualified modules, this lane's compile logs are
byte-identical to the Dec 30 lane's recorded logs (same sha256) — two
independent passes, one result.

## HodgeCycleClass staging isolation (this lane)

The tree file stays exactly as landed (sha 8da3652e…). On a staging copy
only (`oblig-qual-20261231/src/HodgeCycleClassStaging.lean`, sha256
6ac20e215237fa0c6b942433818538647b0f6cd2be59229fe9077b368b434eed), the
two proof scripts that name constants absent from the pinned Mathlib
were repaired without touching any recorded statement: the
`List.map_congr` / `=ᶠ[t]` step in `negTuple_involutive` was replaced by
a direct induction, and the `List.sum_map_sub_nat` step inside
`canonRep_sum` was replaced by an induction-proved helper
(`negTuple_sum`). Result (staging v3, sha256
cf2c2c97a371157e2a0c906c3df3ba16e5a0b63bc43ff73bffd1b6a92f0cb8a6,
6,918 B; compile rc 1, 2.7 s, log sha256
df9832c100e9522ee5982dfcf6f4d66bcc2554064a227999b679d18907009044):
with all proof-script defects repaired — the two nonexistent-constant
steps replaced by inductions, plus a lex-order antisymmetry helper the
draft's `canonRep_neg` proof also needs (its both-ways case otherwise
leaves `negTuple t = t` unsolved), and a case-split repair of
`canonRep_idempotent` — the staging copy compiles every recorded
theorem except `canonRep_sum`, and its ONLY error is that theorem's
residual goal: line 163:2, case neg, `⊢ 6 * 6 - t.sum = t.sum`, which is
unprovable without a `t.sum = 18` hypothesis. The staging copy's own
`#eval` lines print the deciding counterexample in the same log:
`canonRep [4, 1, 1, 1, 1, 1] = [2, 5, 5, 5, 5, 5]`, whose sum is 27,
against the tuple's sum 9. The four repaired theorems audit at
[propext, Quot.sound] only; `canonRep_sum` shows sorryAx solely as the
artifact of its failed proof. (Earlier staging iterations, superseded:
v1 sha256 6ac20e21…, v2 sha256 5190eac8… — repair attempts whose own
script defects the v3 pass fixed.)

Conclusion: `HodgeCycleClass.lean` cannot be qualified by any
statement-preserving fix. The single remaining obstruction is the false
statement `canonRep_sum` itself; the repair is a statement change (add
the census hypothesis `t.sum = 18`, under which the claim holds), which
is Hugh's drafting decision (recorded Dec 30, 2026) and was not made
here. The tree file was never edited by this lane.

## What this does and does not discharge (per obligation)

- **Formal rational descent** (served by HodgeDescent): the finite layer
  is QUALIFIED — Galois orbit counts on the sextic census (1 fixed,
  875 + 875, 876 orbits, census split 1,751). The geometric
  rational-descent obligation (formal correspondence) remains OPEN.
- **Residue-cohomology correspondence** (served by HodgeResidue): the
  finite layer is QUALIFIED — partner-digit involution, sum s → 24 − s,
  unique middle fixed tuple (2,2,2,2,2,2). The geometric
  residue-cohomology correspondence remains OPEN; the identification of
  the finite pairing with the cohomological residue pairing is the cited
  comparison theorem, not proved here.
- **Formal geometric spanning** (served by HodgeSpanning): the finite
  layer is QUALIFIED — block determinants 3q² ≠ 0 (and q ≠ 0 for the
  1×1 blocks), rank total 1,751. The geometric spanning theorem remains
  OPEN.
- **Chow-to-Betti cycle-class map** (served by HodgeCycleClass): the
  finite layer is NOT qualified — `canonRep_sum` is false as stated
  (counterexample [4,1,1,1,1,1]: canonRep sum 27 ≠ 9); it holds exactly
  on the census (sum 18), so the repair is a statement change (add the
  `t.sum = 18` hypothesis), which is Hugh's drafting decision and was
  not made here. The geometric Chow-to-Betti obligation remains OPEN.
- **Lean purity**: untouched by this lane; the formal Lean purity proof
  remains OPEN (the classical purity proof in tree stands as before).

A compiled finite-layer module does NOT discharge the geometric
obligation it serves. Computational/finite evidence is never labelled
proof of a geometric statement anywhere in this record.
