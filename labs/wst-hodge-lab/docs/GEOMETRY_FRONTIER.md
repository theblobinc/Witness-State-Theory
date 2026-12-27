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
| Projective gluing / cycle correspondence | Global/projective cone and overlap calculations; quotient-ring cocycle draft | Connect localized coordinate rings to actual affine opens, prove gluing, projective morphisms and the required flat pullback/proper pushforward |
| Integral Betti and residue correspondence | Integral Pham generators, explicit basis, exact pairing and residue data | Define/identify Betti homology/cohomology, prove integral evaluation and period normalizations, Hodge-type and pairing compatibility |
| Diagonal action and descent | Explicit algebraic translates, symbolic Fourier projection and integral coefficient extraction | Instantiate automorphism action on genuine cycles/cohomology, concrete characters and orthogonality, prove action/naturality and Hodge support |
| Kernel certificates | Exact scalar/packed replay, qualified general row-list kernel and generic integer binding; 22/220 distinct isolated rank chunks, 15/220 combined rank and 8/220 compatible signed-input chunks qualified; abstract determinant annihilator, prime closure and generic ZMod/integer determinant bridge also qualified | Complete concrete row-local chunks and both assemblies, actual geometric source binding; 56 blocks are an alternative |
| Chow surjectivity | Two conditional arithmetic routes, including reduced annihilator and both bad-prime lifts; coordinate lattice and free cycle/quotient assembly qualify | Identify actual Chow groups, fundamental classes and rational-equivalence invariance, bind actual signed evaluations and Fourier representatives |

For the packed replay, it suffices to show each valid pivot preserves the kernel of the decoded matrix, then induct on checked blocks and compose literal endpoint equalities. To obtain the rank assumptions, restrict any linear dependence among the selected rows to the selected columns; the invertible minor forces all coefficients to vanish. Neither hash matching alone nor compiler output for an abstract conditional interface supplies the geometric premises.

## Qualification discipline

Use source-bound Lean receipts for each module and dependency, pinned Lean/Mathlib version, exact source hash, successful exit and per-declaration axiom audit. Report the historical native-decision dependency separately. Keep unqualified drafts out of totals. Current reported recent-batch totals: 39 modules, 250 declarations, 30 axiom-free and 220 standard-only. The paired shard readback (`bd7ce71c`) qualifies 22/220 distinct isolated rank chunks, of which 15/220 are in the compatible combined namespace, and 8/220 compatible signed-input chunks (224,256 literal entries). Renamed modulo-2 sources need their own receipts; legacy and renamed ranks are not double-counted. General ordered-list natural-kernel soundness, generic signed-integer input binding, ZMod/integer determinant bridge, abstract determinant annihilation, prime closure and coordinate-lattice injectivity qualify. Full concrete minor assembly and geometric data binding remain outstanding; see [current status](RESEARCH_STATUS.md), [bound rows endpoint](PACKED_BOUND_ROWS_ENDPOINT.md) and [coordinate Betti/Chow bridge](COORDINATE_BETTI_BRIDGE.md). See [latest ledger](../STATE.md) for running counts.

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
