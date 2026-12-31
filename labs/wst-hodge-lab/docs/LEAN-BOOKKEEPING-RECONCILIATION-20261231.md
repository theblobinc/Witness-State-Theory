# Lean Bookkeeping Reconciliation — Dec 31, 2026

work_id: hodge-lean-bookkeeping-reconcile-20261231. Method: every disputed
status settled by effect — the current tree bytes were re-staged to the
recurrence share (sha-verified identical to the tree), compiled and
axiom-audited on prod3 (podman `wst-lean:v4.35.0`, Lean 4.35.0) in two
parallel detached shards driven by one server-side driver script
(share folder `recon-20261231/`, driver sha256
`d4879393f95bfe9df545c85fd3cf7dc52bf39faecba05dd0da86884d0ab0082c`).
No computation ran on prod4.

## 1. lean/Method2ScrollMFEntry.lean

- Current tree bytes: 42,333 B, sha256
  `bc9e80f22710f1488284c0909a079d3913c080c909bff15bc022e120a5d1dc81`.
- Fresh compile on prod3 of exactly these bytes: COMPILE_RC=0. The
  module's own `#print axioms` lines and an independent audit driver
  (import the compiled module, `#print axioms` both theorems) agree:
  `WST.Hodge.scrollMF_offdiag_0_6` and `WST.Hodge.scrollMF_diag_5_5`
  each depend on axioms exactly [propext, Classical.choice,
  Quot.sound]; sorryAx absent; AUDIT_RC=0. Receipt: share
  `recon-20261231/m2.log`. (Wall time ~14 minutes under cluster load;
  the original run's 8-9 minutes was in a quieter window.)
- Records found: STATE.md line 8096 records the file at 42,333 B under
  the same sha with status DRAFT-UNQUALIFIED (the cron lane verified
  presence/sha/no-sorry only and collected no compile receipt);
  `results/claude-run-20261230-1513.json` records only the sha prefix
  and sorry count 0 — it contains no compile or audit receipt.
  `docs/METHOD2-LEAN-FROM-ENGINE-20261230.md` line 41 pairs the same
  full sha with "41,527 bytes": that size is WRONG for these bytes
  (the file under this sha is 42,333 B); the 41,527 figure is the
  stale/incorrect record. The sha itself was always correct.
- Settled status: QUALIFIED. The Method2 doc's own compile claim
  (section 6: podman on prod3, wst-lean:v4.35.0, exit 0, axiom audits
  as quoted in its section 4) is CONFIRMED for the current bytes by
  this fresh receipt. The cron lane's DRAFT-UNQUALIFIED status was
  the stale record: it meant only that that lane had collected no
  receipt of its own, and it is superseded by this entry. The single
  wrong datum in the Method2 doc is its byte count: 41,527 B should
  read 42,333 B (its sha was always the current file's sha).

## 2. lean/HodgeLeaf92Propagation.lean

- Current tree bytes: 9,392 B, sha256
  `249dfc33f465cac1c81a2567fdfc96f297c33a4d45fd4762524823e937abecb6`.
- Recompile on prod3 (with its dependency `HodgeFarkasAlternative.lean`,
  sha256 `0fba517ef304523c99f16f958e642e2ddd4fa976e11ff62b026385e8ffc9c875`,
  compiled first in the same container): FARKAS_RC=0, COMPILE_RC=0,
  AUDIT_RC=0. All five declarations —
  `WST.Hodge.Leaf92Propagation.isMeshCycle_iff`,
  `cycle_pairing_eq_zero`, `pairing_readings`,
  `inconsistency_of_cycle_pairing`, `inconsistency_at_every_scale` —
  depend on axioms exactly [propext, Classical.choice, Quot.sound];
  sorryAx absent. Receipt: share `recon-20261231/l92.log`.
- Records found: STATE.md line 8987 records this file QUALIFIED with
  exactly this compile/audit outcome — that record is CORRECT for the
  current bytes. The later STATE.md line 9021 peer-arrival note calls
  the same file "DRAFT - no compile receipt": that record is WRONG
  (it did not collect the receipt that line 8987 already carried, and
  this reconciliation's fresh receipt confirms line 8987).
- Settled status: QUALIFIED.

## 3. FU44 DomainMatrix rank loose end

- `fu44x-rank-result.json` is ABSENT from the recurrence share
  (searched `/srv/xavi-recurrence-vm1-prepare` on prod4, Dec 31, 2026).
  The share folder `bhatt-gamma-20261230/` holds `fu44x_rank.py`,
  `fu44x-rank.log` and `fu44x-rank-progress.log`; the logs end at the
  matrix-build stage (p=10007, rows=6188, cols=12012, nnz=544544,
  build done, elapsed 170s) with no rank result ever landed.
- The FU44 verdict (annihilator identities and pairing identity
  VERIFIED over Q, Q(P,P) = +16) does not depend on this recomputation
  and is unchanged. The loose end is closed as: rank recomputation
  result never landed; absence recorded here and in a dated note
  appended to `docs/FU44-XNODE-VERIFICATION-20261230.md`.
