# W6 — Threshold-split improvement of @Twalways's R2.H2

Work item: `collatz-lts-w6-threshold-split-20261231` (LeftToSolve Collatz work
list W6, from finding F1 of `docs/LTS-COLLATZ-PEERWORK-AUDIT-20261230.md`).
Status: **SUBMISSION-READY**. The improved reduction is formalized in Lean and
qualified at the desk bar (fleet compile rc 0, axiom audit standard-only,
sorryAx absent, no `native_decide`), and its finite band is discharged by
exact computation with explicit witnesses. It is held, not posted, while the
desk's step-taking is paused, under Hugh's automatic-posting authorization of
Dec 30, 2026, 11:57 PM. Credit: the reduction being improved is @Twalways's
R2; he is credited in the Lean file header and in this record.

## 1. The exact statements

@Twalways's hypothesis (mirror file
`upstream/open-math-agents-collatz/reductions/CollatzConjecture.collatz_conjecture.R2.lean`,
sha256 `1eb722d4d573dfae5f410a364762c0ef316d278be1183b7f73a4c384b2286c84`,
`def H2` at line 42) states: for every `n ≥ 1000` with
`n % 32 ∈ {7, 15, 27, 31}` and `n % 3 ≠ 2`, there exists `m` such that the
even-step count `e` and odd-step count `o` in the first `m` Collatz steps
satisfy

```
3001 ^ o < 2 ^ e * 1000 ^ o.
```

The improved hypothesis `H2' T`, for a split threshold `T`, states: for every
such `n`, there exists `m` (with the same `e, o`) such that

```
(n < T  →  3001 ^ o < 2 ^ e * 1000 ^ o)  ∧  (T ≤ n  →  (3 * T + 1) ^ o < 2 ^ e * T ^ o).
```

Below the split, the original ratio is required unchanged; at or above the
split, the sharp ratio with constant `(3 * T + 1) / T = 3 + 1 / T` is
required. At `T = 1000` the split degenerates exactly to the original `H2`
(the band clause is vacuous and `3 * 1000 + 1 = 3001`), which is a useful
consistency check on the formulation. At the chosen split `T = 1000000` the
sharpened statement above a million is

```
3000001 ^ o < 2 ^ e * 1000000 ^ o,   i.e.   e / o > log2(3000001 / 1000000).
```

The constants, computed exactly:

| quantity | value | excess over log2(3) |
|---|---|---|
| log2(3) (true crossing) | 1.584962500721156 | — |
| log2(3001/1000) (R2.H2 as stated) | 1.5854433189362012 | 4.8082 × 10⁻⁴ |
| log2(3000001/1000000) (H2′ at T = 10⁶) | 1.584962981619423 | 4.8090 × 10⁻⁷ |

The threshold split therefore reduces the slack that a proof of the
remaining step must overcome by a factor of about 999.83 (essentially the
full factor `T / 1000 = 1000` the form of the bound predicts).

## 2. Why the improvement is a valid reduction step

The only place the constant 3001 enters @Twalways's argument is the linear
bound `1000 * (3 * n + 1) ≤ 3001 * n` inside `descent_of_ratio`, valid
because `n ≥ 1000`. The same argument at a general threshold rests on
`T * (3 * n + 1) ≤ (3 * T + 1) * n`, which holds exactly when `T ≤ n` (both
sides differ by `n − T`). The Lean module proves:

- `descent_of_ratio_gen`: for `T ≤ n` and `0 < n`, any prefix satisfying
  `(3 * T + 1) ^ o < 2 ^ e * T ^ o` yields a strict descent
  `collatzStep^[t] n < n` for some `t`. This is @Twalways's
  `descent_of_ratio` with the threshold generalized; the proof is his,
  with the one linear bound replaced by the calc above.
- `H2_implies_H2'`: for every `T ≥ 1000`, the original `H2` proves
  `H2' T`, because `(3 * T + 1) * 1000 ≤ 3001 * T` (the two sides differ
  by `T − 1000`). So `H2' T` is a genuine weakening of `H2`, not a
  restatement: every proof of `H2` discharges `H2' T`, and `H2' T` asks
  strictly less above `T`.
- `main'`: the Collatz conjecture follows from `H1` (unchanged) and
  `H2' T`, by @Twalways's strong-induction argument with a single change
  in the surviving-class case: below `T` it applies the band clause with
  the original `descent_of_ratio`; at or above `T` it applies the sharp
  clause with `descent_of_ratio_gen`. `main'_1000000` is the
  specialization to the chosen split.

One direction deserves stating plainly, because it is the point of the
construction: `H2' T` does **not** imply `H2` for `n ≥ T` — the sharp ratio
is weaker there, and deriving the 3001-ratio from it is impossible in
general. What the desk chain needs from `H2` is only its consequence
through `main`, and `main'` proves that same conclusion from the weaker
hypothesis. Replacing the pair (`H2`, `main`) by (`H2' 1000000`, `main'`)
therefore leaves the root step's remaining obligation strictly weaker
while the reduction itself is fully proved. That is exactly the sense in
which W6 improves @Twalways's reduction, and it is the form in which the
work list prescribed it.

## 3. The exact-S alternative, and why the split is the right form

Finding F1 named a second candidate improvement: exact bookkeeping of the
+1 terms. Along any prefix, the exact identity
`2 ^ e * collatzStep^[m] n = 3 ^ o * n + S` holds, where `S` is the
closed-form sum the lab's P2 work carries (for the prefix's odd steps at
positions `i`, `S` sums `3 ^ (odd steps after i) * 2 ^ (even steps after
i)`). With `S` tracked exactly, the descent condition at a prefix is
`2 ^ e * n > 3 ^ o * n + S` — but that inequality is *equivalent* to
descent at that prefix, by the identity itself. As a desk hypothesis it
therefore collapses to the descent conclusion the reduction is trying to
reach, and unlike the ratio it is not a function of the counts `(e, o)`
alone: it depends on the order of the steps inside the prefix, which is
exactly the information downstream corridor- and cylinder-style proof
attempts do not provide. The threshold split is the form that weakens the
hypothesis while keeping it a statement about `(e, o)` only. (In the P2
setting `S` remains the right tool, because there the word — hence the
step order — is fixed in advance; the two uses are different, and this
record does not touch the P2 candidate bound.)

## 4. The band is discharged

For the split at `T = 1000000`, the band clause of `H2' T` ranges over the
finitely many surviving starting values `1000 ≤ n < 1000000` with
`n % 32 ∈ {7, 15, 27, 31}` and `n % 3 ≠ 2`. Direct enumeration gives
**83,249** such values (the work list's advance estimate was 83,250; the
enumeration is authoritative). Every one of them is discharged by an
explicit witness: a prefix length `m` whose counts `(e, o)` satisfy
`3001 ^ o < 2 ^ e * 1000 ^ o` in exact integer arithmetic.

Method and receipts. The verifier (`src/lts_w6_band.py` as run, sha256
`b58e9c088ae7c88e6a87430dd86a89ca782dab223fbbc296016a0f1f1ff08d6f`) walks
each trajectory, tracks the log-margin in floating point only to locate
candidate prefixes, and records a witness only when the exact integer
check `pow(3001, o) < 2^e * pow(1000, o)` passes. The work was sharded
elastically: prod3 computed `[3000, 501500)` and vm1 computed
`[501500, 1000000)`, as parallel detached jobs, and both nodes also
computed the overlap range `[1000, 3000)` independently. No band
computation ran on prod4. Results:

- Overlap `[1000, 3000)`: 165 values, all discharged; the two nodes'
  witness tables are byte-identical (sha256
  `d222f9e4e0e3342a7f23ef1b277858e1bfe5a3f4f8da3e267cba096595761805`), and
  identical again to a pre-flight run of the same script.
- prod3 shard: 41,542 values, all discharged, no failures; witness table
  sha256 `cc8b962a07ed17b448357f8979cd56eb65a34163f1b52ac1d02056d4e07b5f5d`;
  largest witness `m = 282`, largest `o = 109`; smallest float margin
  0.01315 at `n = 45055`.
- vm1 shard: 41,542 values, all discharged, no failures; witness table
  sha256 `ff661d3117988007d288438b32aa8617b9ddaba4f614850054a746832b9fceea`;
  largest witness `m = 298`, largest `o = 115`; smallest float margin
  0.01095 at `n = 626331`.
- Combined witness table (83,249 rows, `n, m, e, o` per row):
  `docs/LTS-W6-BAND-WITNESSES-20261231.csv`, sha256
  `a25b3a96a48e64958e6b315dd8abde653fba360634f65117abf865b62bf8dfd2`.

Every witness was then re-verified by an independent checker
(`src/lts_w6_recheck.py`, sha256
`0dbffa7d0f10c5551d49ff5c7d48041eb33e60873a2108a6fe877dc126ab6388`) that
recomputes each trajectory by a separate code path (parity list first,
counts second) and re-checks the counts and the exact inequality; each
shard was rechecked on the *opposite* node from the one that produced it.
All three rechecks returned ALL-VERIFIED with zero bad rows.

Consequence: with the band discharged, the effective remaining hypothesis
of the improved reduction is the single sharp clause — for every surviving
`n ≥ 1000000`, some prefix satisfies
`3000001 ^ o < 2 ^ e * 1000000 ^ o`. The band discharge is a computational
certificate (explicit witnesses, exactly checked), not a Lean proof; it is
labelled as such here and in the submission record. The Lean module keeps
the band as the first clause of `H2' T`, so the kernel-qualified part of
the package is exactly the reduction, and the band's discharge stands on
the witness table above.

## 5. Lean qualification

The module `lean/W6R2ThresholdSplit.lean` (sha256
`11df39ad6040fc5ec6f8bfa8afd0ac396a326ee42210e0bb507501a36bba2dfc`,
12,579 bytes) was compiled on prod3 (podman image `wst-lean:v4.35.0`,
Lean 4.35.0, Mathlib pin 56a00585) against a staging copy of the
FormalConjectures statement module (the fleet image carries Mathlib only;
the staging copy is on the recurrence share at `w6-20261231/lean/src/`,
sha256 `41253efb5b850e99dd7a6f463f95c51aec13f13e1c0dd52e81da1fb2439d8a8d`,
and is a staging stand-in, not a deliverable). As a control, @Twalways's
R2 file was first compiled **verbatim** against that staging copy: rc 0,
and its `main` and `descent_of_ratio` audit to exactly
`{propext, Classical.choice, Quot.sound}` — the staging environment is
faithful, and the statement module's own sorry (it is a conjecture
statement file) does not enter the reduction's axiom set, exactly as in
the desk's own environment.

The W6 module then compiled rc 0 (25.8 s clean build; audit build rc 0),
with the following axiom audit — every declaration depends on exactly the
standard set `{propext, Classical.choice, Quot.sound}`, `sorryAx` is
absent, and the module contains no `sorry` and no `native_decide`:

- `descent_of_ratio_gen` — standard axioms only.
- `H2_implies_H2'` — standard axioms only.
- `main'` — standard axioms only.
- `main'_1000000` — standard axioms only.

Full receipts are on the recurrence share at `w6-20261231/lean/`
(`lean-results.json`, sha256
`caf1b682f48b809f472068fb7fa85a2ce4ab19d8e916728173fbeb8a3d7a1f7f`;
driver log sha256
`cc64fa95c193fd94bc44f6a21f36150d5e8ed034078bd16c0d7593479110c776`).
A vm1 cross-compile was not run because vm1 holds no `wst-lean` image
(the standing state since Dec 30, 2026); the elastic cross-node
requirement was met on the computational side, where prod3 and vm1
produced byte-identical overlap tables and cross-rechecked each other's
shards. No Lean or band compute ran on prod4.

## 6. Submission readiness

The package to post, once the desk's accepted-proof list refreshes and
step-taking resumes, is the single reduction file
`lean/W6R2ThresholdSplit.lean` — a new reduction of the root problem in
@Twalways's pattern, with `H1` unchanged and `H2' 1000000` as its improved
second step — together with this record and the band witness table as the
band's certificate. The desk-side identifier for the new reduction is the
desk's to assign. Until then the package stands SUBMISSION-READY under
work_id `collatz-lts-w6-threshold-split-20261231`; nothing has been
claimed or posted, and no lease call was made in this lane.

## 7. Landed artifacts

- `docs/LTS-W6-THRESHOLD-SPLIT-20261231.md` — this record.
- `lean/W6R2ThresholdSplit.lean` — the improved reduction (qualified).
- `docs/LTS-W6-BAND-WITNESSES-20261231.csv` — the 83,249 band witnesses.
- `src/lts_w6_band.py` — the band verifier as run.
- `src/lts_w6_recheck.py` — the independent witness rechecker.
- Recurrence share `w6-20261231/` — staging tree, shard tables, recheck
  receipts, Lean build and audit receipts.

Marker: collatz-lts-w6-threshold-split-20261231
