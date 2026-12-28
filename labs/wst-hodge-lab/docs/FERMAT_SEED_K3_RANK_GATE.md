# Fermat frontier: direct K3 rank gate

2026-12-28. Exact character-signature audit for the eight records in
witnesses/extended-chain-frontier.json. This is a necessary rational
Hodge-structure condition, not a construction of a correspondence.
The existing surface-exchange reduction conditionally groups the
eight records into four seed degrees.

For each of ten unoriented triple partitions of a six-character,
introduce complementary connectors and form the two surface
characters. All 80 tested splits have nonzero connectors and their
surface weight functions are complementary (sum to 4 in normalized
weight). Divide each surface character and its modulus by their gcd
to get its conductor M. Write K=Q(zeta_M), G=(Z/M)^*. The rational
orbit block is K as a Q-vector space, one complex line per embedding.
Its Hodge-type function is t -> sum(residue(t*a_i))/M, with values
1,2,3 corresponding to (2,0),(1,1),(0,2) up to inversion.

If S is the stabilizer of this function in G, the orbit block is
|S| copies of a Hodge structure on F=K^S. This follows by choosing
an F-linear basis of K: the embedding-indexed Hodge types are
constant on S cosets. The reduced type function on G/S has trivial
stabilizer. The decomposition End_Q(F)=sum_{sigma in Gal(F/Q)} F sigma
shows that any Hodge endomorphism has only the identity component
(the others shift different types at some embedding). Thus
End_HS(F)=F, a field. Polarizable rational Hodge structures are
semisimple, so this is a simple block of rank phi(M)/|S|.

On a projective K3, T(S) is simple: its h20=1 and any direct Hodge
summand with h20=h02=0 would consist of rational (1,1) classes, which
cannot be transcendental by Lefschetz (1,1). For a non-Tate simple
surface block, a nonzero rational Hodge map to/from H^2 of a projective
K3 must therefore be an isomorphism onto/from T(K3).
Necessarily its h20=1, rank<=21, and geometric Picard rank of the K3
equals 22 minus simple block rank. This is stronger than a mere
numerical period similarity.

| Degree | Number of records | Minimum simple rank | Passing triple partitions |
|---|---:|---:|---:|
| 70 | 1 | 24 | 0 |
| 110 | 2 | 40 | 0 |
| 114 | 3 | 36 | 0 |
| 140 | 1 | 24 | 0 |
| 168 | 1 | 8 | 1 |

The passing split at degree 168 is (1,25,121,21) and
(79,127,151,147), each of conductor 168. S={1,17,25,41,89,121};
the simple field is Q(zeta_168)^S, degree 8, and Hodge numbers
(1,6,1). In fact F=Q(i,sqrt(2),sqrt(21)): the independent quadratic characters of discriminants -4,8,21 are trivial on S, and their compositum has degree 8. Exact Kronecker-symbol checks verify the six stabilizer elements. The orbit has six copies of this simple block. A projective Kummer K3 cannot give this direct match either, since its Picard rank is at least 17.
A directly corresponding projective K3 would HAVE TO have rho=14,
and matching rational Hodge structure including the field action.
Neither that isomorphism nor its algebraicity follows from the rank.

Compatibility with the existing Kalmár lane: the independent note
KALMAR_GEOMETRIC_PICARD_BOUNDS.md establishes a theorem-dependent
upper bound rho<=8 for the specific weighted Kalmár K3 S(2,3)
(from D4 reduction at 3). Therefore, SUBJECT TO THAT BOUND, this
model cannot directly realize even the promising degree-168 rank-8
surface block. It has transcendental rank >=14, not 8. This does
not rule out other family members, higher tensor constructions,
or more general correspondences not factoring through a single
K3's H^2. Models S(2,5), S(2,7), S(2,19), S(5,7) have currently
reported upper bounds 14; they would need actual rank equality,
matching Hodge structure and an algebraic correspondence. A rank
upper bound of 14 or 16 alone is not evidence of realization.

Replay: python3 src/fermat_seed_k3_rank_gate.py witnesses/extended-chain-frontier.json

Next: find or rule out a rank-14 CM K3 with the specified simple
Hodge structure; for the 70,110,114 seeds prioritize surfaces with
larger transcendental Hodge structures or genuine tensor-product
correspondences. Do not pursue an impossible direct K3 period match.
