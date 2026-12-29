# Recursive Kalmár exclusion hypergraph — scoped computational lane

Target is the rational Millennium Hodge conjecture. This lane eliminates
specific candidate constructions, not Hodge classes. It does not certify
algebraicity or a correspondence to a Fermat seed.

## Exact first-jet symmetry breaker

For the totient-weighted recurrence with zero values of the remaining axes,
the constant coefficient is 1, and C_(1,0)=p-1, C_(0,1)=q-1.
Distinct primes break the literal swap (x,y)->(y,x). In general a
nonzero constant fixes the scalar in a hypothetical equality
G(y,x)=c G(x,y); unequal first jets disprove that equality, even over C.
All eight gradient-section rows (six distinct coefficient tables) pass.
For the nonzero third-axis sections, (constant,dx,dy) are:
70: (14281,81289,325156); 110: (97241,564921,2259684);
114: (937081,5521177,11042354); 168: (14281,81289,162578).
The zero sections have (1,1,4) or (1,1,2). This does not rule out a
different coordinate transformation or a nontrivial automorphism.
For the exact tensor-jet layer, coefficients can be recovered by
C_ij=(partial_x^i partial_y^j G)(0,0)/(i!j!); no numerical inversion is needed.
No Siegert analytic identity is used as an algebraic-cycle certificate.

## New full low-degree rational graph obstruction

Reuse the independently existing finite-field C++ sieve and its Python
survivor checker, now on the eight gradient sections instead of only
the original two-prime tables. For a graph y=A/B over Q with degree <=d,
clear denominators and take primitive integer coefficients of the pair.
At every odd prime its projective coefficient vector has a nonzero
reduction, with degeneracies allowed. If
B^4 G(x,A/B) is zero or a scalar times a square over Qbar, the integral
polynomial is an integer scalar times a primitive integer square (Gauss
lemma and monic square root over Q). Its mod-p reduction is zero or a
scalar times a square. The test includes all (p^(2d+2)-1)/(p-1)
projective pairs, including degenerate pairs. The converse is not used.
Zero survivors at one prime excludes the entire stated rational graph
family without a bound on coefficient height. It does not exclude
graphs defined only over number fields: a reduction may live in an
extension field. Also, nonsplit graph preimages and other divisors remain
possible.

The new run excludes splitting graphs of degree <=2 in both directions
on all eight rows, deduplicating to six distinct coefficient tables.
All six literal swap obstructions are also certified. The degree-1
checks are run independently to provide cheaper routes. A positive
survivor count gives no inference of geometric existence or nonexistence.

## Compound certificates and path reconstruction

The report records scope (exact table digest, field, direction, degree),
per-prime computational receipts and AND-hyperedges. A failed scan has
no seed edge. A successful scan seeds its own receipt; degree monotonicity
allows an exclusion at degree d to imply all lower degrees. A two-way
claim requires both projection exclusions; the compound finite-family
claim requires all distinct tables. Axis-swap certificates are separate
and cannot imply splitting-graph exclusion. The generalized Dijkstra
queue settles a conclusion only after all prerequisites of an edge
are settled; costs are additive nonnegative proof-tree enumeration
counts, not minimum shared DAG cost. Cycles without seed evidence
cannot certify themselves. The exact witness pointers and counts
are in the report. This is an exclusion search, not a proof of HC.

## Collaborator interface

Inspected patrickkelava1994-bot/rationalhodge/cert_graph_engine11.py.
The current v11 text scan can label a module PROVED_BRIDGE solely
from absence of visible sorry/native_decide; this is not a kernel/axiom
verification and must not promote results. Our companion exports
v11-style nodes/edges/dead-end/frontier lists and explicit AND metadata.
It can merge into a separate copy of an existing v11 JSON report with
--base-report /path/to/cert_hypergraph_v11_report.json
--merged-out /path/to/cert_hypergraph_v11_wst_report.json.
Original data is preserved, duplicate IDs cause refusal, and no proved
bridge count is added. No collaborator repository or Siegert neuron
was modified; this is a WST-side interoperable extension.

## Reproduce

From canonical lab root:
  g++ -O3 -std=c++17 src/kalmar_graph_square_sieve.cpp -o /tmp/wst-kalmar-exclusion-sieve
  python3 -m unittest discover -s src -p test_kalmar_exclusion_pathfinder.py -v
  python3 src/kalmar_exclusion_pathfinder.py --input witnesses/kalmar-gradient-surface-certificate.json --exe /tmp/wst-kalmar-exclusion-sieve --degree 2 --workers 8 --json-out witnesses/kalmar-exclusion-hypergraph.json

The degree-3 option uses a bounded prime list and retains inconclusive
routes. The geometric frontier remains explicit: higher-degree graphs,
number-field graphs, nonsplit or non-graph divisors and correspondences,
and exact nonzero projection onto the prescribed Fermat/Hodge class.
