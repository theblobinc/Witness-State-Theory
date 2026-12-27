# Weighted polygon witness identity

A new finite rational-valued mathematical profile in WSQIT, not a legacy compatibility layer. Motivation: the original APM grounding review (ref/apm/Duotronics grounding review.md) warns that independent rotation of indexed weights can break decoding invariance. The APM native plane and atomic polygon prototype retain vertex weights and structured state separately from decoded magnitude.

Each vertex is an ordered triple (label, weight, rational value). A polygon has a center contribution, offset, and declared symmetry profile. The observable is center minus offset plus the sum of paired weight-value products. For a permutation of complete vertex triples, the observable is invariant by reindexing a finite sum. Independent permutation of values alone is not in general invariant.

The anchored profile permits only the given ordered sequence. The cyclic profile permits rotations; the dihedral profile also permits reversals. Canonical identity is the lexicographically least complete vertex-record sequence over the chosen finite group orbit, including the symmetry profile, center and offset. Equal canonical sequences are equivalent exactly when their declared orbits coincide; a digest is a content signature, not a proof of collision-free identity.

For weights (2,4,6), activation patterns (1,1,0) and (0,0,1) both decode to six, but their full records are inequivalent. These conventional integers describe decoded arithmetic only; native wire values use WST1 rational records, with typed ADD_ID:Q, never an untyped numeric zero. Absent or unknown values cannot be substituted for a rational identity.

Scope: bounded 3 through 128 vertices, complete exact scalar records, no geometric coordinate transformations, no external code dependency, no quantum or physical atomic equivalence claim. This does not yet quotient meshes with attached edge relations: changing a vertex order there must carry incidence, transport and orientation data too. Functional zero types require a later explicitly typed functional profile.

Verification: PYTHONPATH=. python3 verification/verify_weighted_polygon_identity.py. The project harness discovers this test automatically. No changes to the original APM reference are required.
