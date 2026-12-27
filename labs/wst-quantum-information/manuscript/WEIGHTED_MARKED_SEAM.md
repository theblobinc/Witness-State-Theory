# Weighted marked seam identity and transport

This is an independent modern WST mathematical profile inspired by APM's explicit GlueEnd(tile_id, edge_index) and Glue records, not a port of APM code. It complements the existing edge_transport pullback on verified embedded meshes with an abstract weighted-polygon incidence profile.

A seam is an ordered pair of adjacent one-based endpoints in each polygon. Label the first endpoint A and the second B. Correspondence is A-to-A and B-to-B. Mark each complete weighted vertex record before taking its local symmetry orbit. The canonical seam record includes both directed polygon roles, both marked orbit representatives, the exact map, and recomputed endpoint residuals. This avoids choosing a polygon representative first and then guessing which edge survived. Anchored, cyclic and dihedral policies remain distinct.

For each matched endpoint the transported object is the weighted contribution, not the entire polygon observable:
  u(x) = w_s f_s(x)
  v(y) = w_t f_t(y)
  T(u)(y) = scale * u(p + M(y-q)) + offset
  R(y) = T(u)(y) - v(y)
Here p and q are source and target reference points and M is a declared exact rational rectangular matrix. The map acts in parameter space, independently of polygon vertex reindexing. It preserves the base point by construction, may be noninvertible, and can connect different parameter counts. The scale and offset are explicit rational values. Residual classification uses the current exact multivariate witness model; complete germ equality and equality only at the reference are distinct.

A co-reindexing of a polygon and its marked endpoint indices leaves the marked orbit unchanged under its declared group. It leaves the ordered endpoint contributions unchanged as well, hence the canonical seam bytes and residuals are unchanged. Swapping correspondence without an allowed symmetry is a different marked relation. Highly symmetric polygons may have genuinely equivalent marked edges, which is intentional.

Verification includes all 6 x 8 = 48 local dihedral actions on a triangle and quadrilateral, functional agreement at one endpoint and a first-order collapse-only mismatch at the other, distinct reversed correspondence, symmetric marked edges, invalid adjacency and exact-map rejection, and a two-to-three-parameter pullback. No independent geometrical embedding or physical bonding is inferred. This is an abstract seam, not proof that edges coincide in Euclidean space. Multi-edge joint canonicalization, graph topology, globally consistent holonomy and authenticated replay are outside this profile. No new Lean theorem is claimed. Existing exact germ degree and parameter bounds apply.

Run: PYTHONPATH=. python3 verification/verify_weighted_seam.py
