# Fermat census extension and uniform odd-profile reduction (201--310)

2026-12-28. Server-first, canonical repository. Completed before the
collaborator requested pausing further census expansion. No further
degree range is being launched; prioritize the degree-114 carrier.

## Exact finite census

Run from labs/wst-hodge-lab:
    python3 src/fermat_packed_profile_census.py --degrees 201-310 --workers 8 --json-out witnesses/packed-profile-201-310.json
    python3 src/fermat_frontier_201_310.py witnesses/packed-profile-201-310.json > witnesses/fermat-frontier-201-310.json
    python3 src/fermat_odd_profile_rank.py --max-degree 310 > witnesses/odd-profile-rank-3-310.json

All 110 degree records independently replayed in the scratch executor
and production-4, with identical census SHA256:
52f7466ecd2ba763bbaec97d02b048e30ff00bb785d50ab786b6b30556002f30.
30,318,613,115 labelled characters and 43,771,068 sorted multisets
summed over this range; rescue verifier checked 939 rescued orbit
records and 924 stable edges. Enumeration is exact using carry-free
integer profiles (same implementation for both runs), not a second
independent enumeration algorithm. Existing bounded rescue search
leaves ten orbit records, 198,720 labelled characters:

    m=210 3 orbits / 40320
    m=220 3 orbits / 63360
    m=228 3 orbits / 77760
    m=280 1 orbit  / 17280

The new verifier proves exact target set equality and all literal
stable chain identities; 7 are direct power pullbacks of earlier
geometric anchors, 3 are finite join/cancel chains. The first 210
chain uses only Hodge surfaces and Aoki prime standard words;
the second uses the complement of the degree-70 lift plus standards.
The 220 chain uses the degree-110 lift and one surface word.
The max join length of both 210 chains is 18, with 39 and 21
complementary pairs removed respectively. The 220 chain has peak
length 10 and 2 removed pairs. For standard words with noncoprime
indices, the verifier checks the lower conductor division explicitly.
The arithmetic receipt SHA256:
9489bad729c70eeac8ce7544c120ef8fb72822a40aa58cef1635a6f1ca4cafd8.

Lean 4.35 actually compiled FermatFrontier310.lean and
FermatUniformRealization.lean, with the printed axioms for the eight
theorems limited to propext, Classical.choice, Quot.sound.
Geometry remains a parameter: there is no sorry-free Lean proof
of the underlying geometric realization. Conditional paper-level
coverage extends the previous ledger, and depends in particular on
the degree-114 carrier and 70/110 quotient arguments. A proof audit
is not replaced by reporting zero residual.

## Uniform centred profile, independent of word length

For m>=3, let U=(Z/m)^* and select one from each pair +/-u.
Let X={1,...,floor((m-1)/2)} select one representative from each
nonzero complementary pair except the self-complement m/2.
For x in X define A[u,x]=2*[ux]_m-m using the least positive residue.
For any even-length multiset of nonzero residues let
d_x=count(x)-count(m-x). A word is balanced at all units iff A d=0:
each complementary pair cancels in the centred sum, and each midpoint
contributes zero. Thus the matrix is independent of dimension.
Odd length words are excluded from the middle Hodge word use.
For m odd, A d=0 implies sum |d_x| even by reduction modulo 2.
For m even, a lone midpoint can restore even length. This gives
the minimal balanced multiset for each integral kernel vector.
Complementary pairs can then be freely added. The corresponding
finite-dimensional geometric predicate is *not* automatically
realized by having an integral kernel vector.

The rank tool uses exact Gaussian elimination modulo the prime
1000000007. Full modular row rank bounds rational rank below
and the row count bounds it above. For every m=3..310, 308 of 308,
full row rank is independently certified. SHA256:
3baafaf7c93e371873895d4e83552ca7cd729d5c3f2e432f70a139f64de563ed.
For arbitrary m the following paper-level proof gives the same result.

The column functions extend to odd functions of u on U. For every
odd multiplicative character chi of U, take its primitive inducing
character chi_f of conductor f|m (f>=3). The centred function
u -> 2*[u(m/f)]_m-m equals (m/f)(2*[u]_f-f).
Its chi-Fourier coefficient is a nonzero constant times
sum_{v in U_f} v conjugate(chi_f(v)), using surjectivity
U_m->U_f. The latter is the generalized first Bernoulli sum,
nonzero for primitive odd characters by the functional equation
and nonvanishing at 1 of the corresponding nonprincipal Dirichlet
L-function. This uses a classical analytic theorem openly; it is
not an elementary or kernel-formalized nonvanishing proof.
Multiplying the residue m/f by arbitrary units translates the
column function; these translates are columns up to sign.
Thus every odd character occurs in the complex column span,
and the span is translation invariant, so it is the full odd
function space. Rank over C equals rank over Q for the integer
matrix. Consequently

    rank A = phi(m)/2,
    dim_Q ker A = floor((m-1)/2) - phi(m)/2.

In particular prime m forces d=0, hence complementary pairs in
all even dimensions (classical Ran/Shioda result). Composite m
has an exact arithmetic defect to address. At 25 nullity=2,
49 nullity=3: a positive defect does NOT imply existence of a
length-six indecomposable, and does not imply a nonalgebraic class.
At 114 nullity=38. This offers a concrete dimension-independent
kernel for the collaborator's centred residue/involution idea.
The integral kernel in each sign orthant intersected with the
nonnegative cone is a finitely generated monoid (Gordan lemma);
the even-length constraint for m even can be encoded by an
additional nonnegative midpoint variable and congruence.
Therefore each fixed modulus admits a finite exact generation
problem, but no uniform finite bound on degrees or certificate
length is proved. Rational lattice span, integer lattice and
nonzero geometric realization remain different tests.

FermatUniformRealization.lean formalizes a useful separation lemma:
invariance kills odd observations, and the converse requires the
explicit hypothesis that the odd tests separate the odd subspace.
It also proves nonzero transfer from a trace identity and projector
compatibility, and rules out an observer vanishing on algebraic
classes when an actual cycle is supplied. These are generic
interfaces to be instantiated by concrete correspondences, not
an assumed geometric model.

## Collaborator tensor repository audit

https://github.com/kimihiro64/hodge-tensor/tree/69f363c780fe3de83cf00b0051412dc6fd4a3c03
Fetched pinned source archive on production-4 (no execution).
545 Lean files; textual scan for declarations of axiom/opaque
and tokens sorry/admit/sorryAx produced six matches.
Four admit matches were ordinary documentation prose:
HodgeBridge/BettiContraction.lean:332,
HodgeBridge/ContractionSpecialization.lean:125,
HodgeBridge/TransitionSelection.lean:76,
HodgeBridge/TubeBoundary.lean:120.
Two actual explicit placeholders:
Challenge.lean:18, LegendreTensor.rationalHodge : HodgeConjecture;
Challenge.lean:22, LegendreTensor.research_placeholder : True.
Solution.lean supplies only the separate True example. Thus the
general conjecture is not solved by a passing comparator.
This is a lexical source scan, not an exhaustive transitive
kernel-axiom or dependency audit. No imported code was built or
vendored. CycleObserver.lean, PeriodRecovery.lean,
AdelicSpecialization.lean and GeometricReduction.lean were reviewed
at the source/declaration level, not compiled here.
The observer criterion, conditional recovery, and tensor compatibility
are potentially useful for the period/geometry interface.
None supplies the missing actual algebraic divisor or correspondence
merely from invariance or numerical agreement.
See FERMAT_114_CARRIER_GEOMETRIC_AUDIT.md for the geometric priority.

Sources: Shioda (1979), https://gdz.sub.uni-goettingen.de/download/pdf/PPN235181684_0245/PPN235181684_0245.pdf;
the classical odd Dirichlet L-value formula and nonvanishing;
https://www.cambridge.org/core/journals/experimental-results/article/notes-on-the-hodge-conjecture-for-fermat-varieties/214625A5A650A760059F9C06D92A196D.
