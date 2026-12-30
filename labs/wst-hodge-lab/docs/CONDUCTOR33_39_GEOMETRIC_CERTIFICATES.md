# Conductor 33/39 geometric certificates

Source: Hongmin Li, "Residual Characters of Odd-Degree Fermat
Fourfolds", rStation paper 104 v8 (sha256 `29a340e052764d...`),
Sections 2.3, 3.1–3.2. Exact replay:
`src/conductor33_39_certificates.py`.

## Degree 33

`w33=(1,4,16,22,25,31)`, `a=2w33` at degree 66. Surface tuples
`Q=(1,25,44,62)`, `beta=(2,32,33,65)`, `gamma=(8,33,41,50)` have
age 2 at all 20 units (Lefschetz (1,1) on `F^2_66`); `a` and the
contraction `S=(2,8,32,41,50,65)` have age 3. The distinguished
entries `33+33` are opposite (self-inverse) mod 66, so the
Shioda–Katsura generic-product contraction applies via
`WST-SHIODA-KATSURA-TRACE-1` at `m=66`. The identity
`a ⊔ (1,65,25,41) = Q ⊔ S` holds as multisets, the padding being
two inverse pairs. Inverse-pair cancellation is Aoki 1987
Theorem 1-4(ii) (Shioda–Ran), read directly in the J-STAGE text
(sha256 `b11299f26a5269...`): if `claim(a*delta)` for a linear
`delta`, then `claim(a)` — this lab's `WST-JOIN-DEL-1`
dependency, still repair-tracked independently. Descent is the
coordinate-squaring finite map `F^4_66 -> F^4_33` of degree
`2^5=32`. Li §3.1 notes the same identity is Jumagulov [8,
Theorem 1.4]; Favero–Kelly give an independent degree-33 proof
via cubic scrolls (see the FK frontend doc).

Lattice role: `w33` is the order-two missing class at 33 and
differs from the earlier representative `R33` by an element of
the corrected standard lattice (same quotient class).

## Degree 39 (both sextuples)

Splits `(1,16,22) ⊔ (7,34,37)` and `(1,16,22) ⊔ (14,29,35)`:
each triple sums to `0 mod 39` (curve characters), total age is
3 at every unit with each factor age in `{1,2}` (12 units each
way), so the tensor orbit on `(F^1_39)^2` is of type (1,1):
algebraic by Lefschetz (1,1), then the exceptional-term join
`J_{1,1}` (Li Lemma 2.3) concatenates. The first sextuple is the
order-two missing class at 39; the second has detector
`lambda=0` (Li §5) and indeed already lies in the corrected
standard lattice — its curve-product realization is an
independent geometric route, not a missing generator.

## Saturation ledgers updated

With the geometric representatives, sequential adjunction gives
132: `8 -> 4 (B44) -> 2 (lift R12) -> 1 (lift w33)` and
156: `8 -> 4 (B52) -> 2 (lift R12) -> 1 (lift w39)`, matching the
checkpoint-15 independent server computation. Degree 12 remains
the only lower-conductor input without a paper-104 construction;
it is a surface character (Lefschetz (1,1)).

Status: arithmetic exact; geometry conditional on the rule
chains recorded in the module (Lefschetz (1,1), SK trace,
Thm 1-4(ii) cancellation, split join, finite-map descent).

SPDX-License-Identifier: MIT OR Apache-2.0
