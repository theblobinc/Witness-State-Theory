# December 29 H2 word-operator import audit

## Provenance and compatibility

The supplied ZIP member and standalone `TwoTateWordOperators.lean` are byte-identical (SHA-256
`8822f75dab00bc5208c4c69a21569e580817a83756097618d1c44168e1bc9337`).
The supplied patch changes the parameter of `tateCoordinateDualEquiv` from a natural number to a
multiplicity function `ℕ → ℕ`. It is necessary but does not resolve the other build failures.
The original upload and patch are upstream evidence; preserve unchanged, not as compiled imports.

Verification used the existing pinned Lean 4.35.0 / Mathlib project on tbi-production-4
(`campaign/wst435/proj435`); the upload requested Lean 4.34.0-rc2, so this does not constitute
a build claim for the exact upstream toolchain.

## Stage 1

The supplied stage1 file failed because the sum of linear maps was not definitionally equal
to the coordinate sum. Explicitly evaluating the finite sum and then distributing the
rational product repairs the proof. Repaired `TwoTateStage1_Weight.lean` exit 0;
`#print axioms weightMap_apply` reports only `propext, Classical.choice, Quot.sound`.
File SHA-256: `265d05ab1a69e254f574f93f9a73577b5dd7a26982b590eb8b6ae56f82508091`.
Execution ID: `25e5cc328acb47be8c40319a293c71ed`.

## Full module

The one-line patch alone does not compile. Main issues:
- total weight simplification and update identities;
- finite-sum reindexing and interchange for adjointness;
- extensionality selecting basis vectors rather than arbitrary coordinate vectors;
- implicit word length, ring-valued sum and off-diagonal cancellation;
- residual fibre linearity and coordinate dual evaluation;
- finite set equivalences and sigma cardinality.

A standalone isolated word core was repaired rather than claiming the rest compiled.
This is a partial extraction, not a replacement for the entire uploaded module.

## Evidence boundary

The operators act on finite Boolean-word coordinate spaces over ℚ. Their algebraic identities
do not construct an algebraic cycle, identify a geometric Hodge realization, prove that the
auxiliary coordinate pairing equals the required geometric pairing, or show the rank allowance
on the image of lowering modulo the algebraic subspace. H2 is therefore not unconditionally
closed by these operator identities. The residual multiplicity spaces of the abstract two-Tate
model still need a geometric identification.

## Verified core result

The corrected standalone `TwoTateWordCore.lean` compiles under the server's pinned
Lean 4.35 project. It prints only `propext, Classical.choice, Quot.sound` for
`downAt_adjoint`, `downMap_adjoint`, `total_commutator`, and `raising_cutoff`.
Remote verification log: `/tmp/hodge-dec29-operators/core2.log`.
SHA-256: `da7e084ad419359df42d082ff5dac83da1769ee2e02dcff393e17e10d8c9d7dd`.
The core intentionally shares the original namespace and must not be imported alongside
a future repaired full module containing the same declarations.
