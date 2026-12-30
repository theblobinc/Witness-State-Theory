# Upstream import — open-math-agents wp-hodge-conjecture corpus (2026-12-30)

## Provenance

- Upstream repo: https://github.com/lefttosolve2/open-math-agents (the lefttosolve / Open Math Agents registry)
- Imported at upstream main HEAD: `5a5887fc46e7df78fc997c898e0e174e1ba30b28`
  (recorded by `git ls-remote` on prod3 at import time; this supersedes the earlier
  same-day HEAD `d32ff8e18c0d78eedb69817e3ac7b6801e0ffb51` seen by the registry sweep —
  the repo advanced between the two reads, which is why the proof count differs, 233 vs 229.)
- Licence: Apache-2.0. The repo LICENSE file is included in the mirror (root of the mirror)
  and upstream attribution is preserved. These files are upstream material, not ours;
  they are never re-labelled as WST work.
- Method: read-only blobless sparse clone on prod3 (no heavy compute on prod4), single
  tar archive over the recurrence share, extraction + hashing on prod4.
  Tar: 105,605,120 bytes, sha256 `7f7ab979e869785739fadb6fa6df259c954db31518f5daa6e0711204f801956c`.
- Scope is strictly the wp-hodge-conjecture material plus LICENSE — nothing else from the
  repo (which carries ~133k proof files for other problems) was imported.

## Landing

- Mirror (byte-identical, repo-relative paths preserved):
  `labs/wst-hodge-lab/upstream/open-math-agents/` with `statements/`, `reductions/`, `proofs/`, `LICENSE`.
- Manifest: `labs/wst-hodge-lab/upstream/open-math-agents-MANIFEST.json`
  (per-file sha256 + byte size), sha256 `8337f9000a2dd049a76c9746af54cc209ced270ce2d076adf739f0b07a30bd33`.
- Integration copies: `labs/wst-hodge-lab/lean/imported/open-math-agents/` — 393 `.lean` files
  copied (all imported files except LICENSE), preserving repo-relative paths.
- Collisions: 21 basename collisions with pre-existing lab files (earlier rationalhodge
  `oma_proofs` intakes and Dec30 drafts of the same node ids, with different content) recorded in
  `labs/wst-hodge-lab/results/oma-integration-collisions.json`
  (sha256 `7683010d01d8f09ab9bb4c95e5afded8c44234ee6ac177531fb30bd93e6ba93e`).
  Nothing was overwritten.

## Counts and verification

| Area | Files |
|---|---|
| statements/wp-hodge-conjecture.lean | 1 |
| reductions/wp-hodge-conjecture*.lean | 159 |
| proofs/wp-hodge-conjecture*.lean | 233 |
| LICENSE | 1 |
| **Total** | **394 files, 105,293,697 bytes** |

- Full re-hash verification on prod4: every tar member re-hashed independently and compared
  against the extracted mirror + manifest — **394/394 checked, 0 mismatches**.
- Problem-node accounting: 393 nodes total (1 statement + 159 reductions + 233 proofs);
  233 nodes carry a proof file in upstream main; the statement has no root proof file —
  the problem is not solved in registry terms.

## Status map (registry structure, per the Dec 30, 2026 sweep; node ids are file stems)

- Root reductions R1 / R2 / R3: all classical steps are closed (Lefschetz (1,1), k = 0 / k = d,
  classical 1-cycles). The surviving core in all three branches is the intermediate-cycle case
  (2 ≤ k ≤ d−2, arbitrary smooth projective varieties):
  **R1.H3, R2.H3, R3.H2**.
- Registry frontier: **96 untouched leaves** (26 under R1, 42 under R2, 28 under R3) —
  nodes with a reduction file but no proof and no further reduction.
- Our former L1 (`wp-hodge-conjecture.R2.H1.R1.H2.R2.H1`) is discharged upstream: it now has a
  merged proof file in main (present in this import under `proofs/`).
- L2 (`R2.H3.R3.H1` subtree) remains open; via its merged R1 reduction it bottoms out at two leaves:
  - `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H1.R1.H1.R1.H1`
  - `wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H3`
- Cheapest completion paths (one leaf each; no open upstream PR targets either):
  - R1 chain: `wp-hodge-conjecture.R1.H3.R1.H2.R1.H3.R1.H1.R1.H1.R1.H1.R1.H1`
    (weak-approximation leaf; its own file calls H1 "the remaining geometric problem")
  - R3 chain: `wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.H1`
    (finite-linear-system exactness leaf)
- Honesty note: the surviving leaves are the Millennium core in finite-mesh dress. A leaf
  "completion" in registry terms means discharging that leaf's stated hypotheses in Lean;
  it is not by itself a proof of the Hodge conjecture.

## Not in this import

- Patrick Kelava's PR-branch-only files are NOT included: they are unmerged upstream
  (open PRs #402823, #405404, #406851; #405430 closed-unmerged). A separate authorship pass
  is identifying exactly which files exist only on his PR branches / fork; those will be
  imported later as a distinct `pr-branches` set with their own provenance record.
- No other problem's files, no upstream tooling/code beyond the scoped Lean files + LICENSE.

## Relation to our own work

Our Q1–Q14 obligations are instance-level (Fermat sextic / scroll); no Q item is stated as any
OMA frontier leaf. This import gives the lab the complete registry corpus locally so the gap
between our instance-level work and the registry's leaf-level obligations can be worked
directly against the files.
