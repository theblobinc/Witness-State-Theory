# Lean qualification — Fermat sextic Hodge lab

**Current audited counts and receipts:** see [the maintained research status](RESEARCH_STATUS.md), which distinguishes the reconciled inventory, independently source-bound supplemental modules, generated concrete rank/input shards, and peer-local terminal observations awaiting publication. Historical batch counts below are retained for reproducibility and should not be summed.

## Evidence policy

A module is qualified only if the exact source SHA-256 matched the input
to Lean, Lean exited with code 0, every requested `#print axioms`
declaration appeared in stdout, and no nonstandard axiom (including
`sorryAx` or a native-decision/compiler-trust axiom) appeared. The
per-module receipts identify Lean 4.35.0 (commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc), Production-4, source hashes,
exit codes, measured durations, full stdout/stderr and the axiom audit.

A prior compilation timed out with broad imports and a dense
arithmetic table. It was not counted as a pass. The corrected exporter
omits zero summands, uses `import Init`, ties each 36-coordinate block
directly to the stored whole-vector slices, and uses only kernel
`decide`, not `native_decide`. The Python witness still retains all
curve term descriptors and exact signed sums. These are finite
arithmetic checks of supplied period data, not proofs of the underlying
geometric period comparison.

## Qualified modules so far

| Source | Declarations audited | What is established |
| --- | ---: | --- |
| HodgeDivisorData.lean | 29 | 216 shifted coordinates, 216 coordinates of 3D, 144 Pham relations for each vector, degree/genus/RR arithmetic, numerical effectivity implication |
| HodgeConeGeometry.lean | 4 | Homogeneous Fermat join identity, ideal containment, pointwise containment, rational nonzero-multiple agreement |
| HodgeConeCoordinateRing.lean | 4 | Polynomial evaluation, annihilation of the Fermat relation, kernel inclusion, actual quotient-ring homomorphism |
| HodgeRationalFourier.lean | 3 | Sixth-root table, rational trace, finite orthogonality |
| HodgeModularRank.lean | 6 | Nonvanishing determinant under reduction, small exact modular identities |
| HodgeMonicTower.lean | 6 | Monic step, basis/free module, nonzerodivisor, degree arithmetic, cubic normalization |
| HodgeConePairing.lean | 2 | Repeated finite negative pairing factor and sextic norm |
| HodgeConeAffineScheme.lean | 1 | Actual Mathlib affine scheme morphism induced by the quotient-ring map |

Eight modules and 55 declarations are qualified in this batch, of which 22
are axiom-free. All qualified declarations have either no axioms or dependencies
limited to `propext`, `Classical.choice`, and `Quot.sound`.
The finite full determinant, geometric cycle purity and formal descent
are not proved by the smaller modular and monic lemmas. The prior
native-decide disclosure for the separate existing RankData module is
unchanged.

The cone coordinate-ring morphism is a concrete algebraic step:
for any homomorphism K -> R and disjoint-support surface/vertex
coordinates, the map on the six variables sends them to
s*a,s*b,s*c,s*d,t*u,t*v in R/(surface,vertex). It kills the sextic
Fermat polynomial and descends to the quotient ring. It is not yet
a global projective morphism or a proof of the cone-period transfer.
The affine Spec follow-up now compiles in 3.527 seconds. Its definition
uses the contravariant Scheme.Spec functor and the exact qualified
coordinate-ring map (dependency SHA-256 is in the receipt). This is a
genuine affine scheme morphism. It is not a global projective morphism,
a proof of purity or a Chow-to-Betti comparison.

## Replay

Use an existing Lean installation and an existing built Mathlib project.
No dependency installation, repo checkout change, or corpus write is
performed by the qualification runner.

```sh
python src/qualify_lean.py lean/HodgeDivisorData.lean \
  --lean /path/to/lean --timeout 120 --output /tmp/divisor-receipt.json
python src/qualify_lean.py lean/HodgeConeGeometry.lean \
  --lean /path/to/lean --mathlib-project /path/to/built/project \
  --timeout 120 --output /tmp/cone-receipt.json
```

The source-bound receipts are
`witnesses/lean-divisor-data-receipt.json`,
`witnesses/lean-cone-geometry-receipt.json`, and
`witnesses/lean-obligation-suite-receipt.json`.

For the dependent affine scheme module:

```sh
python src/qualify_lean.py lean/HodgeConeAffineScheme.lean \
  --lean /path/to/lean --mathlib-project /path/to/built/project \
  --dependency lean/HodgeConeCoordinateRing.lean \
  --timeout 120 --output /tmp/affine-receipt.json
```

## Outstanding full geometric formalization

1. Projective schemes, the projective join/resolution and its actual flat
   pullback / proper pushforward on Chow groups.
2. Regular sequence to scheme-level purity and geometric intersection
   normalization (monic algebra is qualified, the scheme theorem is not).
3. Integral Betti lattice, Pham presentation and residue-period theorem
   (annihilation by the two exact vectors is qualified, identification is not).
4. Lefschetz (1,1), Riemann–Roch and Serre duality on the specific surface.
5. Exact cone comparison, integral Galois descent, full spanning and the
   final finite sextic integral-Hodge theorem under verified hypotheses.

The general Hodge conjecture remains open. The small degree-6/genus-4
explicit divisor equation target is unchanged.

## Follow-up: global cone charts and integral closure (2026-12-27)

| Source | Declarations | Seconds | Kernel-checked scope |
| --- | ---: | ---: | --- |
| HodgeProjectiveConeCharts.lean | 7 | 3.093 | Homogeneous chart equations, transverse unit factorization, overlap and cocycle equations |
| HodgeBlowupPairing.lean | 7 | 3.009 | Conditional blow-up pairing arithmetic, primitive correction and norm |
| HodgeRegularSequenceBridge.lean | 3 | 3.802 | Mathlib IsRegular construction under successive quotient hypotheses; finite and faithful positive monic extension |
| HodgeSaturationClosure.lean | 2 | 2.543 | Abstract primary quotient closure from coprime-support exponent and surjective prime multiplications |
| HodgeConePeriodTransfer.lean | 4 | 2.254 | Finite linear transfer, exact compact-relation transport on integral period arrays |

All five follow-up sources compile with exit 0 and source-bound axiom
audits. This adds 23 declarations, three axiom-free. Across the two
batches, 13 modules and 78 declarations are qualified, 25 axiom-free.
No sorryAx, native_decide or nonstandard axioms occur in these batches.
The existing native-decide disclosure for RankData is unchanged.
The suite receipt contains the full compiler outputs and exact source
hashes. These statements do not formalize the global Proj construction,
identify the abstract integral operator with the geometric cone class,
prove scheme-level purity, or instantiate the final quotient theorem
with a formally verified rank certificate. See PROJECTIVE_CONE_RESOLUTION.md
for the classical global resolution and derived pairing; all those
geometric interfaces still require Lean formalization.

## Follow-up: line-component closure data (2026-12-27)

HodgeLineComponentData.lean compiled on Production-4 with Lean 4.35.0
in 51.065 seconds (exit 0, source-bound receipt in the suite).
It uses only Init and kernel decide. Its 26 audited declarations check
all 176 forced-component chains for the two divisor signs, their initial
singleton coverage and the binding of the blocks to the complete
starter lists. Two are axiom-free and the other 24 depend only on
propext. The running totals for these recent batches are now 14 modules,
104 declarations, 27 axiom-free. No sorryAx/native_decide/nonstandard
axioms were found in these batches. The existing RankData disclosure
remains unchanged. This is finite data verification, not a proof that
the cell data represent all geometric intersection products.

Two further candidate interfaces, HodgeIntegralSpanningBridge.lean and
HodgeDivisorRRBridge.lean, are in lean/drafts. The remote Mathlib
compilation did not return a successful source-bound receipt and the
subsequent targeted read found no receipt; they are explicitly
unqualified and excluded from the above counts. The former attempts
to turn integral subgroup lifting modulo 2 and 3 plus an annihilator
into equality with the ambient group and cancel three via integral
coordinate injection. The latter attempts numerical RR/Serre-duality
effectivity and integral class reconstruction. Neither asserts the
geometric hypotheses, and compilation may require corrections.

## Follow-up: explicit divisor equation data (2026-12-27)

HodgeExplicitDivisorData.lean compiled with Lean 4.35.0 on Production-4
(exit 0, 122.660 seconds, source SHA-256
59594e5dc3932851e5ad85e9ebe62dd4b5388809ade4b3a4edf41a0a8e91fa76).
It checks the explicit coefficient identity F=Q*A+C*C' by kernel decide
using the integral coefficient basis and mu^4=mu^2-1, c0^3=2 reduction;
includes degree-six exponent coverage, exported period vector equality,
the two finite symmetry equalities, and all exported coefficients of the
four modular unit identities. 37 audited declarations, two axiom-free
and 35 with only standard axioms. No sorryAx or native_decide.
Running recent-batch totals: 15 modules, 141 declarations, 29 axiom-free;
the earlier separate RankData disclosure remains unchanged. Full
source-bound receipt and axiom output in the suite. The source does
not construct schemes, prove the residue-to-Betti comparison, or prove
the geometric smoothness criterion. The polynomial and modular
certificate arithmetic are what is kernel checked; the classical
geometric proofs and direct cone reconstruction are in
EXPLICIT_DIVISOR_CONSTRUCTION.md.

The two existing drafts for integral subgroup closure and RR remain
unqualified. RR/Lefschetz existence is no longer a prerequisite for
constructing this explicit divisor, though geometric formalization
remains part of the wider lab programme.

## Follow-up: full evaluation rank bridge (2026-12-27)

The new classical argument in EXPLICIT_INTEGRAL_SPANNING.md
uses full integral evaluations, including the degree-one plane column,
and verifies rank 1752 at both bad primes directly from the explicit
cycles. The cited Pham and residue formulas give the classical bridge;
full Lean geometry is not implied by the computational certificate.
The proposed lean/drafts/HodgeEvaluationRankBridge.lean isolates the
finite-dimensional mapped-rank lemma and reduction-kernel lifting.
Production-4 host probes timed out in this run; no compile receipt
exists for this new draft, which is not counted as qualified.
The qualified batch counts remain 15 modules/141 declarations,
29 axiom-free. No geometric Chow/Betti or global projective resolution
theorem is claimed. The explicit complete-intersection cycle formula
bypasses the need for projective bundle pushforward in this finite case.

## Follow-up: principal-ideal annihilator and blockwise replay (2026-12-27)

Publication `205a1a1c` records the principal-ideal Fourier multiplier 2,592 and
annihilator 20,155,392, symbolic reindexing, packed ternary arithmetic/replay,
projective-overlap cocycle and conditional sextic assembly drafts. The exporter
produces 28 literal blocks per prime (56 total) with exact joins and `decide`
checks. The full block and assembly kernel compilations, packed replay soundness,
source-bound rank bridge and actual geometric implementation remain outstanding.
No new successful compiler receipt is claimed here. The recent qualified totals
remain **15 modules / 141 audited declarations / 29 axiom-free**; the historical
RankData native-decision disclosure remains separate. The earlier report at the
start of this document is a historical batch, not the current total. For current
research status and precise open gates see [principal-ideal and kernel replay](PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md),
[geometry frontier](GEOMETRY_FRONTIER.md) and [proof obligations](proof-obligations.md).

## Public receipt inventory — 27 December 2026

Recomputed from the source SHA-256 and declaration-level axiom lists in the three public recent-batch receipts, using `python src/lean_axiom_inventory.py . /tmp/axiom-inventory.json`.

| Category | Declarations |
|---|---:|
| Axiom-free | 29 |
| Standard axioms only (propext, Classical.choice, Quot.sound) | 112 |
| native_decide / compiler trust | 0 |
| sorryAx | 0 |
| Other nonstandard | 0 |
| **Total** | **141** |

This counts 15 exact sources and excludes the historical native-decision RankData module, which remains separately disclosed. The published [inventory](../witnesses/lean-axiom-inventory.json) is a recount, not new compilation. New drafts `HodgePackedSoundness`, `HodgeLinearPlaneSlice` and `HodgeOverlapSpec` are not included. A projective gluing proof and all concrete rank-block receipts remain outstanding.

## Follow-up — compact list replay qualification (2026-12-27)

The existing HodgeCertificateInterpreter 90-second qualification terminated with rc=124 (90.983 seconds). An experimental Init-only version of the old whole-array checker terminated with rc=1 (0.574 seconds), with an unavailable Option.some_bind lemma and kernel reduction stuck at Array.anyM.loop even on toy cases. The old source has not been changed. New Atom, RowTrace, RowTraceSoundness and DeterminantAnnihilator sources are drafts; the new remote receipt readback timed out. Neither 220 generated row chunks nor their assemblies are qualified. The recent-batch counts remain 15/141/29 (112 standard-only), historical RankData separate. See [compact replay](ROW_TRACE_AND_DETERMINANT_ANNIHILATOR.md).

## Source-bound list checker and real-width pilot qualification (2026-12-27)

The delayed receipt from Production-4 has been recovered. Lean 4.35.0 compiled the exact HodgePackedAtom and HodgePackedRowTrace sources (rc=0, 0.453s and 0.467s), and then both full-width prefix pilot modules (rc=0, 2.789s and 1.045s). Each pilot checks rows 0,7,8,1751 of the actual 1752-square minor through pivots 0–7, using decide. All sources and both regenerated pilot files match the recorded hashes. Exponent-threshold warnings on the 1752-bit literals are recorded in the receipt and did not prevent kernel checks. The source-bound [receipt](../witnesses/lean-packed-list-qualification.json) and regenerated inventory now give:

| Category | Declarations |
|---|---:|
| Axiom-free | 30 |
| Standard axioms only | 127 |
| native_decide | 0 |
| sorryAx | 0 |
| Other nonstandard | 0 |
| Total (19 modules) | 157 |

Earlier counts above are historical. The four exact sources have been promoted to lean/. General soundness, determinant and full 220-chunk replay still need qualification; use the isolated bounded runner `src/qualify_row_trace.py`. The actual geometric inputs remain open.

## General core arithmetic — 27 December 2026

Three further modules qualified with successful terminal Lean 4.35.0 receipts: HodgePackedTraceStructure (0.503s, 6 declarations), HodgePackedBitLaws (6.955s, 5 declarations), HodgePackedModularDot (2.017s, 6 declarations). All 17 standard-only. Recomputed totals: 22 modules, 174 audited declarations = 30 axiom-free + 144 standard-only, zero native_decide/sorryAx/nonstandard in this inventory. Earlier counts are historical. The separate full natural-residue trace soundness draft had a failed unit-row lemma in the second attempt; corrected retry pending and not counted. Full matrix replay, determinant and actual geometric theorem remain unqualified. See [general core soundness](PACKED_CORE_SOUNDNESS.md).

## Full general core trace soundness and host regeneration — follow-up

HodgePackedTraceModularSound compiled with rc0, 6.816s (five audited standard-only declarations); the preceding failed diagnostic was corrected using explicit core bit lemmas. New total **23 modules / 179 declarations (30 axiom-free, 149 standard-only)**; no compiler-trust/nonstandard axioms in recent inventory. This qualifies the full general natural-residue packed nullspace proof, not the separate Mathlib matrix determinant endpoint. Production-4 exact regeneration passed (148.51s reconstruction, 6.29s and 14.29s export); receipt [here](../witnesses/packed-row-regeneration-prod4.json). First mod2 shared data module passed 23.673s; first mod2 chunk pending. Mod3 shared data hit deterministic default 200000 heartbeats at isDefEq after 21.596s; the updated runner passes -DmaxHeartbeats=0 only for shared data, retaining wall-time bounds and option provenance. Retain c0dae2ac runner for any successful old-shard provenance; no mod3 chunk was attempted. No full matrix or geometry gate is marked complete.

## Ordered-list kernel bridge — follow-up

HodgePackedListAssembly and HodgePackedListKernel each add one terminal-qualified standard-only declaration. Source-bound receipt and inventory yield **25 modules / 181 declarations (30 axiom-free, 151 standard-only)**. General ordered-list-to-natural-kernel proof is now qualified. One of 220 actual full-size chunks qualifies (mod2, RowChunk0000), mod3 shared data qualifies but the first mod3 chunk hit wall-clock timeout. The direct ZMod and integer determinant endpoints are drafts, and geometry-sourced input binding remains outstanding. See [direct bridge](PACKED_ZMOD_BRIDGE.md).

## Integer input binding and fleet continuation (2026-12-27)

- VM1 terminal qualification: `HodgePackedInputBinding.lean`, Lean 4.35.0, rc=0 (2.15 s), exact source SHA-256 `3602fdeb0613f56821838b7d990e228d8fc0640b97fbf3dc7f0bceab736df663`. Five audited declarations, standard axioms only. General exact signed integer row/matrix checks now imply entrywise integer remainder equalities. The two positive toy checks and a negative check are kernel-checked. No full literal matrix input check or Betti identification is claimed.
- Recent qualification totals: **26 modules / 186 declarations**, 30 axiom-free, 156 standard-only, zero native_decide, sorryAx, or other nonstandard in this inventory. Historical RankData remains separate. Inventory regression passed.
- Production-4 receipt readback `fbb7b7397463481a82cb8b9ce91209c4`: mod-2 chunks 0–6 and mod-3 chunks 0–2 terminal-qualified (ordinal indexing), **10/220 chunks, 160/3504 row checks** as of that readback. The two remaining mod-3 jobs in [1,5) had not returned terminal receipts. Preserve all range reservations until evidence resolves their state.
- VM1 pinned Lean toolchain and two source revisions are ready, and NumPy/SymPy environment is ready. Exact regeneration and targeted Mathlib cache preparation are not yet terminal-qualified. Mathlib v4.35.0 source API checked against commit `56a005855ea17e0b0958f73ec801ae140b0a1679`; corrected imports and the integer determinant cast lemma in the ZMod/endpoint drafts. Those drafts are not compiled. Actual geometric matrix binding, full determinant assembly, integral Betti/residue comparison, projective gluing, Chow and final geometric spanning remain open. General Hodge conjecture remains open.

### Fleet follow-up

VM1 terminal regeneration readback recovered: `regenerated_manifest_match` for both prime inputs (rank interpreter 336.354 s, row exporters 10.909 s and 11.878 s). The targeted Mathlib cache preparation returned rc=1 after 213.671 s; only the source checkout is verified. The Mathlib bridge remains unqualified; diagnose the cache log before any retry. Coordination handoff reserves VM1 modulo-2 ordinals [7,11) and modulo-3 [5,9); both bounded shard requests were submitted, but no terminal qualification receipt has returned. Do not count them until verified. Other workers should use disjoint unreserved ranges.


## Exact signed minor input binding — 2026-12-27

- The exact 2293 × 2606 signed evaluation matrix matches the published Pham SHA-256. Both 1752-square selected minors now have separate deterministic compressed literal input manifests: **6,139,008 exact entries** in total, with every offset/bitplane entry decoded and compared in Python. Both packed input digests match the untouched rank trace manifests. Six new regression tests pass.
- Added `HodgePackedExactRows` draft, 220 new generated input-binding chunk modules and two assemblies (generated files outside Git), `src/export_exact_minor_binding.py`, and [mathematical documentation](EXACT_MINOR_INPUT_BINDING.md). The generic draft and concrete Lean checks are **unqualified** pending terminal receipts. The integer endpoint draft now accepts entrywise remainder proofs directly rather than requiring a monolithic matrix check. No additional qualified declaration counts are claimed.
- VM1 Mathlib cache failure identified via readback `8fc05c6c16eb4c8ca75f32099cf4a659`: OS error 24, no file descriptors available. VM1 had over 307 GB of free space. Submitted bounded retry with process-local soft descriptor limit raised within existing hard limit and Rayon thread count 4; outcome unverified. No global host policy or service settings changed.
- Current verified rank count remains 10/220 (160/3504 rows) pending fresh receipts; prior VM1 reservations remain intact. Exact integer **input** binding is distinct from the geometric identification of those inputs. Integral Betti/residue, global projective gluing, Chow, and the full geometric theorem remain open.


## Part 64 — qualified exact-row proof, real-width input pilot and fleet progress (2026-12-27)

- VM1 terminal readback `f1a779aa73234c12a3f66b33207fdbc9`: **eight additional rank chunks passed**, modulo-2 ordinals [7,11) and modulo-3 [5,9). Source and actual olean hashes were read back again under `8c2a1830853247968e804549ed718ee5` and `a5e61c1b4afe4bd9a08f3c32971a4d76`. See `witnesses/rank-shard-readback-vm1.json`. Total confirmed at least **18/220 rank chunks (288/3504 rows)**; outstanding Prod4 mod3 [3,5) not included. 
- `HodgePackedExactRows.lean` compiled successfully in 1.622 s, source SHA-256 `912713c29a93ccc0515a183d41a7382696c257d4a3a09b63cfa18a7723c24f50`, all four audited declarations standard-only; promoted to lean/. Recent-batch inventory **27 modules / 190 audited declarations (30 axiom-free, 160 standard-only)**, zero native_decide/sorryAx/other nonstandard. The manifest source pointer was updated without changing any concrete input chunks. Inventory regression passed.
- First full-width signed input pilot (modulo-3 ordinal 5, `ExactChunk0080.lean`) terminal-qualified in 85.509 s, two standard-only theorems, **16 × 1752 = 28,032 literal entries**. Exact packed row equality and signed remainder checks pass against the previously qualified rank rows. See `witnesses/exact-input-pilot-vm1.json`. Count **1/220 exact input chunks**; mod2 pilot still pending. The pilot is not counted in the generic-module inventory; its separate receipt does not yet use the standard assembly schema.
- New `src/qualify_exact_minor_binding.py` runner validates source/olean artifacts, toolchain, audits, dependencies, coverage and rank/exact correspondence; supports disjoint ranges and reassembly by importing qualified rank and exact shard artifacts. Ten integrity tests passed using synthetic fixtures; full runner integration not yet exercised on fleet. No rank replay is needed for an already-qualified rank chunk.
- Cache fd retry observed running with soft limit 65,536 instead of 1,024, hard 1,048,576 unchanged, Rayon=4. No terminal success claimed. Muse coordination handoff sent with exact evidence and disjoint range request. Actual geometric comparison and full spanning theorem remain outstanding.


## Part 65 — both signed pilots qualified; combined-prime namespace contract (2026-12-27)

- VM1 readback `589947de5ce8410fbbfc4312c201d995` confirmed modulo-2 exact chunk ordinal 7, `ExactChunk0112.lean`, rc0 in 120.404 s, two standard-only declarations. Both isolated signed-input pilots now pass: **2/220 chunks, 56,064 entries**. The generic inventory is unchanged at 27 modules / 190 declarations; concrete pilots are separately counted. Rank qualification remains at least 18/220 isolated chunks.
- A structural integration issue was identified: the original generated rank and exact modules for p=2 and p=3 use the same module and namespace names and cannot both be loaded into one theorem environment. Preserve the slower modulo-3 legacy modules; rename modulo-2 generated identifiers deterministically to `SexticP2...`. The new `namespace_minor_certificates.py` checks original published source hashes and exact reversibility, preserves all arithmetic data, and produces a 224-source map (110 rank chunks, 110 input chunks, four support/assembly/legacy-endpoint modules). Full p=2 generation and namespace mapping passed, map SHA-256 `224ab3356f7de7b09ccf6689333136eaf034f285c3b7669532757e32264fc477`; four regression tests pass. Generated sources are excluded from Git. Existing isolated rank and exact receipts remain valid for their named sources **but do not qualify renamed sources**. Namespaced modulo-2 requalification is required for the combined endpoint; no such chunks counted yet.
- Added `HodgeSexticLiteralAssembly` draft connecting both literal matrices to the existing conditional determinant closure in one Lean import environment and `HodgeExactResidueKernel` draft connecting signed exact entries to the natural-residue kernel without Mathlib. The latter's compile stopped in the already-qualified BitLaws dependency (rc124, 66.774s); it was not reached. Direct targeted Mathlib bridge compile also stopped at BitLaws (rc124, 120.142s). Separate determinant-annihilator compile using targeted Mathlib library paths submitted, no terminal result yet. Neither new draft is qualified.
- Scoped cache retry timed out after 700.081s with no new fd diagnostic. Direct inspection `c446d2aa7c6b48ffaf3f40f6206ed90d` found all eight required target .olean files, 1450 Mathlib oleans and 1778 cache archives; a cache child was still observable. Full cache completion remains unverified; avoid duplicate retries.
- Muse's coordination notice 2 confirms no competing rank batches and reconciliation of outstanding Prod4 mod3 [3,5). Assigned new VM1 rank mod3 [9,13) via bounded request; outcome pending. Exact signed matrix regeneration in isolated main checkout was submitted (git fetch passed 58.288s; reconstruction pending). Standard input lanes reserved as previously coordinated; do not launch further legacy mod2 rank ranges for combined endpoint. Shared handoff sent to Muse.
- Geometric Betti/residue, Chow correspondence, scheme gluing and full formal spanning remain open. No classical claim changed.



## Part 66 — exact regeneration, modulo-3 progress, namespaced rank pilot and cache repair (2026-12-27)

- VM1 terminal regeneration receipt readback `e941506875064af183e12a0c875f0067`: fresh exact signed evaluation matrix rebuilt from the published descriptors and both input manifests matched. Source pin `89a90583e8df502740ebb54d22545fbef1ebe6dd`, mod2 reconstruction/export 226.424s, mod3 export 9.697s. This independently exercises the new combined CLI regeneration path.
- VM1 readback `f8ee6ff3ec2a4e40be9b6d3efd968620`: four additional terminal-qualified legacy mod3 rank chunks [9,13), so **22/220 distinct isolated rank chunks (352/3504 rows)**. The first namespaced mod2 rank chunk ordinal 7 also qualified in 127.868s (standard axioms, renamed pivot-data module rc0 in 20.646s). It is a requalification of an already counted isolated ordinal, not a 23rd distinct rank chunk. Combined namespace rank coverage is at least **12/220** (11 mod3 unchanged plus 1 renamed mod2); the renamed exact sibling was not yet terminal at readback. Existing isolated signed input count remains 2/220 pending fresh receipts.
- New paired `src/qualify_namespaced_minor.py` runner validates the published namespace map, pairs rank/input source hashes, checkpoints each terminal module independently, supports bounded disjoint ranges and verifies actual source/.olean artifacts and dependency chains before shard assembly. Seven synthetic integrity tests pass and actual complete source map validation passed (110 pairs / 1752 rows, 229 source entries including unchanged core). Its standard fleet integration not yet exercised. The standard modulo-3 exact input range [6,9) was submitted and its three generic dependencies qualified; concrete checks pending.
- Mathlib standalone determinant compile first failed because `Mathlib.Tactic.Translate.ToAdditive.olean` was missing (readback e941506875064af183e12a0c875f0067). No active old cache child observed on subsequent inspection. All **1778/1778 downloaded cache archives** then successfully processed using the pinned Lean `leantar`, 16 archive batches, 2 Rayon threads, no force/delete option; cache repair receipt [here](../witnesses/mathlib-cache-small-batch-repair.json), total 11.343s. Missing object now present. Standalone determinant recompile submitted; downstream target import not yet established.
- New core-only `HodgePrimeAnnihilatorArithmetic` draft gives explicit Bezout coefficients via the geometric series identity, including either nonzero mod3 residue. Compilation submitted; terminal readback pending. No new generic Lean declaration counted; recent inventory 27/190. Classical geometric premises and final theorem remain open.
- Muse Part 64 reconciliation notice was read; handoff of Part 66 progress sent. Existing mod3 [3,5) reconciliation remains open, no duplicate request.



### Part 66 terminal follow-up

- `HodgePrimeAnnihilatorArithmetic.lean` terminal qualified on VM1 in 2.48 seconds, source SHA-256 `bc2b8937aff03df98d097ef2caef9a2c425a4890659c5f148650a5ce4df250ac`, readback `c56d10f2650e436b902138279bc181f9`. Four declarations (geometric-series identity, integer power of product, explicit sextic Bezout, determinant residue cases) use only propext/Quot.sound. Promoted to lean/. **28 modules / 194 audited declarations**, 30 axiom-free, 164 standard-only, no native_decide/sorryAx/other nonstandard. Inventory regression passed. New additive subgroup closure draft applies this qualified identity directly; separate compile submitted.
- `SexticP2ExactChunk0112.lean` rc0, 119.205s, two standard-only declarations, completes the first namespaced p2 rank+exact pair (ordinal 7). Three additional mod3 signed chunks [6,9) passed under the standard exact runner (82.344, 96.058, 93.494s, six standard-only declarations). Both sets are documented with source and olean receipt hashes in `witnesses/part66-fleet-readback.json`, readbacks `f2a4253f424d4fa799300dfd6f9ce4b4` and `0a5a4442784f45a58debed2a80f2aec5`. **5/220 distinct exact-input chunks (140,160 signed entries)**, all five in compatible combined namespaces (one renamed p2, four p3). Isolated rank count 22/220 distinct; combined rank count 12/220, not an additional distinct rank chunk.
- First standard exact runner fleet execution successfully completed the whole [6,9) shard. The namespaced pilot still has its separate pilot receipt; the new standard paired runner's signed/rank shard integration remains to be exercised. Submitted deterministic namespace regeneration in isolated VM1 checkout pinned to `52a7e755`; next paired mod2 range [8,11) reserved, not yet started. Standalone determinant retry receipt pending readback.


### Determinant and additive closure terminal batch

VM1 terminal PASS for the determinant-annihilator module (10 declarations; 2.289s) and additive subgroup Bezout closure (1; 2.021s). See `witnesses/lean-packed-list-qualification.json` for source/olean hashes and exact axiom audits. New inventory 30 modules / 205 declarations, 30 axiom-free and 175 standard-only, zero compiler-trust or sorry axioms. The optional equal-dimension projection lemma lives separately in drafts; actual geometric matrix and Chow/Betti premises remain open. Analytic finite reindexing subsequently passed on the corrected Mathlib project path (1.706s, 3 standard-only declarations). Updated inventory 31 modules / 208 declarations, 30 axiom-free + 178 standard-only. Infinite-sum limit and special-function identification are still outstanding.


### Paired namespaced modulo-2 shard terminal qualification

The standard paired runner qualified rank and exact chunks for modulo-2 ordinals 8–10, in the combined namespace. All six exact source and `.olean` hashes match the namespace map and terminal receipt; audits contain standard axioms only. See [paired shard receipt](../witnesses/p2-namespaced-paired-8-11.json) and `bd7ce71c`. Distinct isolated rank coverage remains **22/220** (no double-counting renamed legacy ranks); combined-namespace rank coverage is **15/220**, and compatible signed-input coverage now **8/220 (224,256 literal entries)**. The shard does not qualify the full input endpoint. Generic inventory remains 31 modules / 208 audited declarations. Full concrete assembly, geometric binding and the full theorem remain outstanding.

## Parallel campaign: eight source-bound VM1 modules

| Module | Audited declarations | Scope |
|---|---:|---|
| HodgePackedZModBridge | 5 | Checked finite-field matrix nonvanishing |
| HodgePackedIntegerEndpoint | 7 | Integer determinant remainder/conditional closure |
| HodgePackedBoundRowsEndpoint | 5 | Exact signed row binding to modular determinant |
| HodgeCoordinateLattice | 7 | Saturated coordinate lattice and conditional evaluation injectivity |
| HodgeCoordinateChowAssembly | 5 | Free cycle group, generated relations and conditional closure |
| HodgeFourierGeometricLift | 5 | Integral additive retraction and plane correction |
| HodgeFourierPairCoordinates | 3 | Concrete coefficient pair arithmetic lift |
| HodgeHurwitzDuplication | 5 | Infinite-series duplication |

All exited rc0 with exact source hashes and no nonstandard axioms. Raw receipts under witnesses/parallel-*.json. Current inventory 39 modules / 250 declarations, 30 axiom-free + 220 standard-only; inventory test passed. HodgeSexticBoundMinorEndpoint, HodgeAffineOverlapOpens and HodgeHurwitzTelescopingAlgebra remain drafts. Missing OpenImmersion/Positivity cache artifacts have not been counted as successful compilation. The generic theorem statements are conditional, not a kernel-checked geometric spanning result.

## Actual singular geometry and final relative endpoint batch

| Module | Audited declarations | VM1 seconds |
|---|---:|---:|
| HodgeCoordinateCertificateEndpoint | 3 | 3.106 |
| HodgeFermatSingularBetti | 4 | 2.626 |
| HodgeAffineOverlapOpens | 3 | 2.403 |
| HodgeFermatBettiBasis | 3 | 2.492 |

All 13 use only standard axioms; exact source and olean readbacks verified, rc0. Current inventory 43/263 (30 axiom-free, 233 standard-only). The actual singular homology definition is not the Pham or UCT comparison. The endpoint is conditional at checked data and geometric entries/profile inputs. Nine additional paired p2 rank and signed-input chunks qualified; see source-bound readback certificate.

## Pham signed-word coefficient audit

HodgePhamSignedWords.lean compiled rc0 in 13.386 s on Production-4, two declarations audited (propext only), exact source/olean hashes read back. 80 face coefficients and 480 norm coefficients checked by kernel decide; 44/265 (30 axiom-free, 235 standard-only). The three geometry drafts are not included; their corrected qualification was not observed.


## 2026-12-27 — paired kernel replay and actual Betti geometry drafts

- VM1 p2 paired [20,28) is terminal qualified; 22 modules including eight rank and eight exact-input chunks, source/olean/dependency hashes and standard-only audit verified. Receipt SHA-256 `31fd399685facf08b482ecbcdbabd73d5b6ab38f9a0931df231cd77ea0a569b6`; repeat readback `54e3c84b2fda4093a70b438d158fb3af`. [Readback](../witnesses/p2-namespaced-paired-20-28-readback.json).
- Verified cumulative totals: **39/220 distinct rank, 32/220 combined namespace rank, 25/220 signed exact input, 700,800 signed entries**. The combined count overlaps the distinct count. The recent qualified shared-module inventory remains **44 modules / 265 declarations (30 axiom-free, 235 standard-only)**. No complete kernel assembly yet.
- New drafts: actual integral singular cohomology as cocycles/coboundaries, with evaluation on cycles/boundaries; actual linear projective plane inclusion and induced singular homology map. Corrected diagonal action and continuous Pham simplex drafts retained. The latest VM1 attempts did not produce terminal receipts; no draft is counted as qualified. The ideal-sheaf cache request likewise remains unqualified.
- The real geometric gaps remain: identify the Pham generators with the integral basis and their residue entries; UCT and comparison with the categorical homology object; construct orientation fundamental classes and Chow rational-equivalence invariance; global scheme/bundle/purity; instantiate signed matrix and Fourier profile with actual cycles. The linear plane inclusion alone does not define its fundamental class. The final geometric theorem remains outstanding and general Hodge remains open.


## 2026-12-27 — integral evaluation criterion and cross-matching geometric pairing

- A direct split-differential proof gives the integral UCT evaluation isomorphism at the explicit premise d s d = d: extend a functional by the cycle projection x−s(d x), and factor every cochain vanishing on cycles as (f∘s)∘d. Classical weak Lefschetz H_3=0 and free abelian subgroup splitting yield s for the genuine singular chain complex; the Lean draft checks the conditional algebra only when qualified. The actual singular-chain, Lefschetz and quotient identifications still need formalization.
- Exact cross-matching linear-plane comparison: 3,240 relative intersections agree between the phase-labelled equation graph and independently constructed residue determinant numerators. Counts 21:1, −4:51, 1:723, 0:2465. All 10,497,600 ordered pairs are covered by symmetry, not individually evaluated. Base determinant equals published cycle_certificates.residue("linear") exactly. Three tests passed; compact witness contains the reproducible row hash. This is a geometric Gram normalization comparison, not the signed Pham period matrix binding; the latter remains outstanding.
- VM1 readback found no terminal geometry receipts. A separate staging attempt returned SSH exit 255 without target process observation; its readback timed out. No qualifications are added and no conflicting retries launched. Verified totals remain **44 modules / 265 declarations (30 axiom-free, 235 standard-only); 39/220 distinct rank, 32/220 combined, 25/220 exact-input, 700,800 signed entries**. Unconditional sextic theorem and general Hodge remain open.

[Derivation and reproduction](INTEGRAL_EVALUATION_AND_PLANE_COMPARISON.md).


## 2026-12-27 — individually signed linear-plane Pham binding

- Degtyarev–Shimada Theorem 2.2 / §3 supplies the actual oriented plane–Pham intersection formula. Use the inverse-action word \(S_-\); the earlier positive-action word equals minus its common diagonal translate. HodgePhamOrientationWords compiled rc0 in 0.827 s on Production-4; source/olean hashes read back, four audited declarations (two axiom-free, two propext only), receipt SHA-256 `e0b880513ae38a6673a56d39bffe9101b1828e72ebfd4c6f180f060c694e2b83`, readback `3823aba450de4ca78bb2600de0419ff1`. This is the finite sign convention, not actual singular-chain formalization.
- Independent equation-to-topological-evaluation replay matches **25,194,240/25,194,240 signed entries** over all 3,240 planes and 7,776 translates. No fitted sign or phase. Unlike the previous Gram comparison, this tests individual signed evaluations. Reference plane Gram column independently computed using the cross-matching graph.
- The reconstructed 2293 × 2606 signed source matrix and both exact minor hashes match the published manifests. All 1,003 linear rows match the independent topology formula (3,135,378 raw entries). Specifically **997/1752 linear rows, 1,746,744 entries** at p=2; **839/1752 linear rows, 1,469,928 entries** at p=3. These are classical comparison checks, not additional kernel-verified input entries. Nonlinear geometric individual-period comparisons and actual Chow/Betti, UCT, gluing, purity and final instantiation remain open. Four regression tests and the inventory test pass.
- Current qualification inventory **45 modules / 269 declarations (32 axiom-free, 237 standard-only, zero unexpected)**. VM1 readback found no additional terminal receipts; kernel chunk totals unchanged: 39/220 distinct, 32/220 combined, 25/220 exact, 700,800 signed entries. General conjecture remains open.

[Derivation and replay](SIGNED_PLANE_PHAM_BINDING.md).


## 2026-12-27 — explicit nonlinear reference-plane binding and tame-block certificate

- Complementing the other session's full seed-orbit plane and 69,984-entry primitive residue replay, exact characteristic-zero restrictions of the **1,244 selected nonlinear seed rows** give 1,192 proper scheme lengths and 52 excess intersections (gcd divisor and residual length via refined Gysin). Every value agrees with the reference-plane column. The **45 signed explicit cone orbit rows** also agree, with 1,710 exact geometric summand intersections plus integral hyperplane correction. Together with the earlier 1,003 linear rows and h² this completes the classical reference-plane-column comparison for all 2,293 source rows; it does not identify the cone's individual primitive Pham periods in Lean.
- New independent bad-prime rank route: tame character projection, over F4 at p=2 and F3 at p=3. 122 Frobenius representatives and 32 components respectively each achieve the expected rank profile, total primitive rank 1,751 at both primes, plus h². Ground minor sizes at most 40 and 141 respectively; **149,562 literal entries** rather than 6,139,008 in the original two full-width minors (excluding the new projection/source-binding costs). No previous pivots used; signed source hash matched. 154 small certificate modules reproducibly generated.
- Production-4 pilot kernel qualification: p2 blocks 000,120 and p3 blocks 000,001 passed; 8 audited declarations standard-only, source/dependency/olean hashes independently read back. **4/154** projected blocks, 3,297 ground entries, not counted in the original chunk namespaces or shared module inventory. New range-based runner and literal witness published. Need remaining blocks, kernel DFT/input binding, extension-field/direct-sum and determinant bridge before this can replace the existing signed-minor gate. Seven targeted Python tests pass (4 tame, 3 nonlinear); full nonlinear replay independently ran to completion.
- Original counters last verified: 45 shared modules / 269 declarations (32 axiom-free, 237 standard-only); 39/220 distinct rank, 32/220 combined, 25/220 exact-input, 700,800 signed entries. Other workers' newer qualification receipts require their own audited readback. No reservations altered. Actual singular/Betti identification, nonlinear signed primitive geometric correspondence, global gluing, fundamental cycles, genuine Chow-to-Betti, full certificate assembly and unconditional geometric Lean theorem remain open. General Hodge conjecture remains open.

[Nonlinear reference-plane derivation](NONLINEAR_REFERENCE_PLANE_BINDING.md) · [Tame block method](TAME_BLOCK_SPANNING.md).


## 2026-12-27 — full independent signed source and kernel-qualified five-axis DFT

- Complementing the parallel factorized source replay, a separate direct six-variable determinant reconstruction, signed descriptor action, independent linear-plane topology and reference-plane column produce **all 17,830,368 primitive evaluations** (2,293 × 7,776). Seven distinct explicit cone determinants (54,432 seed entries) and 45 signed cone orbit rows (349,920 entries) use no saved D or division by three. The previous engine is loaded only afterward: all 7,167,918 raw signed entries and all full norm-extended primitive entries match literally. All 14,858,640 norm sums vanish. Reduced signed matrix SHA and both signed minor hashes match; 1,321,008 nonlinear selected entries at p=2 and 1,597,824 at p=3. This is an arithmetic replay conditional on classical geometric comparison, not actual formal Betti/Chow.
- Direct CRT sums on full signed profiles, independent of both axis DFT and parallel factorized computation, compare **154/154 projected blocks and 149,562/149,562 ground literals** entrywise. Three targeted regression tests pass, plus the full replay and inventory test.
- Production-4 Lean 4.35.0 qualified **HodgeTameLocalDFT**, **HodgeTameTensorDFT** and **HodgeTameProjectionPilot**: local cyclic inverse and translation, orthogonality/Frobenius, full five-axis inversion, and nine field entries computed by the Lean transform from 1,343 literal signed integers. The input pilot's initial client timeout is reconciled by terminal rc0, 35.415 seconds and source/olean readback. Local/tensor/pilot 12+20+9 = 41 audited declarations, one axiom-free and 40 standard-only. **48 shared modules / 310 declarations (33 axiom-free, 277 standard-only; zero unexpected)**; full source-bound inventory regeneration/test pass.
- Pilot covers complete p2 block-zero 1×1 and block-one 2×2 F4 projected matrices plus four p3 block-zero entries. This is not 9 additional rank blocks. Prior projected rank **4/154**, original distinct 39/220, combined 32/220, exact-input 25/220 (700,800 signed entries) remain last verified. Full projected source binding, scalar-field/direct-sum/determinant bridge, actual Pham/residue comparison, UCT, global geometry, fundamental classes and Chow surjectivity remain open. General conjecture open.

[Full signed replay and DFT proof](INDEPENDENT_PRIMITIVE_AND_TAME_BINDING.md).


## 2026-12-27 — ground-field tame assembly, distributed source reuse, reconciliation

- Direct CRT convolution supplies **3,502 ground-field translate combinations** across the two primes, with 27,231,552 full profile coordinates and 339,775 nonzero translate summands. The complete 1,751 × 1,751 ground probe matrix for each prime has **149,562 diagonal entries matching the existing blocks and 5,982,440 off-block entries exactly zero** (6,132,002 total). All local determinants agree and are nonzero. With the primitive-zero/reference-one ambient class, computational rank is 1,752 at both primes. This is conditional on identifying actual algebraic cycle evaluations with the signed model.
- Three shared Lean modules qualified: HodgeTameTraceDual (15), HodgeTameDirectSum (8), HodgeTamePackedAssembly (3): 26 standard-only declarations. The last fixes the initial failed universe inference and connects checked packed row determinants, reordering, block-separation, ambient correction and finrank to full-span conditional algebra. Source, toolchain, dependency and olean receipts read back. Concrete cross-block/diagonal source equalities and all rank blocks still need formal instantiation. The modular-lift endpoint authored in the parallel lane is complementary.
- Exact signed-list equality per fixed character compresses 122,307 selected projected field positions into 6,976 representative classes (6,967 after the original nine pilots); alias positions must still be bound by actual list equalities. A separate mod-2 [2,4) source pilot successfully qualifies eight representative proofs in two generated modules, which cover 13 computationally identified positions. **17 direct field-input proofs** now stand (nine prior + eight new), not additional rank blocks. The 421 canonical local-sum tables from the parallel lane are a separate optimization. No other worker's ranges were disturbed.
- Reconciled public recent-batch shared inventory including the parallel lane's 3 source-bound census/CRT/plane correction modules (25 audited declarations): **54 modules / 361 declarations (43 axiom-free + 318 standard-only; zero unexpected)**. The eight new generated projected-input proofs are audited separately. Original rank counts remain 39/220 distinct, 32/220 combined, 25/220 exact; tame rank remains 4/154 last independently verified. Four new targeted Python regressions and the inventory test pass.
- Next: symbolic binding of the actual ground translate and probe equalities, distributed local determinant/source aliases, integral Pham/UCT, genuine Chow cycle-class/fundamental classes, projective gluing and geometric instantiation. No unconditional sextic theorem or general Hodge claim.

[Derivation and receipts](TAME_GROUND_DIRECT_SUM.md).


## Weighted translate evaluation follow-up

HodgeTameWeightedProjection qualified on VM1 (rc0, 4.799 seconds, five standard-only declarations; artifact rehash verified). It derives extension-valued evaluation of a ground-weighted translate sum from R-linearity and character covariance, and diagonal/off-block evaluation from the trace expansion and orthogonality sums; no separate scalar extension dimension premise. This is a conditional symbolic adapter to the qualified packed direct-sum endpoint; actual five-axis orthogonality/algebra-instance and geometry binding still remain. The public source-bound shared inventory is now **55 modules / 366 declarations (43 axiom-free, 323 standard-only, zero unexpected)**. No new concrete rank or input counts are inferred. [Proof and receipt](TAME_WEIGHTED_PROJECTION.md).
