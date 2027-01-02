# Upstream intake — Patrick relay, Jan 1, 2027, 8:49 PM America/Whitehorse

**Source:** `hodge_finite_patterns_and_pdes_to_generalize.md`, relayed by Hugh in the main chat Jan 1, 2027, 8:49 PM. Local copy: `~/workspace/user/files/hodge_finite_patterns_and_pdes_to_generalize.md`, 5,314 B, sha256 4ff64ff6312c7116b7252afa7b7799f976409dd7aa6126ba61ff6faadc2a70c0.

**Status of everything below:** attributed upstream claims from Patrick's Lean 4 + GLOVE + WASM stack. UNVERIFIED / UNFORMALIZED by us, except the finite arithmetic check in §1, which is ours. No upstream code copied or executed. The named Lean files (`WasmHodgeEngpassAndChecksumBoundBridge.lean`, `SetTheoreticAsymmetricPDEBridge.lean`, `SingularBlowupSeashellRubikBridge.lean`) and the `glove_siegert_moe_lockin` instrument are not in our tree; whether the rationalhodge HEAD that moved today (7540b3ea…) carries any of them is for that repo's delta intake to check. The document is, by its own framing, a generalization agenda: four finite patterns claimed verified upstream, each paired with an open generalization target toward a programme bound D_max(n,d,k). The generalizations are targets, not results.

## Preamble — horizontal / vertical "engpass" framing

- Horizontal: for fixed X, dim Hdg^k(X,Q) = ρ_k(X) ≤ b_{2k}(X) (≤ 142 quoted for the quartic fourfold X₄ ⊂ P⁵), so every rational class uses basis cycles of degree ≤ D_gen(X) < ∞ even as |Δ(mα)| = m²|Δ(α)| grows. Standard dimension bound; the framing is his.
- Vertical: across varying moduli, his pipelines' register counts shrink 6188 → 729 → 267 → 141 → 21 → 1 while each rational register carries unbounded bit-depth log₂ H; by pigeonhole (`fixed_bit_lossy_checksum_collides_across_unbounded_moduli_degrees`, his lemma name) no fixed-B-bit hash separates unbounded minimal degrees, while a bounded Weil-height ball (his `NorthcottBox H₀`) forces a finite D_max(H₀). Coherent as a framing argument; Northcott finiteness is standard. Recorded as a LEAD framing, not a verified result.
- Numerals 6188 and 729 coincide with our pairing system's equation count (6,188) and the P² coefficient (729) in 729P² + 64·det(Hess F). Coincidence of numerals recorded; no identification claimed.

## §1 — Exact cubic apolarity deficit law (the one finite, checkable item)

Claim: on a smooth quartic fourfold X₄ ⊂ P⁵, Δ_dim(e₁) := dim R_G(e₁) − dim R_G(6+e₁) obeys Δ_dim(e₁) = −3(e₁−3)³ + 72(e₁−3) = −135 − 9e₁ + 27e₁² − 3e₁³ for e₁ = 1..5, locked in upstream by `glove_siegert_moe_lockin` as [-135, -9, 27, -3] and claimed proved in `WasmHodgeEngpassAndChecksumBoundBridge.lean`.

**Our check (exact, by hand arithmetic):** the expansion is correct: −3(e−3)³ + 72(e−3) = −3e³ + 27e² − 9e − 135, and the lockin vector [-135, -9, 27, -3] is exactly its coefficient list (constant, e₁, e₁², e₁³). Values: e₁=1 → −120, e₁=2 → −69, e₁=3 → 0, e₁=4 → +69, e₁=5 → +120 — all match the document's stated values. At e₁=6 the pure cubic gives +135; the document states +140 with a "+5 boundary kink" attributed to a binomial(e₁−4+5, 5) boundary term — recorded as stated; we did not derive the kink. The claims e₁ ≥ 7 ⇒ R_G(6+e₁) ≡ 0 ("single-fiber blind zone") and the multi-jet prolongation target (closed-form minimal jet order m_min(n,d,k,e₁); Gauss–Manin prolongation injectivity; Macaulay socle condition) are upstream statements / open targets, not checked.

**Relevance:** R_G is the Jacobian (apolarity) ring of a quartic — the same graded ring our scroll membership systems work in (the pairing certificate's ideal-membership identities live in its graded pieces). The cubic law, if the upstream verification is as stated, is a dimension pattern over that ring; the m_min closed form would bear on membership-system sizes generally. No open obligation of ours changes state on it.

## §2 — Symmetry-breaking PDE + Gauss–Manin flow

The PDE (from `SetTheoreticAsymmetricPDEBridge.lean`) couples a curvature-regularized transport equation for φ₃ to Gauss–Manin flat-section transport (∂_{t_a} + A_a(t))Π(t) = 0. The document's regularity remark — "globally smooth and blow-up-free because 1 + ‖∇²φ₃‖²_F ≥ 1" — is a heuristic about the denominator, not a regularity proof for the coupled nonlinear system; the Lyapunov contraction onto the algebraic Grassmannian locus (S_Gr → 0), prolongation past the linear-pencil wall p_vb = 3d − 7, and the non-semiregular directions (ker π_Bloch ≠ 0) are all stated as generalization targets. No finite checkable content for our instruments. This reads as the fuller statement of the PDE material behind Discussion #3 (held at the ambiguity gate Dec 31, 2026); the ambiguity is not resolved by this document — the objects φ₁, φ₂, φ₃, J₃, S_Gr, λ_syz are still defined only inside his stack.

## §3 — Gorenstein Rubik (Δ, d) Lyapunov descent

Identity: 4N(e₁, Z_r) = Δ_r + d_r² − 4e₁(2g_r − 2 + d_r) + 4e₁²d_r with Δ_r = 4s_r − d_r². Given the definition of Δ_r this is adjunction-shaped bookkeeping at the definition level; the mathematical content claimed is (a) Δ strictly invariant inside a fixed complete intersection W_{e₁,e₂} with sandwiched residual partners antipodal in the primitive part, and (b) the conjectural uniform contraction under non-CI Gorenstein biliaison / "Rubik" moves: Δ_{r+1} ≤ θΔ_r (0 < θ < 1) with d_{r+1} ≤ Φ(Δ₀), descending any unknown primitive class into a nodal window Δ < 4N_max(e₁) (Burkhardt Δ < 180 quoted). (a) is attributed; (b) is an open target, not a result.

**Cross-reference (ours):** this is the upstream analogue of the associate frontier's signed-cancellation degree law — Δ(Σ_c) → max(deg Z⁺, deg Z⁻) by repeated residual liaison, avenues HODGE-SIGNED-CANCELLATION / HODGE-LIAISON-PEEL. Same descent shape: a discriminant-like quantity contracted by liaison-class moves toward a floor/window. Flagged as a type_match candidate for WCAS signature matching against that avenue — a candidate, not a verification, and not a transport.

## §4 — Higher-codimension HYM cocycle PDE

The Hermitian–Yang–Mills system is quoted in standard form (F_A^{0,2} = 0, iΛ_ω F_A = μ·Id_E) with the codimension-1 exponential-sequence closure as background. The targets — an a priori curvature/energy cap c₂(E) ≤ C(Δ) from vanishing off-diagonal periods alone, length-k Buchsbaum–Eisenbud generalizations (k ≥ 3), and CM Weil abelian fourfolds (dim(NS∧NS) = 1 < 3 = dim Hdg²(A,Q), the classical exceptional Weil case) — are open problems restated as targets. No finite checkable content.

## Bottom line

Attributed upstream material; one finite item (§1 cubic) whose stated arithmetic checks exactly as far as it goes (e₁ ≤ 5; the e₁ = 6 kink recorded as stated). Items 2–4 carry no finite content our instruments can decide. §3 cross-references the signed-cancellation / liaison-peel frontier as a signature-match candidate. No open Hodge obligation changes state; nothing enters the tree as ours; relaying anything back to Patrick is Hugh's call, as always.
