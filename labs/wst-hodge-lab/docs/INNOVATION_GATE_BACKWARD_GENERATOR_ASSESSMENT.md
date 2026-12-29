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

1. **Formalize the row-count obstruction.** This gives a clean,
   permanent boundary for the pair method for every composite
   `m >= 6`.
2. **Work conductor-first.** Degrees 25 and 35 are the smallest cases
   where surface profiles contribute nothing to the odd kernel. Their
   remainders localize to conductors 5 and 5,7 respectively, so
   divisor-degree Fermat data, finite power maps, diagonal-group orbit
   sums, joins, and Segre/product correspondences should be searched
   there before a generic neural generator is trained.
3. **Generate backwards from the quotient, not from a picture.**
   Choose one nonzero innovation class in
   `ker(B) / span(generated profiles)`. Ask the generator for one
   explicit correspondence word whose signed profile hits that class.
   Certify the word exactly; if it fails, add the failed profile or
   support obstruction as a counterexample constraint and repeat.
4. **Separate three certificates.** A complete new generator needs
   (a) the profile identity, (b) an integral/termination argument, and
   (c) geometric realization in the target dimension. A neural or
   gradient proposal can help find (a); it cannot substitute for
   (b) or (c).

A practical first experiment is degree 25: take the two conductor-5
odd-kernel directions, enumerate orbit/sum and join constructions from
degree-5 Fermat data, and test which ones produce the two missing
signed profiles before any length-6 abstract word is declared
geometric. Degree 35 then tests whether the same construction
separates conductor 5 from conductor 7.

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
