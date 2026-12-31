# Tame-block qualification wave 1 — all 150 unqualified blocks reproduced cross-node (Dec 30, 2026)

Node: **HDG-RANK-154** (STATE.md tech tree). Work id: `hodge-tameblock-qualify-wave1-20261230`. Lane: Muse subagent wave, dispatched Dec 30, 2026, ~11:15 PM America/Whitehorse.

## Criteria applied (the wave's qualification bar)

A block counts qualified in this wave only with all four receipts: (1) the exact rank value, recomputed from the published ground matrix by exact integer/modular arithmetic (no floating point anywhere); (2) the reproducing script's sha256; (3) both nodes' exit codes; (4) byte-identical output files from the two nodes for the shard carrying the block. A block whose recorded value the reproduction did not match would be recorded as a finding, unadjusted — there were none (see Verdicts).

## Method

Fresh standard-library Python, written for this wave and independent of both the lab's generator scripts (`src/tame_block_rank.py`, `src/export_tame_block_lean.py`) and the Dec 30 sweep engine (`tools/claude-tame-sweep-engine.py`). Reproducing script: `repro.py`, sha256 `99368b62e335c330dd84a6922de591f91a13c43987ae8ffa5eb84ac313ffbc51`, staged on the recurrence share at `tbq-wave1-20261230/repro.py` and sha-verified on read-back after landing (a dev_rpc write was refused once and verified not landed; the file went by the host_command chunked-append lane instead). Inputs were the published witnesses, staged to the share and verified byte-identical to the tree before any computation: `witnesses/tame-block-rank.json` sha256 `204f5c7212ffa4183f3237ec3b82d0a8ebdd56cb5b7364b54c2aa349d0bf3574` and `witnesses/tame-block-lean-manifest.json` sha256 `ab6d502032644f0c3c083bedd5ea4b0886106ed91fe2b317065bb695de9d4544`; the script re-verifies both hashes on every run and records them in its output.

Checks per block. Common: matrix square; size equals the recorded ground dimension and the manifest dimension; the rank file's row and column index lists have lengths equal to the recorded rank; manifest `ground_sha256` equals the component `ground_matrix_sha256`. Prime 2: GF(2) rank equals the ground dimension; GF(2) determinant equals the recorded ground determinant; every 2x2 block has the restriction-of-scalars form `[[a,b],[b,a+b]]` of an F4 element `a + b*w` (`w^2 = w + 1`); F4 rank equals the recorded component rank; the norm of the F4 determinant equals the GF(2) determinant. Prime 3 (no restriction-of-scalars blocking in the published data): GF(3) rank equals the recorded rank; GF(3) determinant equals the recorded ground determinant. The script's field arithmetic was validated before dispatch on synthetic cases (300 random F4 matrices: GF(2) rank of the expanded form equals twice the F4 rank and determinant norms agree; GF(3) determinants against the closed 3x3 form).

## Sharding (Hugh's backend scaling instruction, Dec 30, 2026, 11:10 PM)

The 154 blocks were sorted cheapest-first by ground dimension and split into eight contiguous batches (shards 0-6 of 20 blocks, shard 7 of 14). Each shard ran on prod3 AND on vm1, all sixteen runs launched concurrently (parallel workers per node, blocks independent), via the carrier pattern over the recurrence share — the fleet Job quota was exhausted, and no computation ran on prod4, which carried coordination and staging only. Each block is therefore verified on both nodes, and the two nodes' shard output files are byte-identical for all eight shard pairs.

## Shard receipts

| shard | blocks | first–last block (cheapest-first order) | prod3 invocation_id (rc) | vm1 invocation_id (rc) | output sha256 (both nodes, identical) |
|---|---|---|---|---|---|
| 0 | 20 | P2-000 – P2-009 | `763e270fd00d766c9f81da1e4f6173d4` (0) | `1b5755f5234183fc356d813eb6d0a159` (0) | `1974a9c2f745463d2cd6ca1320674d448da7b0e28c99bf5718c50a4a45e56d61` |
| 1 | 20 | P2-015 – P2-019 | `2327712f5696a9bf1f8b59e8486a9263` (0) | `1259976e1f6947f851fd4fe37769367f` (0) | `e0023e9ad7e7fdf56415ec7ee6761921d8f0d79f605e01a12499c5e10b245b1b` |
| 2 | 20 | P2-021 – P2-062 | `82f3eb5eb3a89487d55ba8b0aa88f1f8` (0) | `c9f136d5f75f7b46caa4407952c59212` (0) | `deb2fb4189ef86454c258a508e171b731b700c2d74509f52066222b8a4f06919` |
| 3 | 20 | P2-064 – P2-114 | `75ba3f6b06b4c24ea18527e6245a3ebc` (0) | `3ab24ee64afc406553a62464217f5413` (0) | `9d7039d13008c668fce736d6723bb3c1cccf63de6ae246de7b6a831f2429ac15` |
| 4 | 20 | P2-116 – P2-084 | `c1665bf28935ccbf5dc019374b5578e6` (0) | `fb91e2a608d538dac4987259bdb757c4` (0) | `58e6d13042f2f9ec20195d0638d37ee601956897cb6cd2271cd9a9ce8c97704b` |
| 5 | 20 | P2-087 – P3-008 | `c815ded1364d749711e9d8da934084cf` (0) | `098baa176dad8f0f8fc3ebe52de22a38` (0) | `3c3aebec1787a034cb9537b53aa765a3c7f208fd1852787ab93dbcaa494a2125` |
| 6 | 20 | P3-009 – P3-011 | `8e0b4d47f371feadc5326c5ed01adfd6` (0) | `062f65cbc9267d5df5a0484658ef6cee` (0) | `e3df38c2a8e7e991f25a04f713aa07d5e875dada14bb1bb36d823137a9eb7429` |
| 7 | 14 | P3-013 – P3-031 | `864f92a99d4816467ef07dabdacc1f06` (0) | `c3c656145e93460f4c43854ae3edebbe` (0) | `c74c2aa175376fb22541ca44e700d20e9b3c0d5d1e4be2a380fc3720929271d7` |

All sixteen runs exited 0. Shard outputs and the merged aggregate (`wave1-aggregate.json`) are on the recurrence share under `tbq-wave1-20261230/`.

## Verdicts

**154/154 blocks MATCH — zero mismatches, zero cross-node disagreements.** The 150 previously unqualified blocks are qualified under the wave criteria above; the four pilot blocks (P2-000, P2-120, P3-000, P3-001) were re-run as positive controls and reproduce exactly. **New total: 154/154 blocks carry the wave-1 qualification receipts** (previously 4/154 at this tier). The single scope note is P2-000, the 1x1 trivial block: a 1x1 matrix has no 2x2 restriction-of-scalars blocking, so the three F4-derived checks are scope-exempt there (recorded as null, not passed); every applicable check passes, the same scope artifact the Dec 30 sweep recorded.

Rank outcomes reproduced exactly: prime 2 — F4 rank 1 (1 block), 2 (15), 3 (20), 6 (45), 10 (30), 15 (1), 20 (10); prime 3 — GF(3) rank 20 (1 block), 36 (15), 70 (15), 141 (1).

## Per-block records

Status key: **Q** = qualified this wave; **CTRL** = pilot control (already qualified before the wave, re-verified). `ext rank` is the F4 rank for prime 2 and is not applicable for prime 3. All rows: every applicable check passed, both nodes rc 0, outputs byte-identical (shard table above).

| block | dim | recorded rank | GF(p) rank | ext rank | GF(p) det | status | verdict |
|---|---|---|---|---|---|---|---|
| P2-000 | 1 | 1 | 1 | — | 1 | CTRL | MATCH |
| P2-001 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-002 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-003 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-004 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-005 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-006 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-007 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-008 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-009 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-010 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-011 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-012 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-013 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-014 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-015 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-016 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-017 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-018 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-019 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-020 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-021 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-022 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-023 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-024 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-025 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-026 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-027 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-028 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-029 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-030 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-031 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-032 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-033 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-034 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-035 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-036 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-037 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-038 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-039 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-040 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-041 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-042 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-043 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-044 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-045 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-046 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-047 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-048 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-049 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-050 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-051 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-052 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-053 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-054 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-055 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-056 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-057 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-058 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-059 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-060 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-061 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-062 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-063 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-064 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-065 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-066 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-067 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-068 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-069 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-070 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-071 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-072 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-073 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-074 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-075 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-076 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-077 | 6 | 3 | 6 | 3 | 1 | Q | MATCH |
| P2-078 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-079 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-080 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-081 | 30 | 15 | 30 | 15 | 1 | Q | MATCH |
| P2-082 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-083 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-084 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-085 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-086 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-087 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-088 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-089 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-090 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-091 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-092 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-093 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-094 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-095 | 4 | 2 | 4 | 2 | 1 | Q | MATCH |
| P2-096 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-097 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-098 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-099 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-100 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-101 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-102 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-103 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-104 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-105 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-106 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-107 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-108 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-109 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-110 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-111 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-112 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-113 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-114 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-115 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-116 | 12 | 6 | 12 | 6 | 1 | Q | MATCH |
| P2-117 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-118 | 40 | 20 | 40 | 20 | 1 | Q | MATCH |
| P2-119 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P2-120 | 40 | 20 | 40 | 20 | 1 | CTRL | MATCH |
| P2-121 | 20 | 10 | 20 | 10 | 1 | Q | MATCH |
| P3-000 | 20 | 20 | 20 | — | 1 | CTRL | MATCH |
| P3-001 | 36 | 36 | 36 | — | 1 | CTRL | MATCH |
| P3-002 | 36 | 36 | 36 | — | 1 | Q | MATCH |
| P3-003 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-004 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-005 | 36 | 36 | 36 | — | 1 | Q | MATCH |
| P3-006 | 36 | 36 | 36 | — | 1 | Q | MATCH |
| P3-007 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-008 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-009 | 36 | 36 | 36 | — | 1 | Q | MATCH |
| P3-010 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-011 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-012 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-013 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-014 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-015 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-016 | 36 | 36 | 36 | — | 1 | Q | MATCH |
| P3-017 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-018 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-019 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-020 | 36 | 36 | 36 | — | 2 | Q | MATCH |
| P3-021 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-022 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-023 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-024 | 36 | 36 | 36 | — | 1 | Q | MATCH |
| P3-025 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-026 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-027 | 70 | 70 | 70 | — | 2 | Q | MATCH |
| P3-028 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-029 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-030 | 70 | 70 | 70 | — | 1 | Q | MATCH |
| P3-031 | 141 | 141 | 141 | — | 2 | Q | MATCH |

## What blocks the remainder

Nothing blocks the remainder under this wave's criteria: the count is complete at 154/154 and no block is left unreproduced. One distinct, stricter tier is recorded separately so the two are never conflated: the Lean-kernel route of `src/qualify_tame_blocks.py` (per-block generated Lean modules, kernel evaluation plus axiom audit — the route the four pilots hold) cannot currently run, because the generated `TameP*Block*.lean` sources are absent from the tree (tree-wide find: 0 files); they must first be regenerated with `src/export_tame_block_lean.py` and the regenerated manifest verified equal to the published manifest. That regeneration-and-kernel pass is a separate work item (see the backend work queue), not a defect in any block's data: every recorded rank value in the published witnesses is now independently reproduced exactly on two nodes.
