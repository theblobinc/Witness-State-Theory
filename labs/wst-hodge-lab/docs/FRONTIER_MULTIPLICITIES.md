# Sextic multiplicity elimination (F1 and F2)

Scope: finite arithmetic on the admissible nonzero character representatives
of the Fermat sextic fourfold, not algebraic-cycle or cohomological proof.
This is an independent derivation of the results logged in FRONTIERS.md, not
a new Hodge-conjecture theorem or a novelty claim.

## Reduction

Write (a,b,c,d,e) for the multiplicities of representatives 1,2,3,4,5.
The six coordinates are all nonzero modulo six. The units modulo six are
1 and 5; negation replaces each representative x by 6-x. Therefore the
sum-18 condition for the identity makes the sum for negation 36-18=18.
Admissibility is equivalent in this finite model to

- a+b+c+d+e=6,
- a+2b+3c+4d+5e=18.

For F1, complementary multiplicities match when a=e and b=d (with c
even in the original fully-paired classification). If neither pair (1,5)
nor (2,4) occurs then all four complementary multiplicities vanish;
length six gives c=6, so a (3,3) pair occurs. The hypothesis is expressly
about nonzero representatives, not arbitrary elements of Z/6 including zero.

## F2: exact unpaired classification by linear arithmetic

If there is no complementary pair, then a=0 or e=0, b=0 or d=0, and c<=1.
Four cases exhaust these alternatives.

| Allowed noncentral residues | Reduced weighted-sum relation | Consequence |
|---|---|---|
| 1,2 | weighted sum at most 2*(6-c)+3*c<=13 | impossible |
| 4,5 | weighted sum at least 4*(6-c)+3*c>=23 | impossible |
| 1,4 | 3*d+2*c=12 | c=0,d=4,a=2 |
| 2,5 | c+3*e=6 | c=0,e=2,b=4 |

In the last two rows c=1 is inconsistent modulo 3. Thus exactly the
multiplicity vectors (2,0,0,4,0) and (0,4,0,0,2) remain. Each has
multinomial weight 6!/(2!4!)=15; their 30 ordered tuples form two
permutation orbits and one combined permutation/negation orbit.
A triple of 4s in the first vector sums to 12, and a triple of 2s in
the second sums to 6, proving F2 at the finite multiplicity level.

The zero-sum triple predicate in the Lean candidate explicitly lists the
six possible triple multisets with sums 6 or 12; all representatives are
between 1 and 5. Both the symbolic proof and the composition census
avoid relying on an ordered-tuple brute-force enumeration.

## Reproduction

Run from the lab root:

    python3 src/frontier_multiplicity.py
    python3 -m unittest discover -s tests -p test_frontier_multiplicity.py -v

The independent weighted composition census checks 18 permutation
orbits, 14 combined orbits, 1,751 ordered tuples, and all five signature
counts against the original character enumeration. The JSON certificate
is deterministic.

Lean source: lean/HodgeFrontierMultiplicity.lean. Six finite arithmetic
theorem candidates, using omega and decide instead of native_decide.
Qualification status: **pending until a pinned Lean worker returns a
successful source-hash-bound receipt**. This source must not be treated
as kernel-qualified solely because the Python test passes.

The Chow-to-Betti map, cycle codimension/purity, residue correspondence,
rational descent, and geometric spanning remain separate obligations.
