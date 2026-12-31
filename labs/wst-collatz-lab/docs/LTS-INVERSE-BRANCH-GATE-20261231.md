# LTS — Inverse-branch gate: verification, census, W4 bite, Lean

Work identity: `collatz-inverse-branch-gate-20261231`. Date: 2026-12-31.
Verification + integration lane for a claim relayed through Hugh
(2026-12-31, ~3:48 AM) from a peer session. Every part checked by
effect; peer claims are labelled as such until a receipt of ours
covers them.

## 1. The claim as relayed

With the accelerated orbit x_{j+1} = (3x_j + 1)/2^{a_{j+1}} of a
hypothetical least nonconverging odd integer n, set
b = floor((a_{j+1} − 1)/2) and k = 4^b. Then
y = (x_j − (k−1)/3)/k is claimed to be a positive odd integer with the
same accelerated successor as x_j; minimality gives y ≥ n; with the
lab's affine form D_j·x_j = P_j·n + S_j this yields, at every prefix,
the necessary inequality (P_j − k·D_j)·n ≥ D_j·(k−1)/3 − S_j.
Claimed test: eligible first-crossing words through depth 15 =
64,478; excluded by the new gate = 33,956; surviving = 30,522
(52.66% excluded, before the existing residue filters). Claimed WCAS
replay: the same test run through WCAS's actual affine/compose
functions reproduced both counts exactly, exit code 0. Claimed
coordination event: 228701.

## 2. The lemma — VERIFIED (independent re-derivation)

The lemma is correct as stated. Writing 3x_j + 1 = 2^{a}·m with
b = floor((a−1)/2) and k = 4^b:

- Integrality of y. a ≥ 2b, so x_j ≡ −1/3 (mod 4^b): from
  3x_j + 1 = 4^b·(2^{a−2b}·m) one gets 4^b | 3x_j + 1; and
  3·((k−1)/3) = k − 1 ≡ −1 (mod 4^b) with gcd(3, 4^b) = 1, so
  x_j ≡ (k−1)/3 (mod 4^b) and y = (x_j − (k−1)/3)/k is an integer.
- Same successor. With x_j = 4^b·y + (4^b − 1)/3, the identity
  3x_j + 1 = 4^b·(3y + 1) is exact, so v2(3x_j + 1) = 2b + v2(3y + 1).
- Oddness of y needs a ≥ 2b + 1 exactly as stated. If y were even,
  3y + 1 would be odd and v2(3x_j + 1) = 2b, contradicting
  a ≥ 2b + 1; so y is odd and a − 2b = v2(3y + 1), i.e. the
  accelerated successors coincide. The choice b = floor((a−1)/2) is
  load-bearing: with b = floor(a/2) the case a = 2b would admit even
  y and the claim would fail.
- Positivity boundary. y = 0 would force 3y + 1 = 1, i.e.
  v2(3x_j + 1) = 2b, again contradicting a ≥ 2b + 1; and
  x_j < (k−1)/3 is impossible under the congruence. So y ≥ 1
  automatically. The case y = 1 splits off cleanly in the minimality
  argument: successor(1) = 1 = x_{j+1} ≥ n > 1 is impossible for a
  counterexample, so the inequality derivation applies uniformly.
- The b = 0 case is vacuous (k = 1, y = x_j, inequality reduces to
  (P_j − D_j)·n ≥ −S_j, true at every non-crossing prefix).

Hypotheses the peer statement omits or leaves implicit:

1. The minimality step needs n to be a *descent-form* least
   counterexample — the least odd n > 1 with no iterate below n —
   which is the lab's target-theorem form; "nonconverging" must be
   read that way (a nonconverging orbit's least element need not a
   priori have every pullback ≥ n unless the descent form is used).
2. Oddness of x_j and of the successor m is not needed by the
   algebra; only m ≥ 1, which follows from 3x_j + 1 = 2^a·m ≥ 1.
   (The Lean formalization drops both hypotheses accordingly.)
3. As a *word*-exclusion test evaluated at n = Rg(w), the inequality
   is a valid exclusion for all realizers n* ≥ Rg(w) only at
   prefixes where the coefficient (P_j − k_j·D_j) is ≤ 0: the
   left side is then non-increasing in n while the right side is
   fixed. At a positive-coefficient prefix, failure at Rg(w) alone
   excludes nothing above Rg(w). Empirically this case never arose
   (every exclusion below had a non-positive-coefficient failing
   prefix — the "Rg-only" exclusion count is 0 in all three
   populations), but the peer's test as described does not state
   the distinction.

Mechanism check, computational: our driver constructs y from the
least realizer's orbit at every prefix of every word and verifies y
integral, positive, odd, v2(3y + 1) = a − 2b and successor exactly
x_{j+1}, and separately verifies that inequality failure at a prefix
is equivalent to y < Rg(w). Prefix instances checked:
15,517,943 (population C) + 946,403 (B) + 172,883 (A); mechanism
failures 0; equivalence failures 0.

## 3. The census counts — NOT REPRODUCED

The peer's population definition appears in no record in either
tree: no test driver, no output, no WCAS replay record was found
(the numerals 64478 / 33956 / 30522 occur nowhere in the Collatz or
WCAS trees). We therefore could not rerun the peer's exact test;
instead we computed the gate's exact performance on the lab's
standard populations and tried a grid of plausible alternatives for
the peer's "eligible" definition:

- overshoot cap c (A_k ≤ floor(k·log2 3) + 1 + c), lengths ≤ 15:
  c = 0 gives 81,118 eligible; c = 1..6 give 162,236 / 243,354 /
  324,472 / 405,590 / 486,708 / 567,826 — none is 64,478.
- per-step bounds a_i ≤ M: M = 3 gives 37,543; M = 4 gives 123,597.
- total-exponent bounds A_k ≤ A: A = 23 gives 65,217 (closest, not
  equal); no A gives 64,478.
- distinct first-crossing words of odd starts below 2^10 / 2^15 /
  2^20: 137 / 2,046 / 37,564. Starts counted with multiplicity by
  exact crossing length, least-realizer bounds, and a
  non-descent-at-prefixes filter (a no-op: 81,118 of 81,118 pass)
  likewise never produce 64,478 at depth ≤ 15, and no variant
  produces 582 as an eligible total at depth 10 either.

Exact performance of the new gate on the lab's populations
(driver §7; prod3 and vm1 outputs byte-identical):

| population | words | excluded by new gate | share |
|---|---|---|---|
| A: cap 0, lengths ≤ 15 | 81,118 | 60,621 | 74.73% |
| B: cap 4, lengths ≤ 15 | 405,590 | 385,093 | 94.95% |
| C: cap 4, lengths ≤ 18 (the W4 sweep population) | 5,830,290 | 5,700,843 | 97.78% |

All exclusions are valid exclusions (Rg-only count 0 everywhere).
So the gate's qualitative claim — a large independent exclusion,
before the residue filters — is confirmed and is in fact stronger on
the lab's populations; the peer's exact counts 64,478 / 33,956 /
30,522 and the 52.66% figure are NOT reproduced and should not be
quoted. One curiosity, recorded as a coincidence and not a
reconciliation: 582 — the control figure the peer attached to
depth 10 — is exactly the number of words the new gate excludes
within the cap-0 depth-≤10 population of 790.

## 4. WCAS replay and coordination event 228701 — UNVERIFIED-NO-RECORD

No record of the claimed replay exists in the WCAS tree
(crosslab-evidence, recursive-state, run ledgers) or the Collatz
tree; WCAS's affine/compose machinery itself is present
(`crosslab_adapters.py`, `affine()` / `compose()` at the WCAS lab
root), but no enumeration using it is recorded. A coordination.sync
read showed no trace of the event; event bodies are in any case not
retrievable verbatim through the sync lane (measured limitation,
~2,400-message backlog), so the event itself could not be read back.
The integration the peer requested is nevertheless performed by this
lane (§6 handoff), using our own verified driver rather than the
unrecorded replay.

## 5. Bite on W4 / avenue COLLATZ-W4-G2-CORE — no shrinkage in range

Control first: our driver reproduces the W4 sweep's published
aggregates exactly on population C — 5,830,290 words; t0-gate fires
5,830,289; h-gate fires 642,434; residual words 1;
core words 0; violations 0; minimum margin 329/73 at the word
(1,1,2,3); minimum N/E 64/23. The gate is then applied on top:

- Exclusions among residual words: 0 in every population.
  Exclusions among core words: 0 (the core class is already empty
  at lengths ≤ 18; the gate leaves it empty).
- The unique residual word (2) survives the new gate as well: its
  single step has a = 2, hence b = 0 and the gate is vacuous there.
- Extremal and named words:
  - excluded by the new gate: (1,4), (1,3), (1,1,2,3) (fails first
    at prefix j = 3), (1,1,3), (1,1,2,1,3), (1,2,1,1,3),
    (1,1,1,2,3), the k = 18 minimum-gap word (Rg 167, fails at
    j = 17), the k = 17 margin word (Rg 795);
  - NOT excluded: (1,1,1,1,4) (Rg 95), (1,2,2) (Rg 43 — the gate is
    vacuous, no step has a ≥ 3), the prefix-separation
    counterexample word (Rg 142,606,363), and the first-crossing
    word of start 63 (k = 34, A = 54, Rg = 63) — the (63,34) word
    passes the gate at all 34 prefixes with n = 63, as it must,
    63 being a genuine realizer.

Verdict: in the enumerated range the new gate excludes no word the
existing gates leave; it does not shrink W4-G2-CORE's surviving
class (which is empty at lengths ≤ 18, with the unique residual word
(2) untouched). Its independent value is structural, not numerical:
it is a per-prefix condition, and a failure at a prefix with
coefficient (P_j − k_j·D_j) ≤ 0 excludes the entire extension
subtree of that prefix (realizers only grow under extension, W4
Lemma 4) — exactly the pruning the avenue's gate-silent core
enumeration needs at depth ≥ 24 — and it is an independent filter
should t0-silent words appear at greater depth. It is not a
substitute for the missing short-vector lower bound: G2-CORE
remains OPEN, untouched in substance.

## 6. Lean formalization

Module: `lean-modular/CollatzModular/InverseBranchGateW4.lean`
(sha256 88c65f7747a0ea6acfa523d4a503fce5aeae0f122b6732fa634f8b6b2ab3c38f), Lean core only, namespace `CollatzLab`, beside
`CandidateBoundW4.lean`. Contents: `inv_pow4_mod3`, `inv_pow_pos`,
`inv_branch_pullback` (the pullback, with oddness of y as its
defining existential and the peer's unneeded parity hypotheses
dropped), `inv_branch_first_step` (the initial prefix forces
k = 1), `inv_branch_ineq` (the gate inequality, division-free over
ℤ). Compiled on prod3 in the pinned image `wst-lean:v4.35.0` (Lean
4.35.0): exit clean, empty error log. Axiom audit (audit copy sha256
81edf6fdb7264153b649d07c2ed082dea7afeacfae612db520124cc4edfc56d0):
`inv_pow4_mod3` depends on [propext]; `inv_pow_pos` on no axioms;
`inv_branch_pullback`, `inv_branch_first_step` and `inv_branch_ineq`
each on [propext, Quot.sound]. Standard axioms only; `sorryAx`
absent; no `native_decide` anywhere in the module.

Note on scope: the brief conditioned formalization on the lemma and
counts both verifying. The lemma verifies completely; the counts do
not reproduce (§3). The formalization was landed anyway because the
lemma is the load-bearing mathematical content and the artifact the
WCAS integration consumes; it asserts nothing about the census, and
this record states the counts failure in full.

Handoff: posted to the WCAS coordination topic under work identity
`collatz-inverse-branch-gate-20261231` — coordination event 228729 (`recorded: true`, event_uuid 42497d99-f7d9-4cfe-af83-cfd31b213605) — asking
for integration into avenue COLLATZ-W4-G2-CORE as a per-prefix
pruning gate for the depth ≥ 24 gate-silent core enumeration.

## 7. Receipts

- Driver: `invgate_driver.py`, sha256
  87b468db7b176177a066cd70056fae23846c352faf55f327b5abef801c5beb3b,
  staged on the recurrence share at `invgate-20261231/`; ran
  detached on prod3 (24 workers) and vm1 (48 workers); outputs
  byte-identical: `out-prod3.json` = `out-vm1.json`, sha256
  6b3c31c41833b3d916e8f6c382e058ed27025f4067390293ee14745eeddefa78
  (9,017 bytes). Error logs empty on both nodes.
- Population C total (5,830,290) matches the W4 sweep's
  `words-merged.json` word count exactly, and its aggregates
  reproduce (control, §5).
- The start-63 word data is from the W4 receipt
  `w4g2-20261231/receiptNamed.json` (sha256
  73954136…), independently re-derived by the driver (named-word
  mechanism checks 5, failures 0).
- Staging note: the first share copy of the Lean module was
  corrupted by two interleaved chunked-append landings
  (`InverseBranchGateW4.lean` on the share — do not use); the
  verified copies are the tree file (sha above) and the share's
  `InvGateW4_v5.lean` (the compile input, copied from the tree file
  by a single `cp` and hash-checked).
