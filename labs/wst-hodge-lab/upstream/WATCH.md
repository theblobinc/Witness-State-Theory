# Upstream watch — Patrick Kelava / OMA frontier

Checked frequently for new solutions needed by this lab. Update the
baseline below on every check; intake anything new through the same
hash-pinned, axiom-audited path as `oma-dec29c`
(see `docs/OMA_DEC29C_LEL_INTAKE.md`). Never commit/push on the owner's
behalf; stage lab updates for their review.

## Sources

- https://github.com/patrickkelava1994-bot/rationalhodge (`main`)
- https://github.com/lefttosolve2/open-math-agents — PRs by
  `patrickkelava1994-bot` (Hodge batches land here first)
- https://github.com/PhantasticUniverse/formal-research/tree/main/papers/hodge-conjecture
  (Xavier Butler; six preprint tracks with exact verifiers; head
  `905cbc79bb` at tracks 7-8 intake 2026-12-30 (prior `476511ef`);
  see `docs/PHANTASTIC_FORMAL_RESEARCH_INTAKE.md` and
  `docs/PHANTASTIC_TRACKS_7_8_INTAKE.md`; license NOASSERTION,
  cite rather than redistribute)

## Baseline at 2026-12-30 (last check, Muse)

- `rationalhodge` main head: `2c1727cd7ccd7d247d30966a431c9a1e7ee8942a`
  (2026-12-30T13:39:43Z; Dec30f intake staged — 5/5 new Mathlib-only
  bridges qualify on 4.35; see `docs/OMA_DEC30F_RATIONALHODGE_INTAKE.md`;
  previous head `314b33a8f17aed36d76071d507aef8f92d12c367`
  2026-12-30T12:19:58Z Argon-10 SOTA; Dec30e intake staged —
  4/11 new bridges qualify on 4.35, 7 blocked by Ramanujan coeff
  failure; see `docs/OMA_DEC30E_RATIONALHODGE_INTAKE.md`;
  previous head `d1552813a87d79483f5de8a33294cbf6c2b89cf8`
  2026-12-30T08:28:31Z argon10 package; Dec30d intake staged,
  Lean blocked on 3 missing dependency modules, see STATE follow-up 31;
  previous heads `eb45d8ea`, `a465cd62`, `5a620c87`,
  `693a4d19a9ce1f06ca9a98397edcfbdfb51e175e`); MIT license observed.
  Dec30 intake staged: see `docs/OMA_DEC30_RATIONALHODGE_INTAKE.md`
  (4 new mains pass, 1 leaf qualified DUO 14/`e`, 5 big leaves fail
  4.35 tubular-axiom/timeout audit, scaffolds delivered and
  circularity-audited). PDE/hexeract files delivered in Dec30b; Dec30 leaves fully
  qualified after follow-ups 26-27 repairs (DUO through 20/`k`).
- open-math-agents PRs by the associate:
  - [#405404](https://github.com/lefttosolve2/open-math-agents/pull/405404)
    OPEN, head `f201f138`, Wave 1 batch (4 files; all already in Dec29c).
  - [#405430](https://github.com/lefttosolve2/open-math-agents/pull/405430)
    CLOSED 23s after creation on 2026-12-29 (duplicate of #405404, not merged).
  - [#402823](https://github.com/lefttosolve2/open-math-agents/pull/402823)
    OPEN, R3.H2 Two-Tate sl2 batch (files already in Dec29/Dec29b intakes).
  - [#406851](https://github.com/lefttosolve2/open-math-agents/pull/406851)
    OPEN, created 2026-12-29T22:32:23Z, head `dd3f9545` — checked at the
    follow-up 12/13 watch: all 4 files `same-as-lab-manifest`
    (byte-identical to the #405404 batch already qualified in Dec29c);
    no new-to-lab leaves, nothing staged.
- Delivered 2026-12-30 in the Dec30 batch: `HodgeJackpotMasterScaffold.lean`
  and `HodgeDeRhamLefschetzAndCycleConstructor.lean` — correspondence-pool
  hypothesis circularity-audited (equivalent to residual vanishing);
  conditional only, see the Dec30 intake doc.
  The associate's later PDE / delta-series suggestion for R2.H2 and the
  R3 self-product nodes is assessed in
  `docs/OMA_R2_SUPPORT_LOWERING_DELTA_SERIES_ASSESSMENT.md`; screen any
  concrete candidate data with `src/hodge_delta_series_gate.py` before
  treating it as a detector construction.
- Delivered separately on 2026-12-29 and now staged/qualified on Lean
  4.35.0: `FermatStickelbergerAllDim.lean` (degree 4 and primes
  through 43; see `docs/FERMAT_STICKELBERGER_ALL_DIM_INTAKE.md`).
  `hodge232.lean` itself has not been located in this workspace.

## Wanted solutions (open OMA frontier, priority order)

1. `R3.H2.R1.H3.R2.H4.R1.H3.R1.H2` — Whitney/Stokes chain smoothing
   (would close `…H4.R1.H3` and unlock `R3.H2.R1.H2.R1.H2`).
2. `R3.H2.R1.H3.R2.H4.R1.H2` and `R3.H2.R1.H1.R1.H2` — intermediate-degree
   finite simplex/homology generation.
3. `R2.H3.R3.H3.R1.H2` — neighborhood deformation retraction
   (would close `R2.H3.R3.H3`).
4. `R2.H3.R3.H1.R2.H2` — single-variety algebraicity core (Millennium core
   on the R2 branch; still open. The conditional cycle-constructor only
   reduces it to a genuine correspondence-detector pool; any delivered
   PDE/delta-series proof needs the four admission conditions in
   `docs/OMA_R2_SUPPORT_LOWERING_DELTA_SERIES_ASSESSMENT.md`).
5. R2.H1.R1.H2.R2 spine: `H1.R1.H2`, `H2`, `H3`, `H4.R1.H2`
   (resolution lifting, Hodge decomposition, Lefschetz (1,1)).
6. R3 spine: `R3.H2.R1.H3.R2.H1`, `…H3`, `…H2.R1.H1.R1.*`, `…H2.R1.H2.R1.*`.
7. Composite Fermat completeness certificates, first at degrees 25 and
   35: finite extra signed-profile generators plus an exact
   decomposition/termination checker and geometric realization of each
   generator. Rational profile span alone is not sufficient; see
   `docs/FERMAT_STICKELBERGER_ALL_DIM_INTAKE.md`.

## Check procedure

The two-way adapter is `src/oma_upstream_adapter.py` (tests:
`src/test_oma_upstream_adapter.py`). It never submits, pushes, or
mutates the lab tree.

1. `oma_upstream_adapter.py check` — compare `rationalhodge` main head
   and the associate's open-math-agents PRs against the baseline above.
   A network failure exits 2 with errors listed; it is never reported
   as "no change".
2. `oma_upstream_adapter.py intake --pr <N> --staging <dir>` — download
   a PR's Lean files into staging with `intake-manifest.json`
   (SHA-256, target, vs-lab status, DUO ordinals).
3. Qualify staged leaves exactly as Dec29c: Lean 4.35.0 `proj435`, no
   heartbeat override, `#print axioms` must show standard axioms only;
   audit any new reduction `main` the same way. Use Xavi MCP Ops Edit
   coordination before lab mutations; privileged work goes through the
   MCP Ops approval proxy.
4. Stage passing files, extend the manifest/docs/STATE in the Dec29c
   format (DUO one-origin ordinals continue from the last used token),
   and report. Leave committing/pushing to the owner.
5. Outbound direction: `oma_upstream_adapter.py export --out <dir> --zip`
   repackages staged lab drafts into upstream `proofs/` layout
   (the lab's appended `#print` line removed, every file verified
   against its intake `original_sha256`) with `submission-manifest.json`,
   ready for the owner/associate to submit. Verified 2026-12-29:
   exported files are byte-identical to the intake download of PR #405404.
6. `oma_upstream_adapter.py frontier` recomputes the open H-node list
   from the latest archived bundle + staged drafts.

- 2026-12-30 7:23 AM America/Whitehorse (run 0723): rationalhodge HEAD 2c1727cd -> 430114c98aa87c5e8f5d63323d710dad719235b0 (signed-liaison descent bridge + OMA leaf R2.H3.R2.H1); intake docs/OMA_DEC30G_SIGNED_LIAISON_INTAKE.md + witnesses/oma-dec30g-manifest.json. formal-research unchanged f754de19.

- 2026-12-30 8:08 AM America/Whitehorse (run 0808): rationalhodge HEAD 2e58979381740bb23913e62fa2cb110c4338db8e -> 8d5f4491ceafaa9b4ebee69b76adf99e6e6ec2de; formal-research unchanged f754de19ebc834293e01751b6f713ae862372244. Intake: docs/OMA_DEC30I_INTAKE.md (Gorenstein biliaison / LLL bridge, UNVERIFIED).


## Import — Dec 30, 2026 (Hugh's order)

Full Hodge upstream import landed: rationalhodge @ 7c99f3271a8a3dae45af507dd55a696fa7d9be26 (whole repo, 1,299 files, 76,411,289 B) and formal-research Hodge scope @ f754de19ebc834293e01751b6f713ae862372244 (papers/hodge-conjecture/, 36 files, 5,627,526 B), mirrored byte-identically under upstream/ with per-file sha manifests, and integrated as working copies under lean/imported/, src/imported/, docs/imported/, witnesses/imported/. Full record, completeness check and integration map: docs/UPSTREAM-IMPORT-20261230.md. The metadata-only intake practice is superseded for this material. Upstream files remain upstream work under their own licences.

- 2026-12-30 9:48 PM America/Whitehorse (run 2148): rationalhodge HEAD 7c99f3271a8a3dae45af507dd55a696fa7d9be26 -> c60d1d937691f5bd69fcd49ed75b963562b586fa (one commit, 2026-12-31T01:38:44Z, "Add files via upload", 6 files all in argon10_wasm_dual_sandbox/, gemini-code-* uploads; no Hodge/Lean material - no intake owed; whole-repo import at 7c99f327 remains current for Hodge scope). formal-research unchanged f754de19ebc834293e01751b6f713ae862372244.

---
## Baseline correction — Dec 31, 2026

- Dated correction (Dec 31, 2026, America/Whitehorse): the baseline recorded above under "## Baseline at 2026-12-30" names rationalhodge main head `2c1727cd7ccd7d247d30966a431c9a1e7ee8942a`. That baseline is superseded. The current baseline is rationalhodge main head `c60d1d937691f5bd69fcd49ed75b963562b586fa` — beyond the Dec30h intake, the delta at that head is argon10_wasm uploads only, and no Hodge intake is owed on it. The 2c1727cd baseline line above is retained as history; use c60d1d93 as the baseline for future upstream checks. The formal-research baseline is unchanged: `f754de19ebc834293e01751b6f713ae862372244`.
