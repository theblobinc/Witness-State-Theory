# FU44 sign/pairing claims — cross-node exact-ℚ re-verification (queue item Q1)

Date: Dec 30, 2026. Lane: bhattacharjee-gamma-extraction-20261230
(claim on `docs/BACKEND-WORK-QUEUE-20261230.md` item Q1, appended
2026-12-30 23:20 -0700). Marker: claude-fu44-xnode-verification-20261230.

## What was claimed (peer session, follow-up 44)

`src/scroll_membership_certificates.py` (FU44) asserts, for the
seed-555 scroll quartic F (99 terms, degree 4) and the MF supertrace
polynomial P (461 terms, degree 6, serialized in
`witnesses/scroll-mf-matrices.json`, sha256
e9e3d99230ab2944ad0398925c716ffb01b97661a2a11b470966aabc614bb0ad):

1. Annihilator: for each of the six scroll quadrics q_j,
   q_j · P = Σ_i R_ji · ∂F/∂x_i with deg R_ji = 5 — i.e. q_j·P = 0
   in R_F(8).
2. Pairing: 729·P² + 64·det(Hess F) = Σ_i T_i · ∂F/∂x_i with
   deg T_i = 9 — hence τ(P²)/τ(detHess) = −64/729 and
   Q(P,P) = +16 under the plane-calibrated normalized pairing
   Q(P,P) = −(729/4)·τ(P²)/τ(detHess), given τ(detHess) ≠ 0.

Status before this pass: PEER CLAIMS. The peer module's own
annihilator synthesis route (numpy GF solves + CRT/Farey) had
returned `all_verified: false`; the main-chat FU44 lane adjudicated
that result in `docs/VERIFY-20261230-FU44.md` as a synthesis
inconclusive (CRT/Farey reconstruction never became feasible within
max_primes = 60; all 60 modular solves consistent; exact-ℚ
verification never reached) and settled both identities with
independent drivers (CRT with pivot-agreement filter; Dixon p-adic
lifting cross-check) on prod3, preserving certificates on the
recurrence share (`fu44verify-20261230/`). This pass is the queue's
acceptance test for Q1: an independent exact-ℚ recomputation,
cross-node byte-identical.

## This pass (independent, cross-node, exact ℚ, no numpy)

Driver `fu44x_verify.py` (share folder `bhatt-gamma-20261230/`,
sha256 7648513317b17bfd08571f9bf63226959d703743b01c3b83b815b7329084ec5e)
imports nothing from the peer modules. Its sparse polynomial
arithmetic over `Fraction`, partial derivatives, and Hessian
determinant (Leibniz expansion over ℚ, cross-checked by exact point
evaluations at (1,2,3,4,5,6), (2,−1,1,3,−2,1), (1,1,−1,2,0,3)
against the determinant of the evaluated Hessian) are its own.
Inputs (F, the six quadrics, P) were extracted from the tree's
defining sources by `fu44x_extract.py` (sha256
1d7e71b96ccc0d81c7418a403c3a8d374c9e158d7d2349ca04bc44e0b339d7b5)
and compared against the main-chat lane's `fu44-inputs.json`
(sha256 8cf78215abaf5a73ac49e51c59fc7599c710414fba098c4045c03b9fa8983a10):
F, P, and all six quadrics agree exactly (receipt
`fu44x-extract.json`). The driver then verifies the PRESERVED
certificates by exact substitution over ℚ:

- Annihilator certificates `fu44verify-20261230/fu44-certificates.json`
  (sha256 9a81e320aedc7c9afd36058e0d7ef428038c7a712d4f6c54884ec683379e3eea):
  for every j = 0..5, Σ_i R_ji·∂F/∂x_i = q_j·P exactly.
  Certificate term counts per quadric: 1172, 1172, 1177, 1172,
  1177, 1183 — identical to the counts recorded by the main-chat
  lane. All six VERIFIED.
- Pairing certificate `fu44verify-20261230/fu44-dixon-pairing-cert.json`
  (sha256 42da6f5885c044fff890a9abdbc5e0a35f33c36b0790bd9d2e77b7f2b2abbc7e):
  Σ_i T_i·∂F/∂x_i = 729·P² + 64·det(Hess F) exactly, with
  det(Hess F) recomputed by this driver (6,188 terms, degree 12;
  3/3 evaluation cross-checks pass). Certificate: 6,187 terms.
  VERIFIED.
- Consequence arithmetic: −(729/4)·(−64/729) = 16 exactly, so the
  pairing identity gives τ(P²)/τ(detHess) = −64/729 and
  Q(P,P) = +16 under the stated normalization, conditional on
  τ(detHess) ≠ 0 (next section).

The identical driver ran on prod3 (PID 725716) and on vm1
(PID 57672); the two canonical result JSONs are byte-identical
(sha256 3718a6dbffa13005e69d6ae5e7608dea1e0f35881383d28494fb6bc2d97998d4,
817 bytes), satisfying the cross-node acceptance condition. No
floating point and no numpy anywhere in this pass. (First launch
of this driver crashed on both nodes at the certificate-loading
step: the preserved annihilator file wraps its six components in
one extra list level, which the loader did not expect. The loader
was fixed with a shape normalizer and both nodes relaunched; the
certificates themselves were never in question — the crash was in
this lane's parsing code, recorded here for the record.)

## The τ(detHess) ≠ 0 leg

This leg is NOT discharged by the two identities; it is the
smoothness/socle input FU44 itself states ("with tau(detHess) != 0
(smoothness certificate)"). Support in the record: (a) the
main-chat lane's Dixon run factored the pairing system (6,188 ×
12,012) over GF(10007) with rank 6,187 (`fu44-dixon-result.json`,
sha256 ca745ed59baaf167cdf61d34dd47955e6f82d516eea7a461105b4c9bfd99ba73),
so the degree-12 Jacobian quotient has dimension ≤ 1 over ℚ and
exactly 1 by the classical Hilbert series of the Jacobian ring of
a smooth quartic in P⁵ (socle degree 12, h = 1); (b) F is the
seed-555 quartic whose smoothness the scroll line's earlier work
certifies. On that basis τ(detHess) ≠ 0 is the standard socle
statement for this F. This lane additionally launched an
independent DomainMatrix rank computation of the same system over
GF(10007) (driver `fu44x_rank.py`, sha256
6aaee7f48a9440d85088dfbc2a0e5d2de5afc8bec1587ca6c4d3346f91f3cee2,
prod3 PID 645828; matrix built, nnz 544,544); at the time of this
writing its elimination is still running and its result, when it
lands, will be at `fu44x-rank-result.json` in the share folder. The
verdict below does not depend on it: it rests on (a) and (b).

## Adjudication of the numpy route's `all_verified: false`

Confirmed as a ROUTE-LEVEL artefact, not a property of the
identities. The peer module's annihilator synthesis never completed
reconstruction (sub-case (ii) of the main-chat lane's analysis:
CRT/Farey infeasible within 60 primes, consistent with pivot drift
across per-prime solves), so its exact-ℚ verification stage was
never reached and `per_quadric` stayed empty. The identities
themselves are true over ℚ — established by the preserved
certificates under two independent synthesis routes (CRT + Dixon)
and re-established here by independent cross-node exact
substitution. This pass takes no position on the peer module's
code, only on the mathematical claims.

## Verdict — Q1

- Annihilator identities (all six quadrics): VERIFIED over ℚ.
- Pairing identity: VERIFIED over ℚ.
- Q(P,P) = +16: FOLLOWS under the plane-calibrated normalized
  pairing, given τ(detHess) ≠ 0 (supported as above). The plane
  Koszul sign calibration κ = +1 remains conditional on the
  scroll-side comparison, exactly as FU44 frames it; that
  calibration is queue item Q2's territory, not part of what these
  two identities assert.
- FU44's sign/pairing claims are CONFIRMED as mathematical claims.
  The peer module's own `audit()` output remains whatever its
  synthesis routes produce at runtime; the claims are settled by
  the preserved certificates, not by rerunning the peer's solver.

Receipts (share folder `bhatt-gamma-20261230/`): `fu44x_verify.py`,
`fu44x_extract.py`, `fu44x_rank.py`, `fu44x-inputs.json`,
`fu44x-extract.json`, `fu44x-result-prod3.json`,
`fu44x-result-vm1.json`, `fu44x-prod3.log`, `fu44x-vm1.log`,
`fu44x-rank-progress.log`. Results JSON landed beside this doc as
`docs/FU44-XNODE-RESULTS-20261230.json` (the byte-identical
canonical result).


## Dated note - Dec 31, 2026 (work_id hodge-lean-bookkeeping-reconcile-20261231)

The DomainMatrix rank recomputation (fu44x_rank.py) never landed a result
file: fu44x-rank-result.json is absent from the recurrence share as of
Dec 31, 2026; fu44x-rank.log and fu44x-rank-progress.log in the share
folder bhatt-gamma-20261230/ end at the matrix-build stage (p=10007,
rows=6188, cols=12012, nnz=544544, build done, elapsed 170s). The verdict
above does not depend on that recomputation and is unchanged. Full
record: docs/LEAN-BOOKKEEPING-RECONCILIATION-20261231.md.
