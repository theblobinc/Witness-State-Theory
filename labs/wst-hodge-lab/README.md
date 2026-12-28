# WST Hodge Conjecture Lab

Independent research within Witness State Theory, inspired by Patrick Kelava's RationalHodge project. The upstream project is separate and its results are not attributed to WST. **The general Hodge conjecture remains open; this repository does not claim to solve it.**

## Current research status — 27 December 2026

The rational Hodge conjecture for the Fermat sextic fourfold is a known special case (Shioda; see [replication-v2.md](docs/replication-v2.md)). The lab initially reproduced that result. It has since developed explicit cycles and **two conditional classical integral-spanning arguments** for the sextic. These use published geometric comparison theorems and exact arithmetic certificates. They are not yet fully kernel-checked geometric theorems in Lean.

| Evidence | Current status |
|---|---|
| Explicit algebraic cycles | Defining equations, smooth divisor and cone construction; exact residue and intersection checks |
| Integral Betti presentation | 2,605 primitive basis elements plus degree-one plane; full rank 2,606 |
| Integral Gram pairing | Exact determinant +1 reported; Hodge signature and Poincaré duality agree for the true pairing |
| Full Hodge lattice | Rank 1,752 under the cited geometric comparison |
| Modular spanning | Exact full rank 1,752 at both primes 2 and 3 |
| Constructive Fourier multiplier | 2,592 = 2^5 · 3^4, minimal for the coefficient ideals from the 125 selected representatives |
| Explicit annihilator | 20,155,392 = 2^10 · 3^9, not asserted globally minimal |
| Lean qualification | Dec 28, 01:16 BC time snapshot: verified disjoint union **232 modules / 2,235 declarations** (135 axiom-free, 2,100 standard-only; zero unexpected in this audited union). The pinned reconciled inventory remains 55 / 366; 177 separately qualified modules / 1,869 audited declarations are tracked with exact receipts in [current research status](docs/RESEARCH_STATUS.md), which supersedes this snapshot as new receipts land. Distinct certificate namespaces are counted separately. |
| Linear-plane vertical slice | 125 primitive independent classes from one orbit; 1,001 from all matchings by actual intersection theory (classical, no residue periods) |
| Large kernel replay | 39/220 distinct isolated full-size rank chunks terminal-qualified, including 32/220 in the combined namespace; 25/220 compatible signed-input chunks (700,800 entries). Generic soundness, integer binding, finite-field/integer determinant bridge and abstract determinant-annihilator/prime closure qualify. Full concrete assembly and geometric input binding remain open. The 56-block path is retained as an alternative. |
| Tame-block rank route | 154/154 computational blocks and 149,562 ground-field entries match; 4/154 kernel rank blocks and 17 direct projected field-input proofs are separately qualified. Generic direct-sum, weighted projection and rank-to-Chow machinery qualify conditionally. |
| Actual topology and geometry | Actual compact Hausdorff Fermat quotient and normal pairs; positive actual chart/normal determinant and small-radius puncture interpolation; full integral relative interval H₁≅ℤ, actual signed cube chain cup value +1, actual collar-sum to full union-relative chain/dual cochain equivalence and class naturality, generic arbitrary-family comparison, radial cube pair/puncture homotopies and unit sup-sphere model, actual general prism face laws, actual relative H² × relative H₄ → absolute H₂ cap. Actual closed cubical collar cocycle and all-degree ordinary/relative signed prism homotopy are qualified; actual puncture pair orientation splits an integral summand and evaluates +1. Actual augmented point/contractible chart/cube acyclicity, small-to-full cover comparison, and exact augmented relative/cover sequences qualify. Actual all-dimensional sphere induction and canonical cubical local rank-one are now fully kernel-qualified. Actual normal-ball retraction maps qualify; normal pair homotopy comparison, chart orientation transport, global fundamental class and Thom/Chern remain open. |
| Full geometric Lean theorem | Actual singular homology and conditional unified coordinate endpoint qualify; genuine geometric identification, full concrete certificates and unconditional theorem outstanding |

The original discriminant-based argument and the newer constructive Fourier annihilator route are preserved as independent arithmetic approaches. The latter does not require the earlier discriminant or Gram determinant witness. No finite computation alone establishes the geometric interpretation or resolves the general conjecture.

## Read the evidence in dependency order

1. [Explicit divisor and cone construction](docs/EXPLICIT_DIVISOR_CONSTRUCTION.md) — actual equations, smoothness evidence and algebraic cycles.
2. [Explicit integral spanning](docs/EXPLICIT_INTEGRAL_SPANNING.md) — classical comparison hypotheses and first spanning route.
3. [Integral Betti presentation](docs/INTEGRAL_BETTI_PRESENTATION.md) — integer row operations, basis and exact Gram pairing.
4. [Certificate interpreters](docs/CERTIFICATE_INTERPRETER.md) — exact rank replay and source-bound verification.
5. [Discriminant-free sextic spanning](docs/DISCRIMINANT_FREE_SEXTIC_SPANNING.md) and [principal-ideal improvement / kernel replay](docs/PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md) — constructive bad-prime exclusion, reduced multiplier and generated proof blocks.
6. [Geometry frontier](docs/GEOMETRY_FRONTIER.md), [proof obligations](docs/proof-obligations.md), and [Lean qualification](docs/LEAN_QUALIFICATION.md) — the remaining formal dependencies and receipt standards.

The [current status snapshot](docs/RESEARCH_STATUS.md) provides the latest verified counters and open gates. [Integral evaluation and plane comparison](docs/INTEGRAL_EVALUATION_AND_PLANE_COMPARISON.md) records the classical split-differential derivation and all 3,240 relative plane Gram comparisons; these do not establish the signed Pham entries. The subsequent [signed plane comparison](docs/SIGNED_PLANE_PHAM_BINDING.md) verifies individual linear-plane evaluations; [independent nonlinear plane intersections](docs/NONLINEAR_PLANE_INTERSECTION_CHECK.md) checks all 12,960 pairings for the three degree-six nonlinear seeds and degree-twelve Type3, using lengths and six-phase cycle identities rather than residues. [Nonlinear geometry and block periods](docs/NONLINEAR_GEOMETRY_AND_BLOCK_PERIODS.md) proves classical multiplicity-one and local regular-embedding reductions, with 69,984 signed primitive seed entries independently matched against a full determinant expansion. [Independent geometric comparison review](docs/GEOMETRIC_COMPARISON_REVIEW_20261227.md) records subsequent classical orientation, projective-locus, and integral-evaluation reductions, prior literature and a separate optional modular cross-check. The [live research ledger](STATE.md) records chronological work, explicit limitations and exact source/receipt references; the dated documents above are snapshots and must not be mistaken for the latest compiler state. Higher-degree work is separate: [degree seven](docs/FERMAT_SEPTIC_SPANNING.md) and [degrees eight and nine](docs/HIGHER_FERMAT_CONE_AND_PRODUCT.md) are conditional finite-case research, not claims of the general theorem or priority over published work.

## Integral Hodge lattice

For the smooth complex sextic fourfold X, set Λ = H⁴(X,ℤ)/torsion, H_Q = H⁴(X,ℚ) ∩ H^(2,2)(X), and H = Λ ∩ H_Q inside rational cohomology. This is a saturated lattice, not a rationally projected integral basis. In the sextic case H⁴(X,ℤ) is torsion-free by integral Lefschetz and the universal coefficient theorem (H₃(X,ℤ)=0), so no torsion class is discarded. Torsion in other varieties must be treated separately. The finite-case target is the surjectivity of the actual integral cycle-class map CH²(X) → H.

The [linear-plane vertical slice](docs/LINEAR_PLANE_VERTICAL_SLICE.md) proves a classical lower bound of 1,001 primitive independent geometric classes through explicit plane equations, diagonal automorphisms and excess intersections, without assuming residue periods. The [pinpoint premise map](docs/CLASSICAL_PREMISE_MAP.md) specifies classical inputs and distinguishes a theorem relative to cited results from a self-contained geometric kernel theorem.

## Scientific boundary and release gate

- **Classical result:** the sextic integral spanning argument is a proof candidate conditional on the cited Pham/Betti and residue comparisons and the identification of genuine algebraic cycles. It is not a proof from Lean foundations.
- **Formal result:** the endpoint involves genuine Chow groups, integral Betti cohomology and the cycle-class map, not arbitrary vector spaces satisfying supplied assumptions. The scheme gluing, cycle purity/multiplicities, residue correspondence, and packed kernel replay need formal integration.
- **Evidence:** exact computation, classical cited inputs, unqualified drafts, and source-bound Lean kernel receipts are distinct. The [public axiom inventory](witnesses/lean-axiom-inventory.json) recomputes the recent-batch category counts from 55 reconciled source-bound module receipts. The historical `HodgeRankData` use of `native_decide` is separately disclosed; it is not counted as an axiom-free kernel certificate. See [Lean qualification](docs/LEAN_QUALIFICATION.md).
- **Analytic QCR:** special-function certificates do not establish algebraicity without a proved comparison to cycle classes.

## Layout and reproduction

- `src/`: deterministic finite computations, explicit cycle construction, Fourier and certificate interpreters.
- `tests/`: regression and adversarial tests.
- `witnesses/`: compact source-bound finite evidence.
- `results/`: replay receipts (not all host-local receipts are included in the public snapshot).
- `docs/`: proofs, qualification scope and dependency roadmap.
- `lean/`: qualified modules and unqualified drafts under `lean/drafts/`.
- `upstream/`: attribution and pinned source reference.
- `tools/`: bounded worker and optional rootless timer.

The original v1 baseline comprised four lanes: sextic census, cyclotomic plane, rational projector and analytic QCR. V2 adds cycle-intersection and Fermat-frontier screening. The sweep contains **22 degree/dimension combinations total, including the sextic fourfold baseline** (21 additional cases).

For the six baseline lanes, run in an isolated checkout:

```sh
python3 src/run.py --force
```

The baseline runner uses the Python standard library. The extended exact verification and regression suite additionally use NumPy, SymPy, a C++ compiler and compatible Lean/Mathlib where specified; see each linked proof package for reproducible commands and prerequisites. The full regression suite may be substantial and is best run on an authorized compute worker:

```sh
python3 -m unittest discover -s tests -v
```

For the current integral method and blockwise Lean replay, follow [PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md](docs/PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md). Generated literal matrices are intentionally excluded from Git; regenerate them from the compact sources and witnesses. A successful compiler receipt must bind the exact source and dependencies, toolchain, exit code and axiom audit. Timeouts, hashes alone, and unqualified drafts are not passes.

### Compact row-local replay alternative

[Row-local certificates and determinant annihilators](docs/ROW_TRACE_AND_DETERMINANT_ANNIHILATOR.md) records an exact alternative replay of both full minors (3,504/3,504 rows; about 27.7× smaller generated source). A determinant/adjugate closure avoids constructing reduction kernels, conditional on genuine cycle evaluations, rational Hodge dimension and the Fourier annihilator. The atom, list checker, real-width pilots and general ordered-list soundness are qualified; full concrete replay and geometric binding remain open. The prior 56-block path is preserved.

### Current row-local qualification

The [source-bound list qualification receipt](witnesses/lean-packed-list-qualification.json) records two qualified Init-only checker modules plus two real-width pilot modules: 16 new audited declarations (8 toys and 8 real-row prefix checks). Both primes pass the first eight actual pivots on four selected 1752-wide rows each. This is not full minor verification. The general semantic soundness and determinant/Chow assembly remain drafts; the old array checker dependency has been removed from the new path. Use `src/qualify_row_trace.py` for isolated bounded chunk qualification.

### General core modular arithmetic and fleet sharding

[General core soundness](docs/PACKED_CORE_SOUNDNESS.md) reports 17 new qualified structural and arithmetic declarations (including actual modular dot-product linearity and pivot cancellation), bringing recent totals to 22 modules / 174 declarations. The full core trace nullspace theorem is a draft pending terminal qualification; the Mathlib determinant and geometric endpoints remain open. The runner now supports disjoint chunk ranges and source-/artifact-bound receipt assembly.

**General natural-residue soundness qualified.** The subsequent HodgePackedTraceModularSound receipt adds five general proofs, including checked zero kernel for every natural representative. Current totals 23 modules / 179 audited declarations (30 axiom-free, 149 standard-only). Exact full-input regeneration also succeeded on Production-4; concrete full-chunk and Mathlib determinant qualification still open.

**Ordered row-list kernel qualification checkpoint (historical).** Then-reported recent-batch totals: 27 modules / 190 declarations, 30 axiom-free and 160 standard-only. At least 18 full-size rank chunks have terminal-qualified (11 modulo 2, 7 modulo 3). Generic signed-integer input binding is qualified; full geometric matrix binding is not. The complete list-to-natural-kernel theorem is qualified; its concrete full-minor assembly and direct Mathlib finite-field/integer determinant bridge remain outstanding. See [the direct bridge and exact obligations](docs/PACKED_ZMOD_BRIDGE.md). The new endpoint generator preserves the published row manifests.


**Signed exact input certificates.** [Exact minor binding](docs/EXACT_MINOR_INPUT_BINDING.md) now includes deterministic literal signed input manifests for both 1752-square minors (6,139,008 entries compared in Python). The generic exact-row soundness module and one real-width signed-input chunk per prime are qualified (2/220, 56,064 literal entries). Other concrete bindings and full assemblies remain open. The original executed rank-trace receipts remain valid in isolation; fresh namespaced mod-2 qualification is required to combine both primes.


**Combined-prime integration.** Both isolated signed-input pilots now qualify (56,064 entries). A reversible modulo-2 namespace map permits a future simultaneous two-prime Lean import; renamed sources require their own qualification receipts. The combined literal arithmetic endpoint and exact-residue kernel are drafts.


**Namespaced qualification lane.** The first renamed modulo-2 rank chunk qualifies, and four additional modulo-3 rank chunks qualify (22/220 isolated ranks; 12/220 in the target combined namespace). The paired bounded runner and assembly integrity tests are published. Both signed matrices regenerated from descriptors and their manifests matched.


**Explicit arithmetic closure.** Core Lean now qualifies the universal integer Bezout identity for the sextic annihilator and both nonzero mod-3 determinant residues. Recent inventory 28/194. First renamed p2 rank/input pair and standard mod3 [6,9) signed shard passed; 5 distinct exact-input chunks qualify in compatible namespaces.


**Analytic witnesses and determinant closure.** All-order Hurwitz bounds and exact Taylor/Riccati and pointed Carleman checks are documented in [ANALYTIC_WITNESS_ENGINE.md](docs/ANALYTIC_WITNESS_ENGINE.md). Terminal determinant-annihilator and subgroup closure qualify 11 additional declarations (30 modules / 205 declarations across recent batches); remain conditional on geometric inputs.

The analytic finite reindexing and duplication algebra module also passed (3 declarations); current recent-batch total **31 modules / 208 declarations**, not the full analytic limit.

**Paired shard readback:** modulo-2 ordinals 8–10 completed and content-bound, bringing combined rank to 15/220 and exact signed inputs to 8/220 (224,256 entries); legacy distinct rank remains 22/220.


**Current status and history:** See [RESEARCH_STATUS.md](docs/RESEARCH_STATUS.md) for the compact current evidence snapshot; [STATE.md](STATE.md) remains the full historical archive. See [CYCLE_ENTRY_BRIDGE.md](docs/CYCLE_ENTRY_BRIDGE.md) for the conditional entrywise bridge to the determinant endpoint.

### Parallel formalization advance (2026-12-27)

The recent audited inventory is now 39 qualified modules / 250 declarations (30 axiom-free, 220 standard-only). Generic packed-to-integer determinant bridge, coordinate lattice and conditional Chow quotient, integral Fourier lift and convergent Hurwitz duplication are qualified. The actual geometric instantiation and full concrete certificate assembly remain open. See [research status](docs/RESEARCH_STATUS.md) and the latest STATE append.

### Actual singular geometry and unified certificate endpoint

43 recent qualified modules / 263 declarations (30 axiom-free, 233 standard-only). Actual complex projective point space and Mathlib integral singular homology are defined, dual coordinates are proved for an actual basis, and affine overlap basic opens are qualified. The unified conditional coordinate Chow endpoint derives determinant congruences and the Fourier annihilator from checked data and geometric comparison inputs. Full geometric identification and full certificate assembly remain open. [Finish-line dependency map](docs/GEOMETRIC_FINISH_LINE.md).

### Pham chain and projective scheme frontier

A new kernel-qualified finite signed-word proof checks all 80 face coefficients and 480 norm coefficients of the 32-term Pham chain. Actual singular simplex and diagonal action and global reduced projective scheme drafts are documented in [Pham chain and projective scheme](docs/PHAM_CHAIN_AND_PROJECTIVE_SCHEME.md). Recent qualified inventory: 44 modules / 265 declarations (30 axiom-free, 235 standard-only). Geometric identification and full concrete certificate assembly are outstanding.


## 2026-12-27 — paired kernel replay and actual Betti geometry drafts

- VM1 p2 paired [20,28) is terminal qualified; 22 modules including eight rank and eight exact-input chunks, source/olean/dependency hashes and standard-only audit verified. Receipt SHA-256 `31fd399685facf08b482ecbcdbabd73d5b6ab38f9a0931df231cd77ea0a569b6`; repeat readback `54e3c84b2fda4093a70b438d158fb3af`. [Readback](witnesses/p2-namespaced-paired-20-28-readback.json).
- Verified cumulative totals: **39/220 distinct rank, 32/220 combined namespace rank, 25/220 signed exact input, 700,800 signed entries**. The combined count overlaps the distinct count. The recent qualified shared-module inventory remains **44 modules / 265 declarations (30 axiom-free, 235 standard-only)**. No complete kernel assembly yet.
- New drafts: actual integral singular cohomology as cocycles/coboundaries, with evaluation on cycles/boundaries; actual linear projective plane inclusion and induced singular homology map. Corrected diagonal action and continuous Pham simplex drafts retained. The latest VM1 attempts did not produce terminal receipts; no draft is counted as qualified. The ideal-sheaf cache request likewise remains unqualified.
- The real geometric gaps remain: identify the Pham generators with the integral basis and their residue entries; UCT and comparison with the categorical homology object; construct orientation fundamental classes and Chow rational-equivalence invariance; global scheme/bundle/purity; instantiate signed matrix and Fourier profile with actual cycles. The linear plane inclusion alone does not define its fundamental class. The final geometric theorem remains outstanding and general Hodge remains open.


## 2026-12-27 — integral evaluation criterion and cross-matching geometric pairing

- A direct split-differential proof gives the integral UCT evaluation isomorphism at the explicit premise d s d = d: extend a functional by the cycle projection x−s(d x), and factor every cochain vanishing on cycles as (f∘s)∘d. Classical weak Lefschetz H_3=0 and free abelian subgroup splitting yield s for the genuine singular chain complex; the Lean draft checks the conditional algebra only when qualified. The actual singular-chain, Lefschetz and quotient identifications still need formalization.
- Exact cross-matching linear-plane comparison: 3,240 relative intersections agree between the phase-labelled equation graph and independently constructed residue determinant numerators. Counts 21:1, −4:51, 1:723, 0:2465. All 10,497,600 ordered pairs are covered by symmetry, not individually evaluated. Base determinant equals published cycle_certificates.residue("linear") exactly. Three tests passed; compact witness contains the reproducible row hash. This is a geometric Gram normalization comparison, not the signed Pham period matrix binding; the latter remains outstanding.
- VM1 readback found no terminal geometry receipts. A separate staging attempt returned SSH exit 255 without target process observation; its readback timed out. No qualifications are added and no conflicting retries launched. Verified totals remain **44 modules / 265 declarations (30 axiom-free, 235 standard-only); 39/220 distinct rank, 32/220 combined, 25/220 exact-input, 700,800 signed entries**. Unconditional sextic theorem and general Hodge remain open.

[Derivation and reproduction](docs/INTEGRAL_EVALUATION_AND_PLANE_COMPARISON.md).


## 2026-12-27 — individually signed linear-plane Pham binding

- Degtyarev–Shimada Theorem 2.2 / §3 supplies the actual oriented plane–Pham intersection formula. Use the inverse-action word \(S_-\); the earlier positive-action word equals minus its common diagonal translate. HodgePhamOrientationWords compiled rc0 in 0.827 s on Production-4; source/olean hashes read back, four audited declarations (two axiom-free, two propext only), receipt SHA-256 `e0b880513ae38a6673a56d39bffe9101b1828e72ebfd4c6f180f060c694e2b83`, readback `3823aba450de4ca78bb2600de0419ff1`. This is the finite sign convention, not actual singular-chain formalization.
- Independent equation-to-topological-evaluation replay matches **25,194,240/25,194,240 signed entries** over all 3,240 planes and 7,776 translates. No fitted sign or phase. Unlike the previous Gram comparison, this tests individual signed evaluations. Reference plane Gram column independently computed using the cross-matching graph.
- The reconstructed 2293 × 2606 signed source matrix and both exact minor hashes match the published manifests. All 1,003 linear rows match the independent topology formula (3,135,378 raw entries). Specifically **997/1752 linear rows, 1,746,744 entries** at p=2; **839/1752 linear rows, 1,469,928 entries** at p=3. These are classical comparison checks, not additional kernel-verified input entries. Nonlinear geometric individual-period comparisons and actual Chow/Betti, UCT, gluing, purity and final instantiation remain open. Four regression tests and the inventory test pass.
- Current qualification inventory **45 modules / 269 declarations (32 axiom-free, 237 standard-only, zero unexpected)**. VM1 readback found no additional terminal receipts; kernel chunk totals unchanged: 39/220 distinct, 32/220 combined, 25/220 exact, 700,800 signed entries. General conjecture remains open.

[Derivation and replay](docs/SIGNED_PLANE_PHAM_BINDING.md).


## 2026-12-27 — explicit nonlinear reference-plane binding and tame-block certificate

- Complementing the other session's full seed-orbit plane and 69,984-entry primitive residue replay, exact characteristic-zero restrictions of the **1,244 selected nonlinear seed rows** give 1,192 proper scheme lengths and 52 excess intersections (gcd divisor and residual length via refined Gysin). Every value agrees with the reference-plane column. The **45 signed explicit cone orbit rows** also agree, with 1,710 exact geometric summand intersections plus integral hyperplane correction. Together with the earlier 1,003 linear rows and h² this completes the classical reference-plane-column comparison for all 2,293 source rows; it does not identify the cone's individual primitive Pham periods in Lean.
- New independent bad-prime rank route: tame character projection, over F4 at p=2 and F3 at p=3. 122 Frobenius representatives and 32 components respectively each achieve the expected rank profile, total primitive rank 1,751 at both primes, plus h². Ground minor sizes at most 40 and 141 respectively; **149,562 literal entries** rather than 6,139,008 in the original two full-width minors (excluding the new projection/source-binding costs). No previous pivots used; signed source hash matched. 154 small certificate modules reproducibly generated.
- Production-4 pilot kernel qualification: p2 blocks 000,120 and p3 blocks 000,001 passed; 8 audited declarations standard-only, source/dependency/olean hashes independently read back. **4/154** projected blocks, 3,297 ground entries, not counted in the original chunk namespaces or shared module inventory. New range-based runner and literal witness published. Need remaining blocks, kernel DFT/input binding, extension-field/direct-sum and determinant bridge before this can replace the existing signed-minor gate. Seven targeted Python tests pass (4 tame, 3 nonlinear); full nonlinear replay independently ran to completion.
- Original counters last verified: 45 shared modules / 269 declarations (32 axiom-free, 237 standard-only); 39/220 distinct rank, 32/220 combined, 25/220 exact-input, 700,800 signed entries. Other workers' newer qualification receipts require their own audited readback. No reservations altered. Actual singular/Betti identification, nonlinear signed primitive geometric correspondence, global gluing, fundamental cycles, genuine Chow-to-Betti, full certificate assembly and unconditional geometric Lean theorem remain open. General Hodge conjecture remains open.

[Nonlinear reference-plane derivation](docs/NONLINEAR_REFERENCE_PLANE_BINDING.md) · [Tame block method](docs/TAME_BLOCK_SPANNING.md).

**Tame-block source binding:** [Independent factorized replay](docs/TAME_FACTORIZED_SOURCE_BINDING.md) matched all 149,562 ground-field literals in the 154 projected matrices, including the explicit signed cone. The [explicit cone primitive replay](src/explicit_cone_primitive_independent.mjs) independently verifies all 45 orbit words. Formal projection/geometry integration and remaining kernel compilation are separate obligations.


## 2026-12-27 — full independent signed source and kernel-qualified five-axis DFT

- Complementing the parallel factorized source replay, a separate direct six-variable determinant reconstruction, signed descriptor action, independent linear-plane topology and reference-plane column produce **all 17,830,368 primitive evaluations** (2,293 × 7,776). Seven distinct explicit cone determinants (54,432 seed entries) and 45 signed cone orbit rows (349,920 entries) use no saved D or division by three. The previous engine is loaded only afterward: all 7,167,918 raw signed entries and all full norm-extended primitive entries match literally. All 14,858,640 norm sums vanish. Reduced signed matrix SHA and both signed minor hashes match; 1,321,008 nonlinear selected entries at p=2 and 1,597,824 at p=3. This is an arithmetic replay conditional on classical geometric comparison, not actual formal Betti/Chow.
- Direct CRT sums on full signed profiles, independent of both axis DFT and parallel factorized computation, compare **154/154 projected blocks and 149,562/149,562 ground literals** entrywise. Three targeted regression tests pass, plus the full replay and inventory test.
- Production-4 Lean 4.35.0 qualified **HodgeTameLocalDFT**, **HodgeTameTensorDFT** and **HodgeTameProjectionPilot**: local cyclic inverse and translation, orthogonality/Frobenius, full five-axis inversion, and nine field entries computed by the Lean transform from 1,343 literal signed integers. The input pilot's initial client timeout is reconciled by terminal rc0, 35.415 seconds and source/olean readback. Local/tensor/pilot 12+20+9 = 41 audited declarations, one axiom-free and 40 standard-only. **48 shared modules / 310 declarations (33 axiom-free, 277 standard-only; zero unexpected)**; full source-bound inventory regeneration/test pass.
- Pilot covers complete p2 block-zero 1×1 and block-one 2×2 F4 projected matrices plus four p3 block-zero entries. This is not 9 additional rank blocks. Prior projected rank **4/154**, original distinct 39/220, combined 32/220, exact-input 25/220 (700,800 signed entries) remain last verified. Full projected source binding, scalar-field/direct-sum/determinant bridge, actual Pham/residue comparison, UCT, global geometry, fundamental classes and Chow surjectivity remain open. General conjecture open.

[Full signed replay and DFT proof](docs/INDEPENDENT_PRIMITIVE_AND_TAME_BINDING.md).


### Tame-block development update (2026-12-27)

[Ground-field direct-sum assembly](docs/TAME_GROUND_DIRECT_SUM.md): qualified conditional trace-dual, determinant and direct-sum algebra (three modules), all 6,132,002 ground-matrix probe entries replayed, and eight new representative projected-input proofs. The [current inventory](witnesses/lean-axiom-inventory.json) reconciles 54 recent shared modules / 361 declarations; generated rank/input shards are separate. Actual geometric binding and full kernel assembly remain open.

**Current topology milestone (Dec 27, 23:46 BC):** Actual cubical collar cocycle descent is kernel-qualified, including closedness and evaluation +1. General signed prism homotopy is kernel-qualified in ordinary and relative singular chains, all degrees. Actual sphere cover deformations and the discrete two-point zero sphere are qualified; higher-dimensional local homology rank one remains under assembly. No new projected-rank blocks or unconditional geometric theorem are claimed.

**Dec 27, 23:55 BC update:** Actual reduced zero-sphere homology is ℤ with ordered generator evaluating +1, the actual augmented chain complex and categorical connecting theorem are qualified, the cubical relative class splits an integral summand, and boundary/collar-to-puncture as well as actual Fermat normal-box-to-normal-ball relative homology isomorphisms qualify. The higher sphere induction and final whole-group rank-one assertion remain in progress.

**Dec 28, 00:04 BC checkpoint:** Actual augmented point contraction, augmented prism lift, augmented relative and two-cover exact sequences, actual puncture homology split primitive, and local cube-to-reduced-sphere homology reduction are qualified. The conditional endpoint awaits ambient/chart acyclicity and actual small-to-full comparison plus sphere induction. See the [current dependency proof](docs/ACTUAL_LOCAL_HOMOLOGY_RANK_ONE_INDUCTION.md).

**Dec 28, 01:16 BC milestone:** All three requested local topology goals are kernel-qualified: cubical cocycle descent with +1, ordinary and relative general signed prism, and actual punctured cubical relative homology rank one in every positive dimension with canonical ordered generator. See [final actual cube theorem](lean/HodgeCubeLocalRankOne.lean), [qualification](witnesses/lean-cube-local-rank-one-qualification.json), [actual sphere rank](lean/HodgeSphereRankOne.lean). Global geometric theorem remains open.

## Current checkpoint — 2026-12-28 (degree 114)

Census 3–310 is complete under the recorded exact arithmetic/rescue rules; further expansion is paused. Earlier status entries are historical. The eight original residuals through 200 have paper-level realization arguments, not kernel-verified geometry. The A-quotient now has seven exactly selected disjoint exceptional curves and an explicit three-section contraction chart; the B-quotient still lacks a coordinate covering family. The rational CM projector and target Hodge tensor are explicit, but the actual B parameter map, abelian-factor isogeny and divisor equations are not materialized. See [the current 114 proof/obligation ledger](docs/FERMAT_114_CONTRACTION_AND_CM_PROJECTOR.md). New Lean and Kalmár boundary convolution modules compile without sorryAx; their scope is arithmetic only.
