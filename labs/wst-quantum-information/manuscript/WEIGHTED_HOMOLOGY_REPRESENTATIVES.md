# Explicit rational homology cycles and dual observables

Extend the existing exact integral cellular report for named polygon and polyhedral assemblies. The supplied APM, arithmetic topology and quantum knot references motivate richer structural signatures; no prototype runtime or physical equivalence is assumed.

At degree k, write D=d_k and E=d_(k+1). Compute a basis B of im(E) and a basis Z of ker(D) over Q. Extend B by independent columns of Z using deterministic RREF pivot order. Normalize each selected cycle to a primitive integer vector by clearing denominators, dividing by the coefficient gcd and choosing positive first nonzero coefficient. The resulting G has independent homology classes spanning H_k over Q. Check DG=0, rank([B G])=dim ker(D) and the reported Betti number. Primitive integer representatives do not necessarily form a basis of the integral homology lattice.

Construct dual cocycles as row vectors U by solving U B=0 and U G=I over Q, assigning free coordinates zero. Check U E=0 and U G=I. These dual observables measure homology classes rather than particular representatives. They depend on the chosen deterministic basis, not a canonical topological identification between unrelated complexes.

A query specifies a degree and exact rational coefficient tuple in the existing canonical cell basis. Reject noncycles. Compute a=U c and solve E b=c-G a by exact rational elimination. Verify c=G a+E b and retain both class coordinates and the explicit boundary preimage. A zero a certifies rational null-homology only. For example the chain E=[2] admits a rational preimage 1/2 for generator 1, which is nevertheless nontrivial integral torsion. Preserve the full prior integral Smith report; do not claim integral generator or torsion representative construction.

Verification: the explicit tetrahedral shell 2-cycle has a boundary preimage after the 3-cell is filled. The abstract four-square annulus has a degree-one representative and dual observable; a cycle 3g+2b has class coordinate 3 and an exact boundary certificate for 2b. Reordering named inputs retains the representative records. An algebraic torsion fixture and noncycle query establish the difference between rational null-homology and integral null-homology. The targeted Python suite passed in 7.61 seconds.

Bounds: 96 cells per dimension for representative construction (the preceding integral report supports 192), at most 32 queries and inherited rational wire bit bounds. Intermediate symbolic elimination is not fully bit-complexity bounded. Lean proves elementary decoded cocycle pairing identities, not the entire matrix algorithm. Neither metric embedding, knot type, twisted local coefficients, nor functional holonomy invariance is claimed. The next step is to define compatible invertible local transports and face flatness conditions before constructing transport-dependent chain complexes.

Run PYTHONPATH=. python3 verification/verify_weighted_homology_representatives.py.
