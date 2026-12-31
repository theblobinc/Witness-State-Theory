# W3 bridge formalization — their H2 ⟺ our P2 candidate bound

Work identity: `collatz-lts-w3-bridge-20261231`. Date: Dec 31, 2026.
Status: **the forward bridge is formalized and kernel-checked** —
`CandidateBound → H2Cutoff` is proved in Lean with a clean compile and a
standard-only axiom audit. **The reverse direction is not a
reformulation** and is recorded below as typed obstruction W3-REV-1.
W3 is a bridge between two existing statements; it discharges neither
side, and it is **not a submission candidate** (per the work list). What
it does: any future proof of the candidate bound (W4) now discharges the
desk step through this module plus Twalways's own proved reductions.

## Identification note (one correction to the tasking language)

The H2 that the peer-work audit identified with our P2 candidate bound
is the one in Twalways's chain file `R1.H1.R1.lean` (line 54), i.e. the
desk step `CollatzConjecture.collatz_conjecture.R1.H1.R1.H2`
(paradoxical-prefix cutoff). The work list's W3 entry names exactly this
step. The desk's `R2.H2` is a *different* step (halving-ratio
contraction, `R2.lean` line 42, with the 3001^o < 2^e·1000^o form); it
is not the subject of this bridge.

## The two statements, as extracted

**Their H2** (verbatim, mirror file
`upstream/open-math-agents-collatz/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.lean`,
line 54; statement match with the desk verified by the peer-work audit):

```
def H2 : Prop :=
  ∃ M : ℕ, 10000 ≤ M ∧
    ∀ n t : ℕ, M ≤ n →
      (n % 128 = 27 ∨ n % 128 = 31 ∨ n % 128 = 39 ∨ n % 128 = 47 ∨
       n % 128 = 63 ∨ n % 128 = 71 ∨ n % 128 = 79 ∨ n % 128 = 91 ∨
       n % 128 = 95 ∨ n % 128 = 103 ∨ n % 128 = 111 ∨ n % 128 = 123 ∨
       n % 128 = 127) →
      (∀ s ≤ t, n ≤ collatzStep^[s] n) →
      let e := ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 0)).card
      let o := ((Finset.range t).filter (fun i => collatzStep^[i] n % 2 = 1)).card
      3 ^ o < 2 ^ e →
      2 ^ e * n ^ o ≤ (3 * n + 1) ^ o →
      False
```

**Their proved prefix bound** (same file, line 309): along any
non-descending prefix, `2^e · n^o · x_m ≤ (3n+1)^o · n`, where `e`, `o`
count even and odd steps. Proved there by induction.

**Our candidate bound** (run 804 form,
`docs/P2_CANDIDATE_BOUND_SKELETON_20261228.md`): at every first crossing
(least k with D = 2^{A_k} > P = 3^k) of a genuine odd start, with S = S_k
the closed-form numerator sum and Rg the least genuine realizer of the
crossing word, `N := Rg·(D−P) − S ≥ D−P`, equivalently
`(Rg−1)(D−P) ≥ S`. Run 894b correction carried into the formalization:
"genuine" excludes the trivial realizer 1 (with Rg the least genuine
realizer > 1 the bound has 0 violations on 499,999 classes to
n ≤ 999,999; with Rg = 1 allowed it fails at k = 1, N = 0).

## What the module proves

Module: `lean/W3Bridge.lean` (self-contained; `collatzStep` restated
identically to FormalConjectures' definition so the module builds on
the fleet toolchain without the OMA import environment). All results
are sorry-free.

- `affine_form`: the exact closed form `2^e · x_t = 3^o · n + S` for
  every prefix, where `S` (`sSum`) is defined by the recursion the
  closed form satisfies (even step: S unchanged; odd step:
  S ↦ 3S + 2^e). This is the exact identity of which their
  `upper_prefix_bound` is the non-descending-prefix inequality
  corollary — the audit's notation bridge, now in Lean.
- `counts_det`, `sSum_det`: the counts (e, o) and the sum S at any
  prefix depend only on the parity word, not on the realizing start.
  This is what licenses moving between a start n and the least
  realizer Rg of its word.
- `candidate_descent`: the candidate bound implies its descent form
  (margin N ≥ 1). The candidate is strictly stronger than descent at
  the crossing; the slack band is real (see W3-REV-1).
- `no_crossing_of_le_two`, `classes_mod`: no count-crossing occurs at
  prefix length ≤ 2 from an odd start, and every one of the 13
  surviving classes is ≡ 3 (mod 4) and odd.
- `bridge_forward`: **CandidateBound → H2Cutoff**, with cutoff
  M = 10000. Proof outline: given a non-descending prefix of n in the
  13 classes with a count-crossing at t, let t₀ ≤ t be the first
  crossing and Rg the least realizer of the t₀-word. If Rg = 1, the
  shared word begins (odd, even, even), so n's second iterate is even,
  which forces n ≡ 1 (mod 4) — contradicting the classes. If Rg > 1,
  the candidate bound at Rg's first crossing (which is t₀, by
  word-determinacy) gives S + (D−P) ≤ Rg·(D−P) ≤ n·(D−P); the affine
  form then yields x_{t₀}(n) < n, contradicting non-descendance at
  t₀ ≤ t. The proof never uses H2's second conjunct — matching the
  audit's remark that `upper_prefix_bound` makes that conjunct
  automatic on non-descending prefixes.

## Typed obstruction W3-REV-1 — the reverse direction is not formalizable as a reformulation

**Statement.** H2 ⇒ CandidateBound does not hold as a reformulation,
for two independent reasons, either of which separates the statements:

1. **Cutoff vs uniformity.** H2 is existential in the cutoff: it
   constrains only non-descending crossing prefixes whose start is
   ≥ M (and in the 13 classes). The candidate bound constrains the
   least realizer of *every* word. If the candidate failed at some
   word w with least realizer Rg_w, the resulting non-descending
   crossing prefix sits at Rg_w and — by the affine form's slope
   3^o/2^e < 1 at a crossing — at no larger realizer of w; choosing
   the cutoff M above Rg_w leaves H2 untouched. So H2 cannot see a
   candidate failure at a small realizer, and no purely
   statement-level manipulation repairs this: an implication
   H2 ⇒ candidate would need an extra uniformity input (a single
   cutoff simultaneously bounding every word's least realizer),
   which is not available and is not part of either statement.
2. **The slack band.** Even the *descent* strengthening of H2's
   content would not yield the candidate: the candidate asserts
   margin N ≥ D−P, while descent is N ≥ 1. A word whose least
   realizer has 1 ≤ N < D−P descends at its first crossing (so it
   produces no non-descending crossing prefix at any start, and H2
   is silent about it) yet violates the candidate bound. The band
   is nonempty in principle — the tightness data show the margin
   ratio N/(D−P) coming down to 64/23 at the smallest classes, i.e.
   the margin is a genuine multiple of D−P that a descent-only
   hypothesis cannot force.

**Consequence.** The bridge is a one-way transport, and that is the
direction the programme needs: candidate bound (W4) ⇒ (this module) ⇒
H2 ⇒ (Twalways's proved `main` in R1.H1.R1.lean, with their H1) ⇒ the
boundedness branch. Nothing in W3 should be cited as evidence *for*
the candidate bound itself; the bound remains an open statement with
computational evidence only (runs 804, 894b) and named proof gaps
G1–G3 in the skeleton doc.

## Receipts

- Module: `labs/wst-collatz-lab/lean/W3Bridge.lean`, sha256
  `86671bb53121af3fc1d1b74b63a0a24c1dfa37619588b9ad8fa66523cd3a35e0`.
- Compile: prod3 (`tbi-production-3`), podman `wst-lean:v4.35.0`,
  Lean 4.35.0 / Mathlib 56a00585, `lean W3Bridge.lean` → **rc 0**, no
  errors, no sorry. Log: recurrence share
  `w3bridge-20261231/compile-prod3.log`.
- Axiom audit (driver imports the compiled module, `#print axioms`):
  `affine_form`, `counts_det`, `sSum_det`, `candidate_descent`,
  `no_crossing_of_le_two`, `bridge_forward` — **each depends only on
  {propext, Classical.choice, Quot.sound}; sorryAx absent in all six**
  (Classical.choice enters through Nat.find, as expected). Audit log:
  share `w3bridge-20261231/audit.log`, rc 0.
- Cross-node note: the compile/audit ran on prod3 only. vm1 holds no
  `wst-lean` image (standing state since Dec 30, 2026), so a vm1
  cross-compile was not available; recorded here rather than silently
  dropped. The result is a kernel check of a self-contained module,
  so a second node's compile would add redundancy, not a distinct
  verification.
- No heavy compute ran on prod4; prod4 carried staging and landing
  only.

## Standing after W3

- W3: **done** as a formalization (this record + the module).
- The desk step `…R1.H1.R1.H2` is now exactly as hard as the
  candidate bound: W4 (prove the candidate bound, gaps G1–G3) is the
  remaining mathematical content, and with W5 it closes `…R1.H1`
  through the peers' proved reductions.
- Submission candidacy: W3 itself **no** (bridge between existing
  statements); a W4 proof transported through W3 **yes**, under the
  standing qualified bar and Hugh's automatic-posting authorization,
  credited to the desk-step authors where their reductions are used.
