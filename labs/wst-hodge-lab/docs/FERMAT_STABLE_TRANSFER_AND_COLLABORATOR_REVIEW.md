# Fermat stable transfers, collaborator replay and balanced degree sequence

2026-12-28. Classical cited proof route and exact finite computation,
not new integral saturation or Lean qualification. No priority claim.
The collaborator's archive remains separate from the lab's original
source; we publish our independent checker and mathematical derivation,
not their entire overlay.

## 1. Collaborator review and attribution

Input: HodgeFrontierAoki_LeanPython_Bundle.zip supplied by the user.
SHA-256 9b34268155f2de997ae6e2782411e82e74775fdf579684a02758ee8ecc9d11cb.
The Python scanner and three tests ran locally, all passed. All 33
shipped degree rows (3–35) replay exactly excluding elapsed seconds.
Our independent sorted enumeration agrees with every supplied
Hodge-character multiset count. All nine arithmetic assertions in
the degree-33 lift replay independently in our new engine.
The Lean file imports the collaborator's particular rationalhodge
snapshot; it was not compiled in this run. Its certificate constructors
and conditional geometry interface must not be counted as geometry or
qualified Lean declarations. No upstream source was edited.

The bundle attributes its level-66 construction to R. Jumagulov's
preprint arXiv:2608.18134. The abstract claims odd degrees through
199, including a level-66 route for the exceptional degree-33 block.
We have not verified the complete preprint or its 199-degree claim.
We instead use Shioda's published geometric theorem and independently
checked explicit stable transfer witnesses, including an alternate
level-66 decomposition.

## 2. Geometric justification of the two-pair transfer

Write W_m(a) for the one-dimensional primitive character eigenspace on
the Fermat variety of dimension len(a)-2. Let "algebraic" mean that
the line lies in the complexification of the rational subspace spanned
by actual algebraic cycle classes. Coordinate permutations and
diagonal phase projectors preserve this subspace. Once every Galois
conjugate line is included, descent inside a rational cohomology space
follows by faithful scalar extension.

Suppose a and S are grade-3 Hodge words, Q a grade-2 word, and
delta=(x,m-x,y,m-y) another grade-2 word; all entries are nonzero.
Suppose the multiset identity

    a + delta = S + Q

holds, and W_m(S) is algebraic. Lefschetz (1,1) gives algebraicity of
Q and delta (Fermat surfaces). Shioda [1], Theorem II(c2), (2.6),(2.7)
and (2.14), with r=5,s=3, sends the tensor W_m(S)⊗W_m(Q)
to W_m(S+Q) by join in the Fermat eightfold. Permute to a+delta.
Apply the reverse implication of the same theorem II(c2) for the
different splitting: W_m(a)⊗W_m(delta) is then algebraic on the
product of the Fermat fourfold and surface. This step is an actual
published geometric equivalence, not an assertion that a list rewrite
is a cycle map.

Choose nonzero v in W_m(delta) and an algebraic dual class v' on the
surface with integral over the surface of vv' nonzero. Such v' exists
by the nondegenerate primitive polarization and Lefschetz (1,1)
(equivalently pair with the conjugate eigenspace). Cup with its pullback
and push along projection to the fourfold contracts the tensor to a
nonzero multiple of its first factor. These operations preserve
algebraic classes, also after extension of scalars. Hence W_m(a)
is algebraic. All operations are rational after collecting the
Galois orbit. This proves the geometric soundness of an edge; a finite
chain of such edges is justified backwards from a certified terminal
word. This is not an integral cycle cancellation theorem.

Terminal cases: complementary pair, two surface factors, or the
curve-product construction are justified in the preceding lab note.
We also use Aoki [2], Theorem 2-1, for the p=5 standard word
(i,i+d,i+2d,i+3d,i+4d,-5i) modulo m=5d, d>2, gcd(i,d)=1.
For the noncoprime case actually used, the word is a power-pullback
from a lower admissible standard word and is checked exactly. We
do not assume the collaborator's even d=4 constructor for geometry.

For a degree lift m -> km, the coordinate power map
F_{km}^4 -> F_m^4 is a finite morphism of degree k^5: over a point
with all coordinates nonzero, normalize the final coordinate and
choose k-th roots for the other five coordinates. The target equation
holds exactly. Pullback takes a character word to k*a, is injective
since push-pull equals k^5 id, and the corresponding primitive lines
are both one-dimensional. No ambient component arises for these
nontrivial characters. Algebraicity upstairs descends by proper
pushforward divided by k^5 in rational coefficients.

## 3. Alternate degree-33 elementary witness

w=(1,4,16,22,25,31); a=2w=(2,8,32,44,50,62) at m=66.
Our independent search finds
 Q=(2,32,33,65),
 S=(1,8,33,44,50,62),
 delta=(33,33,65,1).
The grade conditions and a+delta=S+Q hold. S splits into surface
words (1,44,50,37) and (8,33,62,29); the appended entries
37+29=66. Thus this supplies an independent stable transfer of a
from explicit surface classes by the published geometric theorem.
Pushdown has degree 32. Our earlier degree-raising exclusion applied
only to the three original direct tests, and remains true for those
tests; it does not exclude adding new complementary pairs at the
higher degree. This is precisely the additional step in the
collaborator's approach.

## 4. Full bounded sweep and independent witness replay

Exact sorted-word census for every m=3,...,60, previously described
in FERMAT_RATIONAL_DESCENT_AND_DELSARTE_INVARIANTS. For each residual
Galois-plus-permutation orbit, look for a two-pair edge at levels
m,2m,3m to a terminal construction. If absent, BFS of same-level
stable edges (max depth 4, node cap 1000; retain actual labelled
intermediate words, quotient only the visited set). A permutation
and Galois conjugation transports a witness to every orbit member.
Each edge is exhaustive over two selected target entries and the
one free auxiliary residue: the other is forced by grade sum 2m.

Results:
- 58/58 tested degrees have zero residual under these sufficient
  classical criteria; sum of primitive rational dimensions 81,971,729
  across these distinct varieties (not a dimension of one variety).
- 568,800 labelled characters outside the original three constructions,
  68 Galois-permutation orbits, all with explicit rescue witnesses.
- A one-edge/terminal search initially left 53,280 directions:
  14,400 at degree 50 and 38,880 at degree 54.
- Four same-level graph paths resolve all four outstanding orbits.
  The longest path is three stable edges. Only a factor-two level lift
  is used among all saved witnesses.
- Independent literal verifier checks all 68 rescued orbit records,
  66 stable edges, unit grade conditions, exact multiset identities,
  terminal split/standard witnesses and scale maps. Complete sweep
  was regenerated byte-identically. Six local regression tests pass.

These are finite classical proof instances conditional on accepting
the cited published comparison theorems. No claim of novelty for any
degree is made without a separate literature/priority audit; the
collaborator's overlap with published and preprint work is explicit.
No integral Hodge, arbitrary-degree or general Hodge claim follows.
No Lean qualification added. Sextic full formal geometry remains separate.

## 5. The user's balanced square/consecutive-product sequence

The supplied sequence 1,2,4,6,9,12,16,20,... is
a_n=floor((n+1)^2/4), n>=1. Equivalently its terms alternate k^2,
k(k+1), for k>=1. Consecutive gaps are k from k^2 to k(k+1),
then k+1 to (k+1)^2. For r+s=N the product r*s is maximal
when |r-s|<=1 and equals floor(N^2/4). This counts cross-pairs
in a balanced bipartition (e.g. possible cross-block positions
in a two-factor search), not algebraic classes.

There is an exact, non-numerological match with our chain Delsarte
construction. For target degree d the exponent A has leading
two-by-two block [[d-1,1],[0,d]], remaining diagonal entries d.
Its inverse has entry -1/(d(d-1)); because consecutive integers
are coprime, the least common denominator is m=d(d-1). Thus
the covering Fermat degrees for chain targets d=3,...,10 are
6,12,20,30,42,56,72,90: precisely consecutive-product terms
of the user's sequence. This may organize the next transfer
sweep and finite-field choices. For a split prime p, one needs
m | (p-1), and if p=m+1 happens to be prime it is the smallest
such prime. In particular 43-1=42=6*7 and 73-1=72=8*9,
matching legible equations in the supplied sketch. This does not
imply m+1 is always prime (e.g. 20+1=21).
The even sequence 2,4,6,... also counts added slots when adjoining
one, two, three,... vanishing pairs; our stable edge adds four
slots, and grade increases by two. Those counts organize a
certificate search but do not prove its geometric soundness.
The sketch's other handwritten labels are not precise enough to
assign a further mathematical claim.

## Reproduce

From the lab root:
```
PYTHONPATH=src python3 -m unittest discover -s tests -p test_fermat_stable_rescue.py
python3 src/fermat_stable_rescue.py --all-3-60 > regenerated.json
python3 src/verify_fermat_stable_rescue.py regenerated.json
```

References:
[1] Shioda 1979, Math Ann 245 175–184, Theorem I and II(c2),
https://gdz.sub.uni-goettingen.de/download/pdf/PPN235181684_0245/PPN235181684_0245.pdf
[2] Aoki 1987, On some new algebraic cycles on Fermat varieties,
Theorem 2-1, https://www.jstage.jst.go.jp/article/jmath1948/39/3/39_3_385/_pdf
[3] Jumagulov (preprint; abstract consulted), https://arxiv.org/abs/2608.18134
[4] da Silva Jr., 2021, https://doi.org/10.1017/exp.2021.14
