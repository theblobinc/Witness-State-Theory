# Degree 210: parity obstruction and shortened geometric correspondence chains

Status: exact exhaustive finite character check and literal stable chains.
Geometric implications invoke the same classical/paper-level transfer rules
as FERMAT_FRONTIER_201_310; no new kernel-verified geometry or explicit
divisor equations are claimed.

## 1. Distinguish the two primitive targets

At m=210 the two primitive target representatives in
fermat-frontier-201-310.json are

* A = (1,79,109,121,151,169);
* B = (2,9,129,142,168,180).

They are not unit/permutation orbit mates. The third target at m=210,
(3,60,72,126,183,186), is a power pullback of the degree-70 seed
C = (1,20,24,42,61,62). In particular the previous all-multiplicity
trivalent-cover obstruction applies to B, not A. The original stable
certificate for B used the complement of this degree-70 anchor.

## 2. An exact parity barrier (independent of the covering obstruction)

For a residue word w at m=210 define

    P(w) = # { entries w_i in S } mod 2,
    S = {42,70,84,126,140,168}.

These entries are precisely the nonzero residues of additive order 3
or 5. Their set is invariant under all units and under negation.
Consequently P is additive under concatenation and is unchanged by
permutations, Galois translates, complex-conjugation and cancellation
of any complementary pair (including the self-complementary residue
105, which is not in S).

Exhaustive distinct sorted balanced four-word enumeration gives **6125**
surface words, all P=0. Every nonzero balanced prime-standard word at
m=210 for d=2,3,5,7 has P=0 as well (208,207,205,203 parameter choices,
respectively). This is not merely a check of the few factors in an
optimizer result: the verifier enumerates the full families, including
all admissible imprimitive cases.

Now P(A)=0 but P(B)=1. Therefore **no finite signed integral stable chain
using only Hodge surface words and these prime-standard words can
produce B**, irrespective of chain length. The argument is independent
of the previous canonical-bound obstruction, and it concerns the
specific concatenation/cancellation calculus, not algebraic cycles in
general. It does not forbid other factors, correspondences, or passage
to another degree with a different character calculus.

## 3. Exhaustive proper-divisor census

For degree d dividing 210, assign a word its lifted parity via
w_i -> (210/d) w_i. Exact sorted Hodge six-word enumeration at every
divisor d>=3 gives:

| d | Odd sorted words | Odd unit/permutation orbits |
|---|---:|---|
| 3,5,6,7,10,14,15,21,30,35,42,105 | 0 | 0 |
| 70 | 24 | C only |
| 210 | 48 | B and 3C, 24 each |

All these odd words also fail the direct cone, two-surface gluing, and
curve-product split tests. In particular no proper-divisor Hodge
six-word outside the degree70 orbit supplies the missing odd parity.
This precisely identifies why the original B stable chain needed that
anchor rather than additional surface factors.

The enumeration uses sorted halves L and D of equal length k (k=2
for four-words and k=3 for six-words), ordinary sum t<=km/2, and equal
unit-residue profiles. The word is L followed by the reversed reflected
D, with max(L)+max(D)<=m. The full-unit Hodge condition is equivalent
to equality of the profiles; opposite units are redundant. Each digit
of the packed profile uses a radix strictly greater than k*m, so there
are no carries and no approximate hash collisions. Every balanced
sorted word splits uniquely in this fashion.

## 4. Shortened literal stable witnesses

Notation: S(q) means a balanced Hodge surface word q (algebraic by
Lefschetz (1,1)); D_d(a) is the usual positive distribution word
(a,a+m/d,...,a+(d-1)m/d,-da), reduced modulo m, with an extra m/2
when d=2. A preceding minus means coordinatewise complement, not
formal subtraction. For d=5,7 geometric algebraicity uses the previously
cited prime-standard theorem, with conductor reduction as necessary.

A is the exact reduced concatenation of these nine factors:

    D3(1), D3(11), -D3(19), D7(6), -D7(11),
    S(3,54,159,204), S(33,69,144,174),
    S(42,84,133,161), S(24,114,129,153).

The new arbitrary surface factors have conductors 70,70,30,70 and can
be supplied by algebraic divisors on those lower Fermat surfaces and
pulled back. Compared with the previous 19-factor/39-cancellation
witness, the new literal chain has 9 factors, 19 cancelled pairs,
and peak joined word length 18.

B is the exact reduced concatenation of seven factors:

    D3(2), D5(3), D7(6), S(15,60,165,180),
    -S(27,66,156,171), S(9,114,123,174), -(3C).

The arbitrary surface factors have conductors 14,70,70. The chain has
7 factors instead of 10, 15 cancelled pairs, and peak length 18.
The JSON records each actual intermediate tuple and cancelled pair.
Its only odd factor is the conjugate degree-70 anchor.

A reverse literal chain also recovers -(3C) from B and the complements
of the other six factors. Under the same algebraic join/contraction
theorems, this gives a two-way algebraicity reduction between B and
the degree-70 pullback. The degree power map has algebraic graph and
pushforward, so algebraicity of the nonzero invariant pullback orbit
implies algebraicity at degree 70 via trace. The relevant character
component is understood as a rational/Galois-orbit projection; the
diagonal action projectors and coordinate permutations are algebraic
correspondences. This two-way implication is at the same geometric
theorem-application level as the earlier stable chain, not a new
general-purpose cycle construction.

## 5. Scope and replay

The exact receipt supplies a reduced-cost correspondence route and an
obstruction theorem for a well-defined factor family. It neither
constructs the original degree70 cycle by equations nor proves that
arbitrary joins of correspondences are kernel-verified in Lean.
In particular this is not a proof of nonalgebraicity of B or a general
Hodge-theoretic obstruction. Factor-count improvements come from a
numerical integer optimizer as a discovery tool; only the literal
integer equalities are needed for verification.

From the lab root:

    python3 src/fermat_210_parity_correspondence.py --json-out /tmp/fermat-210-parity-correspondence.json
    cmp /tmp/fermat-210-parity-correspondence.json witnesses/fermat-210-parity-correspondence.json
    python3 -m unittest discover -s src -p test_fermat_210_parity_correspondence.py

Verification uses only standard-library Python and does not require
the previous census JSON, SciPy, or any external solver.
