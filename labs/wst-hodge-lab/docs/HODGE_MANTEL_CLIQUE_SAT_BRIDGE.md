# Mantel sequence, complementary matching and SAT-certificate bridge

2026-12-29. Scope: character arithmetic, certified search design, and
previously justified Fermat geometry only. No new geometric cycle or
universal Hodge proof is claimed.

## User's sequence and the two videos

The sequence 1,2,4,6,9,12,... is floor((n+1)^2/4), n>=1:
Mantel's extremal edge count for triangle-free simple graphs on n+1
vertices, attained by the balanced complete bipartite graph.
See https://www.its.caltech.edu/~dconlon/EGT1.pdf .
The prior FERMAT_STABLE_TRANSFER_AND_COLLABORATOR_REVIEW.md already
identifies balanced products and the chain Delsarte cover degree d(d-1).
This note adds the extremal graph and search interpretation; it does
not count triangle-free edges as Hodge classes. Both m^2 and m(m+1)
are cofinal under divisibility: proving rational HC for all Fermat
degrees in either family would suffice for all Fermat degrees in
the same dimension by finite power-map descent. Proving HC for their
Delsarte quotients does not conversely prove HC for the covers.

The linked PurpleMind video https://www.youtube.com/watch?v=0_fdjA2R0bQ
is about the empty hexagon number 30. See Heule–Scheucher
https://arxiv.org/abs/2403.00737 and subsequent Lean verification
https://arxiv.org/abs/2403.17370 . A finite combinatorial reduction
plus checked UNSAT (no counterconfiguration) proved the upper bound;
a lower-bound example establishes exactness. The proximity of 30 to
other sequence entries gives no period identity or analytic continuation.

## Graph interpretation and exact invariant

For a nonzero Fermat residue word a at degree m, put one vertex per
position (duplicates are distinct). Join vertices i,j iff their
residues sum to m. For each 1<=r<m/2 the corresponding component is
K_{c_r,c_(m-r)}, so a maximum matching in it has min(c_r,c_(m-r))
edges. If m is even the self-opposite residue m/2 gives a clique
K_{c_(m/2)}, not a bipartite component; its matching is floor(c/2).
The complement graph can therefore contain triangles, so Mantel's
bound is not a universal bound for this graph without removing
the self-opposite component. A clique in the graph whose vertices
are candidate pairs and edges mean disjointness is exactly a
matching in the original graph. Maximum (not merely maximal) cliques
give maximum matchings. General multiword constructions are
hypergraph/exact-cover problems, not automatically graphs.

Define signed profile w_r=c_r-c_(m-r) on the non-self-opposite
pairs and parity e=c_(m/2) mod 2 when applicable. Then

  D_m(a) = sum_r |w_r| + e = |a|-2*maximum_matching_size.

Proof: add the unmatched excesses of each independent component.
The profile takes values in Z^R direct sum Z/2. Addition of a
complementary pair adds zero; cancellation of an available pair
subtracts zero. D is a norm of this profile (integer l1 and parity
metric), hence satisfies triangle inequality. Scaling by a unit
permutes the signed labels with possible sign reversal and preserves
parity. Lifting m->km by multiplying entries by k embeds this profile
isometrically. The centered Shioda operator acts on exactly the signed
multiplicity coordinates (self-opposite has zero weight). This ties
the graph defect to the collaborator's existing prime and composite
shell operator: defect zero is a sufficient linear-plane route, not
the same as Hodge type for composite m.

Consequence: arbitrary finite addition/removal of vanishing pairs,
permutations, Galois scaling and degree lifts alone cannot reduce
D. For a stable two-pair edge a+delta=S+Q with delta made of two
complementary pairs and Q a four-entry surface word,
w(a)=w(S)+w(Q) including parity in Z/2 and |D(a)-D(S)|<=D(Q)<=4.
Therefore reaching a fully paired terminal requires at least
ceil(D(a)/4) such steps (even with allowed lifts). This is a valid
lower bound for that restricted target and edge family; NOT a
distance lower bound to a nonpaired Aoki, surface-exchange or other
terminal. Additional join/cancel moves must use their own bound.
This can be used as an admissible A* heuristic for the paired-terminal
subsearch, with exact profile retained under Galois canonicalization.
No existing search is changed yet.

The independent checker tests the closed formula against an
exhaustive maximum matching recursion for all sorted words of length
0..6 at m=3..10. It checks the eight exact frontier rows, Hodge type
under all units, every one-pair stabilization, scaling and lifts
2,3. All eight rows have defect six, so no number of pair additions
alone supplies a perfect complementary pairing. Their earlier
paper-level geometric routes remain in the ledger.

## SAT, WST contract, DUO and Langlands

Use a compatibility graph on witness candidates only when pairwise
constraints suffice. Independently check global exact cover,
multiplicities, field compatibility, geometry, and rank. Pairwise
linear independence does not imply collective independence (e1,e2,
e1+e2). Use the rational positive residual checker for rank and
nonzero pairing rather than trusting clique size.

For a fixed finite candidate grammar, encode exact cover and forbidden
local combinations as Boolean clauses; algebraic equations and
nonzero tests must be separately certified. A satisfying assignment
is a candidate construction, not a theorem until its geometry and
projection replay. A checked UNSAT proof excludes only the specified
grammar unless a mathematical completeness theorem connects all
geometric candidates to the encoding, as in the empty-hexagon proof.
Partition searches by GCD/conductor and canonical pair labels; output
domain, provenance, proof object, replay, and residual. This is
consistent with the WST witness contract's separation of candidate,
certified operation, exclusion and reconstruction.

Bijective DUO labels can enumerate the nonzero residues as 1..p-1.
For a prime field p-1 is the cardinality of its multiplicative
group, not a claim that additive zero does not exist. In a bijective
numeration system an empty word can encode the integer zero; typed
absence/unknown, proven zero, and proven nonzero must remain distinct.
Do not turn a zero projection of a tested family into a missing
or impossible arbitrary cycle. An exact shift of labels must transport
operations with it.

Langlands motivates conductor/Frobenius and local-to-global signatures:
use the existing centered conductor-shell and prime-angle filters for
exact local arithmetic and target projection, split-prime searches
p=1 mod m, and compare compatible local restrictions. Matching
Frobenius traces, Fourier modes or local L-data is not proof of the
existence of an algebraic correspondence on an arbitrary variety.
No purported Langlands theorem is being assumed as the geometric bridge.
The remaining universal target is a cycle Z detecting the nonzero
Hodge residual, with actual support and pairing.

## Replay

python3 src/fermat_clique_defect.py --frontier witnesses/fermat-frontier-geometric-coverage-20261228.json --json-out /tmp/fermat-clique-defect.json
