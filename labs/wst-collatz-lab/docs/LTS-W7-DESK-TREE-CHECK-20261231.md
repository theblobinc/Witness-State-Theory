# Desk-tree check — is there a NEW submittable item behind W7's H1?

Date: Dec 31, 2026 (America/Whitehorse), ~9:56–10:05 AM. Lane:
main-chat desk-tree check, READ-ONLY (no claim calls, no leases, no
submissions — the three in-flight items were not touched, W7's item
`lts-w7-submit-20261231` in particular). Question from Hugh (main chat,
9:55 AM): beyond W6 / W7 / R3.H2, is there anything else submittable —
specifically, does the desk carry W7's two hypotheses (BridgeHypothesis
H1, RemainingCycles H2) as steps of their own, so that this morning's
WCAS result (H1 reduced to the single remainder `hC`, everything else
proved at the bar in `CollatzModular/W7BridgeLemmas.lean`, sha
`9892791c…`) could be filed as a reduction on H1?

Method: raw JSON-RPC over curl to https://lefttosolve.com/mcp
(server "left-to-solve" v0.3.0), tools `lts_get_problem`,
`lts_problem_steps`, `lts_get_workspace` only.

## 1. The step ids …R1.H2.R1.H1 / …R1.H2.R1.H2 exist — but they are NOT our hypotheses, and both are already solved

`CollatzConjecture.collatz_conjecture.R1.H2.R1.H1` and
`CollatzConjecture.collatz_conjecture.R1.H2.R1.H2` are steps of
reduction **R1 of step R1.H2 by sebastianbachmaier** (reduction PR
https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/9263,
created 2026-11-27) — a different reduction of R1.H2 from ours, with
different H1/H2 statements:

- `…R1.H2.R1.H1` (11 pts): `∀ n : ℕ, 0 < n → n < 1000 → ∃ m : ℕ, collatzStep^[m] n = 1`
  — **solved: true**, blocked: false, takeable: false ("It is solved
  already"), solution by @ivillar (PR 12967, 2026-11-28).
- `…R1.H2.R1.H2` (11 pts): `∀ n : ℕ, 1 < n → (∀ i : ℕ, n ≤ collatzStep^[i] n) → n % 4 = 3`
  — **solved: true**, blocked: false, takeable: false, solution by
  @ivillar (PR 12968, 2026-11-28).

Our W7 hypotheses are different propositions in different vocabulary
(verbatim in `LTS-W7-WCAS-ATTACK-20261231.md` §1): our H1 quantifies
over periodic orbits of `collatzStep` and produces an odd return point
with a `BlockReturns x w` witness word; our H2 says a non-all-ones
return word forces `x = 1`. **Neither exists as a desk step.** Desk
steps for a reduction's hypotheses are registered when that reduction
is accepted; our W7 reduction is not yet accepted, so its H1/H2 have
no desk ids. (For the record: the bare reduction id
`…R1.H2.R1` itself returns `not_found` as a problem — reductions are
not problems; only their hypotheses become steps.)

Neighbourhood state (lts_problem_steps on R1.H2, show=all): the
R1.H2 subtree carries **178 steps (136 free, 42 proved)** across three
reductions — R1 (sebastianbachmaier: H1/H2 solved, H3
`1000 ≤ n → n % 4 = 3 → periodic → ∃ i, collatzStep^[i] n < n` free,
with a deep finite-range subtree), R2 (H1 solved; H2 the integer
non-divisibility `¬ D ∣ C` — free, see §3), R3 (analytic: H1 solved;
H2 free). R1.H2 itself at this check: solved false, blocked false,
takeable null (eligibility check `pending_incomplete` at
2026-12-31T16:56Z; it read takeable: true earlier today).

## 2. A reduction on "H1" is not an available item; and our bridge content does not match the desk's H1 statement at all

- Structurally, the desk does split steps further: every step payload
  carries a `reductionFile` / `reductionSkeleton` (e.g. the solved H1
  step names `reductions/CollatzConjecture.collatz_conjecture.R1.H2.R1.H1.R1.lean`,
  namespace `OMA.R_…_R1_H2_R1_H1_R1`, `main : H1 → H2 → OMA.…R1.H1`),
  and `lts_get_workspace` accepts `what="reduction"` with a reduction
  number. So reductions on hypothesis steps are a normal desk object —
  for OPEN steps.
- For the desk's actual H1 step the route is closed:
  `lts_get_workspace(…R1.H2.R1.H1, what=reduction)` returns
  `{"stop": true, "reason": "It is solved already. Take another problem."}`
- Statement match: **total mismatch, not a near miss.** The desk's
  `…R1.H2.R1.H1` is a bounded verification (`n < 1000` reaches 1). Our
  `W7BridgeLemmas.lean` content (odd iterate on a periodic orbit,
  iterate-back, block identity, `bridge_of_block_decomp`) is about our
  H1, the periodic-orbit bridge — a different proposition, in our own
  namespace (`W7Bridge`) with `wordOffset`/`BlockReturns` vocabulary
  that appears nowhere in the desk tree (see §3). Nothing in the
  module maps onto the desk's H1 statement, exactly or otherwise.
- Consequence: the candidate item "file a reduction on H1 splitting
  it into the proved components + `hC`" **does not exist yet as a
  submittable item**. It comes into existence only if and when the
  desk accepts our W7 reduction and registers its H1 as a step
  (presumably under the next reduction number on R1.H2). It is
  downstream of W7, not a fourth item today. When that day comes, the
  content is ready: a reduction file on our H1 whose proved parts are
  Lemmas A/B + the block identity and whose sole remaining hypothesis
  is `hC` (the block-collection step over the odd subsequence).

## 3. Neighbourhood scan for the W4 modules — no exact match

Scanned 140 of the 178 distinct steps in the R1.H2 subtree
(`lts_problem_steps`, show=all, paged; the listing's vocabulary is
uniform, so the unscanned tail is more of the same families).
Searched every statement for our modules' signatures:

- `wordOffset`, `BlockReturns`: **0 hits** in the whole subtree.
- `DisplacementGatesW4.lean` signatures (`dispBound`, `IsDispResidue`,
  displacement-sequence gates over `a : Nat → Nat`): **0 hits**.
- `InverseBranchGateW4.lean` signatures (inverse-branch pullback,
  `4^b ∣ 3x + 1`-form congruences): **0 hits**.

Every step in the neighbourhood is stated either in `collatzStep`
orbit vocabulary or in the R2 line's integer foldr vocabulary
(`D := 2^(bs.sum+1) − 3^(bs.length+1)`, `C := foldr … (bs ++ [1])`).
The only divisibility-bearing free steps are that R2 line's
`¬ D ∣ C` family (`…R1.H2.R2.H2` and three descendants). That statement
is a cousin of our H2's form reduction — but it is **not** our
statement (ℤ-valued, +1-shifted, `bs ++ [1]` foldr definition, no
`wordOffset`), and it is also not content we have proved: our H2 work
is the form reduction plus exact enumeration over 5.5M words, not the
general non-divisibility, which is the open core itself.

**Verdict: no new submittable item.** Beyond W6, W7 and the R3.H2
notes, there is nothing on the desk that our already-qualified
material matches exactly. The H1-reduction candidate is real but
sequential: it unlocks only after W7's reduction is accepted and the
desk registers our H1 as a step.

One fact flagged for the W7 lane (not acted on here — W7's item was
not touched): reduction number 1 on R1.H2 is already occupied in the
desk tree by sebastianbachmaier's reduction (file
`reductions/…R1.H2.R1.lean`, module
`OMAReductions.R_CollatzConjecture_collatz_conjecture_R1_H2_R1` with
his H1/H2). The desk-form W7 file was prepared against the
`reduction=1` workspace skeleton in that same namespace; the number
the desk assigns at actual acceptance may differ.
