# Q9 — Orbit-support gate fix verification (Dec 31, 2026)

Work identity: `hodge-q9-gate-fix-verify-20261231`. Queue item Q9 in
`docs/BACKEND-WORK-QUEUE-20261230.md` stood STANDBY on the scroll lane's
gate fix: `poly_is_rational_hodge_target` was an orbit-support gate, not
a rational Betti gate, because the quartic monomial x0²x2²x4² passed it
while `single_monomial_is_rational` is False for that monomial (its
Galois orbit has size 2). The agreed fix was to rename the gate to
reflect orbit support, add a separate rational Betti descent gate, and
add a regression test on exactly that monomial. This note records the
verification of that fix by effect. No peer scroll files were edited by
this lane; the verification ran the committed code as shipped.

## The fix is present in the committed tree

Reading the live source of `src/apolarity_extractor.py` (sha256
`f1c6c3fbaec14f37322eb9c4ec737ed3b85e4e05f67c37109b5b0387117d8cbc`)
shows all three parts of the fix in place. The orbit-support gate is
renamed `poly_passes_hodge_orbit_support_gate` (line 346), and its
docstring states plainly that it is a support condition only and does
not imply that the polynomial represents a rational Betti class. The
separate descent gate is `rational_betti_gate_level` (line 381),
returning FAILS_ORBIT_SUPPORT, PARTIAL_ORBIT,
ORBIT_CONSTANT_CANDIDATE, or SINGLE_MONOMIAL_RATIONAL, with
`single_monomial_is_rational` at line 371; its docstring records
honestly that ORBIT_CONSTANT_CANDIDATE does not certify full Betti
descent, because Gauss-sum coefficient compatibility between orbit
members is not checked there. The old name
`poly_is_rational_hodge_target` no longer exists anywhere in the live
module (it survives only in the pre-fix backup
`src/apolarity_extractor.py.bak-preQ3`). The regression test
`test_rationality_gate_quintic_negative_sextic_positive` in
`src/test_apolarity_extractor.py` (sha256
`c2009fe23361409f32084e62fc13384cdda8d1bc6d220e05b0f4f1e4f8cba217`)
covers the deciding monomial and the quintic negative case. A git
status check on both files returned no modifications, so the fix is
committed tree state (the gate work landed in the follow-up 39 and
follow-up 43 commits), not an uncommitted working copy.

## Deciding regression, run cross-node

The deciding cases were executed with exact rational arithmetic
(Python standard library only) as two parallel detached jobs, one on
prod3 and one on vm1, against the staged module copied from the tree
(share folder `q9-verify-20261231/`; driver sha256
`1c10e23fb9075fa152f4e20da39da831b72d284e2029a4758d247283abba828e`).
Both nodes produced byte-identical output (sha256
`db470915bfc4474c805f73097e8c4fbb123a9e66d17bfbe64fb4ac056332c0ce`):

- The quartic monomial x0²x2²x4² passes the orbit-support gate
  (True), its Galois orbit has size 2, it is not a rational single
  monomial (False), and the descent gate classifies it PARTIAL_ORBIT —
  that is, it FAILS the rational Betti descent gate while its
  orbit-support status is reported separately and correctly.
- The full orbit sum of that monomial with its Galois partner, with
  constant coefficients, is classified ORBIT_CONSTANT_CANDIDATE, so
  genuine orbit-constant targets still pass the descent gate to the
  candidate level.
- The Fermat quintic Σ negative regression is still rejected: the
  monomial with character (1,2,2,2,4,4) is not Hodge type (the
  character sums 15 vs 20 obstruction), Σ itself reduces into the
  degree-9 piece and contains that monomial, the reduced Σ fails
  orbit support (False), and the descent gate returns
  FAILS_ORBIT_SUPPORT.
- The sextic positive control passes: the reduced strong-Lefschetz
  σ at degree 6 passes the orbit-support gate.
- The fix's own shipped regression test function passes on both
  nodes, and the old alias is absent from the module namespace.

## Verdict

Q9 is DONE: the gate fix is present in the committed tree and behaves
exactly as the acceptance test requires on the deciding case. Scope
note: this verifies the gate's naming and classification behaviour;
ORBIT_CONSTANT_CANDIDATE remains, by the gate's own documentation, a
candidate level rather than a certified rational Betti membership,
because the Gauss-sum descent compatibility is a separate check that
no part of this fix claims to perform. Computational verification
evidence, not a proof.
