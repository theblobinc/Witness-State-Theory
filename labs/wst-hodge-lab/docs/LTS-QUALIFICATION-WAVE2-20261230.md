# LTS Qualification Wave 2 — Dec30K intake modules (queue item Q8, part (a))

Date: Dec 30, 2026. Lane: bhattacharjee-gamma-extraction-20261230
(claim on `docs/BACKEND-WORK-QUEUE-20261230.md` item Q8, appended
2026-12-30 23:45 -0700, scoped to part (a)). Marker:
claude-q8-wave2-ledger-20261230.

## Scope of this ledger

Part (a) only: confirm the current status of the seven Dec30K
intake modules of theorem-inventory §3.4 (qualified in
`docs/FLEET-LEAN-QUALIFICATION-20261230.md`, scoped separately
there) against the tree as it now stands. Part (b) was NOT
attempted under this claim; its input state is recorded at the end.

## Method (fresh effect, not record review)

Driver `q8a_confirm.py` (share folder `bhatt-gamma-20261230/`,
sha256 c3a10e750ff20009caf684d09cdd16cc832e15aa3f2c91eeb047be8420c8cbf9),
run on prod3 (PID 875476): for each module, sha256 of the pinned
original and of the staged copy in `hodgequal-20261230/`; a FRESH
compile of the staged copy with the fleet image
`wst-lean:v4.35.0` via podman (same LEAN_PATH shape as the original
qualification drivers); a FRESH compile of the preserved `audit4_`
copy (appended `#print axioms` for every declaration) with axiom
extraction. Bar per Q8: compile rc 0 + axiom union ⊆ {propext,
Classical.choice, Quot.sound} + sorryAx absent = QUALIFIED.
Tree-copy census by `q8a_treecopies.py` (sha256
3368eeefcac27cd3ed006dc9e7629bfd3fd478ae47ec8375a2be6e0eb372cdf5).

## Verdicts — all seven CONFIRMED QUALIFIED

Every module: fresh compile rc 0, fresh audit rc 0, axiom union
exactly {Classical.choice, Quot.sound, propext}, sorryAx absent.
Declaration counts from the fresh audits match the recorded
audit4 counts (24 / 58 / 2 / 1 / 1 / 1 / 1).

| Module | Decls | Orig sha256 (pinned @9769f367) | Staged sha256 |
|---|---|---|---|
| OMAReductions/R_wp_hodge_conjecture_R2.lean | 24 | 717133331f4f73d3… | f14df5ed0c845680… |
| OMAReductions/R_wp_hodge_conjecture_R2_H3_R3.lean | 58 | 687b5f9285005221… | 401f41759fbe72a3… |
| OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1.lean | 2 | 3c2ba4ca905db982… | 3c2ba4ca905db982… (imports unchanged) |
| OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1_H2_R1.lean (K1) | 1 | 51478b5ca8af9665… | 51478b5ca8af9665… (imports unchanged) |
| OMAReductions/R_wp_hodge_conjecture_R2_H3_R3_H1_R1_H2_R1_H1_R1.lean (K2) | 1 | c3dbeee7a8012fef… | eea554188fadd9b9… |
| wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H2.lean | 1 | 644019db536f7a7f… | 3ebb0b6b9bb17fcb… |
| wp-hodge-conjecture.R2.H3.R3.H1.R1.H2.R1.H1.R1.H3.lean | 1 | 552883e74dff00fe… | 3220c95ed95a9638… |

Full shas, wall times, and audit tails: results JSON landed beside
this ledger (`docs/LTS-QUALIFICATION-WAVE2-RESULTS-20261230.json`).
All pinned originals match `hodgequal-20261230/manifest.json`
(commit 9769f36749789a59e97f905df02332ceaaadc3e3 for all seven);
all staged copies match the staged shas in the FLEET-LEAN
qualification doc's table.

## Findings

1. **Tree copies now exist and are the pinned originals.** The
   FLEET-LEAN doc recorded that the Hodge tree held no intaken
   `.lean` copies of the Dec30K bridges (metadata-only intake).
   That changed later on Dec 30 with the upstream import: the tree
   now holds copies of all seven modules under
   `lean/imported/rationalhodge/`, `upstream/rationalhodge/`, and
   `upstream/rationalhodge-drive-20261230/rationalhodge-main/`
   (3–6 copies per module; census in
   `docs/LTS-QUALIFICATION-WAVE2-TREECOPIES-20261230.json`). EVERY
   copy is byte-identical to the pinned original at 9769f367. The
   qualification itself attaches to the staged narrowed copies on
   the share (the compiled artifacts); the tree copies are the
   un-narrowed originals and are not themselves the compiled
   artifacts — for the five narrowed modules the staged copies
   differ from the originals in import lines only, per the
   original qualification method.
2. **manifest.json bookkeeping defect (documentation level).** In
   `hodgequal-20261230/manifest.json`, the `narrowed_sha256` field
   still equals the ORIGINAL sha for the five modules whose imports
   were narrowed; it matches the staged files only for the two
   imports-unchanged modules. The FLEET-LEAN doc's table carries
   the correct staged shas (verified against the files above). No
   effect on any verdict; recorded so the manifest is not cited
   for staged shas.
3. **Scope caveat (carried, unchanged).** Per inventory §3.4 and
   the FLEET-LEAN doc: these seven qualify a reduction branch
   under R2.H3.R3.H1 that is not in upstream main at the imported
   HEAD 5a5887fc; they close no frontier leaf of the imported
   tree, and their verdicts hold relative to the reduction
   leaves' own hypotheses, not to the root statement.

## Part (b) — not attempted; input state as of this run

The wave-1 ledgers named as Q8(b) inputs: the R2 ledger HAS
landed (`docs/LTS-QUALIFICATION-R2-WAVE1-20261230.md`, 54,069 B,
covering the R2 route's CLOSED-CLASSICAL files at imported HEAD
5a5887fc); the R1 and R3 wave-1 ledgers are still absent (find
over `labs/` this run). Part (b) is therefore definable for the
R2 route only, and remains for the next claimant; this lane's
claim was scoped to part (a) and is closed with part (a) DONE.

Receipts (share folder `bhatt-gamma-20261230/`): `q8a_confirm.py`,
`q8a_treecopies.py`, `q8a/q8a-result.json`,
`q8a-treecopies.json`, `q8a.log`.
