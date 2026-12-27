# Addendum — Baker typing, carry automaton, quotient cones, Farkas certificates

Source: Hugh via another AI session, Dec 25, 2026, ~3:25 AM. Companion to
hyperbolic-typing-adjudication-2026-12-25.md. Adjudicated against the lab
state through run 677 (Dec 25, 2026, 3:13 AM).

## Headline convergence

Run 677 — completed minutes before this paste arrived — independently
reduced universal (ii) to the zone a = 1, Pp/Dp in (3/5, 2/3) and recorded
that closing it "needs a Baker-type lower bound on G = 2*Dp - 3*Pp", with
wg-faiss book hits already surfaced on that quantity. Tool 1 below is that
exact step. Two independent lines arriving at the same named obstruction is
the strongest signal in this batch.

## Tool-by-tool disposition

1. **Baker / effective irrationality typing — ADOPT, first priority with
   Farkas.** GAP_DIOPHANTINE(k, C) typing with certificate k^C (D - P) >= P,
   giving U_Q <= (1/3) k^{C+1} (polynomial, via the discharged envelope
   S <= kP/3). Applies to run 677's residual zone directly: G = 2Dp - 3Pp
   for a prefix pair (Dp, Pp) = (2^{A'}, 3^{k'}) is the same linear form in
   log 2, log 3. BINDING CAVEAT: the specific constant (Rhin mu <= 5.125,
   hence the k^{-4.125} shape) is an external literature claim — per lab
   discipline it enters only as a checked, attributed leaf: verify the exact
   statement and constant against the corpus/literature BEFORE it is used
   inside any certificate. The typing and the polynomial-cap derivation are
   ours to prove in-tree; the measure constant is cited, not derived.
2. **Carry-propagation automaton — CANDIDATE, with corrections.** (a) The
   paste's density figures are wrong: mean a = log2(3) ~ 1.585 over steps
   with a in {1,2} forces ~41.5% ones / ~58.5% twos, not 63/37; the quoted
   1.7095 is log 2 / log(3/2), a different quantity. (b) The blanket claim
   R_g >= 2^{delta A} for small-gap words is FALSE as stated — genuine
   minimal realizers are often small (the census binding classes are
   realized by their own small n0). Growth must be conditioned on
   genuineness + first-crossing, which is what run 669's prefix-residue
   forcing actually proves. The automaton is a candidate formalization of
   that existing mechanism, not a replacement for it. (c) The carry state
   space as pasted ({0..3^k}) is not finite-small; a workable version needs
   the standard bounded-carry formulation. File as candidate; do not queue
   ahead of tools 1 and 4.
3. **Quotient-cone compression — ADOPT as tooling candidate.** Suffix
   equivalence (A_j, S_j mod 2^M) sharing feasibility cones is a natural
   extension of the lab's existing class machinery (the 36,021-class census
   is already a quotient). Relevant when the word-level (ii) attempt pushes
   past k = 22. No novelty claim — engineering.
4. **Farkas certificate emission — ADOPT, immediate.** Best structural fit
   in the batch: the lab's Lean environment is Mathlib-free core Lean where
   runs 674-677 already prove inequalities by hand-built omega +
   Nat.mul_le_mul combinations. Computing non-negative integer Farkas
   multipliers externally (Python/C harness) and emitting them as tiny
   omega-checkable certificates mechanizes exactly that pattern — zero
   search at elaboration. Wire it into the CEGIS queue item (e) of the
   companion adjudication: every verified squeeze (starting with the
   n_k >= 3 endpoint squeeze, lever 1) ships with its Farkas certificate.

## Queue update (merges with the companion file's queue)

(a) Farkas emitter prototype on the endpoint squeeze. (b) GAP_DIOPHANTINE
typing + verification of the Rhin constant against the corpus, aimed at run
677's residual zone (a = 1, Pp/Dp in (3/5, 2/3), G = 2Dp - 3Pp).
(c) (53,84) prefix-failure trace (unchanged). (d) Quotient-cone tooling
when word-level work passes k = 22. (e) Carry automaton only in its
corrected, genuineness-conditioned form. P1/P2 remain OPEN; computational
evidence is never labelled proof.
