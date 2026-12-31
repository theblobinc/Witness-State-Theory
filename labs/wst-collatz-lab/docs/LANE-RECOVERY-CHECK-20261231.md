# Lane recovery check — Dec 31, 2026 (work_id `lane-recovery-check-20261231`)

Two main-chat lanes ended "completed" without delivering a final report during the
~2:40 AM MCP lane-busyness window. This record establishes, by read-back, what each
lane actually landed, so no work is redone or trusted on narrative. Recovery lane
only: no mathematical work was redone and nothing was re-dispatched.

## Item 1 — `collatz-w4-g2-core-attack-20261231` (Collatz W4-G2-CORE computational attack)

**Verdict: NOT STARTED — nothing landed under this work_id.**

Evidence (all verified Dec 31, 2026, ~3:00–3:10 AM America/Whitehorse):

- Collatz tree (`labs/wst-collatz-lab/`): grep for the work_id over STATE.md and
  docs/ returns no match. The only STATE.md mention of G2-CORE is line 7870, the
  earlier W4 candidate-bound lane's pointer naming the obstruction — not this
  lane's output. The newest file in docs/ is `LTS-W7-CYCLE-BRANCH-20261231.md`
  (02:24 AM), which predates this lane's dispatch (2:32 AM).
- Recurrence share: no folder attributable to this lane. The folder
  `w4g2-20261231/` is NOT this lane's: its receipts self-name work_id
  `wcas-w4-g2-core-20261231` (the parallel WCAS avenue lane, still running) and
  are timestamped 02:58–03:00 AM, after this lane ended (2:43 AM). Those
  receipts (shard A sha `5955f9d4…`, shard B sha `577f71a0…`, probe sha
  `89e915ed…`) cover abstract first-crossing words k ≤ 18 only — core_count 0,
  violation_count 0 — and must not be credited to the attack lane. (Noted for
  the WCAS lane's own record: its third, named-starts run crashed with an
  IndexError at start 63 in `first_crossing_word_of_start`; receiptNamed.json.log.)
- No staging in the Collatz goal workspace hidden_files; /tmp on prod3 and vm1
  holds only the earlier W4 candidate-bound lane's drivers (`w4_driver.py`,
  `w4_sweep.py`), nothing G2-specific.

Remaining (the whole brief): extend the least-residue census beyond word
length 18, test continued-fraction / lattice-reduction bound forms for
W4-G2-CORE, characterize near-miss words. Re-dispatch under the SAME work_id.

## Item 2 — `gln-classa-sorry-attack-20261231` (GLN Class A sorry attack, tranche 1)

**Verdict: PARTIAL — triage and a fully negative compile attack landed on the
recurrence share only; nothing landed in the tree; zero sorries discharged.**

Landed, all in share folder `glnclassa-20261231/` (prod3 path
`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/glnclassa-20261231/`):

- Triage COMPLETE. `Challenge.lean` working copy (1,927,468 B); triage scripts
  `triage.py` / `triage2.py` / `triage3.py`; cross-node triage outputs
  `out-prod3/triage.json` (sha `42a80c9a…`) and `out-vm1/triage.json`
  (sha `bd93cd1d…`, 19 bytes smaller — not byte-identical).
  Triage-2 summary (sha `f7322dd6…`): 510 sorry-bearing declarations in
  Challenge.lean; Class A by statement: 456 declarations / 461 sorry lines;
  Class A full: 447 / 451; whole-proof A_stmt: 310.
- Extraction DONE: `tests/` 60 candidate test files, `tests3/` 48,
  `tests/extract-manifest.json`, extract scripts.
- Compile attack waves ALL FAILED — no closure obtained:
  `test-results.json` (sha `3eebf6be…`): 53 recorded tests, 34 rc 1 + 19 rc 2,
  every one FAIL (driver log: 60 FAIL lines plus a second partial batch).
  `test-results3.json` (sha `b802d3f3…`): 48 tests, 42 rc 1 + 6 rc 124
  (timeout), every one FAIL, sorryAx present in every audited entry. Per-test
  first errors and axiom lines are preserved in both results files and in
  `testlogs/` + `testlogs3/` — reusable negative evidence.
- Nothing in the tree: no file in `labs/wst-arithmetic-synthesis-lab/gln-port/`
  is newer than Dec 31, 01:04 AM (predates the lane); `QUALIFICATION.md`
  unchanged (sha `ff85ef78…`); grep for the work_id over the WCAS lab tree
  returned no landed record; no STATE pointer, no record doc.

Remaining: any successful proof of any Class A declaration (none yet); landing
the triage + negative results into the gln-port/WCAS records; the tranche
report. A re-dispatch under the SAME work_id should start from the landed
triage and extracted tests, not from scratch.

## Method note

Tree greps were run targeted (STATE.md, docs/, gln-port/) after a full-tree
grep exceeded the lane's response window; share folders were enumerated in
full and candidate receipts read back and sha-verified as listed above.
