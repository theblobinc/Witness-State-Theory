# Degree 210: exact all-multiplicity obstruction for trivalent covering charts

**Scope.** This closes the negative-canonical-bound search for one specific
primitive Hodge word, not its algebraicity. The independent stable surface
reduction of the degree-210 orbit in the frontier ledger is not affected.

Let m=210 and a=(2,9,129,142,168,180). Direct arithmetic checks that its
unit ages are all 3 and that it has no ordinary shadow (no k with all
nonzero least residues and sum m). Nonetheless there is a stronger
obstruction.

## All trivalent charts

Root a labelled unrooted trivalent tree at the final leaf. Recursively split
the remaining five leaves into two nonempty disjoint sets, insisting that
the first contains the least label to avoid exchanging children. At each
internal vertex record the triple of least residues
(sum of left leaves, sum of right leaves, negative sum of both), modulo m.
A vertex with a zero residue is not a nondegenerate three-branch chart and
is excluded. Sort each triple and the collection of triples, since the
following inequality is invariant under relabelling vertices or their
three branch values. Enumerating gives 104 distinct nondegenerate chart
types (all four-vertex trees, not just chains).

For each type T and each vertex i the receipt gives three nonnegative
rational prices p_i,v, with sum_v p_i,v=m. The stored integers are those
prices multiplied by the positive common denominator s.

A nonempty pattern chooses at most one branch value v at each vertex,
with arbitrary positive integral multiplicity e_i there; other vertices
have e_i=0. Its weight is W=sum_i e_i T_i,v and its cost is
C=sum_i e_i p_i,v. The certificate proves

    C >= gcd(m,W)

for every such pattern. In particular this does not rely on the prior
acyclic/simple-one construction or an upper bound on multiplicity.

## Exact verification

For a chosen branch weight w, its multiplicity can be reduced to the
range 1,...,m/gcd(m,w), preserving its residue while weakly decreasing
its nonnegative cost. The upper endpoint represents nonempty branches
whose weighted residue is zero. Iterate over the four vertices with a
min-plus dynamic program on the m residue classes, keeping the empty
pattern separate. At each vertex either skip it or choose one value and
one multiplicity in that finite period. The resulting minimum integral
cost in every nonempty residue class r must be at least s*gcd(m,r).
Every comparison in verification is an exact integer comparison. The
LP was used only to discover candidate prices and is not trusted by the
verifier.

For any balanced family of rows indexed by distinct domain points x of a
covering configuration, each of the three weighted multiplicity totals
at vertex i equals its rational-map degree d_i. Therefore
sum_x C_x = m sum_i d_i. Summing the verified inequalities yields

    R = sum_x gcd(m,W_x) <= m D,     D = sum_i d_i.

Thus the sufficient canonical upper bound mD-R can never be negative for
this character in any of these nondegenerate trivalent charts. Infinity
is included as a domain point whenever it is a special point. Branch
values may be permuted without altering the argument.

## Limits

The result does not imply non-uniruledness of the actual quotient,
nonexistence of algebraic cycles, impossibility of a different canonical
estimate, or a Hodge conjecture counterexample. Degenerate charts with a
zero internal character, other quotient constructions, and nontrivalent
decompositions are outside this classification. It provides a reason to
stop increasing multiplicity caps on the same covering method at degree
210 and turn to geometric correspondences or the existing stable surface
reduction.

Replay from the lab root (standard-library Python only):

    python3 src/fermat_cover_dual.py --verify witnesses/fermat-cover-dual.json

Optional price discovery uses scipy. The complete receipt is verified
independently of LP discovery.
