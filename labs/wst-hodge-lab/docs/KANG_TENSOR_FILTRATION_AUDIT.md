# Kang dependency audit: the tensor level-filtration step (seventh checkpoint)

2026-12-29. Question: may this lab accept Kang 2016, Corollary 3.2
(generalized Hodge conjecture for Fermat threefolds and fourfolds of
arbitrary degree) as a certified geometric input for the degree-35
length-reduction carrier `B = (10,12,13,53,56,66)` on `X_70^4`?

**Outcome: no — not through Kang's published proof chain.** The chain
passes through a factorwise Künneth equality for the rational level
filtration that is false in general. This is a proof gap, not a
disproof of Kang's statements. The lab reclassifies the Kang route
as `DISPUTED_PROOF_STEP_NOT_ACCEPTED` and prefers a carrier-specific
alternative already in this repository (§5 below).

## 1. Sources read (primary)

- S.-J. Kang, "Refined Motivic Dimension", Canad. Math. Bull. 58(3)
  (2015), 519–529, doi:10.4153/CMB-2015-018-4. Publisher PDF fetched
  2026-12-29, SHA-256
  `278cc45f9fc38b297b925f6c86f38589cf190d3f69503586e3beaa49d94b35e3`.
- S.-J. Kang, "Refined motivic dimension of some Fermat varieties",
  Bull. Aust. Math. Soc. 93 (2016), 223–230,
  doi:10.1017/S0004972715001379. Publisher PDF fetched 2026-12-29,
  SHA-256
  `0651f0bf7da7a19df576ad44fa7de550772d7f8f7f93f4451bbc365d935f63e9`.

## 2. The definition at issue (Kang 2015, p. 520)

The rational level filtration `F^p H^i(X, Q)` is "the largest
sub-Hodge structure of `H^i(X, Q)` contained in
`F^p H^i(X, C) ∩ H^i(X, Q)`", equivalently "the largest rational
sub-Hodge structure of `H^i(X, Q)` of level at most `i − 2p`", where
the level of a pure Hodge structure is `max |p − q|` over nonzero
`(p,q)` parts. This is the standard level filtration of the
generalized Hodge conjecture, not a private definition.

## 3. The disputed step (Kang 2015, Prop. 2.2(iv), proof on p. 522)

Proposition 2.2(iv) states the product inequality
`µ̄_m(X_1 × X_2) ≤ max{ µ̄_t(X_1) + µ̄_s(X_2) : t + s = m }`.
Its proof begins: "By applying weight and level filtration to the
Künneth formula, we have"

    F_m W_{−i} H_i(X_1 × X_2, Q)
      = ⊕_{j+ℓ=i} F_m( W_{−j} H_j(X_1,Q) ⊗ W_{−ℓ} H_ℓ(X_2,Q) )
      = ⊕_{j+ℓ=i} ⊕_{t+s=m} ( F_t W_{−j} H_j(X_1,Q) ⊗ F_s W_{−ℓ} H_ℓ(X_2,Q) ),

and decomposes every class accordingly. The second equality is the
problem: **level can cancel in tensor products**, so the largest
bounded-level sub-Hodge structure of a tensor product can be
strictly larger than the sum of the factorwise pieces.

### Counterexample (cohomological form, verified in this lab)

Let `E` be an elliptic curve and `V = W = H^1(E, Q)`, of types
`(1,0) + (0,1)`, an irreducible rational Hodge structure of level 1.

- `F^1 V = 0`: the level bound is `1 − 2 = −1`.
- `V ⊗ V = Sym^2 V ⊕ ∧^2 V`, where `∧^2 V = Q(−1)` is pure of type
  `(1,1)`, hence of level 0. It is the mixed Künneth component of
  the diagonal/polarization class on `E × E`. Therefore
  `F^1(V ⊗ V) ≠ 0` (it contains that line), while
  `F^1 V ⊗ W + V ⊗ F^1 W = 0`.

So the displayed equality fails in general. Machine form:
`src/tensor_level_filtration_counterexample.py` with tests in
`src/test_tensor_level_filtration_counterexample.py` (3 tests). This
is a permanent Witness Contract regression: tensor/correspondence
admissions must preserve mixed Hodge components; factorwise
filtration that discards them is inadmissible (same family as the
earlier tensor-vs-scaling admission rule).

### What this does and does not show

- It refutes the *filtration equality* used in the proof.
- It does **not** by itself refute the inequality in Prop. 2.2(iv),
  which could in principle hold by another argument, nor Kang 2016
  Corollary 3.2. Statements must not be cited as disproved.
- It does mean the published chain is not a certified proof for
  audit purposes until a replacement argument is supplied for the
  specific factors actually used (Kang 2016 eq. (3.3) applies
  Prop. 2.2 to `X^1_m × X^{n−1}_m` at arbitrary degree `m`; whether
  level cancellation is absent for those particular Fermat factors
  in the needed range is a separate, checkable question — the
  Fermat curve factor `H^1(X^1_m)` has many character blocks, and
  cancellation between opposite-level types is exactly what must be
  excluded or accounted for).

## 4. Downstream reclassification

- Degree-35 ledger (`src/degree35_length_reduction.py`,
  `docs/DEGREE35_LENGTH_REDUCTION.md`): Kang route row reclassified
  `DISPUTED_PROOF_STEP_NOT_ACCEPTED`. The arithmetic six-word
  certificate is unaffected (independently verified; Lean
  `List.Perm` + character theorems unchanged).
- The September 2026 length-reduction preprint's geometric claims
  stay separately qualified wherever they consume Kang's fourfold
  input; its character-arithmetic tables, as replayed here, are
  unaffected.
- Algebraicity of `gamma35` remains **conditional**. No document in
  this lab may cite Kang Cor. 3.2 as an accepted geometric input
  until §3's replacement step exists or an alternative route is
  audited.

## 5. Carrier-specific alternative already in this lab

`B × 37 (mod 70)`, sorted, is `(1,20,24,42,61,62)` — exactly the
degree-70 seed of `docs/FERMAT_FRONTIER_GEOMETRIC_RESCUES.md` §2.
Verified three ways at this checkpoint: Python
(`galois_orbit_B_times_37` in the hardened verifier), Lean
(`degree70_B_galois_orbit_rescue_seed`, `List.Perm` by `decide`),
and the rescue replay `src/fermat_frontier_geometric_rescues.py`
re-run clean (exponent matrix determinant 1400, weights
`(1,2,2,1,2,3)`, weighted degree 10, weight sum 11, negativity
`10 − 11 = −1`; target `[1,20,24,42,61,62]`).

That route's geometric content — normalization adjunction with
effective different, uniruled resolution via bend-and-break, and
transfer of the target class through the resolved monomial
correspondence — is at external paper level (rStation 167, Thm
A/B) and is **not** kernel-formalized; §2 of the rescue document
already says so. Remaining audit obligations for the alternative:
(i) re-derive or independently verify the adjunction/uniruledness
steps for this exact weighted hypersurface; (ii) verify the class
transfer gives a nonzero `B`-component after Galois conjugation
(conjugation by a cyclotomic automorphism preserves algebraicity,
but the identifying correspondence must be written down);
(iii) the separate descent `X_70^6 → X_35^6` for `A → gamma35`
still needs its own geometric theorem, exactly as before.

## 6. Bounded negative searches for 44 / 51 / 52 (external, unreproduced)

The seventh review reports 18 bounded integer-optimization problems
(coefficient bound 12; lifts 44–440, resp. multiples for 51 and 52)
returning infeasible for six-entry reductions. This lab has **not**
reproduced those runs and holds no solver certificates; they are
recorded here only as external bounded negative evidence. Under
this lab's admission rules, an infeasibility claim becomes evidence
only with its bounds, generator set, and a checkable proof artifact
attached. No impossibility statement is made.

## 7. Verifier hardening done at this checkpoint

`src/degree35_length_reduction.py`: standard-word classification is
parameterized by modulus; duplicate character names raise before
the verification dictionary is built; complementary pairs must be
valid nonzero residues summing to the modulus; word coefficients
are computed from actual multiplicities
(`word_coefficients_by_name`); output separates
`arithmetic_certificate_valid` from
`geometric_realization_verified: false`. Tests extended
(12 passing in the two touched suites at checkpoint time; see
qualification doc for the combined run).
