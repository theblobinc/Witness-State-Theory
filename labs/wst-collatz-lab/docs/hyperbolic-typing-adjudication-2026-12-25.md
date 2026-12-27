# Adjudication — Hyperbolic Inequality Typing + four Branch-2 / P1-X levers

Source: two pastes from Hugh via another AI session, Dec 25, 2026, ~3:20 AM.
Status: candidate input, adjudicated against the lab's CURRENT state (through
run 676). The pastes are framed against the run-637 state; several of their
targets have since been discharged or reshaped by the prefix-residue line
(runs 666–676). Nothing below restarts or renumbers verified work.

## The frame correction (read first)

- The pastes address "Branch 2 of P2" and "P1-X" as they stood at run 637.
  Since then: B′ was reduced to C1 (run 672), C1's S′ side was discharged
  analytically (run 673), gap condition (ii) was discharged for all 106/106
  genuine classes via regimes B′/C-a/C-b (runs 674–675) and unified in Lean
  as `gap_of_any_regime` (run 676). The open core is now: the UNIVERSAL
  word-level form of (ii), the full Lemma A bridge, and P1/P2 themselves.
- Census count is 36,021 classes (the paste says 36,020); the genuine
  first-crossing set is 106 classes; the hard cell is 2,356.
- Run 676 KILLed standalone binding as the P1-X mechanism ((306,485) joining
  (53,84) and (12,19)): "the obstruction must live in genuine-trajectory
  realizers." Lever 2 below is that named redirect, arrived at independently.

## Hyperbolic typing — adjudication

The conjugate pairing (x, y) = (D − P, r) with non-descent ⟺ (D−P)·r ≤ S is
a correct restatement of the exclusion geometry, and the growth-type tag
vocabulary (Linear kP / Exponential 2^A / Hyperbolic (D−P)·r ≤ S) is the
portable win: as WCAS signature annotations they statically block unifying a
linear bound with a hyperbolic obstruction. ADOPT as tag vocabulary.

Branch 1 as stated is largely territory already covered: the envelope
S ≤ kP/3 is the lab's own discharged bound (run 673: 3S′ ≤ k′P′ on proper
prefixes), and the large/small regime split exists (run 668). One correction
to the paste, checked arithmetically against STATE parameters: the paste
claims n0=63 "sat in Branch 1 with a huge gap". For (63,34,54): P = 3^34,
D = 2^54, (k+9)P ≈ 7.2e17 > 9D ≈ 1.6e17 — under the paste's OWN pivot this
class is Branch 2, not Branch 1; and on the envelope alone (D−P)·R_g ≈ 8.4e16
< S ≤ 1.9e17, so the hyperbolic bound does NOT separate the binding class.
That is exactly why run 669 needed prefix-residue forcing. The hyperbolic
lemma is still worth formalizing (it clears the genuine large-gap regime in
one citable step), but it must not be expected to touch the binding classes.

## The four levers — disposition

1. **Endpoint squeeze (n_k ≥ 3) — TEST FIRST.** From the closed form
   3^k·r + S_k = 2^{A_k}·n_k with non-terminal n_k ≥ 3: S_k ≥ 3D − P·r,
   paired against non-descent (D−P)·r ≤ S_k. Algebra verified against the
   closed form. Open question is applicability: the lab's live machinery is
   in PREFIX quantities (S′, D′, P′ at k−1), the paste's in full-word
   quantities. First test: evaluate both forms across the 106 genuine
   classes and the k ≤ 22 word datasets; report exercised counts and any
   exception by name. If the prefix form holds, it is a candidate ingredient
   for the universal word-level proof of (ii) — the run-676 redirect target.
2. **Backward prefix-consistency for P1-X — ADOPT as the P1-X line.** This is
   run 676's own conclusion (obstruction lives in genuine-trajectory
   realizers) stated as a construction: for the (53,84) convergent word's
   minimal realizer, find the first prefix j < 53 where n_j < n_0 or
   2^{A_j} > 3^j. Turns P1-X into a prefix-obstruction question. Queue after
   lever 1 (shared datasets).
3. **Slack-adjusted potential Φ(W_k) — CANDIDATE, inside the (ii) attempt.**
   Note the discipline from run 673: the CONSTANT bound S′ ≤ 4P′ was KILLed
   (ratio grows, worst words (1,2)-repeating). A slack-adjusted potential is
   a different claim and stays a candidate until it survives the same
   enumeration that killed the constant form.
4. **CEGIS loop — ADOPT as tooling, verdict-gated.** Runs 672–676 already
   worked this shape by hand (candidate → census test → Lean theorem in the
   modular tree). Automating propose/test/stub is a throughput upgrade.
   Gates, binding: exercised > 0 and 0 exceptions before a stub is emitted;
   stubs land as candidates for the lab's verdict, never auto-promoted —
   lemma volume is not convergence under the lab's own metrics.

## Queue (for the lab's next runs, in order)

(a) Lever 1 squeeze test, both forms, named exceptions. (b) Lever 2 (53,84)
prefix-failure trace. (c) Hyperbolic growth-type tags into the WCAS
signature vocabulary. (d) Lever 3 Φ tested against the run-673 enumeration
that killed the constant bound. (e) Lever 4 CEGIS scaffolding around the
existing kernels + modular Lean build, stubs verdict-gated. Throughout:
computational evidence is never labelled proof; P1/P2 remain OPEN.
