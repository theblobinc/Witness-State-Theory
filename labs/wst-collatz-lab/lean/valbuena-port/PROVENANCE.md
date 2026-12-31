# PROVENANCE — Valbuena basin-density Lean sources, port staging

Staged Dec 31, 2026 (D1 scoping lane). **All files under `src/` are unmodified
copies of the upstream author's sources.** They are peer material, not ours;
nothing here is qualified by Us yet. Mechanical port fixes, when the port lane
makes them, will be recorded per file in this folder's qualification ledger —
never silently.

- **Source repository:** `x1xhlol/collatz-two-coordinate-obstruction`
  (https://github.com/x1xhlol/collatz-two-coordinate-obstruction)
- **Pinned commit:** `a7275d5a73814d3d9a400c6fe6577de9542b03a3`
- **Author:** Lucas Valbuena. License per upstream: code/docs MIT; papers
  CC BY 4.0. Third-party content inside the tree keeps its own licences (the
  26-module Gao closure in formal-periodic-census is Apache-2.0, provenance in
  the corpus copy under `formal-periodic-census/provenance/gao/`; the native
  tree's Mazur-derived seed definitions are attributed in the sources).
- **Retrieval:** codeload tarball fetched on prod3 by the intake lane
  (Dec 31, 2026), tarball 45,899,388 B, sha256
  `35675565d5c33fb6af93b3e05bbf304aacd96fced738e3d8dd6f22b7806db562`;
  durable copy on the recurrence share at
  `d1-valbuena-20261231/collatz-two-coordinate-obstruction-a7275d5a.tar.gz`.
- **Contents of `src/`:** the D1 entry-point scope measured by the dependency
  audit (record: `docs/D1-VALBUENA-QUALIFICATION-SCOPING-20261231.md`):
  1,530 files — `formal-periodic-census/source/` (40 files: the transitive
  import closure of the density extension's entry points within their bundle)
  and `formal-basins-native/source/` (1,490 files: the boundary-function
  closure plus the closure of the 10 native modules the extension imports).
  Per-file sha256 for every staged file: recurrence share
  `d1-valbuena-20261231/port-staging-manifest.json`. Landing verification on
  prod4: 1,530 files OK, 0 bad.
- **Author's environment (not ours):** Lean 4.30.0-rc2 (toolchain commit
  `3dc1a088b6d2d8eafe25a7cd7ec7b58d731bd7cc`), Mathlib
  `5450b53e5ddc75d46418fabb605edbf36bd0beb6`. Port target: fleet Lean 4.35.0 /
  Mathlib `56a00585`.
- **Full tree:** the complete repository at the pinned commit is in the WCAS
  corpus at `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261231/valbuena-repo-a7275d5a-lean-sources/`.
