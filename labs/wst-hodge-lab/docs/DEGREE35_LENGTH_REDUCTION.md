# Degree-35 length reduction — six-word certificate

2026-12-29. Exact encoding and verification of the degree-35
reduction reported in the sixth review, grounded in
Miranda–Movasati–Rufino–Villaflor, *Lengths of Hodge characters in
Fermat varieties* ([arXiv:2609.27301v2](https://arxiv.org/abs/2609.27301)),
Table 2 (exceptional tuple `xi_35 = (1,2,16,17,21,22,30,31)`) and
Table 4 (lifted representative `(10,12,13,53,56,66)` at degree 70),
both read from the preprint and matched verbatim.

## Certificate (all coefficients +1)

With `A = 2*gamma35 = (2,4,32,34,42,44,60,62)`,
`B = (10,12,13,53,56,66)`, Aoki standard words
`W1=(17,52,36,35)`, `W2=(22,57,26,35)` (prime type 2),
`W3=(2,16,30,44,58,60)`, `W4=(4,18,32,46,60,50)`,
`W5=(6,20,34,48,62,40)` (distribution `W_{5,14,2/4/6}`),
`W6=(4,14,24,34,44,54,64,42)` (distribution `W_{7,10,4}`), and
`D` the sixteen complementary pairs `(x, 70-x)` including `(35,35)`:

```text
B + W1 + ... + W6  =  A + D        (multisets, 40 = 40)
```

Verified exactly in `src/degree35_length_reduction.py`
(5 tests in `src/test_degree35_length_reduction.py`, including a
tampered-certificate rejection): multiset equality, all pairs
complementary, every `Wi` classified as a standard word with
parameters, and the Hodge residue condition for all eight
characters at all 24 units mod 70 (192 comparisons; residue sums
210/280/140 by length). Lean encoding in the staged Fermat file:
`degree35_reduction_multiset` (`List.Perm` by `decide`),
`degree35_reduction_{A,B,W1..W6}_isHodgeChar` (W3–W6 as corollaries
of `distributionWord_isHodgeChar`; A, B, W1, W2 by finite unit
check). Full file: 38 axiom reports, Lean 4.35.0.

This is positive concatenation with certified complementary-pair
cancellation. It is **not** the inadmissible doubled-profile
inference: no step claims a doubled word is twice a class.

## Geometric dependency ledger (audit)

The geometric conclusion `gamma35` algebraic follows from the
identity only through cited theorems; none is reproved here:

| Step | Dependency | Circularity audit |
| --- | --- | --- |
| `B` algebraic (Kang route) **[superseded]** | Kang 2016, Cor. 3.2 via Thm 3.1 and eq. (3.3), invoking Kang 2015 Prop. 2.2(iv) | Seventh-checkpoint full-proof audit: **DISPUTED_PROOF_STEP_NOT_ACCEPTED**. The 2015 proof of Prop. 2.2(iv) (p. 522) asserts a factorwise Künneth equality for the rational level filtration that is false in general (elliptic-curve tensor counterexample; level cancels in tensor products). Kang's statements are not thereby disproved, but the chain is not accepted here as a certified geometric input at arbitrary degree. See [KANG_TENSOR_FILTRATION_AUDIT.md](KANG_TENSOR_FILTRATION_AUDIT.md). Superseded by the next row. |
| `B` algebraic (current route) | Galois conjugate `B × 37 = (1,20,24,42,61,62)` + degree-70 weighted toric quotient, [FERMAT_FRONTIER_GEOMETRIC_RESCUES.md](FERMAT_FRONTIER_GEOMETRIC_RESCUES.md) §2 | Orbit verified in Python and Lean (`degree70_B_galois_orbit_rescue_seed`). Audits in [DEGREE70_WEIGHTED_QUOTIENT_AUDIT.md](DEGREE70_WEIGHTED_QUOTIENT_AUDIT.md): all finite carrier inputs machine-verified; `Z` is NOT quasismooth but **is normal** (eighth checkpoint: cone singular codimension 3, coarse `dim Sing(Y) <= 1`, different vanishes, `K_Y = O_Y(-1)`, `K_Y.C = -90 k^3` on movable CI curves), so uniruledness runs through BDPP/Miyaoka–Mori + Conte–Murre with the Bertini curve choice, all cited. Status: paper-proof with audited carrier inputs. |
| `Wi` algebraic | W1, W2: Lefschetz (1,1) on the Fermat surface (`B^2_70 = C^2_70`). W3–W6: MMRV Def. 3.7 standard characters + Prop. 3.7 (Aoki–Shioda cycles) | Per-word machine audit (eighth checkpoint, corrected at ninth): W2 fails Def. 3.7 (`i=22`, `2 | i`) and W1 keeps conductor 70 (`ell=1`, no degree reduction); both length-4 words route through Lefschetz. W3–W6 meet Def. 3.7 and the Prop. 3.7 gcd lift condition (`ell=2`, unit `j` at degree 35). Nonzero projections: Aok87/VL22 computations cited; degree-25 instance replayed here. No dependence on `gamma35`. |
| `D` algebraic | Ran–Shioda linear cycles (MMRV Prop. 3.6) | Classical, explicit. |
| Cancellation of `D` | Rule `WST-JOIN-DEL-1`: join/deletion for algebraic tuples | **Ninth checkpoint: original proof flawed as printed.** MMRV Prop. 3.5 divides by `deg(Z cap Z)` for a pure-character `Z`, zero unless `alpha^2 = 1` — false for the `D` tuple and 15/16 pairs here (machine-checked). Statement not disproved. Repairs: dual denominator `Q(Z, Z^vee) != 0`, or blowup reconstruction `RJ = -70 id` (scalar computation `m - m - m` audited; five open substeps itemized). Status: `REPAIR_PROPOSED_NOT_FULLY_AUDITED`; verifier rejects zero-denominator methods. See [CANCELLATION_REPAIR_AUDIT.md](CANCELLATION_REPAIR_AUDIT.md). |
| Descent `A` (deg 70) to `gamma35` | Finite squaring map `f: X_70^6 -> X_35^6`, `gamma = (1/128) f_* f^* gamma` | Closed at paper-proof level (eighth checkpoint): degree 128, character doubling, rational-orbit bijection machine-verified; pushforward cited (Fulton; MMRV Prop. 3.2(18)). |
| Exceptional generation | Aoki 1983; preprint Thm 4.4 (degrees <65 except 44, 51, 52) | Preprint claim; Tables 2/4 spot-verified here for `q=35` (and representatives read for 44/51/52 targets). |

## Frontier update

Per the preprint (Theorem 4.4), Fermat Hodge in all dimensions is
claimed for degrees `< 65` except **44, 51, 52**; the smallest open
variety is the degree-44 sixfold, and sixfold Hodge in general is
reduced there to `xi_44, xi_51, xi_52, xi_68`. Lifted targets:
35→70 (len 6, done above), 39→78 (3), 55→110 (5), 57→114 (6)
settled by the same method in the preprint; 44→132 (7), 51→102 (7),
52→156 (7) remain above the fourfold threshold 6. Degree 35 is
therefore classified in this lab as a literature-backed geometric
reconstruction task, not an open case to search blindly. Next:
parameterized positive length-reduction optimizer (the verifier
here is its output format), then exceptional degrees 44/51/52.

## Eighth checkpoint: descent closed, per-word audit, cancellation rule

**Finite-map descent (Priority D, closed at paper-proof level).**
The coordinate-squaring map `f: X_70^6 -> X_35^6`,
`[x_i] -> [x_i^2]` on `P^7`, restricts to the Fermat sixfolds,
is finite of generic degree `2^7 = 128` (2^8 sign choices modulo
the diagonal sign; enumerated), and doubles characters by
equivariance, so `f^* V(gamma35) = V(A)`. Doubling bijects the
rational Galois orbits (both of size 24, machine-checked).
Since `f_* f^* = 128` on rational Chow/cohomology for a finite
surjective morphism (Fulton; MMRV Prop. 3.2(18) is the same
statement for lifts via this covering map),
`gamma35 = (1/128) f_* f^* gamma35` over Q: algebraicity of the
full rational orbit of `A` implies algebraicity of `gamma35`.
Machine inputs are in `finite_map_descent()`; the pushforward
theorem is cited, not formalized.

**Per-word standard audit (Priority B).** Against MMRV
Def. 3.7 (p-standard `s_{p,i}`, needs `k >= 3`, `p ∤ i`, and the
`S^n_d` case list) and Prop. 3.7's lift reduction
(`gcd(i,d) = gcd(i,k)`), machine-checked in
`standard_word_audit()`: W1 (p=2, i=17), W3–W5 (p=5, i=2,4,6),
W6 (p=7, i=4) all qualify, each reducing to a unit `j mod 35`.
**W2 does not**: its `i = 22` is divisible by 2 and also fails
the gcd lift condition, so citing it as Aoki standard was
wrong; its correct route is Lefschetz (1,1) on the Fermat
surface (`B^2_70 = C^2_70`, MMRV Remark 3.9), as a length-4
Hodge character. Nonzero character projections for the
qualifying words are the Aoki–Shioda cycle-class computations
(Aok87; VL22 Thm 1.1 as cited by MMRV Prop. 3.7); only the
degree-25 instance is independently replayed in this lab.
Fields of definition are the explicit Def. 3.8 complete
intersections over cyclotomic/Kummer fields; per-word
coefficient extraction beyond degree 25 remains open.

**Cancellation rule (Priority C).** Recorded as reusable rule
`WST-JOIN-DEL-1` in the certificate: if `alpha` is algebraic
then `alpha'` is algebraic iff `alpha * alpha'` is (MMRV
Prop. 3.5(ii), extended to all tuples by Prop. 3.8; geometric
inputs DFVL23 Thm 1.2 join formula, Shioda Thm II inductive
structure, MMRV Cor. 3.1; linear pairs by Prop. 3.6). Admission
conditions: each factor certified separately, exact positive
multiset identity, and never lattice division of a doubled
profile. The proof chain is cited, not Lean-formalized.

With the eighth-checkpoint normality strengthening of the
degree-70 carrier, every degree-35 ledger row is now either
machine-verified or a named cited theorem with an exact
reference; the remaining non-formalized geometric inputs are
the Aoki projections and the join/deletion proof. `gamma35`
algebraicity is therefore paper-proof conditional on those
cited inputs — still not a machine-verified geometric theorem
and not a universal Hodge claim.

**Ninth-checkpoint downgrade:** the join/deletion row above is
no longer accepted even at that level as printed — its proof
divides by a vanishing self-pairing on this certificate's
factors. Until the dual-denominator or blowup `RJ = -70 id`
repair completes its itemized substeps
([CANCELLATION_REPAIR_AUDIT.md](CANCELLATION_REPAIR_AUDIT.md)),
the honest degree-35 status is: arithmetic certificate exact,
carrier and descent at paper-proof level, cancellation with a
proposed and calculation-audited but not yet admitted repair.
