# Kalmár global inverse task — supplied-input audit

This records an independent audit of the collaborator's new uploads (not a proof of the Hodge conjecture).

## Lean inputs and compiler status

Pinned server toolchain: Lean 4.35.0, Mathlib environment at
`campaign/wst435/proj435`.

- `HodgeKalmarPrimeGridCandidate.lean` SHA-256
  `b867893a91f137d866ea325a8e7ee4a9c85fc4491c0ac7a47c42cb99d556aa10`
  supplies the product candidate and its boundary evaluations.
- `HodgeKalmarPrimeGridTarget.lean` SHA-256
  `0c69acf4e9502fdfe015b8d47c956bd10a51042d9f821d4c6e0db35397eea5f3`
  defines the target proposition only. It does not prove the univariate recurrence.
- Both were checked together via `lake env lean --stdin` (single Mathlib import,
  otherwise unchanged), exit 0, no warnings/errors.
- `HodgeKalmarTwistedRecurrence.lean` (supplied SHA-256
  `c068e12b977c6721bc584852e410fbdb1dd81555c3ad0dc8c421f29283700605`).
  Existing server draft compiled successfully. Both `eval_recurrence`
  and `eval_unique` report only `[propext, Classical.choice, Quot.sound]`.
  The existing draft contains two unused-variable warnings and a deprecated tactic
  name; none change the recurrence or introduce sorryAx.

The proposed all-n identity is a separate arithmetic theorem. As stated in the
supplied task, for n ≥ 1 the candidate is the product of (1-p) over distinct
prime divisors p of n. This is consistent with the Dirichlet inverse of the
totient and can be proved by arithmetic-function convolution and recurrence
uniqueness, without any geometric assumptions.

## ZIP and replay

`kalmar_global_inverse_task.zip`, SHA-256
`dba5c17c8469796648dd1028246589f5826e1a6298dcb4f22b7345ba1b6f6563`,
contained docs, one pure standard-library Python oracle and a regression JSON.
The oracle was extracted by its fixed internal filename, inspected, and replayed.

    python3 kalmar_global_inverse_oracle.py --max-n 50000 --max-exponent 3 \
      --json-out kalmar-global-inverse-regression.json

Independent result: 50,000 positive inputs checked, 50,000 convolution residuals
checked, 80 prime-grid points checked, zero mismatches, zero nonzero residuals.

This is finite exact-integer evidence. It is not a proof of the all-n theorem or
an algebraic-cycle realization theorem.

## Separate degree-114 Fourier arithmetic

The new `HodgeFermat114StandardDivisorFourier.lean` formalizes the exact table
functions from the prior explicit standard-divisor argument. Both full sums
are -12996; normalized projection pairings are -57 and -38, with no
floating-point arithmetic, no sorry, no project axioms, and no native_decide.
Pinned Lean compile succeeded, with only unused-variable/simp lint warnings.
The two terminal pairing theorems have axiom sets
`[propext, Classical.choice, Quot.sound]`. The actual intersection table must
come from the geometry of the explicit quadratic/cubic curves, as explained
in the previous mathematical note; it is an explicit premise rather than a
formalized Chow-level statement in this module.
