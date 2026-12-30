# Q2 norm-16 supertrace replay — VERIFY-20261230-Q2-SUPERTRACE

Date: Dec 30, 2026. Lane: Muse main-chat Hodge exact-computation bundle
(driver on prod3, receipts on the recurrence share folder
`hodgebundle-20261230/`). Item: lefttosolve queue **Q2** — the FU43
leftover. The peer's `mf_supertrace_check` probe was never committed, so
the supertrace norm 16 rested on peer receipts; FU44 verified the pairing
identity for a polynomial P extracted from the peer's own
`supertrace_P()` route. What was missing was an independent recomputation
of P itself from the serialized matrix factorization. That is what this
run supplies.

## Method (our own instruments only)

Driver: `q2_supertrace.py` (share folder `hodgebundle-20261230/`, sha
`116248bc44d9c1229de49034257af2920f390bc5af5fcdf5ba6a28510e7d2ccb`),
stdlib-only Python, exact rational arithmetic (`fractions.Fraction`),
sparse-dict polynomial algebra written for this run. Nothing upstream
was executed; the supertrace *definition* was read from the peer module
text (`scroll_monad.py`, `mf_supertrace_polynomial`) and reimplemented.

Inputs: `witnesses/scroll-mf-matrices.json`, sha
`e9e3d99230ab2944ad0398925c716ffb01b97661a2a11b470966aabc614bb0ad`
(verified by read-back on the share copy), and `fu44-inputs.json`
(FU44's preserved inputs, share folder `fu44verify-20261230/`).

Computation: for D = [[0, A], [B, 0]], the Polishchuk–Vaintrob
supertrace polynomial

  P = str(∂D/∂x₀ · ∂D/∂x₁ · … · ∂D/∂x₅)
    = tr(∂B₀ ∂A₁ ∂B₂ ∂A₃ ∂B₄ ∂A₅) − tr(∂A₀ ∂B₁ ∂A₂ ∂B₃ ∂A₄ ∂B₅),

with all partial derivatives, 9×9 matrix products and traces computed
exactly over ℚ from the serialized A and B.

## Results

- AB = F·I and BA = F·I hold exactly (F from `fu44-inputs.json`,
  99 terms, degree 4) — A, B are a matrix factorization of F.
- **Our P has 461 terms, is homogeneous of degree 6, and is
  term-for-term identical** (every exponent vector and every rational
  coefficient) to both:
  - the `supertrace_P` stored in `scroll-mf-matrices.json`
    (peer-computed), and
  - the P in `fu44-inputs.json` — the exact polynomial whose pairing
    identity FU44 verified.
- Norm: the FU44-verified identity 729·P² + 64·det(Hess F) =
  Σᵢ Tᵢ·∂F/∂xᵢ (exact-ℚ verified by CRT + Dixon lifting, certificates
  preserved; see VERIFY-20261230-FU44) gives, since the socle functional
  τ annihilates the Jacobian ideal,
  τ(P²)/τ(detHess F) = −64/729. Under the plane-calibrated normalized
  pairing Q(P,P) = −(729/4)·τ(P²)/τ(detHess F) (normalization read from
  the peer module text), Q(P,P) = −(729/4)·(−64/729) = **16**, exactly.

Result record: `q2-result.json` (share folder `hodgebundle-20261230/`).

## Verdict

**Q2 SETTLED — norm 16 REPRODUCED via the FU44 pairing route, with
every link now our own exact computation.** The supertrace polynomial
no longer rests on any peer receipt: it is recomputed from the
serialized A, B and matches the FU44 input polynomial exactly, so the
FU44 pairing identity applies to the independently recomputed P, and
the normalization algebra yields 16 over ℚ. There is no route to the
norm independent of the pairing identity — the norm *is* a pairing
value — but both of its inputs (P, and the identity) are now verified
by our own instruments.

Still conditional, unchanged: the plane Koszul sign calibration
κ = +1 rests on the scroll-side comparison, exactly as the queue
records; it is not part of the norm-16 claim settled here.
