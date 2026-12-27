# Geometry formalization campaign
Goal: an actual Lean formalization of the Fermat sextic rational Hodge theorem, not the general Hodge conjecture.
Stages:
1. Universal polynomial factorization and closed-subscheme ideal containment for the three published cycle families; diagonal action and gradient nonsingularity arithmetic.
2. Coordinate projector idempotency/orthogonality, nondegenerate block independence; formally check each concrete rational Gram block in the source-bound witness (scaled integer matrix), rank total 1751.
3. Abstract rational cycle-class surjectivity lemma given a cohomology basis and preimages. This conditional interface does NOT assert or construct Chow groups, Betti cohomology, or a cycle-class map.
4. Outstanding: homogeneous regular sequences, purity/codimension and cycle multiplicities, Proj morphisms and algebraic diagonal action; actual Betti/de Rham comparison, Griffiths residue identification and normalization, Hodge decomposition and rational/Galois descent, algebraic correspondences act compatibly on cycle classes; derive the full span in actual cohomology. These must be proved, not encoded as axioms or unverified instances.
Reference: Braun, Fortin, Lopez Garcia, Villaflor Loyola, JHEP 06 (2024) 046, https://doi.org/10.1007/JHEP06(2024)046. See docs/replication-v2.md.
The installed Lean/Mathlib cache is reused read-only; results/geometry-lean-latest.json records per-module compiler results, input witness digest, source hashes and toolchain pin. No claim of completed full geometry if any module fails or any comparison hypothesis remains.
