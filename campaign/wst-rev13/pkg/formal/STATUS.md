# Formalization status

`WitnessCore.lean` is a first Lean 4/Mathlib formalization source for the
algebraic transport, quotient and projection statements. It is not a claim
of compiled verification. The release environment does not contain Lean,
Lake or Mathlib, so the source is **uncompiled and unverified**. It may need
minor elaboration or library-compatibility fixes. There are no `sorry`
placeholders or extra asserted axioms in this source; this does not substitute
for running the kernel. The contraction and closed-range results are proved
in the manuscript but are not formalized here. Full BRST/string theory is
outside this formal source.

To validate in a configured Mathlib project, copy the file into the project
and run `lake env lean WitnessCore.lean`. Archive the compiler version, exact
Mathlib commit, output, and exit status before promoting the formal status.

`WireKernel.lean` supplies a dependency-light typed semantic admission fragment
and transport theorem; it deliberately does not formalize ASCII tokenization,
the bijective offset grammar, the continuum proof, or the full BRST complex.
It is also **uncompiled and unverified**. The `lean-toolchain` file pins a
candidate compiler for this standalone source, not a Mathlib commit for the
larger `WitnessCore.lean`. A local executable search found no Lean or Lake;
a toolchain retrieval probe to GitHub failed with DNS resolution failure.
Run `lean WireKernel.lean` with the pinned toolchain and retain the output
before changing its status. The separate Mathlib-dependent file still needs
a compatible, pinned Mathlib project.

`CompositionKernel.lean` adds candidate rational interval addition,
nonnegative multiplication, intersection and strict-upper-exclusion soundness
lemmas for Chapter 11. It is Mathlib-dependent, not an ASCII parser or an
analytic-leaf proof. The composition executable is Python; no Lean result
is claimed. Neither Lean nor Lake is installed in the release environment.
To validate, run `lake env lean CompositionKernel.lean` in a pinned Mathlib
project and retain the compiler output. The proof-assistant status remains
**uncompiled and unverified** until an actual compilation succeeds.
