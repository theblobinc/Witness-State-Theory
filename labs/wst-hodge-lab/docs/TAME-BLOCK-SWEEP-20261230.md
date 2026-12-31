# Tame-block sweep — all 139 remaining blocks reconciled (Dec 30, 2026, Muse's lane)

Node: **HDG-RANK-154** (STATE.md tech tree). Receipt:
`results/claude-tame-recon-sweep-20261230.json` (sha256
`8f5810e97402f314bccf8e0089f6ff5c3d6e6c161583f79ddde969ed79d76f9f`, 126,667
bytes; per-block records, per-node chunk hashes, and counts). Engine:
`tools/claude-tame-sweep-engine.py` (sha256
`fce58ba8789322c5898a6ecaf124213e0314429688d588cfcbe90e4e98e121b7`).

## What was run

On Hugh's instruction of Dec 30, 2026, 8:25 PM ("throw more of my server
clusters compute at it too"), the sweep ran the tame-block reconciliation
programme at full width instead of in the cron's per-run slices. Batch B2
(Dec 30, 2026) had reconciled prime-2 components 001–011 and named P2
012–021 as the next slice; this sweep instead ran **every remaining block
in one pass**: prime-2 components 012–119 and 121 (109 blocks) and prime-3
components 002–031 (30 blocks), 139 blocks in total. The eleven B2 blocks
and the four kernel-qualified pilot blocks (P2 000, P2 120, P3 000,
P3 001) were run again as positive controls and are not counted in the
139.

The method is batch B2's, unchanged: independent exact recomputation with
fresh standard-library code (not the lab's generator scripts), from the
ground matrices published in `witnesses/tame-block-rank.json` (sha256
`204f5c7212ffa4183f3237ec3b82d0a8ebdd56cb5b7364b54c2aa349d0bf3574`) and
`tame-block-lean-manifest.json` (sha256
`ab6d502032644f0c3c083bedd5ea4b0886106ed91fe2b317065bb695de9d4544`). The
staged copies on the recurrence share were verified byte-identical to
those published hashes before any computation ran. For a prime-2 block
the checks are: the matrix is square with size equal to the recorded
ground dimension and to the manifest dimension; the rank file's row and
column index lists have lengths equal to the recorded component rank;
the manifest's `ground_sha256` equals the rank file's
`ground_matrix_sha256`; the GF(2) rank equals the recorded ground
dimension; the GF(2) determinant equals the recorded ground determinant;
the manifest's row permutation is a genuine permutation and makes
no-pivot elimination over GF(2) succeed; every 2×2 block of the ground
matrix has the restriction-of-scalars form `[[a,b],[b,a+b]]` of an
element `a + b·ω` of F4; the F4 rank equals the recorded component rank;
and the GF(2) determinant equals the F4 determinant's norm. For a
prime-3 block the F4 checks do not apply — the prime-3 ground matrices
carry no restriction-of-scalars blocking — so the applicable subset was
run (shape, index-list lengths, hash agreement, GF(3) rank against the
recorded rank, GF(3) determinant, and the row-permutation no-pivot
property over GF(3)), and the F4 checks are absent from those records
rather than marked passed.

The computation ran identically on **prod3** and **vm1** (carrier pattern
via host_command; the data files and the engine travelled over the
recurrence share, because the fleet dispatcher's python pods cannot
mount the lab tree). The 154 blocks were split into eight chunks of
twenty in manifest order, and each node ran all eight chunks. Job ids
recorded before dispatch: prod3 chunks 0–7 =
`bd50a79312b9ad398d112901461d6fd5`, `09a89d1202439ca3df7b79a311429179`,
`5021c9df52356c768c345676d79ef024`, `80bc41704d4f3870c4dfe8bd5b5edfaf`,
`47dcc46945f3370293656e673c780515`, `2132900d6b77ff512608eb121fe3dc66`,
`b4631b8881cab14a9fa21467eea54d59`, `dbb1920a990527fb101cc6d8fe047484`;
vm1 chunks 0–7 = `6953104af40f7d74008408802235df33`,
`6bcc68d2ffe0b2c4301d62b8e9e2b490`, `13b540e5d236e9820c3c053db8cec830`,
`3270100306380fa3a20f8dd102f4b1fe`, `b163d6547ce3e99a9d9b5a23c499a447`,
`d2ee0cfabd51ce7ff26cfcdf9864a54b`, `990559241d0dc270695d8d4eff6a3f74`,
`a4f077b38de2120dc2d79d9c90a5465b`. Two lane facts are recorded for
honesty: prod3's root filesystem stood at 93% used (33 GB available)
when the sweep was dispatched, and the jobs were unaffected because they
compute in memory and write only small JSON outputs to the share; and
the first vm1 dispatch, sent in a call shape carrying cwd and timeout
fields, produced no output files and unreadable truncated responses, so
the vm1 chunks were re-run in the plain call shape that the node health
checks had already proven on vm1 — the computation is deterministic and
writes a fixed output path, and every vm1 output was verified by effect
on the share.

## Verdicts

**All 139 swept blocks are RECONCILED, on both nodes, with zero
cross-node disagreements.** The two nodes' per-chunk output files are
byte-identical to each other (matching sha256 for all eight chunk pairs,
recorded in the receipt), which is stronger than the 10% cross-check the
sweep was asked for: the cross-check is 100% of blocks, exact, with no
disagreement anywhere.

The positive controls behaved exactly as required. The eleven B2 blocks
reproduce their published values precisely — F4 ranks 2, 2, 3, 2, 2, 3,
2, 3, 3, 6, 2 for components 001–011 respectively, F4 determinants 1,
1, 1+ω, 1, 1+ω, 1, 1+ω, 1, 1, ω, 1, and GF(2) determinant 1 throughout —
so the sweep engine's check semantics are the same semantics B2 used.
The pilots P2 120, P3 000, and P3 001 pass every applicable check. The
single non-reconciled record in the full 154-block run is the pilot
P2 000, and it is an artifact of check scope rather than a data anomaly:
P2 000 is the one-dimensional trivial block, a 1×1 matrix has no 2×2
restriction-of-scalars blocking, so the three F4-derived checks cannot
apply to it; its ground-field checks (shape, index lists, hash
agreement, GF(2) rank, GF(2) determinant, permutation) all pass, and the
block stands kernel-qualified through the peer lane's Lean pilot.

Rank outcomes across the 109 new prime-2 blocks: F4 rank 2 for 9 blocks,
3 for 16, 6 for 44, 10 for 30, 15 for 1, and 20 for 9; F4 determinants
split 32 blocks at 1, 42 at ω, and 35 at 1+ω; the GF(2) ground
determinant is 1 for all 109. Across the 30 new prime-3 blocks, the
GF(3) rank equals the ground dimension for every block (full rank
throughout, dimensions 36, 70, and 141 among them), and the GF(3)
determinant is 1 for 14 blocks and 2 for 16. No block's computed rank or
determinant differed from its recorded value, and no block failed the
hash-agreement, index-list, structure, norm, or permutation checks; there
were no anomalies to adjudicate.

## Counts after this sweep

- Kernel-qualified (Lean compile + standard-only axiom audit):
  **4/154 — unchanged** (P2 000, P2 120, P3 000, P3 001). This sweep
  does not move that counter; exact recomputation is a different tier
  from kernel qualification.
- Exact-reconciled (this method): **153/154** — the eleven B2 blocks,
  the 139 blocks swept here, and the three pilots P2 120, P3 000,
  P3 001, which also pass this method. The only block not
  exact-reconciled is P2 000, for the dimension-1 reason stated above.
- Reconciled at either tier: **154/154.** The exact-reconciliation tier
  of HDG-RANK-154 is complete.
- What remains for HDG-RANK-154 is solely the Lean kernel-qualification
  route: per-block generated Lean modules compiled through the fleet
  lean family with standard-only axiom audits, converting
  exact-reconciled blocks to kernel-qualified ones. That route is
  unchanged by this sweep and remains the node's open half.
