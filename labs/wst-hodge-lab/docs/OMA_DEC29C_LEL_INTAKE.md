# OMA Dec29c (lel bundle) intake — 2026-12-29

Third same-day OMA intake, after `oma-dec29` and `oma-dec29b`. This bundle
supersedes the three separate inbox zips (`proofs.zip`, `reductions.zip`,
`OMAReductions.zip`) delivered earlier the same day. The general Hodge
conjecture remains open; nothing in this intake proves it.

## Provenance

- Bundle: [`witnesses/oma-dec29c-lel-bundle.zip`](../witnesses/oma-dec29c-lel-bundle.zip)
  (SHA-256 in [`witnesses/oma-dec29c-manifest.json`](../witnesses/oma-dec29c-manifest.json)),
  delivered via the associate collaboration with the worker report archived as
  [`witnesses/oma-dec29c-worker-report.txt`](../witnesses/oma-dec29c-worker-report.txt).
- Upstream: Patrick Kelava's [rationalhodge](https://github.com/patrickkelava1994-bot/rationalhodge)
  (MIT observed 2026-12-29; `main` head `693a4d19…` observed the same day).
  See [`upstream/SOURCE.json`](../upstream/SOURCE.json). Upstream OMA Lean
  statements and proofs remain the upstream author's work; WST supplies the
  evidence/qualification layer, with DUO one-origin typed ordinals
  (`duo-meta-bijective-20/v1`) used only for witness bookkeeping in the
  manifest. No upstream definition was rewritten into DUO form.
- The worker report records two real upstream-CI-breaking bugs fixed before
  this bundle: the reversed existential order in `R2.H3.R3.H1.R1.H1`
  (compiled against a fake stub) and the 200k-heartbeat timeouts masked by
  `-DmaxHeartbeats=4000000`. The loose inbox copies of that proof are the
  superseded pre-fix versions. They were **not** staged, and a negative
  control in this intake re-confirmed the loose file fails at lines 238/309
  with the same heartbeat timeouts against the canonical dependencies.

## Qualification result (2026-12-29, Muse takeover after ChatGPT)

Replay: [`src/replay_oma_dec29c.py`](../src/replay_oma_dec29c.py) against
`campaign/wst435/proj435`, Lean 4.35.0, no `-DmaxHeartbeats` override.
Receipts: [`witnesses/oma-dec29c-replay.json`](../witnesses/oma-dec29c-replay.json)
and [`witnesses/oma-dec29c-main-audit.json`](../witnesses/oma-dec29c-main-audit.json).
Compute ran on production-4 — the only cluster node with the pinned 4.35.0
toolchain and built Mathlib cache (production-3 has no elan toolchain, vm1
has 4.34.x only; verified via Xavi MCP Ops Edit the same day).

| Scope | Result |
|---|---|
| `OMAStatements/S_wp_hodge_conjecture` (admitted root, SHA `6954a057…`) | Compiles; `main` ends in `sorry` by design |
| 21 `OMAReductions` modules | All compile rc 0; all 21 `main` theorems audit to `[propext, Classical.choice, Quot.sound]` only |
| 13 unique proof leaves (14 entries; `…H3_7` is a byte-identical duplicate) | All qualify: rc 0, `OMA.solution` depends only on the three standard axioms |
| Loose pre-fix `R2.H3.R3.H1.R1.H1` (negative control) | Fails: heartbeat timeouts at lines 238/309, as the worker report states |

No reduction `main` and no proof leaf depends on `sorryAx`, so nothing in
the bundle circularly uses the admitted root statement.

Staged drafts in `lean/drafts/` are the delivered proofs plus one appended
`#print axioms OMA.solution` line; original and staged hashes are bound in
the manifest, together with DUO ordinals 1–13 (tokens `1`–`d`).
