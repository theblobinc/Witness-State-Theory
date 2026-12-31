# Fermat-114 seed-cycle search: three classical families, all clean misses

Work_id: `fermat114-seed-search-20261230`. Date: 2026-12-30. Status: COMPLETE.
This is step 2 of the two remaining steps for the fixed Fermat-114 case (see
`R3-LEAF92-GEOMETRIC-OBLIGATION-20261230.md`): step 1, the identification of
the profile functional λ with a classical rational diagonal class, is the
bridge obligation of `FERMAT-114-BRIDGE-OBLIGATION-SPEC-20261230.md` and is
not touched here; this document reports the search for an explicit algebraic
cycle whose signed profile is detected by λ.

## 0. What a detection would have meant

The witness `witnesses/fermat114-rank38-37.json` (sha256
`000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e`) records 108
exceptional (2,2) character sextuples at degree 114 in three Galois orbits of
36, a sextuple profile span of rank 38, a quadruple profile span of rank 37,
and the quotient functional λ, which vanishes on every quadruple generator
profile and takes the value +2 on each orbit representative (and ±2 on the
108 members). By the cyclic-seed reduction
(`FERMAT-114-DUO-PROJECTION-CYCLIC-SEED-20261230.md`), one algebraic cycle
whose class has a nonzero component in one of the three exceptional summands
spans that summand under the diagonal symmetry group, so at most three seed
detections — possibly one — would realise the exceptional classes. Because
the profile quotient is one-dimensional, a seed detection at profile level is
exactly a cycle whose character support carries a sextuple with λ ≠ 0; the
search below is filtered to that single direction. A profile-level detection
would still have required the bridge-spec acceptance checks (including C7,
which excludes divisor-supported cycles as detectors) before promotion; in
the event, there is no detection to promote.

Method: for each family, every candidate's character support was enumerated
completely (not sampled), and λ was evaluated exactly on every support
character, in exact integer arithmetic, using the additive per-residue
weights g with g(a) = λ-coordinate a for a < 57, g(57) = 0, and
g(a) = −λ-coordinate (114 − a) for a > 57, so that λ·p(w) = Σ g(aᵢ) over the
entries of any word w. The enumeration of (2,2) characters at any degree uses
the triple key-group construction of `src/fermat114_rank38_37.py`: a sextuple
is (2,2) if and only if it splits as a triple together with the complementary
triple of a second triple in the same Stickelberger key group, and every
(2,2) sextuple arises this way from each of its 3+3 splits, so the
enumeration is complete by construction and is additionally verified by
direct Hodge balance checks as reported below. All computations ran on the
fleet nodes prod3 and vm1 (never prod4) and the two nodes' outputs agree
byte for byte (receipts in §7).

## 1. Controls

Every control passed. λ vanishes on all 146 quadruple first-difference
generator profiles, checked both as a dot product against the recorded
profiles and as a word sum Σ g, which also verifies the additivity identity
on the generators. All 108 exceptional members are (2,2) by the direct
balance test; λ takes the value +2 on 54 members and −2 on 54 members; on
each of the three orbit representatives the computed signed profile equals
the recorded profile and λ equals the recorded value +2. The arithmetic
behind the witness's recorded standard-sextuple counts was re-verified:
114 = 2·3·19, so 4 does not divide 114 and 5 does not divide 114.

## 2. The complete census at degree 114

The search's second script enumerated every (2,2) character multiset at
degree 114: 246,905 triples in 196,951 key groups, 824,213 split pairs, and
43,677 distinct sextuple multisets. Over the complete census, λ takes the
value +2 on exactly 54 sextuples, −2 on exactly 54 sextuples, and 0 on the
remaining 43,569; the 108 sextuples with λ ≠ 0 are exactly the 108
exceptional members of the witness, with matching values. At profile level,
therefore, the exceptional direction is carried by those 108 characters and
by no others: any seed cycle, in any family whatsoever, must have one of the
108 characters in its support with a nonvanishing coefficient. Each family
verdict below is accordingly coefficient-free wherever stated: the family's
entire possible support was shown λ-flat, so no choice of coefficients
within the family can produce a detection.

## 3. Family 1 — linear spaces by coordinate pairing: clean miss

The family consists of the planes presented by the fifteen coordinate
pairings of six coordinates, with, for each pairing, one scaling parameter
per pair ranging over the 114 roots of −1: 114³ = 1,481,544 scalings per
pairing and 22,223,160 presented planes in total (a plane with extra
symmetry may be presented more than once; every presentation is covered by
the verdict). The character support of such a plane for its pairing is the
set of sextuples whose entries pair to 114 within each coordinate pair: the
plane's diagonal stabiliser is nontrivial exactly on those characters, and
the in-tree base-case computation
(`FERMAT_GEOMETRY_REALIZATION_BASE_CASES.md`, constructor vp) records a
nonzero class pairing for them, so the support is exactly that set. Per
pairing the support has 113³ = 1,442,897 ordered characters and 32,509
multisets (the 57 pair types are the 56 complementary pairs {r, 114 − r} and
the self-pair {57, 57}, taken three at a time with repetition). All 32,509
support multisets were computed: every one is a (2,2) character, every one
has signed profile identically zero — the multiset is symmetric under
r ↦ 114 − r, so the positive and negative parts of the profile cancel entry
by entry — and therefore every one has λ = 0. No exceptional member is
pair-symmetric (0 of 108). Verdict: clean miss, coefficient-free, because
the profiles vanish identically rather than merely pairing to zero. This is
the profile-level shadow of the familiar fact that these linear cycles are
decomposable classes: they never touch the primitive exceptional direction.

## 4. Family 2 — Aoki–Shioda type at degree 114: clean miss

Two parts. First, the standard Aoki parameters recorded in the witness
contribute nothing at this degree: the Aoki families indexed by 4 and by 5
require 4 | 114 and 5 | 114 respectively, both false, and the recorded
counts are aoki_d4 = 0 and aoki_d5 = 0, with the divisibility re-verified
above. Second, the in-tree degree-114 mixed complete-intersection family of
`FERMAT_114_MIXED_BINOMIAL_OBSTRUCTION.md` — the explicit scheme
x0² = t·x1·x2, x3² = t·x4·x5, (x1⁵⁷ − x2⁵⁷) + i·(x4⁵⁷ − x5⁵⁷) = 0 with
t⁵⁷ = −2 and i² = −1, which is the even-degree extension of the sextic
type-3 construction — has determinant support equal to the concatenations of
two three-variable blocks T(a) = (−2a, a, a + 57) mod 114 with a ∉ {0, 57}.
All 12,544 ordered support characters (1,596 distinct multisets) were
evaluated: every one is a (2,2) character, and λ = 0 on all 12,544 (the
λ histogram is {0: 12,544}); 656 of the ordered characters contain a
complementary pair, matching the in-tree count 12,544 − 11,888 exactly. The
flatness of this support is also explained structurally: every one of the
1,596 distinct support multisets is reachable by joining two (2,2)
quadruple words and cancelling a (57, 57) pair (§5c), and λ vanishes on
every quadruple word, so the joined characters are λ-flat by additivity.
Finally, the remaining classical Aoki–Shioda content is inductive: the
classical families at a composite degree are assembled from lower-degree
data by products and power maps, so their character supports lie in the
decomposable and power-map-induced classes exhausted in §5, both shown
λ-flat there; the containment is stated at exactly that scope. Verdict:
clean miss; no Aoki–Shioda-type cycle at degree 114 is a seed.

## 5. Family 3 — products, joins, and finite maps: clean miss

### 5a. Block products and direct joins

A character in the support of a cycle pushed forward from a product of
lower-dimensional Fermat varieties along a block-diagonal map, or of a
direct join of block cycles, splits into coordinate blocks whose residue
sums are separately 0 mod 114; for a sextuple this means some proper
nonempty sub-multiset sums to 114 or 228. The census gives the complete
picture: 40,941 of the 43,677 (2,2) sextuples are decomposable in this
sense, λ = 0 on all 40,941 of them, and none of the 108 exceptional members
is decomposable (0 of 108, checked over all 62 proper nonempty index
subsets of each member). Verdict for block products and direct joins: clean
miss, coefficient-free over the complete set of possible supports.

### 5b. Power maps

For each divisor e > 1 of 114, the power map from the degree-114/e Fermat
fourfold (the in-tree descent/ascent constructor:
[xᵢ] ↦ [xᵢ^e], pullback sending the α character line to the eα line) was
tested by complete enumeration downstairs. For every (2,2) sextuple a′ at
degree 114/e, the induced character e·a′ at degree 114 was evaluated
exactly, via the identity λ·p(e·word(t1, t2)) = G_e(t1) − G_e(t2) over
same-key triple pairs. Results (split pairs are (t1, t2) pairs; every
distinct downstairs sextuple and every induced upstairs character passed
the direct Hodge balance check):

| e | downstairs degree | triples | key groups | split pairs | distinct sextuples | with λ ≠ 0 |
|---|---|---|---|---|---|---|
| 2 | 57 | 30,856 | 26,464 | 83,200 | 4,582 | 0 |
| 3 | 38 | 9,139 | 5,647 | 37,651 | 2,194 | 0 |
| 6 | 19 | 1,140 | 996 | 2,436 | 165 | 0 |
| 19 | 6 | 35 | 13 | 119 | 18 | 0 |
| 38 | 3 | 4 | 4 | 4 | 1 | 0 |
| 57 | 2 | 1 | 1 | 1 | 1 | 0 |

In total 6,961 distinct downstairs sextuples and 123,411 split pairs, with
no induced character attaining λ ≠ 0. (The degree-2 row is the single
central character (57, 57, 57, 57, 57, 57), whose profile is zero.) A
second, independent obstruction agrees: every induced character e·a′ has
all entries divisible by e, so its collective gcd with 114 is at least e ≥
2, while every exceptional member is collectively primitive — no induced
character can be exceptional. Verdict for power maps: clean miss.

### 5c. Joins with cancellation

The in-tree join mechanism for surfaces joins two quadruple words and
cancels a (57, 57) pair. The complete quadruple census at degree 114 has
1,799 distinct (2,2) quadruple words (matching the model's recorded
quad_words count of 1,799), every one Hodge-verified, and λ = 0 on all
1,799 of them; since the cancelled entries contribute g(57) = 0, every
join-with-cancellation sextuple has λ = 0 by additivity. Consistently, 0 of
the 108 exceptional members is join-with-cancellation reachable, while all
1,596 distinct mixed-family support multisets of §4 are reachable this way.
Verdict for joins with cancellation: clean miss.

## 6. What this establishes, and what it does not

Established, at the level of signed character profiles and with exact
arithmetic over complete enumerations: none of the three classical families
named in the task — linear pairing planes (22,223,160 presented planes),
Aoki–Shioda-type cycles at degree 114 (the standard families empty by
divisibility, the explicit mixed complete-intersection support of 12,544
ordered characters entirely λ-flat, and the inductive Aoki–Shioda content
contained in the classes of §5), and the product, join, join-with-cancellation,
and power-map constructions (complete support-level exhaustion) — contains
a seed cycle for any of the three exceptional summands. Combined with the
census of §2, the conclusion is sharp at profile level: a seed cycle for
the Fermat-114 exceptional classes, if one exists, must be supported on the
108 exceptional characters themselves through a construction outside these
families — for example the Pham-cycle and carrier constructions under
separate examination in this lab, or genuinely new geometry.

Not established: anything about step 1 (the identification of λ with a
classical rational diagonal class η, which remains the bridge obligation);
anything about the algebraicity of the 108 classes themselves, in either
direction; and anything about cycles whose character support is not
captured by the constructions above. Leaf 92 and R3.H2 remain open, with
step 2 now narrowed to non-classical constructions.

## 7. Receipts

- Witness: `witnesses/fermat114-rank38-37.json`, sha256
  `000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e`.
- Scripts (stdlib-only, exact integer arithmetic): `src/fermat114_seed_search.py`,
  sha256 `44bab66b178d7780d7ee5bd643d9044f7cc215c8e3af674ea5b925d2b7049266`;
  `src/fermat114_seed_search2.py`, sha256
  `21d51db410b622b0b8976255f8783a8cf90717634ceca7a8ce66a0bdc0f199d3`.
- Results: `results/fermat114-seed-search-20261230-part1.json`, sha256
  `9fd7af03195c6c1cb78041e2bb7736a3b47aae2acff205ac7ab760f2b75ea9d7`;
  `results/fermat114-seed-search-20261230-part2.json`, sha256
  `17324067f186d1edb4f3e726d564c6dbf36631a5b13113ff9b8d045fc73ee068`.
  Each part was computed independently on prod3 and on vm1 from the same
  script and witness; the two nodes' output files are byte-identical (the
  sha256 values above are each node's, and they agree). Run copies are
  retained on the recurrence share in `fermat114-seed-search-20261230/`.
- No prod4 compute was used; prod4 carried file placement only. The peer's
  in-flight scroll files and the bridge spec were not edited.
