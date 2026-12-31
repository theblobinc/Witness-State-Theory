# Q10 — Product/join image profiles at degree 114 paired against z_λ: clean miss

Work_id: `fermat114-seed-search-20261230` (queue item Q10 of
`docs/BACKEND-WORK-QUEUE-20261230.md`, claimed by this lane on 2026-12-30
after the seed search returned clean misses on the split-plane family).
Date: 2026-12-30. Status: COMPLETE — clean miss in every family tested.

## 0. The test

The bridge construction (`docs/FERMAT-114-BRIDGE-CONSTRUCTION-20261230.md`)
showed that the signed-profile functional λ is not in the rational span of
the pairing functionals induced by the algebraic families the tree carries
at degree 114, and certified the obstruction by one explicit vector:
z_λ = (1/9)·n ∈ K, where K is the 38-dimensional sextuple span, n is the
56-entry integer vector printed in §3 of that document, λ(z_λ) = 40/9, and
z_λ is orthogonal to the 37-dimensional quadruple span Q4. Any family of
algebraic classes whose profiles contain a vector z′ with z′·z_λ ≠ 0 closes
the span question. Queue item Q10 directed the next test at the product and
join image families: compute each candidate's signed profile and pair it
against z_λ exactly. A single nonzero pairing, jointly with the Pham result
(the Betti-real target is γλ, with γ = ζ₁₁₄³⁸ − ζ₁₁₄⁷⁶ and γ² = −3), would
have closed bridge step 1 in γλ form.

The computation ran in exact integer arithmetic (the pairing of a profile p
against z_λ is the integer (p·n)/9), with the standard-library `fractions`
module used for the headline rational values, on prod3 and on vm1
independently; the two nodes' outputs are byte-identical (receipts in §5).
No part of the computation ran on prod4.

## 1. Verification of z_λ and the pairing identity

The vector was verified before any family was tested. The 56 fraction
strings recorded in `witnesses/fermat114-bridge-construction-20261230.json`
agree entry by entry with the integer vector n printed in the bridge
document, divided by 9. The defining values reproduce exactly: λ·n = 40 and
n·n = 360, which is to say λ(z_λ) = 40/9 and z_λ·z_λ = 40/9, and z_λ is
orthogonal to all 146 quadruple first-difference generator profiles.

One identity governs everything below, and it was verified on the complete
census rather than assumed: for every one of the 43,677 distinct (2,2)
character multisets at degree 114, the pairing of its signed profile
against z_λ equals its λ value exactly (p·n = 9·λ(p); zero failures in
43,677). This is the expected consequence of the definitions — both
functionals vanish on Q4 and agree on z_λ, and the annihilator of Q4 in K*
is one-dimensional — but the point of recording it is that the z_λ test and
the seed search's λ test are the same test on profile space, so the family
verdicts below are stated in both currencies. The positive control confirms
the test has power: the 108 exceptional profiles pair against z_λ to +2
(54 profiles) and −2 (54 profiles), exactly their λ values.

## 2. Family A — block product images and direct joins: clean miss

A character in the support of a cycle pushed forward from a product of
lower-dimensional Fermat varieties along a block-diagonal map, or of a
direct join of block cycles, has a proper nonempty sub-multiset of residues
summing to 114 or 228. There are 40,941 such decomposable sextuples in the
complete census, and every one of the 40,941 was paired against z_λ
individually: all 40,941 pairings are zero. The verdict is coefficient-free
over the complete set of possible supports: no product or direct-join image
at degree 114, with any coefficients, contains a profile with z′·z_λ ≠ 0.

## 3. Family B — joins with (57, 57) cancellation: clean miss

The tree's second join form joins two (2,2) quadruple words and cancels a
(57, 57) pair. The complete quadruple census has 1,799 distinct quadruple
words; every one of their profiles pairs to zero against z_λ (as it must,
since quadruple profiles lie in Q4 and z_λ ⊥ Q4 — verified here directly,
profile by profile). All 104,139 quadruple-word pairs whose union contains
at least two entries equal to 57 were then formed and cancelled, giving
42,345 distinct join-with-cancellation sextuples (all of them members of
the 43,677 census, as they must be), and every one of the 42,345 pairings
against z_λ is zero.

## 4. The remaining named families under the same pairing

Three further families were paired against z_λ in the same run, for the
record. The mixed complete-intersection support of the seed search's
family 2 (1,596 distinct sextuples) gives zero pairings throughout. The
power-map images give zero pairings at every degree: 4,582 induced
characters from degree 57, 2,194 from degree 38, 165 from degree 19, 18
from degree 6, and 1 each from degrees 3 and 2. And the split-plane classes
named as candidate 1 in §5 of the bridge document are closed by the same
computation that closed them in the seed search: every one of the 32,509
support profiles per coordinate pairing is the zero vector itself
(re-verified in this run), so the class profile of every one of the
22,223,160 presented planes is zero under any choice of coefficients, and
its pairing against z_λ is zero. Of the three candidates the bridge
document named for the missing pairing, the split planes are therefore
decided negatively at profile level; the carrier-certificate classes and
the Pham-marking classes are the parallel lanes' material and are not
tested here.

## 5. Verdict and receipts

Verdict: CLEAN MISS. No product image, direct join image, or
join-with-cancellation image at degree 114 has a signed profile pairing
nonzero against z_λ, so bridge step 1 is not closed by these families, in
λ form or (jointly with the Pham result) in γλ form. Combined with the
census identity of §1, the conclusion is the z_λ restatement of the seed
search's conclusion: the only profiles at degree 114 pairing nonzero
against z_λ are the 108 exceptional profiles themselves, so the missing
pairing, if it exists at all, must come from a construction whose profiles
reach the exceptional characters directly — the carrier and Pham routes
named in the bridge document, or new geometry. Nothing here discharges
leaf 92, R3.H2, or the bridge obligation; step 1 remains open on the
carrier/Pham side.

Receipts. Script: `src/fermat114_q10_zlambda_test.py`, sha256
`001fe38a33259836f0e7864805e26298f5ce8996b3c9b5f6b128cfbea6795c95`.
Results witness: `witnesses/fermat114-q10-zlambda-test-20261230.json`,
sha256 `b5f64fb06b78cc6cc2acfec5c3c896c7bdfad57405c3336ed69fe07faf09b6fb`,
computed independently on prod3 and on vm1 with byte-identical outputs;
run copies are retained on the recurrence share in
`fermat114-seed-search-20261230/`. Inputs: `witnesses/fermat114-rank38-37.json`
(sha256 `000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e`) and
`witnesses/fermat114-bridge-construction-20261230.json` (sha256
`783d01b71735123a01e636571fa5b8fea32db39139a77f99bc5f7e73aa3ae139`).
