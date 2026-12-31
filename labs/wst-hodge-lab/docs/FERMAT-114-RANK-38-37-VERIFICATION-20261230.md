# Degree 114 — exact rank 38 versus 37 and exceptional beta orbits

**Verdict: independently reproduced at the signed residue-profile level.**
Not a claim that the entire Hodge cohomology has rank 38 or that a geometric cycle has been constructed.

For m=114 let a run over 1..56, and u run over the 18 units below 57. Define S[u,a]=2(ua mod 114)-114 and p(w)[a]=#(a in w)-#(114-a in w). The omitted midpoint residue 57 contributes zero. Unit equations occur in opposite pairs, so a word of length 2k has age k at every unit iff its profile lies in ker S (with all entries nonzero). Exact rank(S)=18 from its 18x18 minor, determinant -875436994937929381035253426973210245595136. Thus dim_Q ker S=56-18=38.

Enumerate all 1799 sorted Hodge quadruples by matching full-unit profiles of pairs (first-difference generators: 146 nonzero profiles). Matching is exhaustive because a Hodge word can be split into two halves, complementing the second half gives identical residue sums at all units. For every quadruple an explicit integer functional lambda vanishes. A 37x37 minor of the generator matrix has determinant 2. The functional is nonzero on a Hodge sextuple in ker S, so the quadruple span equals ker S intersect ker lambda, rank exactly 37. Aoki d=4 and d=5 standard sextuples are absent because 4 and 5 do not divide 114; lower-degree lifts of those families are likewise absent. This is the standard length-4/6 baseline, not the span of distribution words of arbitrary length or all geometric algebraic cycles.

Adjoin beta1; the exact 38x38 minor is 2, hence the sextuple profile span equals ker S. The 2766 nonzero first-difference sextuple profiles are generated via matching triple signatures. An exhaustive scan of all pairs of matching triples detects exactly 108 sorted sextuples with nonzero lambda, partitioned into the following three orbits under uniform multiplication by units and sorting:
- beta1=(1,7,78,79,86,91)
- beta2=(1,13,43,72,103,110)
- beta3=(1,13,43,80,102,103)

Each orbit has size 36, all primitive, and the chosen representative has lambda(p(beta))=2. Hence the three representatives are equal in the one-dimensional rational profile quotient (not asserted equal as actual cohomology classes or cycle classes). All 36 unit residue sums for each representative equal 342. The JSON carries the full matrices, ordered generator words, exact minors, separator and all orbit members.

## Reproduction

On the lab's permitted compute carrier:
    python3 src/fermat114_rank38_37.py --json-out witnesses/fermat114-rank38-37.json
    python3 src/verify_fermat114_rank38_37.py witnesses/fermat114-rank38-37.json

Actual run in ChatGPT local workspace: SymPy 1.14.0 generator and independent Python-stdlib verifier using tuple signatures and Bareiss minors, both PASS. No cluster compute or Lean qualification claimed. JSON SHA256 000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e.

The attached HodgeDivisorExtraction.lean and Fermat114WeightOneSplit algebraic interface can use this arithmetic evidence, but must separately instantiate a Hodge-compatible lift, an actual divisor and an algebraic correspondence with nonzero target projection. Neither the one-dimensional signed profile quotient nor the 36-dimensional CM carrier is a proof of those geometric premises. Do not promote any OMA frontier leaf based on this result.

SPDX-License-Identifier: MIT
