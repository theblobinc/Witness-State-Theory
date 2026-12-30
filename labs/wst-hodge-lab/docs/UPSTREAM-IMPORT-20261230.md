# Upstream import — Dec 30, 2026

Hugh's direct order, Dec 30, 2026, 3:12 PM America/Whitehorse: "we need to import all the hodge related files needed including lean and contract and any other data from the upstream projects into ours so ours is complete", clarified the same minute: "thats supposed to be used and imported into ours so we have have our own completed proof."

This import replaces the previous metadata-only intake practice (manifests with `code_copied: false`). The defect that forced it: the fleet-Lean qualification run of Dec 30, 2026 found the tree held no `.lean` copies of any Dec30 bridge and had to re-clone upstream. That cannot recur: the material is now physically in this tree, mirrored byte-identically and integrated into the lab's working structure.

## Provenance and attribution

The files under `upstream/` and the `imported/` copies under `lean/`, `src/`, `docs/`, `witnesses/` are UPSTREAM files, imported under Hugh's order. They are the work of their upstream authors (Patrick Kelava / rationalhodge; PhantasticUniverse / formal-research), keep their upstream LICENSE files, and are NOT our original work. Imported copies are byte-identical to upstream at the pinned HEADs below at import time; any later edit for qualification is a separate, recorded step in the qualification lane, never a silent change to an imported copy.

## Mirror (byte-identical, upstream structure preserved)

- rationalhodge — https://github.com/patrickkelava1994-bot/rationalhodge @ `7c99f3271a8a3dae45af507dd55a696fa7d9be26`
  - Landed at `upstream/rationalhodge/`: 1299 files, 76411289 bytes. Counts by type: .lean: 719, .py: 270, .json: 118, .png: 58, .csv: 22, .md: 21, .pdf: 13, .wasm: 10, .wat: 10, .html: 9, .txt: 8, .zip: 5, .gif: 5, .mjs: 5, (none): 4, .svg: 4, .sh: 3, .jsonl: 3, .sqlite3: 2, .toml: 2, .log: 2, .backup-dev-rpc-0cb4723d8fbc4c9aaf74ee5c012bf9fa: 1, .backup-dev-rpc-a8df87d7f16c438dacfa6bc4d1e5136b: 1, .backup-dev-rpc-b653094c3dc64cb694e308ab7f1f6aa3: 1, .aux: 1, .out: 1, .tex: 1.
  - Manifest: `upstream/rationalhodge-MANIFEST.json` (per-file path + size + sha256), sha256 `8793daa4cc31e0e9646d9d3db40f9e029bfbdcdd3466655471b9c22bbab18371`.
- formal-research — https://github.com/PhantasticUniverse/formal-research @ `f754de19ebc834293e01751b6f713ae862372244`
  - Hodge scope landed at `upstream/formal-research/`: 36 files, 5627526 bytes. Counts by type: .md: 10, .pdf: 8, .tex: 8, .py: 8, (none): 1, .lean: 1.
  - Manifest: `upstream/formal-research-MANIFEST.json` (per-file path + size + sha256 for the imported scope), sha256 `cbdec14cb692ec6368009ebd1e8f395f94c385a7822f3ee14932b57ac4a5b2e6`.

Verification by effect (this run, on prod4): every mirrored file was re-hashed and compared against its manifest entry — rationalhodge 1299/1299 files, 76,411,289/76,411,289 bytes, 0 mismatches; formal-research Hodge scope 36/36 files, 5,627,526/5,627,526 bytes, 0 mismatches.

## Integration placements (working copies, byte-identical at import)

| Area | rationalhodge | formal-research | Bytes (RH / FR) |
|---|---|---|---|
| `lean/imported/` | 719 | 1 | 12129638 / 1890943 |
| `src/imported/` | 298 | 8 | 5699349 / 161576 |
| `docs/imported/` | 44 | 26 | 5633322 / 3564508 |
| `witnesses/imported/` | 143 | 0 | 9402507 / 0 |

Layout: `lean/imported/<repo>/<upstream relative path>`, likewise `src/imported/`, `docs/imported/`, `witnesses/imported/`. Lean modules land with `.lean` extension routing; Python engines and wasm/NTM material (`.py`, `.wat`, `.wasm`, `.mjs`, `.sh`) under `src/imported/`; documents (`.md`, `.tex`, `.pdf`, `.html`) under `docs/imported/`; data/witnesses (`.json`, `.jsonl`, `.csv`) under `witnesses/imported/`. All other types (images, archives, databases, misc) live in the mirror only and are inventoried in the manifests.

### Collisions (nothing overwritten)

80 imported files share a basename with an existing lab file whose content differs. No existing file was overwritten; every imported copy landed under its `imported/` path. The full list (basename, existing path + sha, imported source + sha, imported copy path) is in `results/upimp-integration-collisions.json` and is queued for adjudication.

## Completeness check

### rationalhodge @ 7c99f3271a8a3dae45af507dd55a696fa7d9be26

Whole-repo import: every file in the upstream repo at the pinned HEAD is in the mirror — 1,299/1,299 files verified by sha. Exclusions: `.git` internals only. There are no other exclusions; in this repo essentially everything is Hodge-related, so the whole content is the Hodge material.

### formal-research @ f754de19ebc834293e01751b6f713ae862372244

Hodge scope imported completely: the full `papers/hodge-conjecture/` tree (36 files, listed in the manifest), plus the repo LICENSE. Excluded, by the brief's scope rule (non-Hodge papers are out of scope unless referenced by the Hodge material; none of the excluded items is referenced by the imported Hodge tree): the other `papers/` tracks (a56-eight-copy-ccz, broadcast-cardinality, c19-choi-spectrum-inference, kato-main-conjecture-prime-two, quartic-sextic-bsd-phases, sun-legendre-determinants, synthetic-riemann-roch-all-graphs, two-copy-quantum-cloning-partial), `formalizations/`, `libraries/` (congruent-number, stepanov-elliptic, tarski-seidenberg), and `physics/` — 196 of the repo's 232 files, inventoried in the whole-repo manifest retained with the import records. A tree-wide search for 'hodge' in paths found no Hodge-named file outside `papers/hodge-conjecture/`.

### Files named in our Dec30 intake docs / lefttosolve queue / claim ledger

Every Dec30 bridge named in the intake docs was checked against the import. Present at the pinned HEAD and now physically in `lean/imported/rationalhodge/`:

- `GorensteinBiliaisonAndHodgeLatticeLLLBridge.lean` — PRESENT
- `Rank2HassettQuantizationAndModuliHopSeamBridge.lean` — PRESENT
- `WasmNtmUniversalFloorClosureAndSeamCertBridge.lean` — PRESENT
- `WasmNtmElasticGrowthAndBlochSeamSmoothingBridge.lean` — PRESENT
- `WasmNtmAllThreeMacroscopicMultihopStreamBridge.lean` — PRESENT
- `RamanujanMonadRegularityContinuationBridge.lean` — PRESENT
- `ContinuumOffDiagonalChernPadeBridge.lean` — PRESENT
- `ZetaSpiralRayPDEBridge.lean` — PRESENT
- `OMAProjectiveLiaisonAdapter.lean` — PRESENT
- `ProjectiveLiaisonHilbertBurchBridge.lean` — PRESENT
- `WitnessStateBubbleFilterAndEmin4Bridge.lean` — PRESENT

Four Python files named in our docs are NOT upstream files and were correctly absent from both upstream repos: `scroll_membership_certificates.py`, `scroll_quartic_certificate.py`, `apolarity_extractor.py`, `scroll_monad.py`. They are the peer session's files in OUR tree; presence in our `src/` at import time:

- `src/scroll_membership_certificates.py` — PRESENT in our tree
- `src/scroll_quartic_certificate.py` — PRESENT in our tree
- `src/apolarity_extractor.py` — PRESENT in our tree
- `src/scroll_monad.py` — PRESENT in our tree

No pinned-commit supplements were needed: every named upstream file exists at the current HEADs (several also exist in a second copy under `argon10_neural_manifold/` in rationalhodge; both copies are in the mirror and manifest).

## Integration map — what each open item now builds on

File groups below are computed from the landed manifests (keyword match on imported paths; full lists in the manifests). "Gap" means the obligation still lacks material or a proof step even after this import — the import completes the material basis, it does not discharge obligations.

- **OMA / reductions / adapters**: 92 imported files.
- **wp-hodge-conjecture leaf modules**: 141 imported files.
- **Scroll / matrix factorization**: 15 imported files.
- **Liaison / Gorenstein / LLL / descent**: 23 imported files.
- **Ramanujan chain**: 7 imported files.
- **Wasm / NTM**: 68 imported files.
- **Hassett**: 7 imported files.
- **Chern / Padé**: 8 imported files.
- **Zeta / spiral**: 70 imported files.
- **Fermat**: 43 imported files.
- **Purity**: 0 imported files.
- **Jacobian**: 9 imported files.

### L1 — root leaf R2.H1.R1.H2.R2.H1 (resolution-lifting; blocked on OMA shell primitives)

OMA / reductions / adapters group + wp-hodge-conjecture leaf modules: the OMA adapter leaves and OMAReductions modules the leaf's formalization routes through are now in lean/imported/rationalhodge/. Gap: the shell primitives themselves remain to be built in our Lean; no import supplies them.

### L2 / Q13 — root leaf R2.H3.R3.H1 (middle-degree core; CONDITIONAL, not closable as stated per Track B audit)

wp-hodge-conjecture H3 modules + OMAReductions H3 dependencies (all in lean/imported/rationalhodge/). Note the foundation module S_wp_hodge_conjecture.lean is imported too — and its theorem `main` carries a sorry in the upstream source (fleet-Lean audit, Dec 30): anything routing through it inherits that. Gap: the geometric retraction / ambient-realization input the Track B audit found missing is not in any imported file; the leaf stays CONDITIONAL.

### Q1 — scroll membership certificates (CLOSED by FU44)

Our own src/scroll_membership_certificates.py (not upstream) plus the imported Scroll / matrix factorization group (witnesses and monad material) as the replay basis. No gap for Q1.

### Q2 — norm-16 supertrace (SETTLED)

Imported Scroll / matrix factorization group, incl. the serialized matrix-factorization witness data under witnesses/imported/rationalhodge/. κ = +1 sign calibration remains conditional — a proof gap, not a material gap.

### Q3 — scroll_quartic_certificate audit() compute-fix

The file being fixed is ours (peer lane, in src/). The import adds the upstream apolarity/scroll material it draws on (Scroll / matrix factorization group). Gap: the fix itself is code work in our tree; nothing importable was missing.

### Q4 — Chow-to-Betti cycle-class map (formal obligation, OPEN)

Imported Lean bridges are finite-layer modules; the formal-research sextic-jacobian-and-monad-frontier track (docs/imported/formal-research/) is the closest imported material. Gap: NO imported file supplies the geometric Chow-to-Betti correspondence — this obligation still lacks its core material after the import; it must be built, not imported.

### Q5 — residue-cohomology correspondence (formal obligation, OPEN)

Imported sextic / Jacobian material (formal-research tracks; Jacobian group) is adjacent. Gap: same character as Q4 — the correspondence proof itself is not in the imported material.

### Q6 — geometric spanning (formal obligation, OPEN)

Imported spanning-adjacent bridges and witness data (OMA / reductions group; witnesses/imported/). Gap: the formal geometric spanning proof remains to be written; computational certificates were already ours.

### Q7 — Lean purity (formal obligation, OPEN)

Purity group above (imported purity-named material, if any, is listed in the manifest) plus our own docs/CYCLE_PURITY.md classical proof. Gap: the formal Lean purity proof is unwritten; import supplies reference material only.

### Q8 — rational descent (formal obligation, OPEN)

Liaison / Gorenstein / LLL / descent group: signed_liaison_descent.py and gorenstein_lll_descent.py engines are now in src/imported/rationalhodge/, with the liaison adapters in lean/imported/. Gap: the formal descent correspondence remains open.

### Q9 — signed-cancellation degree law (one-step law REFUTED as stated by our replay)

The upstream engine whose step law was tested, gorenstein_lll_descent.py, is now in src/imported/rationalhodge/ (Liaison group). Gap: the geometric liaison-step hypothesis (NEEDS_GEOMETRIC_STEP) has no deciding material in the import.

### Q10 — OMA Lean qualification

All 719 rationalhodge Lean modules are now in lean/imported/rationalhodge/, including the OMAReductions leaves and dependencies qualified on Dec 30 (12 QUALIFIED) and the sorry-bearing S_wp_hodge_conjecture foundation (flagged under L2/Q13). No material gap.

### Q11 — Ramanujan bridge chain (NOT QUALIFIED)

Ramanujan chain group: RamanujanMonadRegularityContinuationBridge.lean, the two failed chain roots ContinuumOffDiagonalChernPadeBridge.lean and ZetaSpiralRayPDEBridge.lean (Chern / Padé and Zeta / spiral groups), and the downstream modules are all now in lean/imported/rationalhodge/. Gap: qualification itself — the narrowed-import reconstruction against the analysis / measure-theory / exterior-algebra surface is a larger job than bounded import iteration; the material is complete, the compile receipts are not.

### Q12 — HODGE-DUAL-JACOBIAN (priority avenue)

Jacobian group + the formal-research sextic-jacobian-and-monad-frontier track (paper, verifier, Lean-adjacent material) now in docs/imported/formal-research/ and the mirror. The λ-route deciding probe builds on this. No material gap for the probe as scoped.

### Q14 / F3 — smallest genuinely unresolved generalized-Fermat case

Fermat group (imported Fermat-named modules) + formal-research Hodge tracks as screening references. Gap: the deciding computation itself is ours to run; screening material is now complete in-tree.

### Formal obligations summary (Lean purity, Chow-to-Betti, residue-cohomology, rational descent, geometric spanning)

After this import, the material basis in-tree is complete for: Lean qualification work (Q10/Q11), the liaison/descent line (Q8/Q9), the dual-Jacobian probe (Q12), and F3 screening (Q14). The obligations that still lack material are the geometric-correspondence proofs themselves — Chow-to-Betti (Q4) and residue-cohomology (Q5) have no imported source that supplies them, and geometric spanning (Q6) and Lean purity (Q7) have reference material but no formal proof to import. Those four are build work for Us, now on a complete in-tree basis.

## Records

- Manifests: `upstream/rationalhodge-MANIFEST.json`, `upstream/formal-research-MANIFEST.json` (per-file sha256).
- Collisions: `results/upimp-integration-collisions.json`.
- Referenced-file check: `results/upimp-referenced-check.json`; landing verification: `results/land-status.json`.
- Import performed Dec 30, 2026: clones made read-only on prod3, transferred as single archives via the recurrence share, landed on prod4 (storage only; no compute ran on prod4 beyond extraction and hashing for verification).
