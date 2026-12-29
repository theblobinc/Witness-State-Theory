# Recursive support search and scoped WST exclusion

2026-12-29. This module connects the previous exact supported homology gate to the existing WST Kalmár AND-hypergraph pathfinder (`reconstruct`), without letting a combinatorial receipt masquerade as a geometric assertion.

## Contract

Fix a common exact chain model of the ambient variety X in degrees q-1,q,q+1, a cocycle λ and a target cycle t. For each supplied support, require an independent three-level chain model and an actual candidate chain map to the common ambient model. The input schema is `wst-hodge-support-search/v1` with fields `ambient`, `functional`, `target`, `leaves`, `groups`. Each leaf has `name`, `Y`, `map`, `provenance_ref`; a group has `name`, `children`. The shapes of X, Y, map, functional, and target are those in the existing `hodge_supported_homology_gate.py`. Names must be unique, references resolved, recursion acyclic and children nonempty and distinct. A provenance reference is just a string (for example, a receipt reference emitted by a geometric frontend): the chain-algebra module does **not** certify it. Every result explicitly sets `geometry=EXTERNAL_UNCHECKED` and `proved_geometric_bridges=0`.

For a finite set S of leaf supports with chain maps f_i, construct the direct sum of distinct leaf complexes C_S = ⊕_{i∈S} C(Y_i) with block boundary maps and f_S((z_i))=Σ_i f_i(z_i). A recursive group denotes the set union of descendant leaves, not the topological union of their supports. Repeated descendants are deduplicated by name. Its homology image is precisely the sum of the supplied images in H_q(X,Q). A literal topological union may have additional cycles; no equality with its homology is inferred. For algebraic supports of complex dimension ≤k and q=2k, one can separately prove top-homology generation by irreducible components, but that theorem/coverage is not a hidden premise of this engine.

All chain map identities, d²=0, λ∂=0, and ∂t=0 are checked before accepting any leaf or aggregate. The implemented certificate checker additionally independently evaluates:

- Detector: ∂_Y z=0, w=f(z), ∂_X w=0, λ(w)=p≠0.
- Exclusion: λf=uᵀ∂_Y, so λ vanishes on the entire supplied image.
- Reconstruction: t=f(z)+∂_X b, with ∂_Y z=0.
- Outside supplied image: a annihilates the entire mapped nullspace and ambient boundaries, with a(t)≠0.
- Rank: rank([mapped nullspace, ambient boundaries]) − rank(ambient boundaries).

Proof payloads use exact rational integers or strings, no binary floats or booleans. Reconstruction of an aggregate identifies each leaf's coordinate slice, allowing the chain witness to be distributed back to the original supports. Proof identity binds the common ambient model, residual functional, target, member chain maps and external provenance references by SHA-256. Changing the functional or membership changes the claim scope; a local negative is not a universal obstruction.

## Recursive rule integration

Only checked receipts are axioms of the computational AND-hypergraph. In addition to direct verified receipts, the pathfinder has three derived rules:

1. `detector_inherits_to_sum` — nonzero on a child implies nonzero on the larger image sum, since child image ⊆ sum.
2. `all_children_zero_on_sum` — if every child image is annihilated by the same λ, then so is their sum. This is an AND edge, not an OR edge.
3. `target_reconstruction_inherits_to_sum` — child target membership implies larger sum target membership.

No reverse monotonicity for detection, no sum exclusion from one branch, no global exhaustion, and no geometric inference from a chain map's shape. The engine checks the direct aggregate independently and refuses inconsistent propagation. This means it is intentionally a verification-first prototype, **not** yet an optimized incremental rank engine. The generalized Dijkstra routine finds minimum additive proof-tree costs for the available verified edges; the receipt cost 1+(sum of support chain dimensions)^2 is a deterministic proxy, not measured runtime or minimum DAG size. Complete canonical replay, including exact witness identities, scope binding and paths, rejects a changed receipt, source or hyperedge (hashing is for identity, not the mathematical proof).

## Replay controls

The classical Segre cellular control from the preceding checkpoint supplies A=P²×point, C=P¹×P¹, B=point×P². Test the overlapping group structure AB, AC, ABC=(AB,AC). For λ=(1,−1,1) and target (1,−1,1) there are 6 detected scopes and only ABC reconstructs the target; its image rank is 3. The unique-leaf coordinate order A,B,C gives reconstruction (1,1,−1). The existing pathfinder selects detector inheritance.

For λ=(0,1,0) the same supported family has 3 excluded scopes (A,B,AB) and 3 detectors (C,AC,ABC). AB uses the `all_children_zero_on_sum` path, but ABC detects, demonstrating that the exclusion cannot be promoted. This residual is a deliberately different control, not asserted primitive. A third synthetic chain test has nontrivial ambient boundary, row-factor (2,2), image rank 1 despite repeated image, and reconstruction with nonzero boundary correction. Five unit tests include 15 input/report tamper cases and three direct receipt tamper checks. They reject cycles in the recursive graph, unknown supports, invalid chain maps/boundaries/functional/target, floats, booleans, false pairings/geometry, and forged proof edges and scope identity.

Run:

```bash
python3 src/hodge_recursive_support_engine.py --json-out /tmp/hodge-support-report.json
python3 src/hodge_recursive_support_engine.py --verify /tmp/hodge-support-report.json
python3 src/hodge_recursive_support_engine.py --summary --json-out /tmp/hodge-recursive-support-engine.json
PYTHONPATH=src python3 -m unittest -v src/test_hodge_recursive_support_engine.py
```

Next: pass certified ambient comparison maps and support geometry from the semialgebraic frontend; verify coverage there before making any all-parameter-cell claim here. A direct sum or successful finite search proves no unconditional universal Hodge existence or general termination theorem. Large dense SymPy chain matrices can be costly: sparse exact checks or certified reductions are needed for realistic geometric triangulations.

## Geometric parameter-cell frontend integration

An additional replay of `hodge-parameter-cell-search-input.json` from the separate parameter-cell frontend produced 6 verified leaf chain inputs and the `parameter_family` aggregate, 7 detecting scopes and 7 exact target reconstructions. Its aggregate image homology rank is 2. The frontend constructs a reduced rational chain model from its verified sparse boundary ranks and explicit fundamental cycles; the recursive engine itself continues to classify all geometric provenance as external, independently checking only the supplied reduced chain data. The resulting compact replay witness is reproducible:

```bash
python3 src/hodge_recursive_support_engine.py --input witnesses/hodge-parameter-cell-search-input.json --json-out /tmp/hodge-frontend-full-report.json
python3 src/hodge_recursive_support_engine.py --input witnesses/hodge-parameter-cell-search-input.json --verify /tmp/hodge-frontend-full-report.json
python3 src/hodge_recursive_support_engine.py --input witnesses/hodge-parameter-cell-search-input.json --compact --json-out /tmp/hodge-parameter-cell-recursive-replay.json
```
