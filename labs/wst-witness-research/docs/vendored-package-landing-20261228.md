# Vendored package landing record — Dec 28, 2026

**Package:** Local Witness-Seeking Research Agent — Contract Package v1.0
(`local-witness-research-agent@v1.0`).
**Landed at:** `contract-package/v1.0/` in this lab
(`/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-witness-research/`).

## Provenance

- Supplied by Hugh Armstrong on Dec 28, 2026, uploaded as
  `local_witness_research_agent_v1.zip`, originating with his associate —
  a separate question set from the Hodge lab's, housed in its own lab.
- Source zip sha256:
  `10f275754036d8a378872dc56d3ab432dc54205894449907314b8012b2488e9b`
  (verified against the uploaded file before extraction).

## Verification

- Extracted copy checked against the package's own `MANIFEST.sha256`
  before transfer: **13/13 files OK**.
- Vendored verbatim — no file modified. Transfer: gzip tarball
  (26,703 B, sha256
  `9f9ee695e00c954bf2885061d82069b6ad10acc5ef812ee22706fd985483fdef`)
  via host_command chunked base64 (750-byte chunks, 48 chunks); decoded
  sha on prod4 matches the local tarball sha.
- After landing, `sha256sum -c MANIFEST.sha256` inside the vendored copy
  on prod4: **rc 0, 13/13 OK**. Full per-file shas:
  `results/build-receipt-20261228.json`; summary:
  `results/build-summary-20261228.json`.
- Spot shas (all equal to the package manifest entries):
  `tests/validate_package.py`
  `b6c079f9c4d946fff0e7ba62877c2064c1b2f9e81223e096a2c4f7c796b31fe2`;
  `examples/goal_find_kalmar_boundary_witness.json`
  `463d4f6e7473f97b62181ab306380d489e0fd29bbb8bff2968601ccc18cce195`
  (also landed as `goals/kalmar-boundary-audit-001.json`, same sha);
  `examples/ASSET_INTAKE_REQUEST.json`
  `f27f9aca751c6a07955fa8b82e7e8ddd77d1f323651a099f568619d802cdf97b`
  (also landed as `goals/asset-intake-concatenated-argon.json`, same sha).

## First validator run

`tests/validate_package.py` from the vendored copy, run on prod3
(tbi-production-3, system python3.12) via the carrier pattern:
**exit code 0**; stdout exactly the eight expected lines
(5× SCHEMA_OK, EXAMPLE_OK, INTAKE_GUARD_OK, PROMOTION_GUARD_OK);
stderr empty. Receipt: `results/validator-run-20261228.json`.
This validates the PACKAGE (schemas + example + guards), not an
implementation of the contract — that distinction is the lab's whole
point (contract §2 non-collapse rule).
