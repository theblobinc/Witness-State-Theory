# Innovation gate / backward generator assessment

2026-12-29. Response to the associate's sigmoid, gradient-hypergraph,
innovation-gate, and backward universal-approximator suggestions.
No new Hodge theorem is claimed.

## Short answer

Yes, this can be managed as a **candidate-generation system with an exact
certifier**. It cannot be managed as a proof by a neural network,
universal approximation, gradient descent, or increasingly small dyadic
boxes.

The useful separation is:

1. a backward generator proposes finite algebraic data; then
2. an exact checker verifies the data.

The generator may be a neural model, a symbolic search, a finite graph
search, or a human guess. Its provenance and confidence do not enter
the proof. Only the exact output matters.

## What "innovation" means rigorously here

No definition of "innovation gate" was found in the workspace, so this
note uses the following lab-local definition, already implemented in
`src/fermat_stickelberger_certificates.py`:

> The innovation of a target signed profile at a generator tier is its
> class modulo the span of profiles already generated at that tier.

It is zero exactly when the target profile lies in the current span.
If it is nonzero, the gate opens the next tier: longer Hodge words,
another conductor stratum, or another family of correspondences.

This is the exact analogue of "the next integral does not follow the
previous derivative": the current generator model predicts a span, and
the quotient residual is the genuinely new information. In this finite
setting the residual is computed by rational row reduction, not by a
floating forecast error.

Observed gates in the current audit:

- degree 25: length-4 profiles have rank 0 against a 2-dimensional odd
  kernel; length-6 profiles close it;
- degree 35: cumulative ranks are 0, 3, and 5 at lengths 4, 6, and 8,
  so the gate must open twice;
- degrees 6, 8, and 9: length-4 profiles already span the odd kernel.

The script returns `innovation_tiers` and
`innovation_gate_first_zero_tier` for every decomposed word.

## The composite row-count obstruction

For composite `m >= 6`, the odd Stickelberger system has
`phi(m)/2` independent unit rows but `floor((m-1)/2)` signed-profile
columns, and the row count is strictly smaller. Hence its rational
kernel is nonzero for every such `m`. Clearing denominators and
lifting a nonzero signed kernel vector gives a non-complementary
Fermat Hodge character in some even dimension.

This is a rigorous limitation of the complementary-pair certificate
method. It is **not** a counterexample to the Hodge conjecture:
the extra Hodge direction may still be algebraic for another reason.

The exact audit records `odd_matrix_rows_phi_over_2`,
`odd_matrix_columns`, and `row_count_forces_nonzero_odd_kernel` for
every degree. Formalizing this dimension argument in Lean is a clean
next theorem, but it should not be confused with the harder task of
realizing the extra directions geometrically.

## What a backward universal approximator could actually do

A backward generator would start from a desired exact condition —
for example a signed profile, conductor, support bound, and nonzero
pairing — and propose:

- a finite residue word or signed-profile generator;
- equations for a candidate support or correspondence;
- a decomposition into known algebraic constructors; or
- coefficients for a known correspondence word.

That is inverse design / counterexample-guided synthesis. It could be
valuable search guidance, especially across conductor strata where
brute-force word enumeration grows quickly.

Limits are equally precise:

- Universal approximation controls sup-norm error on compact sets. It
  does not preserve integrality, exact kernel membership, irreducibility,
  support dimension, or cycle relations.
- The desired selection map may be discontinuous at exceptional loci.
  Those discontinuities are exactly where new algebraic components can
  appear, so smooth backward generation is least trustworthy there.
- A sigmoid network's algebraic form after `w = exp(-x)` does not
  transfer algebraicity to a Hodge class. For Stickelberger profiles the
  relevant algebra is already linear and integral; smoothness adds no
  exact information.
- If the generated candidate is only close to the kernel, it is not a
  Hodge character. If it is exactly in the kernel but has no supported
  geometric representative, it is still not an algebraic-cycle proof.

## Dyadic boxes versus exact positions

Dyadic boxes are useful in the sigmoid fold because interval operators
can certify existence and uniqueness of a generally irrational root.
They are the wrong primary object for Fermat signed profiles:

- vertices are integer multiplicity profiles;
- chambers are exact sign patterns of `c_a - c_{m-a}`;
- hyperedges are exact signed profiles of named Hodge words;
- a path is an equality in `Z^h` after an explicitly displayed scaling
  denominator.

Shrinking a box around a composite kernel direction cannot make the
kernel smaller. The rank drop is exact. What numerical workers may
experience as "smaller error, larger divergence" is ill-conditioning
near that rank drop; in exact arithmetic it appears as a larger
certificate height/denominator (for example the emitted degree-43
certificate has `D = 18146`) or, at composite degrees, as no pair
certificate at all.

The "infinite accuracy manifold" in this problem is the exact linear
kernel. Points merely near it are not on it.

## How to use the innovation, by priority

ChatGPT's recommendation is the right ordering: spend the next effort
turning kernel directions into geometric correspondences, not on more
prime certificates. Concrete order:

1. **Formalize the row-count obstruction.** DONE (same day): Lean
   `exists_nonpair_hodge_of_composite` / `no_cert_of_composite` in the
   staged Fermat file, 21/21 standard-axiom reports.
2. **Work conductor-first, with symmetry-breaking constructors.**
   Degrees 25 and 35 localize to conductors 5 and 5,7. But uniform
   divisor-degree lifts, Galois multiplication, permutations, and
   joins of paired words all preserve complementary-pair symmetry and
   therefore cannot produce a nonzero odd profile from paired inputs
   (ChatGPT third review). The symmetry-breaking arithmetic
   constructors now available are the distribution words
   `W_{p,q,a}` (Lean `distribution_identity` /
   `distributionWord_isHodgeChar`): they span the odd kernel exactly
   at odd composites to 43, saturated at 9, 25, 27 and index 2 at
   15, 21, 33, 35, 39. Geometrically the analogue is Aoki's standard
   cycles, not a larger orbit/join search.
3. **Generate backwards from the quotient, not from a picture.**
   Choose one nonzero innovation class in
   `ker(B) / span(generated profiles)`. Ask the generator for one
   explicit correspondence word whose signed profile hits that class.
   Certify the word exactly; if it fails, add the failed profile or
   support obstruction as a counterexample constraint and repeat.
4. **Separate three gate levels (implemented for 1-2).** Gate 1,
   rational innovation: profile in the Q-span. Gate 2, integral
   innovation: profile in the generated Z-lattice (integral
   coefficients; lattice index in saturation by maximal-minor gcd).
   Gate 3, geometric realization: an actual cycle/correspondence with
   its cycle-class interpretation in the target dimension. A neural or
   gradient proposal can help find candidates for Gate 1; it cannot
   substitute for Gate 2 or Gate 3. Degree 35 supplies the decisive
   regression test: gamma `[1,2,16,17,21,22,30,31]` passes Gate 1
   over the five distribution generators with all-half coefficients
   but fails Gate 2 (index 2), and saturates the lattice when it
   replaces one generator.

A practical first geometric experiment is degree 25 as a positive
control: its two distribution words are already integrally saturated
and Aoki (1987) gives standard cycles at prime-square degree, so the
task is to recover that construction's nonzero projections, then
audit whether the same constructor type separates conductors 5 and 7
at degree 35 (length-8 lane; the fourfold case there is already in
the literature). Scaling a signed profile is multiplicity scaling of
characters, not rational scaling of a fixed class, so transfer back
to the original dimension always needs its own geometric theorem.

## Admission rule for future AI-generated candidates

Every backward-generated candidate should be delivered as finite data:

1. exact residue word, support equations, or correspondence word;
2. claimed support dimension and cycle/boundary identities;
3. signed profile and conductor;
4. nonzero pairing value, where detection is claimed;
5. the precise classical theorem or already-certified constructor used
   for geometric realization.

Anything delivered only as weights, a loss curve, a floating residual,
or a shrinking box is a search lead, not lab evidence.

## Admission rule (tensor vs scaling)

Doubling a missing signed profile can place it in the generated
integral lattice at Gate 2. That is an arithmetic statement only.
A doubled character word is not automatically twice the cohomology
class it represents: under geometric transfer, concatenation can
correspond to a tensor (juxtaposition) product rather than addition,
so algebraicity of a tensor square does not imply algebraicity of
the original factor. A Gate-3 certificate is admissible only with a
genuine descent/cancellation theorem, an explicit correspondence
from certified cycles, or a new explicit (semi)standard cycle.
Profile doubling used inside the composite-obstruction Lean proof
is a parity device for constructing a non-pair Hodge *character*;
it is not a geometric realization step and must not be cited as one.
