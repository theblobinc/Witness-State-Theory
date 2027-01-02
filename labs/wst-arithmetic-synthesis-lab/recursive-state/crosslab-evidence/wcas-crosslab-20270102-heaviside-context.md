# WCAS context note — step functions, Heaviside, operational calculus, Laplace transforms

- Staged: Sat Jan 2, 2027, 7:27 AM America/Whitehorse, at Hugh's direction in the main chat ("add this as context for wcas and wst, might be useful later since we already do a bit with operational calculus, heavyside transforms and laplace transforms").
- Source: `wcas-context-20270102-heaviside-step-functions-transcript.md` (same folder in crosslab-evidence) — video transcript supplied by Hugh, verbatim, provenance in its header. All claims LEAD until verified exactly; the items below are standard textbook material, recorded here as typed context, not as new results.

## Why this is programme-relevant

1. **The value at the jump is typed data, not a convention to collapse.** The transcript repeatedly hits the point that the value of a step function AT its jump "varies" by convention: Heaviside H(0) = 1/2 in the version shown, 0 or 1 in others; sgn(0) = 0 forced by the partition-of-the-line requirement; Woodward's rectangle function leaves the jump values undefined. Under DUO/witness discipline these are DIFFERENT typed states at the jump point (left-limit, right-limit, midpoint, undefined), and the choice is part of the witness record — exactly the no-bare-zero / typed-vanishing discipline applied at a discontinuity. Any operational-calculus or transform work in the tree should carry its jump-value convention explicitly in the witness state rather than inheriting a silent default.

2. **Heaviside's operational calculus is a foundations ancestor.** Treating d/dt as an algebraic operator, made rigorous by the Laplace transform, is the historical template for the programme's own move: formal operator manipulations first, exact verification as the grounding layer (Hugh, Dec 28, 2026: much of the Duotronics/WST foundation rests on radio-era operational material in the WCAS corpus; software-defined analogue circuits on any logical Turing machine). The transcript's worked example is the second shifting theorem: L{ H_c(t) f(t−c) } = e^{−cs} F(s).

3. **Finite indicator decompositions are the typed-signature form of a step function.** A step function = finite sum Σ α_i 1_{A_i} over a disjoint partition of the line. The sgn decomposition in the transcript shows the subtlety: covering the whole line forces an explicit term for the singleton {0} (coefficient 0) — the partition must account for the jump point as its own cell. That is a witness-completeness condition: every point of the domain carries a cell, including measure-zero ones.

4. **Gibbs phenomenon = a recorded failure of naive approximation at jumps.** Fourier partial sums overshoot jump discontinuities by a non-vanishing amount (~8.95% of the jump, the Wilbraham–Gibbs constant) no matter how many terms are taken. For any lab approximating discontinuous/witnessed data by smooth expansions, the overshoot at the jump is structural, not numerical error — it belongs in the error model, not in a convergence claim.

5. **Top hat / rectangle = difference of two shifted Heavisides.** Π(t) = H(t + 1/2) − H(t − 1/2): finite-support windows are built by signed cancellation of two unit steps — the same signed-cancellation shape the Hodge signed-cancellation / liaison-peel lane works with, in elementary form. Recorded as a type_match candidate at the level of shapes only; no transport claimed.

## Typed signatures extracted (for the atlas)

- Heaviside H_c: domain R → {0, j, 1} with j = value at the jump (typed: 0 / 1/2 / 1 / undefined); typed-zero behaviour: exact zero on (−∞, c), i.e. an "off" state with a named onset, not an asymptotic approach.
- sgn: R → {−1, 0, +1}; the zero at 0 is the partition-forced singleton cell.
- Indicator 1_A: the atom of the decomposition; step functions are its finite α-weighted sums.
- Square wave (period 1, ±1): odd, Fourier series (4/π) Σ_{odd n} sin(2πnt)/n; even harmonics vanish identically (typed cancellation by parity).
- Laplace transform: function of a complex variable s; shift theorem above is the transport rule for delayed onset.

## Open follow-ups (LEAD status)

- If the WCAS analogue/radio-handbook signature work (Mandate A7 tier P5) reaches the operational-calculus material, this note is the elementary reference point for the Heaviside/Laplace signatures.
- The jump-value typing in item 1 is a candidate cross-check for any WST treatment of discontinuous witnesses: a jump point whose left/right/midpoint states are not distinguished is a collapsed-typed-zero defect of the same family the programme already polices.
