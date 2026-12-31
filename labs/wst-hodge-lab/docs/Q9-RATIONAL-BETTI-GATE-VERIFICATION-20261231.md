# Q9 Verification — rational Betti gate rename + descent gate (Dec 31, 2026)

Queue item Q9 of `docs/BACKEND-WORK-QUEUE-20261230.md`, claimed by
`wcas-r3-chain-fix-20261230` (2026-12-31 02:24 MST) after its trigger was verified present.
Verification only; no peer files were edited.

## Trigger (verified present)

The P0 fix assigned in `docs/REVIEW-20261230-COORDINATION.md` has landed in
`src/apolarity_extractor.py`: the old gate name `poly_is_rational_hodge_target` occurs **0 times**
in the file (and no file in `src/` or `tests/` references it anymore), and the file now defines
`poly_passes_hodge_orbit_support_gate` (the renamed orbit-support gate, docstring: "a SUPPORT
condition only: it does NOT imply the polynomial represents a rational Betti class") and
`rational_betti_gate_level` (a separate levelled gate). The module is pure stdlib
(`json`, `fractions`, `itertools`); the copy used for verification was sha-verified against the
tree original.

## Acceptance test (independent runs, prod3 + vm1, byte-identical)

Verification script: `results/r3chainfix-20261230/q9verify.py` (staged copy in the qualification
staging `fix/q9verify.py`); full output: `results/r3chainfix-20261230/q9-verify-output.txt`
(sha256 prefix `2d934362e724f25d`). Identical output on prod3 and vm1.

- **Regression case decides correctly.** The quartic monomial x0²x2²x4² (exponent tuple
  (2,0,2,0,2,0), hyp_deg 4): orbit-support gate = **True** (reported separately), Galois orbit
  size = **2**, `single_monomial_is_rational` = **False**, and
  `rational_betti_gate_level` = **PARTIAL_ORBIT** — it does NOT pass as a rational Betti class.
  Under the old gate this same monomial passed as a "rational Hodge target"; the conflation is
  fixed.
- **Genuine rational target still passes.** The central monomial x0x1x2x3x4x5 ((1,1,1,1,1,1),
  singleton orbit): support True, `single_monomial_is_rational` True, level
  **SINGLE_MONOMIAL_RATIONAL**.
- **Orbit-constant sums are candidates, not certificates.** The full orbit sum
  {(2,0,2,0,2,0):1, (0,2,0,2,0,2):1} levels at **ORBIT_CONSTANT_CANDIDATE** — whose docstring
  states plainly that Gauss-sum coefficient compatibility is NOT certified and the level is not a
  proof of rational Betti membership. The same orbit with unequal coefficients levels at
  PARTIAL_ORBIT.
- **Consistency sweep.** All 141 degree-6 monomials with entries ≤ 2 in 6 variables (the Fermat
  quartic Jacobian-ring basis): level is FAILS_ORBIT_SUPPORT exactly when the support gate fails,
  and SINGLE_MONOMIAL_RATIONAL exactly when support holds and the monomial is rational —
  **0 inconsistencies**.
- **The fix's own test suites pass.** `tests/test_fermat_rational_descent.py` and
  `tests/test_rational_descent.py` both run rc 0 ("OK", unittest) on prod3 with the tree `src/`
  on PYTHONPATH.

## Verdict

**Q9 VERIFIED.** The rename, the separate descent gate, and the regression behaviour all check
out by effect: orbit support and rational Betti status are now reported separately, the P0
regression case (x0²x2²x4²) fails the descent gate while passing support, genuine rational
targets still pass, and the gate's own documentation does not overclaim the candidate level.
One honest scope note: `rational_betti_gate_level` certifies line-level rationality for single
monomials and candidacy for orbit-constant sums; full Betti descent (Gauss-sum compatibility
between orbit members) remains, by the gate's own statement, uncertified — so WCAS consumers
may use SINGLE_MONOMIAL_RATIONAL as a descent pass and must treat ORBIT_CONSTANT_CANDIDATE as a
candidate only.
