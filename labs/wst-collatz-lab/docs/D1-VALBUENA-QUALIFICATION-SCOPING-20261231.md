# D1 — Valbuena qualification: scoping and dependency audit

Dec 31, 2026 (America/Whitehorse). Lane: D1 scoping and dependency audit, opened under
Hugh's direction of Dec 31, 2026, 1:00 PM to add parallel lanes. This record prepares
the qualification decision; it does not itself qualify anything. Entry-point
*verification* (presence and exact statements of the five named theorems) belongs to the
sibling review lane and is recorded in branch §15(E); this record supplies what comes
next: the source inventory, the dependency audit, the toolchain reality check, the port
staging, and a scope recommendation with numbers. All statements about Valbuena's work
remain PEER CLAIM, unrefereed, not qualified by Us, until the port lane's compile and
axiom-audit receipts exist.

Canonical source: GitHub `x1xhlol/collatz-two-coordinate-obstruction` at commit
`a7275d5a73814d3d9a400c6fe6577de9542b03a3`. Intake:
`docs/LTS-VALBUENA-BASIN-DENSITY-INTAKE-20261231.md`.

## 1. Source inventory (measured Dec 31, 2026, on prod3, from the pinned tree)

The intake lane's codeload tarball (45,899,388 B, sha256
`35675565d5c33fb6af93b3e05bbf304aacd96fced738e3d8dd6f22b7806db562`, matching the intake
manifest) was still present on prod3 with its extraction; this lane re-verified the
tarball's sha256 on a durable copy (see §5) and inventoried the extracted tree with
stdlib tooling (drivers and raw JSON on the recurrence share,
`d1-valbuena-20261231/out/inventory.json` and `audit2–audit5.json`).

- Whole repository: 9,647 files, about 232 MB extracted; **4,508 Lean files**,
  53,475,565 B of Lean source, **47,548 declarations** (regex census of
  theorem/lemma/def/abbrev/instance/structure/inductive/class/axiom headers — a census
  count, not the author's audit count).
- **Zero `.olean` files.** The repository ships sources and audit *records* only; the
  author's "authenticated reuse" of the native closure was authentication of manifest
  hashes and replay records, not shipment of compiled artifacts. Any replay — native
  or port — compiles everything from source.
- **Vendoring is pervasive:** only **2,239 distinct contents** (by sha256) among the
  4,508 files; 1,527 identical-file groups span bundles, covering 3,796 file
  instances. Bundles copy each other's modules wholesale. Consequence for the audit:
  module-name-based dependency graphs across bundles are meaningless (the same name
  resolves to several identical copies); all closures below are bundle-scoped or
  content-deduped.

Bundle inventory (Lean files / declarations):

| Bundle | Files | Decls | Role |
|---|---|---|---|
| formal-basins-native | 1,603 | 15,092 | The native foundation (author: 1,602 modules — a one-file delta against our file count, reconciliation item R-1 below) |
| formal-stationary-envelope | 1,647 | 16,147 | Self-contained repackaging (native + extension copies) for the stationary-law paper |
| formal-sharp-haar | 363 | 4,534 | Another paper's bundle |
| formal-growing-deficit | 359 | 5,482 | Another paper's bundle (pins Lean v4.35.0-rc3, not rc2) |
| formal-periodic-census | 82 | 1,138 | **The density extension's bundle** (51 application modules per its manifest; the remaining files are provenance/original-source copies) |
| formal-inverse-doob-clock | 27 | 173 | Extension bundle (first-hit / clock) |
| formal-raw-occupation | 17 | 78 | Extension bundle (raw occupation) |
| formal-cylinder-energy | 18 | 118 | Extension bundle |
| formal-raw-divergent-excess | 9 | 21 | Extension bundle (divergent excess) |
| external/mazur-alpha-2001-2000 | 383 | 4,765 | Vendored patch package against a ProofAtlas Mazur source (see §2, D1-c) |

The basin paper's own build, per `formal-periodic-census/bundle-manifest.json`:
**51 extension modules** (the manifest's `modules` and `module_order`, exactly 51) and
**1,458 `required_native_modules`** — the author's own declaration of what the
extension build requires from the native tree, matching the intake's "1,458 required
native triples". The bundles are **not Lake projects**: each bundle's `verify.py`
compiles its modules by direct `lean` invocation against a library search path, with
`ALLOWED_AXIOMS = {propext, Classical.choice, Quot.sound}` enforced by the author's
own audit helpers.

## 2. Dependency audit (the five entry points)

Bundle-scoped transitive import closures, measured from the actual sources (import
graph; an import closure is the operative scope for a compile-based qualification,
since every transitively imported module must itself compile):

| Entry point | Defining file | Bundle-local closure | Plus |
|---|---|---|---|
| `ordinary_count_natural_density_exists` | formal-periodic-census/source/OrdinaryPredecessorPolynomialFloor.lean | 40 files / 579 decls (shared by all three ordinary entry points, same file) | 10 named native modules (below) |
| `ordinary_predecessors_polynomial_natural_density` | same file | same closure | same |
| `exists_uniform_ordinary_predecessor_polynomial_natural_density` | same file | same closure | same |
| `actual_basin_polynomial_lower_density` (the paper's main theorem) | formal-periodic-census/source/ActualBasinPolynomialFloor.lean | 39 files / 563 decls | same 10 native modules |
| `fixed_basin_density_tendsto_zero` | formal-basins-native/source/UniformBasinBoundaryFunction.lean | **896 files / 10,345 decls**, self-contained in the native bundle (only unresolved import is Lean core, `Lean.Elab.Tactic.Omega`) | — |
| `exists_uniform_basin_boundary_function` | same file | same closure | — |

The 10 native modules the extension entry points import from outside their bundle:
`NativePredecessorMapBridge`, `NaturalScalarPrefix`, `BasinIndicatorTransport`,
`ActualInverseOperator`, `OptimalCylinderPacking`, and five
`Erdos1135Predecessor.ND.PositiveDensity.*` modules (`GeneralTargetPositiveDensity`,
`GeneralTargetFrozenSeed`, `GeneralTargetResidueCoverage`,
`GeneralTargetTerminalCensus`, `PredecessorAnalyticSupport`). Their own transitive
closure inside formal-basins-native is **1,454 files / 14,286 declarations — 91% of
the native tree**. The boundary pair's 896-file closure adds 36 further distinct
modules. **Total staged scope for the five entry points plus the main theorem: 1,530
distinct files** (40 periodic-census + 1,490 native), now staged (§5).

Reconciliation items for the port lane: **R-1** — the author's native count is 1,602
modules; we count 1,603 Lean files in formal-basins-native (likely one non-module or
provenance file; identify at harness time). **R-2** — the author's manifest requires
1,458 native modules for the extension build; the entry points' import closure needs
1,454 of them; the 4-module delta presumably serves extension modules outside the five
entry points' closure (the other extension bundles' packets). The author's full
extension-build scope is therefore **51 + 1,458 = 1,509 modules**, against this
audit's entry-point-driven **1,530 staged files** (which additionally covers the
boundary pair's full closure). The two scopes agree to within 1.4%.

### External results the basin paper's proofs consume (bibliography trace)

The paper's bibliography has 13 entries. Classified by whether the proofs actually
consume them (per the paper's own proof credits, the theorem-to-Lean map, and the
intake's reading):

- **D1-a — Mazur, *Positive Lower Density of Collatz Predecessors* (ProofAtlas,
  v1.0, Sep 6, 2026; checked-source package `c290ac22…`). CONSUMED.** The weighted
  inverse (predecessor) construction and the seed package are the basin paper's core
  input; `explicitSeedFloor` is adapted from Mazur's source. Status: PEER CLAIM,
  unrefereed (our intake, Dec 31, 2026). Sub-obligation: qualify the consumed
  construction, or carry it as a named external leaf under the qualification.
- **D1-b — Mazur, *Natural-Density Almost-Bounded Collatz Orbits in Logarithmic
  Time* (ProofAtlas, v2, Jul 21, 2026; checked-source package `ca3dd0d6…`).
  CONSUMED** for the natural-counting transport (natural density = logarithmic
  density for basins). Status: PEER CLAIM, unrefereed. Sub-obligation as D1-a.
- **D1-c — Tao (published) as consumed through Mazur–ProofAtlas, *Tao's
  Almost-Bounded Collatz Orbits* (Lean formalization, 2026; checked-source commit
  `d53c8de0…`). CONSUMED IN FORMALIZED FORM.** The underlying result — Tao, *Almost
  all orbits of the Collatz map attain almost bounded values*, Forum of Mathematics,
  Pi 10 (2022), e12, DOI 10.1017/fmp.2022.8 — is **published and is a qualified
  input** (the branch already rests tightness on it, §11). The consumed *form* is
  the ProofAtlas Lean formalization (relayed through Valbuena's `Erdos1135.Tao.*`
  native modules and the vendored `external/mazur-alpha-2001-2000` patch package).
  Sub-obligation: formalization fidelity — the ported Tao-side modules must be
  checked to state Tao's published theorem, not a variant.
- **D1-d — The Gao closure.** 26 of the 51 extension modules are a vendored
  third-party closure (Apache-2.0, provenance under
  `formal-periodic-census/provenance/gao/`). Not an external *result*, but
  third-party code inside the qualification scope; its provenance is recorded in
  PROVENANCE.md and it is qualified (or not) with the rest of the extension.
- **Framing only (not consumed):** Wirsching (2003, published, DCDS 9(3)) — the
  problem form the paper answers.
- **Cited, not consumed** (related-work / comparison passages, per the claims map):
  Inselmann (2024), Shaik (2026), Nashida (three 2026 preprints), Said Duran (two
  2026 items), Tavares (2026). No sub-obligation; if a future reading finds a proof
  consuming one of them, it enters this list as a new D1 item at that time.

This discharges the dependency-audit requirement accepted into D1 at branch §13
(the Mazur caveat): every external result the basin paper's proofs consume is now
either a qualified input (Tao, published) or a named sub-obligation (D1-a, D1-b,
D1-c fidelity).

## 3. Toolchain reality check (verified by direct inventory, Dec 31, 2026)

- **Lean 4.30.0-rc2 exists nowhere in the cluster.** prod4 elan toolchains (per the
  §15 review's inventory): 4.19.0, 4.29.1, 4.33.1, 4.34.1, 4.35.0. prod3: no elan
  toolchains; the only Lean is the fleet image `wst-lean:v4.35.0`. vm1 elan
  toolchains: 4.34.0, 4.34.1 only.
- **No Mathlib `5450b53e` checkout or cache was found** in any checked location, and
  the repository itself ships zero oleans (§1), so the author's native environment
  cannot be reassembled from artifacts in hand.
- **Native replay cost, honestly:** obtain and install the 4.30.0-rc2 toolchain
  (source archives / release binaries from the Lean project — an external fetch),
  build Mathlib at `5450b53e` from source (no cache assumed; a full Mathlib build
  is the dominant cost), then compile the 1,509-module scope with the author's
  verify.py harness. Effort class: **a named multi-day sub-project (D1-NATIVE)**,
  whose unique yield over the port is author-environment fidelity — it converts the
  author's cached-dependency audit records into fresh kernel checks in his own
  environment.
- **Port path:** the fleet image (Lean 4.35.0, Mathlib `56a00585`, oleans at
  `/opt/mathlib/.lake/build/lib/lean` plus the eight dependency-package lib dirs)
  already exists and is the programme's qualification standard. First probe below.

## 4. Compile probe (fleet image, prod3, Dec 31, 2026)

Target: `formal-periodic-census/source/TwoSiblingNonreturn.lean` (785 B; the
smallest entry-scope module whose imports are Mathlib-only:
`Mathlib.Dynamics.PeriodicPts.Defs`, `Mathlib.Tactic.Push`), staged copy, compiled
**unmodified** with the fleet image's `lean` on prod3.

- Attempt 1: rc 1 — `unknown module prefix 'Batteries'` (search path incomplete).
  Friction class **F0 (harness/search-path assembly)**, not a source defect.
- Attempt 2: rc **0**, with `LEAN_PATH` = Mathlib's lib dir plus the dependency
  packages' lib dirs (batteries, Qq, aesop, plausible, proofwidgets, importGraph,
  LeanSearchClient, Cli). The module's own `#print axioms` output reports exactly
  `propext`, `Classical.choice`, `Quot.sound` — the standard three, no sorryAx.
- Reading: at least the extension's Mathlib-only leaves port with **zero source
  friction** across the rc2 → 4.35.0 / `5450b53e` → `56a00585` gap. This is one
  leaf, not a rate estimate; the port lane's first batch (below) produces the rate.

Expected friction classes for the port, to be recorded per module by the port lane:
**F0** search-path/harness assembly (no Lake project exists in the bundles; the
harness replicates verify.py's direct-`lean` model on the fleet image);
**F1** Lean core drift rc2 → 4.35.0 final; **F2** Mathlib renames/relocations
between `5450b53e` and `56a00585`; **F3** tactic behaviour drift. Any fix that would
change a statement's meaning stops that module at PORTED with the reason recorded —
the standing qualification ladder (PORTED / QUALIFIED / SORRY-BOUND / LEAD) applies.

## 5. Staging (landed and sha-verified, Dec 31, 2026)

- **Port staging:** `labs/wst-collatz-lab/lean/valbuena-port/` — `PROVENANCE.md`
  plus `src/` holding the **1,530 scope files, unmodified**, in their bundle layout
  (40 formal-periodic-census + 1,490 formal-basins-native). Copied from the pinned
  extraction via the recurrence share; **sha256-verified on read-back on prod4:
  1,530 files OK, 0 bad** (per-file hashes in the share manifest
  `d1-valbuena-20261231/port-staging-manifest.json`, drivers and audit JSON in
  `d1-valbuena-20261231/out/`).
- **Corpus landing:** the complete repository at the pinned commit is now in the
  WCAS corpus at
  `labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261231/valbuena-repo-a7275d5a-lean-sources/`
  (extracted from the verified tarball; 4,508 Lean files; the four intake files
  spot-verified against the intake manifest — PDF, TeX, claims map, README all
  MATCH), with `MANIFEST-D1-20261231.md` there recording provenance. A durable copy
  of the codeload tarball itself sits on the recurrence share at
  `d1-valbuena-20261231/collatz-two-coordinate-obstruction-a7275d5a.tar.gz`
  (sha256 as in §1).

## 6. Scope recommendation

**Recommendation: qualify by port, at the author's own extension-build scope —
the 51 extension modules plus their required native closure (the 1,530 staged
files) — and do not attempt a full-closure native replay unless the port hits a
meaning-changing drift in a load-bearing module.**

Basis, from the audit numbers: (i) the branch consumes exactly the five entry
points and the main theorem; their import closure is 1,530 files, and the native
files outside it (about 149 of 1,603) are consumed by no entry point. (ii) A
full-closure qualification would additionally pull in the repository's other four
papers' bundles (2,239 distinct contents in total) — material the density branch
never uses. (iii) The native replay's extra yield is fidelity to the author's
environment, at multi-day cost (§3), and it still would not by itself qualify
anything for *our* fleet standard; the port's receipts (fleet compile rc 0, axiom
audit standard-only, sorryAx 0) are the qualification the branch's rules already
recognize everywhere else. (iv) The first probe shows the version gap is not
uniformly hostile (one leaf already compiles unmodified). The fork itself is
pinned at branch §15(E); this recommendation is the scoping lane's input to the
decision, which remains Hugh's / the main chat's.

## 7. D1 work queue (dependency order, for the port lane)

1. **Q1 — Harness.** A verify.py-equivalent driver on the fleet image: LEAN_PATH
   assembly per §4, per-module `lean` compile in dependency order, leanchecker
   pass, `#print axioms` audit per module. (Probe for one leaf: done, §4.)
2. **Q2 — Native closure, leaves up.** Compile the 1,454-file native closure of
   the 10 interface modules in the author's manifest order where recorded;
   per-module verdicts (PORTED-clean / mechanical fix, class F1–F3 / STOP
   meaning-change) recorded in the port's QUALIFICATION ledger as they land.
3. **Q3 — Interface modules.** The 10 named native modules themselves (§2), with
   statement-fidelity checks against the paper for the Tao-side content (D1-c).
4. **Q4 — Extension.** The 51 periodic-census modules in the manifest's
   `module_order`, including the Gao closure (D1-d provenance).
5. **Q5 — Entry-point audit.** `#print axioms` on the five entry points and the
   main theorem: standard axioms only, sorryAx absent; statements byte-compared
   against the staged sources (the qualification is of *these* statements).
6. **Q6 — External dispositions.** D1-a / D1-b carried as named external leaves
   (or separately attacked); D1-c fidelity statement recorded. Reconciliation
   items R-1 / R-2 closed with the harness's own counts.
7. **Fallback D1-NATIVE** (only on a Q2–Q4 meaning-change stop in a load-bearing
   module): the native replay sub-project of §3, scoped then.

Records: this file; `lean/valbuena-port/PROVENANCE.md`; corpus
`MANIFEST-D1-20261231.md`; share `d1-valbuena-20261231/` (drivers, inventory and
audit JSON, staging manifest, landing receipt, tarball).
