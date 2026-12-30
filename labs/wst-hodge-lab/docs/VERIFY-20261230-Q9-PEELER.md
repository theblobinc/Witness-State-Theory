# Q9 signed-cancellation peeler replay — VERIFY-20261230-Q9-PEELER

Date: Dec 30, 2026. Lane: Muse main-chat Hodge exact-computation bundle
(driver on prod3, receipts on the recurrence share folder
`hodgebundle-20261230/`). Item: lefttosolve queue **Q9** / Track A
deciding test — the signed-cancellation degree law (associate Item 1):
the claim that one residual liaison step lowers the signed degree pair
(deg Z⁺, deg Z⁻), with Δ = 4s − d² controlling the descent.

## Method (our own instruments only)

The upstream files were READ AS TEXT ONLY and never executed:
`signed_liaison_descent.py` (clone at upstream HEAD `7c99f327…`) and
`gorenstein_lll_descent.py` (33,974 B, sha
`2e7146b3cf9b680d11f8bd8cf876cac10ac8116091a69878bdc2d7a35eb46fe8`,
matching the Dec30I intake record). Driver: `q9_peeler.py` (share
folder, sha `baaf016b18c22d0ceecd4a9f0abe14172f5d941373440f61c01480380054c9b8`),
stdlib-only, exact integer arithmetic; every formula re-derived and
recomputed there. Result record: `q9-result.json` (same folder).

Tree signed data used — the canonical quartic-fourfold anchors
(s = c₂(N) via s = 7d + 2(H·K) + K² − e; Δ = 4s − d²):

| surface | d | s | Δ |
|---|---|---|---|
| CI K3 | 4 | 4 | 0 |
| plane P₂ | 1 | 7 | 27 |
| quadric Q₂ | 2 | 10 | 36 |
| cubic scroll S(1,2) | 3 | 15 | 51 |
| quartic scroll S(2,2) | 4 | 20 | 64 |

(Plane and scroll values agree with review #4's tree-side record:
[P]² = 7, Δ(P) = 27; [S]² = 20, Δ(S) = 64.)

## Test A — CI link algebra: Δ is exactly invariant

One CI link step on a quartic fourfold: d′ = 4k − d,
s′ = 4k² − 2kd + s. For all five anchors × k = 1..6 (where d′ > 0):
**Δ′ = Δ in every case — zero violations.** The discriminant is a
link invariant; it cannot by itself drive degree descent.

## Test B — the upstream construction unwinds (by construction)

Inflating the plane and the scroll by the even link schedule (5, 6, 7)
gives the signed pair (deg Z⁺, deg Z⁻) = (23, 20), deg sum 43, with
Δ unchanged (27, 64). The greedy peel (pop a recorded link only when
the current degree exceeds 2k) descends strictly, 43 → 13, ending at
(5, 8), then stalls: the next recorded links would *raise* the degree.
So the peeler descends exactly when it is unwinding a previous
inflation in the regime d > 2k — it certifies the arithmetic of its own
construction, nothing about an arbitrary residual step.

## Test C — DECIDING: one fresh residual step on the minimal pair

Apply one CI residual liaison step with carrier k = 1..6 to the
minimal signed pair Z⁺ = plane (d = 1), Z⁻ = scroll S(2,2) (d = 4),
i.e. a step that is *not* the inverse of a recorded inflation:

- plane: d′ = 3, 7, 11, 15, 19, 23 — degree **rises** for every k.
- scroll: d′ = 0 (invalid), 4, 8, 12, 16, 20 — never lowers.

**No single CI residual step lowers either component.** A step lowers
degree iff the current degree satisfies d > 2k for the chosen carrier;
on a minimal pair no admissible carrier does this.

## Test D — Gorenstein non-CI step on the scroll+plane pair

Peel the plane off the scroll (disjoint pair, [S]·[P] = 0, review #4
record). Transition law Δ′ = Δ + Δ(P) − 2(4[S]·[P] − d_S·d_P),
cross-checked in the driver: residual class has d = 3, s = 27,
**Δ = 99**. Degree lowers 4 → 3, but **Δ rises 64 → 99 (+35)** — the
(Δ, deg) lexicographic descent the degree law needs fails on this
step: the residual is a virtual class whose discriminant is *worse*
than the scroll's, and Δ = 99 is on no canonical anchor.

## Test E — spiral-criterion shadow (scroll+plane, ν = 0)

The spiral criterion (associate idea, formalized Dec 30, 2026):
inward-flow non-overlap = injectivity of the flow map / positive
reach; it certifies a liaison step as a genuine embedded link and
does NOT prove degree descent. The tree contains no flow or embedding
data, so the geometric statement itself is **not testable from tree
data**; what is testable is its algebraic shadow at non-overlap
ν = ⟨P, S⟩ = 0, computed with the full Gram matrix:

- Union: d = 5, s = 7 + 0 + 20 = 27, **Δ(P + S) = 83**
  (= 27 + 64 + 2(4·0 − 1·4) = 83 ✓, both routes agree).
- Peeling the plane off the union leaves the scroll: Δ 83 → 64,
  strict drop ✓ (cutoff check 2·d_P·d_S = 8 < Δ(P) = 27).
- Peeling the scroll off the union leaves the plane: Δ 83 → 27,
  strict drop ✓ (8 < Δ(S) = 64).

The ν = 0 non-overlap shadow **passes**: at genuine non-overlap both
peel directions strictly lower Δ. Note the contrast with Test D —
peeling a component out of a *union* (ν = 0) is not the same operation
as forming the signed *difference* class, whose effective overlap is
ν = ⟨P, S − P⟩ = −7, not 0.

## Verdict

**Q9 SETTLED as a test — the degree law as a general one-step law is
REFUTED by the numbers above.** One residual liaison step does not in
general lower (deg Z⁺, deg Z⁻): on the minimal signed pair every CI
carrier raises or fixes the degree (Test C), and the Gorenstein step
that does lower a degree raises Δ instead (Test D). What survives is
the exact characterization: degree descent holds precisely in the
unwinding regime d > 2k, with Δ link-invariant throughout (Tests A–B),
and the ν = 0 non-overlap discriminant drop for unions (Test E). A
geometric hypothesis that supplies, for a general signed cycle, a
realizable carrier in the descending regime is still missing — the
Dec30g verdict NEEDS_GEOMETRIC_STEP stands, now with a concrete
counterexample family delimiting where the law fails. The
Miranda–Morrison / OSCAR oracle cross-check remains available but is
no longer the deciding test for the step law; it would bear on
embedding counts, not on Tests C–D.
