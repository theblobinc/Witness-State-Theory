# Transport-dependent homology in dimension 3

Module: `wsqit/twisted_homology_3d.py` — profile
`wsqit-flat-local-coefficient-homology-3d/v1`. Suite:
`verification/verify_twisted_homology_3d.py`. Kernel:
`formal/TwistedHomology3D.lean` (concrete Euler and sign certificates only).

## Construction

The 2-dimensional twisted construction (edge transports, face holonomies,
flatness before groups) is extended to filled 3-cells on an *explicit* cell
declaration: edges name endpoints, face cycles name their edge steps, and a
3-cell boundary names each face occurrence with a sign and a whisker — an
explicit edge path from the 3-cell base vertex to the face base vertex. The
degree-3 block of a face occurrence is its sign times transport along the
whisker. Repeated face occurrences are allowed, which is what quotient
complexes (the 3-torus cube) require. Loop edges accumulate both endpoint
blocks in D1.

## What is verified, and what is not

Flatness is checked first; a nonflat system returns a `nonflat` record with
no groups, as in dimension 2. When flat, D1*D2 = 0 and D2*D3 = 0 are
verified exactly over Q before groups are computed, and the twisted Euler
identity is checked. Gates passed (targeted, plus the preceding twisted
2-dimensional regression suite): filled tetrahedron (1,0,0,0); quotient
cube / 3-torus (1,3,3,1); 4-simplex boundary / 3-sphere (1,0,0,1); rank-2
coboundary transports on the tetrahedron (2,0,0,0); nonflat detection;
rejection of singular transports, incomplete coverage, bad whiskers, and a
non-cycle solid boundary.

Limitations: the input is an explicit cell declaration, not yet an adapter
from `Assembly`/`WeightedNetwork` (the 2-dimensional module's sources);
torsion is rational only, as in the representatives module; this is not
full harness qualification.
