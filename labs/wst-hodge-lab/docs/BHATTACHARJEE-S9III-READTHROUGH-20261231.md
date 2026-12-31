# Bhattacharjee §9(iii) read-through — lem:fine, thm:uniruled, prop:joindivisor

- work_id: `bhattacharjee-s9iii-readthrough-20261231`
- Date: Dec 31, 2026 (America/Whitehorse)
- Paper: Deep Bhattacharjee, "On the Hodge conjecture for Fermat varieties",
  Zenodo DOI 10.5281/zenodo.23401546, **v1.8.0** — UNREFEREED preprint.
- Source read: the LaTeX source zip from the WCAS corpus
  (`labs/wst-arithmetic-synthesis-lab/corpus/imported-papers-20261230/zenodo-23401546/`,
  zip sha256 `e83d8ce82b1d11d43f53b64da3962a2ecdb06c0c316be1da0a5129aadecfa592`,
  matching the corpus MANIFEST.md). All three items live in
  `sections/s3d_fermat114.tex`; line numbers below are that file's in the
  v1.8.0 source. Supporting lemma `lem:lift` is in
  `sections/s2_reductions.tex` lines 30–41.
- Prior verification this builds on (not redone here): Appendix A lattice
  computation CONFIRMED exactly; block patterns (P1)–(P3) for α₁ and 13α₂
  CONFIRMED exactly; γ reduction certificates extracted and verified for all
  three ξ₅₇ orbits (`docs/BHATTACHARJEE-GAMMA-VERIFICATION-20261230.md`).
- Scope of this note: a read-through and citation audit of the three §9(iii)
  ingredients on which the degree-114 existence argument's final step rests.
  Nothing here promotes the paper to a discharge; it remains unrefereed. The
  verdicts govern how much weight our books put on its classical closure.

## The chain being audited

In the proof of the paper's Theorem A at degree 114
(`s3d_fermat114.tex` lines 1925–1932): `cor:patterns` gives
M_{α₁}, M_{α₂} ⊆ N¹H³(X³₁₁₄, ℚ) via `thm:uniruled`; `prop:joindivisor`(a)
(with the complementary-type input of `lem:twochars`(a)) then makes the
multiset β algebraic on X⁸₁₁₄; `cor:B114` (B₁₁₄ = S₁₁₄ + ℤ[β]) and
`lem:transfer` finish. The three items below are the load-bearing middle of
that chain.

## 1. `lem:fine` (lines 984–1018; setup lines 941–982) — HOLDS AS WRITTEN

Statement. With K = ker α ⊆ G = μ_m⁵/μ_m, T/K the quotient torus with
character lattice L_α = {u ∈ M₀ : u ≡ jᾱ (mod m) for some j}, and P the
Newton simplex of f = Σ_k x^{m(e_k−e_0)} with vertices m(e_k−e_0):
(a) the nonzero elements of L_α^∨ are the functionals ν_g(u) = (g·u)/m
with g ∈ ℤ⁵ nonconstant and g·ᾱ ≡ 0 (mod m), and for
y = Σ_k y_k m(e_k−e_0) ∈ P (y_k ≥ 0, Σ y_k = 1),
ν_g(y) − min_P ν_g = Σ_k y_k g_k − min_k g_k;
(b) if α admits a block pattern, the Fine interior F(P) is empty.

Check. (a) is correct: integrality on L_α ⊇ mM₀ forces mν integral on M₀;
the test vector u = ᾱ − ⟨α⟩me₀ ∈ L_α forces g·ᾱ ≡ 0 (mod m); the converse
is immediate from u ≡ jᾱ. The minimum of ν_g on the simplex is attained at
a vertex, giving the displayed formula. (b) is correct: by (P2) each column
e_l is nonconstant (some entry 0, some positive) with e_l·ᾱ ≡ 0 (mod m), so
ν_{e_l} ∈ L_α^∨ is nonzero and min_k e_{kl} = 0; the Fine-interior
condition applied to ν_{e_l} gives Σ_k y_k e_{kl} ≥ 1 for any y ∈ F(P);
multiplying by δ_l, summing over l and using (P1) yields Σ_l δ_l ≤ D,
contradicting (P3). No hidden hypothesis.

Setup checks. The paper's definition of F(P) (line ~978) is Batyrev's
[Definition 1.2] relative to the lattice L_α, matching Batyrev's
Definition 2.1 form (⟨x,ν⟩ ≥ Min_P(ν) + 1 for all ν ∈ N∖{0}). The
hypersurface X°/K is a dense open subset of X/K defined by the K-invariant
Laurent polynomial f above, and P is a lattice simplex in L_α (vertices
m(e_k−e_0) ≡ 0·ᾱ, hence in L_α). Nondegeneracy of f with respect to P is
asserted from the nonvanishing of the vertex coefficients via
[Bat24, Example 5.2]; that example was verified verbatim against the
published chapter (arXiv:2307.16306, §5): for a lattice simplex in
characteristic 0, nondegeneracy of Σ_{m∈A} c_m t^m is equivalent to
∏_{m∈A} c_m ≠ 0. Here every vertex coefficient of f is 1. Supported.

## 2. `thm:uniruled` (lines 1019–1055) — HOLDS WITH CORRECTION (two compressions, neither fatal)

Statement. If α admits a block pattern and K = ker α, then every smooth
projective variety birational to X³_m/K is uniruled, and
M_α ⊆ N¹H³(X³_m, ℚ).

Check, step by step.
- κ step: `lem:fine`(b) + [Bat24, Corollary 5.6] gives κ(X°/K) < 0.
  Corollary 5.6 was verified verbatim: "A non-degenerate hypersurface
  Z ⊂ T^d with Newton polytope P has negative Kodaira dimension if and
  only if P is F-hollow" (Batyrev, "Projecting lattice polytopes
  according to the minimal model program", Simons Symposia 2024,
  doi:10.1007/978-3-031-74134-0_1; arXiv:2307.16306). Hypotheses are met:
  Z = X°/K is nondegenerate (§1 above), P is its Newton polytope in the
  character lattice L_α, and κ of the quasi-projective Z is κ of any
  smooth projective model, so κ(Ỹ) < 0 for the resolution Ỹ of X/K by
  birational invariance. Supported exactly.
- Uniruledness step: a smooth projective threefold of negative Kodaira
  dimension is uniruled. This conclusion is a standard theorem in
  dimension 3, and the cited route is the right one — [Mor88] (Mori, Flip
  theorem and the existence of minimal models for 3-folds) for the MMP
  endpoint (minimal model with K nef, or a Mori fibre space), [Miy88]
  (Miyaoka, On the Kodaira dimension of minimal threefolds) for κ ≥ 0 in
  the minimal case, exactly as used. **Compression 1:** [MM86]
  (Miyaoka–Mori, A numerical criterion for uniruledness) is stated for
  smooth varieties, but the paper applies it to a general fibre F of a
  Mori fibre space, which may have terminal singularities (and F = Y′,
  a Fano threefold with terminal singularities, if the fibre space is
  over a point). The text does not address the smoothness hypothesis.
  The repair is routine — resolve F and apply bend-and-break / MM86 on
  the resolution, −K remaining negative on curves through a general
  point — and the implication κ < 0 ⇒ uniruled for threefolds is not in
  doubt (it is the dimension-3 case of a general theorem). Recorded as
  a compression to repair in any formal write-up, not as a gap.
  **Compression 2 (wording only):** "K_F is negative on the curves cut
  out on F by general ample divisors" is a loose paraphrase of −K_F
  ample; harmless.
- Coniveau step: with Ỹ a Hironaka resolution of X/K that is an
  isomorphism over the smooth locus [Hir64], `lem:uniruledN1`
  (lines 870–902) gives N¹H³(Ỹ, ℚ) = H³(Ỹ, ℚ) and `lem:quotientN1`
  (lines 903–940) gives H³(X, ℚ)^K ⊆ N¹H³(X, ℚ). Both supporting lemmas
  were read in full and are correct as written: `lem:uniruledN1` runs
  the Künneth/Lefschetz-hyperplane computation on ℙ¹×S (the H³(S)
  summand is a Gysin image from a hyperplane curve by Poincaré duality
  plus surjectivity of H₁(C) → H₁(S)) and transfers through the
  resolution graph via `lem:N1`(a); `lem:quotientN1` is the standard
  trace argument on the étale locus X₀ (q*q_* = Σ_{g∈K} g*), extended
  across a proper closed subset, which is exactly what membership in N¹
  means. `lem:N1`(a),(b) (lines 837–869) are also correct; (b) is
  Deligne's Corollaire 8.2.8 of [Del74] (Théorie de Hodge III) used in
  its standard form: for D large enough, ker(H^k(W) → H^k(W∖D)) =
  ι_*H^{k−2}(D̃).
- Final step: each tα is trivial on K = ker α, so K acts trivially on
  V(tα) and on M_α, giving M_α ⊆ H³(X, ℚ)^K ⊆ N¹H³(X, ℚ). Correct.

Application at 114: `cor:patterns` (lines 1133–1182) discharges the
block-pattern hypothesis for α₁ (D = 24, Σδ_l = 25) and 13α₂
(D = 3, Σδ_l = 4), and M_{13α₂} = M_{α₂} since 13 is a unit mod 114.
The (P1)–(P3) checks for these two rows were independently confirmed
exactly by our γ-verification lane.

## 3. `prop:joindivisor` (lines 1082–1132) — HOLDS AS WRITTEN

Statement. If M_α, M_{α'} ⊆ N¹H³(X³_m, ℚ): (a) under the
complementary-type condition ⟨tα⟩ + ⟨tα'⟩ = 5 for all units t, the
ten-entry multiset α*α' is balanced and algebraic; (b) the analogous
eight-entry statement for α joined with a curve character b with
⟨tα⟩ + ⟨tb⟩ = 4.

Check. (a) By `lem:N1`(b) there are smooth projective surfaces D̃, D̃'
with M_α ⊆ ι_*H¹(D̃, ℚ) and M_{α'} ⊆ ι'_*H¹(D̃', ℚ). The map
γ = (ι×ι')_* : H¹(D̃) ⊗ H¹(D̃')(−2) → H³(X) ⊗ H³(X) is a morphism of
polarizable Hodge structures of weight 6 (the Tate twist −2 is the
correct bookkeeping for the two Gysin maps) whose image contains
M_α ⊗ M_{α'}. `lem:lift` (s2_reductions.tex lines 30–41 — verified:
a surjective morphism of polarizable Hodge structures maps Hodge
classes onto Hodge classes, by semisimplicity) applied to γ restricted
to γ^{-1}(M_α ⊗ M_{α'}) lifts every υ ∈ L_ℚ to a Hodge class υ' in
H¹(D̃) ⊗ H¹(D̃')(−2), i.e. a degree-2 (1,1)-class on D̃ × D̃', which is
algebraic by Lefschetz (1,1) (`thm:lef11`); υ = (ι×ι')_*υ' is then
algebraic, and Shioda's inductive structure [Shi79, Theorem II] with
r = s = 4 carries V(α) ⊗ V(α') to the line V(α*α') on X⁸_m. Every step
checks; the complementary-type hypothesis is what makes L_ℚ a space of
(3,3)-classes, as in `prop:join`. (b) is the same argument with twist
(−1) and the threefold D̃ × X¹_m; degree-2 Hodge classes there are
(1,1), and Lefschetz (1,1) applies. Correct.

No circularity: `prop:joindivisor` takes the N¹ containment as a
hypothesis (it is the N¹-general form of `prop:join`); at degree 114
the hypothesis is discharged by `cor:patterns` + `thm:uniruled`, which
do not depend on it.

## Overall verdict

**The §9(iii) step completes the paper's degree-114 existence argument
end-to-end, with one recorded compression.** `lem:fine` and
`prop:joindivisor` hold as written; `thm:uniruled` holds with the
MM86-smoothness compression named in §2 (routine repair, conclusion
unaffected). Every external citation used by the three items was
checked and supports the use made of it: Batyrev Cor 5.6 and Example
5.2 verified verbatim against the published chapter; Mori [Mor88],
Miyaoka [Miy88], Miyaoka–Mori [MM86], Deligne [Del74, Cor 8.2.8],
Hironaka [Hir64] and Shioda [Shi79, Thm II] are the correct classical
references for the steps they carry. Combined with the previously
verified finite core (Appendix A lattice computation; (P1)–(P3) at
114; the γ reduction certificates), the whole degree-114 chain in the
paper has now been read through and verified at read-through level.

Standing qualifications. (i) The paper is unrefereed, single-author,
AI-assisted (its own §8 disclosure); this read-through raises the
weight our books put on its classical closure from "finite core
verified, final step unread" to "full chain read and verified", and
no further. It is not a formal proof, not a Lean artifact, and not a
LeftToSolve discharge. (ii) The same `thm:uniruled`/`cor:patterns`
machinery also serves degrees 44, 52, 102 in the paper; the (P1)–(P3)
rows for those degrees are printed in full in `cor:patterns` and were
checked by the author by hand — our independent exact verification
covers the two degree-114 rows only. (iii) `rem:uniruled`(b)'s converse
direction (nonnegative κ when a suitable non-unit t exists) is not
used by the degree-114 argument and was not audited.
