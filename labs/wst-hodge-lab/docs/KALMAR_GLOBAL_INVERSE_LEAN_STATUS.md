# Signed Kalmár recurrence: all-n Lean proof

Status: **kernel-verified under the pinned Lean 4.35.0 and Mathlib toolchain**.

The full source preserves the collaborator's exact uploaded
`HodgeKalmarTwistedRecurrence.lean` byte-for-byte as its prefix and appends
the new proof. The separate `.tail` contains just the extension, for appending
to the same verified recurrence module rather than introducing a conflicting
copy of `WST.Hodge.KalmarTwist.eval`.

## Verified theorems

1. `phiZ_zeta`: totient * zeta = id.
2. `idZ_muI`: id * (id pointwise-multiplied by Möbius) = 1.
3. `phiZ_weight`: totient * weight = 1, where weight = zeta * (id pointwise-multiplied by Möbius).
4. `weight_eq_eval`: convert convolution to the recurrence, separate d=1,
   identify its filtered range with the proper divisors, and use the existing
   recurrence uniqueness theorem.
5. `weight_primeProduct`: use multiplicativity and the Möbius prime-power
   values to identify the candidate with the product over distinct primes.
6. Main public theorem `WST.Hodge.KalmarTwist.eval_neg_one_prime_product`:

```lean
theorem eval_neg_one_prime_product (n : ℕ) (hn : 0 < n) :
    eval (-1) n = ∏ p ∈ n.primeFactors, (1 - (p : ℤ))
```

## Exact build receipt

- Host: tbi-production-4.
- CWD: `/datastore2/xavi-wg/math/Witness-State-Theory/campaign/wst435/proj435`.
- Command: `/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lake env lean /tmp/hodge-pass4-global.lean`.
- Return code: 0.
- Duration: 12.273 s.
- Timed out: false.
- Execution ID: `1c605698662f4064b1edcf323cda7c77`.
- Full-source SHA256 (verified identical locally and on server):
  `95cec1ad2034a9fa82ddc8b5aeb78ed32bd18e774dae28ad6949bd86ba6c980f`.
- Extension-only SHA256:
  `75d36bedb76fa8e46427de50876755de5a1e4bf7d6253f2f774aab06911e5678`.

```text
'WST.Hodge.KalmarTwist.eval_neg_one_eq_weight' depends on axioms: [propext, Classical.choice, Quot.sound]
'WST.Hodge.KalmarTwist.eval_neg_one_prime_product' depends on axioms: [propext, Classical.choice, Quot.sound]
```

No sorryAx, custom axioms, or native_decide appear in the proof.
Initial compiler feedback was resolved: integer cast simplification,
left versus right antidiagonal divisor projection, explicit prime hypothesis,
and the final subtraction identity. One intermediate build had MCP timeout,
but the final direct successful build above supersedes that pending status.

The arithmetic mathematical proof in KALMAR_GLOBAL_INVERSE_PROOF.md and
50,000-input regression remain independent evidence. Neither this all-n
arithmetic theorem nor the regression resolves any geometric Hodge-cycle
realization issue.

## Integration

Append the verified extension to the existing recurrence on the main server
after confirming its byte-for-byte match with the uploaded prefix; then push
from that checkout. Avoid changing the original recurrence's definitions or
creating duplicate definitions in a sibling module.
