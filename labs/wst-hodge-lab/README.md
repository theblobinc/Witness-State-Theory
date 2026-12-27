# WST Hodge Conjecture Lab

Independent research pilot within Witness-State-Theory. Inspired by Patrick Kelava's RationalHodge project; upstream is a separate research project and its results are not attributed to WST. No claim of a proof of the Hodge conjecture.

## Layout
- src/: exact finite computations and independent analytic certificate verifier
- tests/: regression and adversarial tests
- witnesses/: immutable source-bound finite evidence
- results/: latest replay receipt
- docs/: geometric proof obligations and research handoff
- lean/: formalization plan
- upstream/: attribution and pinned source reference
- tools/: bounded worker and optional rootless timer

Run from this directory:
```sh
python3 -m unittest discover -s tests -v
python3 src/run.py
```
Only Python's standard library is needed. No external services, GPU, or network are required. Four lanes: sextic character census, cyclotomic plane, rational group-algebra projector, analytic QCR certificates. Each finite result is recomputed and content-addressed. The analytic lane does not establish algebraicity.

## Scientific boundaries
The target is the rational Hodge conjecture for smooth complex projective varieties, initially the primitive middle cohomology of the Fermat sextic fourfold. The census is a finite character classification, not a dimension calculation for the full rational Hodge-class space without the relevant cohomological identification. A formal projector in a group algebra is not yet a verified action on a cohomology group. An explicit plane is an algebraic subvariety; its nonzero projected class and the needed span remain separate proof obligations. No finite replay promotes these statements to a general theorem.

## V2 replication
The Fermat sextic rational Hodge conjecture is already known. See docs/replication-v2.md.
New lanes reproduce the three algebraic cycle families and exact projected intersection blocks,
and screen 22 other degree/dimension combinations (including the sextic baseline).
Run `python3 src/run.py --force` to replay all six lanes. The Lean source proves finite arithmetic only; consult the host qualification receipt.

## Lean layers

The lab's Lean tree has two layers. The finite layer (lean/HodgeFinite.lean) verifies the sextic census arithmetic exactly. The geometric layer (lean/HodgeGeometry.lean, HodgeProjectors.lean, HodgeRankData.lean, HodgeSchemeBridge.lean) is a conditional algebraic formalization: all four modules compile under Lean 4.35.0 (qualification receipt results/geometry-lean-latest.json, 2026-12-27T11:42:29Z, 4/4 PASS rc 0, no sorryAx; HodgeRankData's data theorems use native_decide and carry its generated axioms — disclosed in STATE.md). Compile qualification discharges none of the geometric obligations: cycle codimension/purity, the Chow-to-Betti cycle-class map, the residue-cohomology correspondence, rational descent and geometric spanning remain OPEN (docs/GEOMETRY_FRONTIER.md, docs/proof-obligations.md).
