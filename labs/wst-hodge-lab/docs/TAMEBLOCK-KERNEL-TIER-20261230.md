# Tame-block Lean-kernel tier - regeneration and kernel qualification pass (Dec 30-31, 2026)

Node: **HDG-RANK-154** (STATE.md tech tree). Work id: `hodge-tameblock-kernel-tier-20261230`
(backend work queue item Q12). Lane: Muse subagent, claimed Dec 30, 2026, 11:52 PM
America/Whitehorse; completed Dec 31, 2026, ~12:50 AM America/Whitehorse.

## Verdict

**All 154 tame blocks are now qualified at the Lean-kernel tier: attempted 154,
kernel-qualified 154, failed 0** (prime 2: 122/122; prime 3: 32/32). This is the stricter
tier that wave 1 (`docs/TAMEBLOCK-QUALIFICATION-WAVE1-20261230.md`) recorded as unable to
run because the generated `TameP*Block*.lean` sources were absent from the tree. The two
tiers are distinct and both now stand at 154/154: wave 1 reproduced every recorded rank
value by independent exact recomputation on two nodes; this tier evaluates each block's
two theorems in the Lean kernel and audits their axioms.

## Step 1 - published records verified by read-back

- `witnesses/tame-block-rank.json` sha256
  `204f5c7212ffa4183f3237ec3b82d0a8ebdd56cb5b7364b54c2aa349d0bf3574` (matches the wave-1 record).
- `witnesses/tame-block-lean-manifest.json` sha256
  `ab6d502032644f0c3c083bedd5ea4b0886106ed91fe2b317065bb695de9d4544` (matches the wave-1 record).
- Tree-wide find for `TameP*Block*.lean` returned 0 files before regeneration, confirming
  the absence wave 1 recorded.

## Step 2 - regeneration (prod3)

The tree's own generator `src/export_tame_block_lean.py` was read in full before running.
Its import closure is `tame_block_rank.py`, `export_row_trace_lean.py`, and
`rank_certificate_interpreter.py` (all staged from the tree, sha-verified where a published
record exists). It ran on prod3 (tbi-production-3; Python 3.12.3, numpy 2.4.6) against the
published `tame-block-rank.json`, exit code 0: **154 small Lean blocks generated** -
154 `.lean` modules plus `manifest.json`. No heavy compute ran on prod4.

## Step 3 - manifest gate

The regenerated manifest's sha256 is
`ab6d502032644f0c3c083bedd5ea4b0886106ed91fe2b317065bb695de9d4544` - **byte-identical to
the published manifest**. The gate passed, so the kernel pass proceeded against exactly
the certified module set. (Had it differed, the pass would have stopped and the
discrepancy would have been recorded here as a finding.)

## Step 4 - kernel qualification pass (carrier/podman, prod3)

Route: `src/qualify_tame_blocks.py` (unmodified) run on prod3, invoking Lean through a
node-local wrapper that runs the fleet image `docker.io/library/wst-lean:v4.35.0` under
podman (prod3 image digest `sha256:8495e38c8a8a9410d16e5ffa351f05d9508bbc0f148d013929c58b5200931a42`;
Lean version string: Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)). The fleet Job quota was exhausted, so
the carrier/podman route was used, per the work item. The qualifier's own bar was applied
unchanged per block: clean build rc 0, an `#print axioms` audit entry for each of the
block's two theorems, every axiom set a subset of {propext, Quot.sound,
Classical.choice}, and no `sorryAx` / "declaration uses 'sorry'" in the compiler output.
Per-file timeout 600 s; 3 parallel compiles per shard process.

Ten detached shards (work directories and `receipt.json` files on the recurrence share at
`tbkt-kernel-20261230/work/<shard>/`):

| shard | prime | range | blocks | qualified | prod3 PID |
|---|---|---|---|---|---|
| p2a | 2 | [0, 16) | 16 | 16 | 1098755 |
| p2b | 2 | [16, 32) | 16 | 16 | 1158915 |
| p2c | 2 | [32, 48) | 16 | 16 | 1100978 |
| p2d | 2 | [48, 64) | 16 | 16 | 1159728 |
| p2e | 2 | [64, 80) | 16 | 16 | 1101766 |
| p2f | 2 | [80, 96) | 16 | 16 | 1161530 |
| p2g | 2 | [96, 112) | 16 | 16 | 1102359 |
| p2h | 2 | [112, 122) | 10 | 10 | 1173221 |
| p3a | 3 | [0, 16) | 16 | 16 | 1103376 |
| p3b | 3 | [16, 32) | 16 | 16 | 1176139 |

A preliminary smoke shard (prime 2, [0, 1)) also qualified its block before the fan-out.

Results across the 154 blocks: total compile time 2,871.365 s; median 9.875 s per block;
slowest TameP3Block031 at 134.08 s (well inside the 600 s timeout); no timeouts, no
compile errors, no axiom failures - the failed set is empty, so there are no first-error
classes to record. Axiom usage over all 308 block theorems: `propext` x308,
`Quot.sound` x154, `Classical.choice` x0, `sorryAx` x0 - exactly the pattern
`checked` -> {propext, Quot.sound} and `indices` -> {propext} for every block, verified
per block in the combined receipt. The CORE dependencies `HodgePackedAtom.lean` and
`HodgePackedRowTrace.lean` were recompiled and qualified in all ten shard runs (rc 0,
standard axioms only); their olean hashes differ between runs because oleans embed build
paths, so dependency qualification rests on each run's rc and axiom audit, not on olean
byte-identity.

**vm1 record.** vm1's podman storage did not hold the wst-lean image (a pull from
docker.io is denied; the image is a local build). A `podman load` from the shared tar
`/srv/xavi-recurrence-vm1-prepare/wst-lean-v4.35.0.tar` was launched detached on vm1 at
~12:15 AM (PID 163016) and was still running at 12:50 AM (34:50 elapsed). All ten shards
therefore executed on prod3; no shard waited on vm1. The kernel tier's bar is per-block
kernel evaluation plus axiom audit, which does not require a second node (cross-node
byte-identity is the wave-1 reproduction tier's criterion, already satisfied there).

## Scope note - block P2-000

Wave 1 recorded P2-000 (1x1) as scope-exempt for its F4-derived checks: a 1x1 block has
no 2x2 restriction-of-scalars blocking, so those checks were recorded null, not passed.
The kernel tier contains no such derived check. P2-000 was qualified here on its two
kernel-checked theorems alone (`TameP2Block000.indices`, axioms {propext};
`TameP2Block000.checked`, axioms {propext, Quot.sound}), shard p2a, rc 0, 3.155 s, olean
sha256 `30c2ba3dac8d69f0c02388ff52ae2e39ae7e3f6cbc0bc175ccf86ee7f85e6abc` - the same bar
as every other block, and nothing in its qualification rests on the exempted checks.

## Landing

- Regenerated sources and manifest landed in the tree at `lean/tame-blocks-generated/`
  (155 files; per-file sha256 comparison against the regeneration output: identical,
  155/155). The absence that blocked this tier is closed.
- Combined receipt: `witnesses/tame-block-kernel-qualification-20261230.json`, sha256
  `d7a1193ce3fbd7023e18924187c4158154f6e78c550d0ceeebe2c8b89d53a46c` - per-block source
  sha, return code, qualified flag, seconds, olean sha, and axiom sets, plus shard and
  CORE records.
- Per-shard receipts remain on the recurrence share at
  `tbkt-kernel-20261230/work/<shard>/receipt.json` (staging area
  `tbkt-kernel-20261230/` also holds the staged lab mirror and wrappers).
- STATE.md pointer appended (marker TAMEBLOCK-KERNEL-TIER-20261230); backend queue item
  Q12 marked DONE; WCAS handoff posted.
