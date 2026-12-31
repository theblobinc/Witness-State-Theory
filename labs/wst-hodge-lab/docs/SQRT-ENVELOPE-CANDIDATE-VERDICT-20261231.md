# Verdict on the quadratic-envelope + unbounded-family candidate (Dec 31, 2026)

**Scope of this verdict.** Independent verification, by exact recomputation
and by step-by-step audit of the written argument, of the candidate document
`docs/SQRT-DEGREE-ENVELOPE-AND-UNBOUNDED-FAMILY-CANDIDATE-20261230.md`
(peer session, Dec 30, 2026), which proposes to supply the two missing pieces
named in `docs/SQRT-DEGREE-CLAIM-VERDICT-20261230.md`: (i) a universal
quadratic envelope for minimal liaison representatives, and (ii) an explicit
family of minimal-liaison classes with |Δ| → ∞. All exact computation ran on
prod3 (host `tbi-production-3`) in exact integer/rational arithmetic
(Python `fractions.Fraction` and integers only; square-root comparisons done
by squaring). Result file: `results/envverify20261231-out.json` on prod3's
recurrence share copy, marker `ALL_CHECKS_PASSED`. Nothing in the candidate
document, the earlier verdict document, or any peer in-flight file was
edited.

**Headline.** The candidate's mathematics is correct within its stated
scope, and the admissibility question resolves in its favour under the
associate's conditions **as written in the material we hold**. The two
missing pieces are supplied within that scope: the envelope with the sharp
constant C = 27, and the unbounded minimal family z_n = n[P]. The
consequences for the earlier verdict are stated in §6, including exactly
which scope limits remain.

## 1. Per-claim verdicts

| # | Claim (as written in the candidate) | Verdict |
|---|---|---|
| 1 | For a smooth integral surface S on a smooth quartic fourfold, Δ = 3d² + 24 − 24g − 8δ, hence 0 ≤ Δ ≤ 27d² | **HOLDS** (derivation algebra exact; every anchor reproduced with the correct (g, δ); rests on two cited classical inputs, named in §3) |
| 2 | C = 27 is sharp; C = 3 is false already on the plane, quadric, cubic and quartic scrolls | **HOLDS** |
| 3 | Signed extension: Δ(z) ≤ 27·(deg Z⁺ + deg Z⁻)² for signed cycles with smooth integral components, no orthogonality assumption | **HOLDS** (triangle inequality in the Hodge–Riemann-positive primitive space; verified exactly on the Regime A family including the worst-case cross term) |
| 4 | z_n = n[P] on the Fermat quartic has Δ = 27n², total degree n, and is an exact global minimizer in the smooth-component signed category | **HOLDS**, conditional on the admissibility determination in §5 (which comes out in its favour as written) |
| 5 | Balanced pair z⁺ = 4n[P], z⁻ = n·u: Δ = 432n², both sides nonempty of degree 4n, every equivalent pair has total degree ≥ 4n | **HOLDS** (arithmetic exact; the document's own caveat — the exhibited pair is not claimed minimal — is correct and recorded) |
| 6 | Hartshorne–Serre determinantal family S_n with Δ(S_n) = 27n², actual reduced smooth surfaces | **HOLDS WITH CORRECTION** (Chern/Porteous arithmetic exact; but it is an existence argument resting on asserted standard inputs — Hartshorne–Serre hypotheses and generic determinantal transversality — not an explicit checked construction; connectedness/irreducibility explicitly not guaranteed) |
| 7 | Singular effective cycles on a fixed smooth X admit some X-dependent bound Δ(z) ≤ C_X·D² | **UNFORMALIZED-WITH-NAMED-GAP** (comass sketch only; the candidate itself labels it non-effective and does not claim 27 there — recorded as the candidate scopes it, not as a result) |
| 8 | The negative part of the formal scroll ladder (Δ = 20d − d² < 0 for d ≥ 21) cannot describe a smooth surface on a smooth quartic fourfold | **HOLDS** (the ladder invariants force Δ < 0 for d ≥ 21, contradicting Hodge–Riemann positivity; see §2) |

## 2. Anchor table (exact recomputation)

Δ is the delta package's definition, Δ(S) = 4⟨S,S⟩ − d² with
⟨S,S⟩ = 7d + 2(H·K) + K² − e(S). For each surface, g is recovered from
sectional adjunction H·K = 2g − 2 − d and δ from the candidate's
double-point formula 2δ = d² − (10d + 5(H·K) + K² − e); the candidate's
eliminated formulas s = d² + 6 − 6g − 2δ and Δ = 3d² + 24 − 24g − 8δ are
then checked against the direct values.

| Surface | d | H·K | K² | e | g | δ | ⟨S,S⟩ direct | ⟨S,S⟩ via formula | Δ direct | Δ via formula | In candidate's scope? |
|---|---|---|---|---|---|---|---|---|---|---|---|
| CI K3 | 4 | 0 | 0 | 24 | 3 | 0 | 4 | 4 | 0 | 0 | Yes (CI surface on X₄) |
| ℙ² (plane) | 1 | −3 | 9 | 3 | 0 | 0 | 7 | 7 | 27 | 27 | Yes |
| Q₂ (quadric) | 2 | −4 | 8 | 4 | 0 | 0 | 10 | 10 | 36 | 36 | Yes |
| S(1,2) cubic scroll | 3 | −5 | 8 | 4 | 0 | 0 | 15 | 15 | 51 | 51 | Yes |
| S(2,2) quartic scroll | 4 | −6 | 8 | 4 | 0 | 1 | 20 | 20 | 64 | 64 | Yes |

Every anchor is inside the stated scope (smooth integral surface on a
smooth quartic fourfold), every (g, δ) pair matches the candidate's
recorded replay (0,0), (0,0), (0,0), (0,1) for ℙ², Q₂, S(1,2), S(2,2), and
no anchor violates 0 ≤ Δ ≤ 27d². **No refuting anchor exists among the
anchors we hold.**

Further exact checks, all passed:

- **Complete-intersection surfaces** X₄ ∩ V(a,b), 1 ≤ a ≤ b ≤ 4 (all ten):
  invariants computed independently from c(T_S) = (1+h)⁶/((1+4h)(1+ah)(1+bh))
  give Δ = 0 in all ten cases, and the candidate's (g, δ) formulas are
  consistent with those invariants in all ten cases.
- **Rational scroll ladder** (H·K = −(d+2), K² = 8, e = 4): the eliminated
  formula reproduces Δ = 20d − d² exactly for every d = 2..30, with g = 0
  and δ = (d−2)(d−3)/2 throughout. Δ ≥ 0 holds exactly for d ≤ 20; at
  d = 21 the ladder gives Δ = −21. Since Hodge–Riemann forces Δ ≥ 0 for
  any smooth surface on a smooth quartic fourfold, the ladder's invariant
  set is unrealizable in scope for d ≥ 21 — the candidate's warning is
  correct, and the ladder is not a counterexample to the envelope.
- **Double-point formula, independent classical cases** (not quartic
  anchors; they test the formula the derivation imports): Veronese surface
  in ℙ⁵ (d=4, H·K=−6, K²=9, e=3) gives δ = 0, matching the classical fact
  that a general point-projection of the Veronese surface is an embedding;
  the quintic del Pezzo surface (d=5, H·K=−5, K²=5, e=7) gives δ = 1,
  matching its classical one-apparent-double-point property; a smooth
  cubic surface (d=3, H·K=−3, K²=3, e=9) gives g = 1, δ = 0, as it must.
  The formula as stated is the classical one and behaves correctly on
  every case we can check independently.
- **Envelope algebra**: 3d² + 24 ≤ 27d² ⟺ d ≥ 1, verified for d = 1..1000;
  the identity 4(d² + 6 − 6g − 2δ) − d² = 3d² + 24 − 24g − 8δ is exact.

## 3. Derivation audit (candidate §1), step by step

1. **Normal-bundle formula** s = 7d + 2t + K² − e: this is the delta
   package's own definition-level input (Chern formula for a surface on a
   quartic fourfold), taken as given — correctly, since the question is
   what follows from the shared definitions. Quartic-specific: the
   coefficient 7 and u² = 4 both encode deg X = 4. The derivation does
   not transport to other ambient degrees without redoing the constants;
   the candidate's scope statement says exactly this much and no more.
2. **Double-point formula** 2δ = d² − (10d + 5t + K² − e), δ ≥ 0:
   *asserted from the literature* (the candidate cites Hassett's CIME
   survey discussion and Fulton, Intersection Theory §9.3), not derived
   in the document. It is a hypothesis of the argument in the sense that
   the document imports it; §2 above corroborates it on five anchors, ten
   CI surfaces, and three independent classical cases. Hidden hypotheses
   inside it: S smooth (so that a general projection is an immersion
   with finitely many ordinary double points), and the projection center
   general (the document notes the hyperplane-contained case explicitly).
3. **Sectional adjunction** t = 2g − 2 − d: standard, and it uses S
   smooth and irreducible (a smooth general hyperplane section curve of
   genus g ≥ 0). The candidate states "smooth connected irreducible" up
   front — the hypothesis is present, not hidden.
4. **Elimination**: s = d² + 6 − 6g − 2δ and Δ = 3d² + 24 − 24g − 8δ
   follow by exact linear algebra from steps 1–3 (recomputed symbolically
   and on every anchor). No step is skipped.
5. **Δ ≥ 0**: p(S) = S − (d/4)u is primitive (p(S)·u = d − (d/4)·4 = 0)
   and Δ = 4·p(S)² exactly (verified algebraically); positivity is
   Hodge–Riemann on primitive real (2,2) classes — a second cited
   classical input, invoked, not proved. Correctly invoked: the
   intersection form is positive definite on that space.
6. **Upper bound**: Δ = 3d² + 24 − 24g − 8δ ≤ 3d² + 24 uses only
   g, δ ≥ 0; 3d² + 24 ≤ 27d² uses d ≥ 1. Sharpness: at d = 1 the plane
   attains Δ = 27 = 27d², so no smaller universal constant works.
   **No silent scope widening found in §1.**

## 4. Signed extension audit (candidate §1, second part)

With Δ(z) := 4⟨z,z⟩ − (z·u)² for a class z — the delta package's
definition applied to the composite class — one has Δ(z) = 4‖p(z)‖² where
p(z) = z − ((z·u)/4)u and ‖·‖ is the Hodge–Riemann-positive norm on
primitive (2,2) classes. Since p is linear, p(z) = Σᵢ aᵢ p(Sᵢ), and the
triangle inequality gives √Δ(z) ≤ Σᵢ |aᵢ|√Δ(Sᵢ) ≤ √27 · Σᵢ |aᵢ|dᵢ =
√27 · (deg Z⁺ + deg Z⁻). **The argument is correct as written**: it needs
no orthogonality between components (the delta package's Regime A had
assumed orthogonal primitive parts; the candidate's argument strictly
improves on that), and the cross terms are handled by the triangle
inequality rather than dropped. Sign conventions check out: Δ(z) ≥ 0
always in this setting, so |Δ| = Δ.

Exact test on the Regime A family z = a₁[ℙ²] − a₂[S(2,2)], 1 ≤ a₁, a₂ ≤ 20:
under the package's orthogonality assumption Δ(z) = 27a₁² + 64a₂² ≤
27(a₁ + 4a₂)² holds exactly on the whole grid; with the cross term
restored, Δ(z) = 27a₁² − 8a₁a₂c + 64a₂² with c = ⟨p(ℙ²), p(S(2,2))⟩,
|c| ≤ √(27/4 · 16) = 6√3 by Cauchy–Schwarz — the inequality still holds
at rational samples of c across the admissible range and at the worst-case
endpoint (the worst case adds 48√3·a₁a₂, and 48√3 ≤ 216 exactly since
48²·3 = 6,912 ≤ 216² = 46,656, while the u-part slack absorbs the rest).
The triangle-inequality mechanism itself was additionally verified in
squared exact form on 300 random rational vector trials. One scope note:
the extension applies to signed cycles **on one fixed smooth quartic
fourfold**, with every component smooth and integral — the setting the
candidate states.

## 5. The unbounded family and the admissibility determination

**Arithmetic (verified exactly, n = 1..50).** The plane P on the Fermat
quartic (x₀ = ζx₁, x₂ = ζx₃, x₄ = ζx₅, ζ⁴ = −1) lies on X by substitution
(each coordinate pair contributes x⁴ + (ζx)⁴ = x⁴ − x⁴ = 0), is a linear
plane (hence smooth), has P·u = 1 and P² = 7 (the ℙ² anchor). For
z_n = n[P]: ⟨z_n, z_n⟩ = 7n², deg z_n = n, Δ(z_n) = 4·7n² − n² = 27n² —
quadraticity of the pairing, confirmed directly from the definition. A
residual link sends a class c ↦ ku − c and hence p(c) ↦ −p(c) (verified
exactly over ℚ), so every representative equivalent to z_n under the
package's liaison equivalence has the same Δ = 27n², and by §4 every
signed representative with smooth integral components has total degree
≥ √(27n²/27) = n. z_n attains n. **d_min(z_n) = n exactly, in that
category.** The balanced variant also checks exactly: Δ(4n[P] − n·u) =
432n² (since p(u) = 0), both sides have degree 4n (u is realized by a
smooth general codimension-two linear section, of degree u·u = 4), and
every equivalent pair has total degree ≥ √(432n²/27) = 4n.

**Admissibility — the determination.** The question is whether a cycle
with multiplicity n and empty negative component counts as a minimal
liaison representative under the associate's stated conditions. Reading
the conditions as written in the material we hold:

- The associate's Item 1 (recorded in `docs/ASSOCIATE-FRONTIER-20261230.md`
  §1) frames the objects as signed composite cycles [Z₁] − [Z₂], minimal
  liaison chains, and the pair (deg Z⁺, deg Z⁻), and asks whether minimal
  degrees admit a bounded (Δ-independent) Castelnuovo–Mumford regularity
  floor. **It states no admissibility conditions** on multiplicity, on
  either side being nonempty, on reducedness, smoothness, irreducibility,
  or primitivity of representatives.
- The delta package's own formalism is coefficient-native: its Regime A
  is *defined* as signed combinations a₁[S₁] − a₂[S₂] with integer
  coefficients; its peeler certifies descent on deg Z⁺ + deg Z⁻ for
  signed pairs; its Theorem 4 quantifies over minimal liaison-class
  representatives. Nothing in the package as written requires Z⁻ ≠ 0,
  requires coefficients ±1, or requires representatives to be reduced or
  irreducible.

**Determination: under the conditions as written, z_n = n[P] with an
empty negative component is admissible.** Integer multiplicities are the
package's own objects, and no written condition excludes an empty side.
Two honest caveats, both recorded in the candidate itself (§4 of the
candidate instructs exactly this check before any verdict change):
(a) the associate's *unwritten intent* cannot be checked from the source
we hold — if the intended category required two-sided reduced
representatives, the balanced pair (both sides nonempty, smooth integral
components, minimal total degree ≥ 4n, unbounded) still supplies the
unbounded family within the smooth-component category; (b) if
*irreducibility* of representatives were required, none of the three
constructions as written settles it (n[P] is non-reduced; the balanced
pair is composite; the Hartshorne–Serre surfaces are smooth but
connectedness is unproved — the candidate says so), and if *primitive
nondivisible* classes were required, scaling is insufficient by the
candidate's own §3 note. Those are named residual gaps against
hypothetical stronger conditions, not defects against the conditions as
written.

**Hartshorne–Serre lane (§3 of the candidate).** The Chern arithmetic is
exact: c₁(E(t)) = (2t−1)h and c₂(E(t)) = [P] + (t²−t)u for the rank-two
bundle with c₁ = −h, c₂ = [P]; for G_n = E(t)^{⊕n},
c₂(G_n) = n[P] + [n(t²−t) + C(n,2)(2t−1)²]u (verified for t, n = 1..6),
so the Porteous class [S_n] = c₂(G_n) has primitive part n·p(P) and
Δ(S_n) = 27n² regardless of the u-coefficient. The Porteous step is the
correct one: with 2n−1 sections of a rank-2n bundle, the rank ≤ 2n−2
locus is the first degeneracy locus and its class is c₂. What is asserted
rather than derived: the Hartshorne–Serre existence of E from
det N_{P/X} = O_P(−1) and the stated cohomology vanishing (a cited
correspondence, Arrondo's Theorem 1.1 pattern), and generic determinantal
transversality giving smoothness. So this lane **avoids the multiplicity
and empty-side questions** (its members are single reduced smooth
surfaces) at the price of resting on those named standard inputs, and it
does **not** avoid the irreducibility question.

## 6. Effect on the earlier verdict (SQRT-DEGREE-CLAIM-VERDICT-20261230.md)

The earlier verdict's bottom line was NOT ESTABLISHED, blocked on two
named missing pieces. Both are now supplied **within the scope below**,
so that verdict is superseded within that scope:

- **Missing piece (i), a universal quadratic envelope: SUPPLIED**, with
  the sharp constant C = 27, for all smooth integral surfaces on a smooth
  quartic fourfold and (via §4) for signed composites of them. The delta
  package's C = 3 remains refuted (the plane alone refutes it), exactly
  as the earlier verdict's anchors showed.
- **Missing piece (ii), an explicit minimal-liaison family with
  |Δ| → ∞: SUPPLIED** by z_n = n[P] (admissible as written, §5), backed
  by the balanced pair and by the Hartshorne–Serre existence family.
- **Consequently**: within scope, the √|Δ| law is established in the form
  d_min ≥ √(Δ/27) for minimal total degree, and the associate's
  Δ-independent bounded-floor hypothesis for minimal degrees is
  **refuted** within scope. Because total degree D and max(deg Z⁺, deg Z⁻)
  satisfy max ≤ D ≤ 2·max, the √ growth holds for the max formulation as
  well (max ≥ √(Δ/27)/2 in general; for z_n itself max = n).

**Scope limits that remain** (the law is established exactly this far
and no further):

1. **Quartic fourfolds only.** The constant 27 and the formula
   Δ = 3d² + 24 − 24g − 8δ are tied to deg X = 4 (normal-bundle
   coefficient 7, u² = 4). Nothing here bounds Δ on other ambient
   varieties or other degrees.
2. **Smooth components only, for the constant 27.** Singular components
   are covered only by the candidate's ineffective, X-dependent C_X
   sketch (claim 7), which is not a result.
3. **Minimal representatives, not the peeling process.** The law governs
   the minimum over the liaison class. It does not show that greedy
   residual-liaison peeling reaches the minimum, and it neither proves
   nor refutes monotone descent of the process — the earlier verdict's
   §3.3 probe evidence (strict monotonic descent on the tested pair)
   stands untouched, and the candidate explicitly disclaims the greedy
   claim.
4. **Admissibility variants.** Irreducibility or primitivity requirements
   on representatives, if the associate intended them, are not met by
   the constructions as written (§5). Under the conditions as written,
   they are not required.
5. **Unformalized.** This is a classical argument resting on cited inputs
   (double-point formula, Hodge–Riemann, Bertini, Hartshorne–Serre,
   Thom–Porteous), corroborated here by exact anchor replay and
   independent classical cases. It is not a Lean-qualified proof, and no
   certificate is issued; the typed outcome NEEDS_HIGHER_DEGREE_RUNG is
   not triggered, because the envelope question is answered at the stated
   rung within scope rather than fitted.

**Provenance and discipline.** The candidate is the peer session's
document; the delta package is Patrick Kelava's upstream material; this
verdict is Us's independent recomputation and audit. All heavy computation
ran on prod3; prod4 was used for storage and light reads only; no peer
in-flight files were edited. Verification script and result JSON retained
in the main chat's working folder (`~/workspace/envverify-20261231/` local
copies; result JSON at `results/envverify20261231-out.json` in this tree
and on the recurrence share under `envverify-20261231/`).
