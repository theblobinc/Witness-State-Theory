# Geometry formalization campaign — current dependency map

Updated 27 December 2026, following the principal-ideal and blockwise replay publication (`205a1a1c`). The historic rational Fermat sextic theorem is already known; this campaign now targets a fully justified, kernel-checked **integral** middle-degree spanning theorem for this specific smooth fourfold. The general Hodge conjecture remains open.

## Evidence already available, distinct from formal geometry

- Explicit defining equations and complete-intersection regular-sequence arguments for actual cycle families, including the smooth degree-six divisor and cone on the fourfold: [explicit construction](EXPLICIT_DIVISOR_CONSTRUCTION.md), [integral spanning](EXPLICIT_INTEGRAL_SPANNING.md).
- Exact integral Pham presentation and 2,606-element ambient basis, Gram determinant +1, 1,752 full Hodge rank conditional on the cited comparisons: [Betti presentation](INTEGRAL_BETTI_PRESENTATION.md).
- Both modulo-2 and modulo-3 full minors replayed exactly, rank 1,752. The constructive annihilator method excludes primes outside 2 and 3 without using the initial discriminant. With the principal-ideal multiplier 2,592, the annihilator is 20,155,392: [principal-ideal route](PRINCIPAL_IDEAL_AND_KERNEL_REPLAY.md).
- Conditional Chow assembly and 56 generated packed Lean replay blocks; no full source-bound compilation of these drafts or blocks is yet reported.

## Critical path: actual definitions and proofs

| Obligation | Classical/computational evidence | Formal dependency still open |
| --- | --- | --- |
| Codimension / purity / multiplicities | Explicit complete-intersection equations and regular-sequence checks; classical smoothness/purity argument | Instantiate scheme-level regular sequences, purity and fundamental cycles on the actual Fermat hypersurface |
| Projective gluing / cycle correspondence | Actual affine principal open immersion qualified; global projective scheme draft | Complete identification of projective scheme, gluing, purity and any needed proper pushforward/flat pullback |
| Integral Betti and residue correspondence | Integral Pham generators, explicit basis, exact pairing and residue data; actual singular homology construction qualified, cohomology draft and classical evaluation criterion | Identify projective analytic space, establish actual integral Pham basis, UCT evaluation, Hodge-type and period pairing compatibility |
| Diagonal action and descent | Explicit algebraic translates, symbolic Fourier projection and integral coefficient extraction | Instantiate automorphism action on genuine cycles/cohomology, concrete characters and orthogonality, prove action/naturality and Hodge support |
| Kernel certificates | Exact scalar/packed replay, qualified general row-list kernel and generic integer binding; 39/220 distinct isolated rank chunks, 32/220 combined rank and 25/220 compatible signed-input chunks qualified; abstract determinant annihilator, prime closure and generic ZMod/integer determinant bridge also qualified | Complete concrete row-local chunks and both assemblies, actual geometric source binding; 56 blocks are an alternative |
| Chow surjectivity | Two conditional arithmetic routes, including reduced annihilator and both bad-prime lifts; coordinate lattice and free cycle/quotient assembly qualify | Identify actual Chow groups, fundamental classes and rational-equivalence invariance, bind actual signed evaluations and Fourier representatives |

For the packed replay, it suffices to show each valid pivot preserves the kernel of the decoded matrix, then induct on checked blocks and compose literal endpoint equalities. To obtain the rank assumptions, restrict any linear dependence among the selected rows to the selected columns; the invertible minor forces all coefficients to vanish. Neither hash matching alone nor compiler output for an abstract conditional interface supplies the geometric premises.

## Qualification discipline

Use source-bound Lean receipts for each module and dependency, pinned Lean/Mathlib version, exact source hash, successful exit and per-declaration axiom audit. Report the historical native-decision dependency separately. Keep unqualified drafts out of totals. Current reported recent-batch totals: 44 modules, 265 declarations, 30 axiom-free and 235 standard-only. The paired [20,28) shard readback](../witnesses/p2-namespaced-paired-20-28-readback.json) brings totals to 39/220 distinct isolated rank chunks, of which 32/220 are in the compatible combined namespace, and 25/220 compatible signed-input chunks (700,800 literal entries). Renamed modulo-2 sources need their own receipts; legacy and renamed ranks are not double-counted. General ordered-list natural-kernel soundness, generic signed-integer input binding, ZMod/integer determinant bridge, abstract determinant annihilation, prime closure and coordinate-lattice injectivity qualify. Full concrete minor assembly and geometric data binding remain outstanding; see [current status](RESEARCH_STATUS.md), [bound rows endpoint](PACKED_BOUND_ROWS_ENDPOINT.md) and [coordinate Betti/Chow bridge](COORDINATE_BETTI_BRIDGE.md). See [latest ledger](../STATE.md) for running counts.

Independent mathematical review and literature attribution remain useful checks, not substitutes for this formal implementation. The current priority is the formal proof chain rather than additional sextic computational spanning evidence. See [proof obligations](proof-obligations.md), [Lean qualification](LEAN_QUALIFICATION.md) and [STATE.md](../STATE.md).

Classical reference anchors: Looijenga [arXiv:1005.1733](https://arxiv.org/abs/1005.1733), Degtyarev–Shimada [arXiv:1405.4683](https://arxiv.org/abs/1405.4683), Villaflor Loyola [arXiv:1812.03964](https://arxiv.org/abs/1812.03964), Braun–Fortin–López García–Villaflor Loyola [JHEP 06 (2024) 046](https://doi.org/10.1007/JHEP06(2024)046). These are classical comparison inputs, not claims that their geometrical results are already formalized in Lean here.

## Follow-up — actual linear-plane vertical slice and packed soundness

The new [linear-plane vertical slice](LINEAR_PLANE_VERTICAL_SLICE.md) supplies a classical geometric instance independent of residues: actual reduced codimension-two planes, their algebraic diagonal translates, their Betti fundamental classes and clean excess intersection. The explicit 216-plane orbit gives 125 primitive independent integral combinations; 15 matchings give 1,001 independent primitive classes. The actual cup-product/excess theorem is a classical input; the new `HodgeLinearPlaneSlice.lean` draft is not a formalization of those topological theorems. It supplies a split surjective coordinate map and abstract invariant pairing implication. The remaining 750 directions and full integral saturation still depend on the broader construction.

`HodgePackedSoundness.lean` now drafts pointwise validity and field semantics, actual array pivot kernel preservation, block induction, terminal identity and nonzero determinant. This is the intended arithmetic bridge, not a compiled receipt. `HodgeOverlapSpec.lean` drafts actual affine Spec transition isomorphisms and scheme-level cocycle from the quotient ring cocycle; global open-immersion and gluing remain. The [classical premise map](CLASSICAL_PREMISE_MAP.md) records pinpoint references, saturated Hodge lattice and torsion, and the relative versus self-contained release boundaries.

## Follow-up — compact row-local replay and alternative arithmetic closure

The following earlier checkpoints are historical; the qualification totals above supersede them.

The [row-trace package](ROW_TRACE_AND_DETERMINANT_ANNIHILATOR.md) independently replays both full minors with a shared normalized pivot schedule (3504 row checks). It supplies literal ordered row inputs, 220 chunk checks, assembly and determinant endpoints. The old array checker has an observed kernel reduction diagnostic; the new list checker and the real-width prefixes are qualified, but the semantic bridge remains unqualified. The adjugate of each actual cycle evaluation minor supplies a determinant annihilator, provided the selected evaluations inject into the n-dimensional rational Hodge space. Combining the two bad-prime determinant annihilators and the Fourier annihilator gives a shorter conditional endpoint without reduction-kernel lifting. This does not close any geometric comparison or full-minor qualification gate.

## Follow-up — concrete list checker qualification

The source-bound Production-4 receipt qualifies the packed atom, list checker and real-width prefix pilots (four selected rows / first eight actual pivots per prime). 16 new audited declarations, 19 modules/157 declarations total. The general list semantic proof no longer imports the old array replay. The determinant closure now handles either nonzero mod-3 residue and the cycle-row transpose, and explicitly reaches an abstract quotient cycle-class map. No geometric comparison has been discharged; all full 220 row chunks, assembly and semantic endpoints remain unqualified.

## Follow-up — general core arithmetic and distributed replay

Qualified 3 additional modules / 17 declarations: actual list structure, per-coordinate mod-2/mod-3 addition/scaling, and modular dot-product linearity and nonzero pivot cancellation. Recent totals 22 modules / 174 declarations (30 axiom-free, 144 standard-only). Full natural-residue trace soundness is still a draft pending terminal qualification; Mathlib matrix bridge and full replay remain open. Range-sharded artifact assembly is implemented and tested. No geometry gate is discharged. See [core soundness and sharding](PACKED_CORE_SOUNDNESS.md).

## General core nullspace soundness now qualified

HodgePackedTraceModularSound compiled rc0, five general declarations. For any width, either prime, accepted row family and shared pivot trace, the actual packed modular nullspace equals coordinatewise zero modulo p on natural representatives. The qualified core proof is not a Mathlib determinant theorem or a proof that the input is geometric. Exact full-input regeneration succeeded on Production-4; mod2 data compiled, first chunk pending; mod3 data hit default heartbeat limit, retry runner adjusted. Full concrete checks and all geometric comparison gates remain open.

## Ordered-list and integer determinant endpoint update

The general packed ordered-list-to-natural-kernel proof is now qualified (25 modules / 181 declarations, all standard-only or axiom-free). One of 220 concrete chunks is qualified. The [direct finite-field and integer determinant bridge](PACKED_ZMOD_BRIDGE.md) isolates the remaining Mathlib proof and exact integer matrix input equality. The latter must refer to actual evaluation maps, not a file hash. Projective gluing, Betti/residue, Chow and the geometric spanning theorem remain open.


**Entrywise interface draft.** [CYCLE_ENTRY_BRIDGE.md](CYCLE_ENTRY_BRIDGE.md) specifies how actual named cycle representatives and per-entry cohomological evaluation equalities construct the combination map, evaluation map and transpose matrix equality. The corrected Lean draft is not yet qualified. It eliminates abstract map-construction premises, not actual geometric map or signed pairing obligations.

## Parallel campaign update (2026-12-27)

The generic ZMod determinant bridge, exact signed integer remainder endpoint, saturated coordinate Hodge lattice, conditional evaluation injectivity, generated cycle/divisor quotient and integral Fourier lift are now kernel-qualified. See [packed rows](PACKED_BOUND_ROWS_ENDPOINT.md), [coordinate bridge](COORDINATE_BETTI_BRIDGE.md), [Fourier lift](FOURIER_GEOMETRIC_LIFT.md), and [global projective bundle plan](PROJECTIVE_BUNDLE_GLUE_PLAN.md). These supersede the generic-algebra gaps above, not the geometric premises. Actual Betti/residue comparison, signed entry identification, cycle class/naturality, global Lean gluing and purity and concrete full rank assemblies remain open. Updated inventory 39/250 (30 axiom-free, 220 standard-only). No general Hodge claim.

## Actual singular geometry and unified endpoint update

Four new Lean modules, all source/olean readback verified, rc0 on VM1, 13 standard-only audited declarations. Recent qualification inventory **43 modules / 263 declarations = 30 axiom-free + 233 standard-only**, zero unexpected axioms; historical RankData separately disclosed. Inventory regenerated and regression passed.

- HodgeFermatSingularBetti (4): actual complex projective point space as the nonzero Fermat cone modulo nonzero complex scalar, quotient topology, Mathlib integral singular homology functor and middle evaluation dual Hom(H4,Z). Proves homogeneity, equivalence relation and evaluation extensionality. The identification with the analytification of the scheme, UCT plus H3 vanishing, and integral Pham/residue comparison do not follow from these definitions.
- HodgeFermatBettiBasis (3): for an actual integral basis of that singular middle homology, its dual is equivalent to integer evaluation coordinates. The basis itself is not asserted to be the Pham basis; the geometric Pham map and proof of basis remain.
- HodgeAffineOverlapOpens (3): VM1 targeted Mathlib cache recovery rc0 (OpenImmersion/Gluing/Proj/SingularHomology and ModuleCat Abelian/Colimits). Corrected unqualified Spec.map notation and registered the actual open immersion instance. Kernel proves the principal basic open identification; Laurent chart transport, full global GlueData and scheme-level purity/fundamental cycles remain. Earlier failing attempts excluded.
- HodgeCoordinateCertificateEndpoint (3): unified conditional theorem consuming the two checked literal-row types, the signed entry equalities, divisor relation vanishing, dimension upper bound, Fourier coordinate identity, and hyperplane profile zero on primitive homology and one on the degree-one plane. The two determinant congruences, Fourier annihilator 20155392, and primitive kernel correction are now derived, not separate hypotheses. All integer coefficient combinations remain integral. No supplied determinant remainder or abstract annihilation premise.

The new endpoint derives generic arithmetic closure from checked inputs; it does not discharge geometric comparison premises. Updated inventory 43/263; verified rank 31 distinct, 24 combined, 17 signed exact chunks, 476,544 entries. [Finish-line map](GEOMETRIC_FINISH_LINE.md).

## Actual Pham chain and scheme route


## Actual Pham chain construction and projective ideal-sheaf lane — 2026-12-27

- Qualified HodgePhamSignedWords on Production-4: Lean 4.35.0 rc0, 13.386 s, two declarations using only propext; kernel decide (not native_decide). Verified source/olean hash readback 3f35c1dd7ef243d0bb82e2475f8c6334. Checks all 80 signed face coefficients and 480 norm coefficients of the 32-term Pham alternating word. Recent qualification inventory **44 modules / 265 declarations = 30 axiom-free + 235 standard-only**, zero unexpected axioms. Inventory regression PASS.
- Exact Python replay verifies all 5 faces and 5 norms, 48 small degree/dimension combinations and corrupted-sign sensitivity: 3/3 regression tests passed. The classical actual singular simplex is [eta*t_0^(1/6):...:eta*t_4^(1/6):1], eta^6=-1. Its alternating chain product_i(1-T_i) sigma has boundary zero because the i-th phase fixes the i-th face pointwise, and the T_i commute. Its norm relations follow by telescoping and T_i^6=1. Identification of the oriented class with the integral Pham presentation and residue pairing is still open.
- Draft HodgeFermatDiagonalAction constructs actual topological diagonal automorphisms and induced homology maps; early compile proved six topological declarations but failed at the homology inverse rewrite. Corrected retry did not return a successful terminal receipt. Draft HodgePhamSimplex implements the actual standard-simplex map and face vanishing, adapted to Mathlib's StdSimplex weights API; corrected retry timed out without receipt. Both deliberately unqualified.
- Draft HodgeFermatProjectiveScheme defines global Proj of six-variable graded polynomial ring and reduced closed Fermat locus via Mathlib ideal-sheaf subscheme construction. Targeted IdealSheaf/Subscheme cache operation timed out on VM1; no successful compile receipt. This is not the proof of equality with the original hypersurface ideal, nor rank-two bundle gluing or fundamental cycles.
- VM1 paired p2 [20,28) reserved in coordination and dispatched. Readback 5f68c62f15b84eea93b1c8ff65720fe6 observed 14 modules, qualified_shard=false. Later tool and readback requests timed out; no terminal result observed. Do not duplicate this range. Keep prior verified counters **31 distinct / 24 combined / 17 signed input out of 220; 476,544 signed entries** until artifact verification. Production-4 has Lean 4.35 but no built geometry Mathlib project in the inspected local Collatz project, hence only core arithmetic was qualified there.
- Actual Chow-to-Betti fundamental classes, signed geometric entries, global cone bundle gluing/purity, integral Pham/UCT/Hodge comparisons, complete concrete certificate assembly and unconditional geometric theorem remain open. No general Hodge claim. See docs/PHAM_CHAIN_AND_PROJECTIVE_SCHEME.md.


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
