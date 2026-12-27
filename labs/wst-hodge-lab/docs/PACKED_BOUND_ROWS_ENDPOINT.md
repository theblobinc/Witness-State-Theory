# From exact packed rows to an integer determinant

## Scope

The arithmetic bridge connects a packed full-rank certificate and signed
literal input certificate to integer determinant hypotheses. It does not
identify the literals with integral Betti evaluations of geometric cycles.

The older finite-field bridge was compiled on VM1 in the isolated project
`/tmp/wst-hodge-parallel-det-v1`. It uses Mathlib's square matrix
injectivity/unit criterion and the qualified natural-residue nullspace
theorem; no array checker or whole-matrix reduction is used.

## Proof chain

1. `HodgePackedZModBridge`: express natural dot products as finite sums in
   `ZMod p`. The checked natural-residue zero-kernel theorem implies
   zero kernel over the finite field. Linearity gives injectivity, hence
   nonzero determinant by Mathlib. This module works for 2 or 3.
2. `HodgePackedIntegerEndpoint`: signed remainder equalities imply
   entrywise agreement after the integer cast; `Int.cast_det` then
   identifies the determinant after reduction. The determinant's nonzero
   reduced cast gives a nonzero ordinary integer remainder by
   `ZMod.intCast_mod`. The mod-3 determinant may be 1 **or** 2. This module
   also composes the qualified determinant-annihilator and prime closure
   results under injective evaluations, matrix/cycle equality and the
   explicit annihilator.
3. `HodgePackedBoundRowsEndpoint`: ordered signed bound rows supply the
   ranked family and its exact integer entrywise remainders simultaneously.
   Consequently their associated integer minor has det mod 2 = 1, or det
   mod 3 != 0, respectively.
4. `HodgeSexticBoundMinorEndpoint`: directly instantiates the preceding
   theorem using named p=2 and p=3 assembled literal row families. The
   distinct names and offsets (-4 and -25) avoid accidental mixing of
   the two minors. This file is a concrete assembly candidate that must
   wait for the full rank and signed-input assemblies themselves.

## Remaining gates

- Qualify every distinct rank and input chunk and both exact assembly
  proofs (not only the namespace-specific proof templates).
- Compile and audit the concrete two-prime endpoint against those assembled
  declarations.
- Establish matrix/cycle equality with the actual integral Betti
  evaluation, evaluation injectivity, and the geometric Fourier
  annihilator. No claim of Chow surjectivity or full geometric proof is
  obtained from these arithmetic theorems alone.

Compilation and source/olean receipt status are recorded separately. A
draft or a successful execution without an axiom/hash readback is not a
qualified declaration.
