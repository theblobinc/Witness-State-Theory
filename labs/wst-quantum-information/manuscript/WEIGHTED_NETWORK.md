# Jointly marked weighted polygon networks

An independent modern WST extension inspired by the original APM explicit tile identities and glue endpoints. APM remains reference-only. This profile complements the existing embedded mesh transport and audit modules, rather than replacing them.

Named faces and directed seams retain fixed semantic identifiers. Each incident seam contributes (seam name, source/target role, endpoint A/B) marks to the vertex record. All marks of a face must transform under ONE local group action before selecting its canonical orbit representative. Independent seam canonicalization alone loses relative incidence: on a symmetric quadrilateral, two edges can be adjacent or opposite while individual marked seam orbits coincide. The joint marked record distinguishes those configurations. This profile does not quotient arbitrary renaming of faces/seams.

A directed path carries an exact weighted germ across contiguous endpoint hops. Every hop acts on the previous computed germ, not the stored intermediate observation. For centered domain maps M_i and value maps (a_i,b_i), composing first hop 1 then hop 2 yields M_1 M_2, scale a_2 a_1, offset a_2 b_1 + b_2. Each hop preserves its declared base point. A path is closed only when the terminal named face and concrete endpoint equal the initial ones.

Three distinct loop questions are reported: is the cumulative affine map the identity; does the transported starting germ equal the original germ; and does it merely collapse to the same value at the reference? A swap of parameters can fix x+y without being the identity. The same swap can change x while preserving its collapse at the origin. These are decoded mathematical coordinates, not native DUO numeric wire representations. A loop residual retains its typed germ.

The targeted suite includes joint reindexing (six actions), relative-incidence collision rejection, exact composition and carried-state rather than reset-state behavior, direct vs indirect route agreement, identity and nonidentity loops, collapse-only matches, and discontinuity rejection. Bounded to 32 named faces, 64 directed seams, 32 explicit hops. There is no general graph isomorphism search, automatic cycle enumeration, geometric realization, authenticated decoder, invertibility guarantee, or physical quantum transport claim. A closed map is not necessarily an invertible holonomy in the strict geometric sense. Degree/domain limits of the modern multivariate witness profile remain in force.

Formal file WeightedNetwork.lean establishes elementary decoded natural affine composition and functional composition, and a point-equality counterexample. It is not a proof of full multivariate rational canonicalization or the Python implementation.

Run: PYTHONPATH=. python3 verification/verify_weighted_network.py
