# W7 — the hC attack: hypothesis discharged, bridge hypothesis unconditional

Work identity: `collatz-w7-hc-attack-20261231`. Date: Dec 31, 2026
(America/Whitehorse). Lab: WST Collatz lab (`labs/wst-collatz-lab/`),
module tree `lean-modular/`. MIT, (c) Us / TBI. Directed by Hugh in
the main chat, Dec 31, 2026, 1:45 PM ("fire some more lanes up").

Subject: the single hypothesis `hC` left open by
`docs/LTS-W7-WCAS-ATTACK-20261231.md`, plus the bookkeeping debt that
record carried (wiring `W7BridgeLemmas` into the root import list
with a chain recompile).

## 1. Outcome — hC is DISCHARGED

The new module `lean-modular/CollatzModular/W7BlockClosure.lean`
(sha256 `803041f36ea0ae09836b81e0b00a32e82efeefbc8695f7940d1acf6856bc92e2`)
proves `hC` outright, in the exact form in which
`W7BridgeLemmas.bridge_of_block_decomp` consumes it:

```lean
theorem hC_holds :
    ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n →
      ∃ i : ℕ, ∃ w : List ℕ, Odd (collatzStep^[i] n) ∧ w ≠ [] ∧
        (∀ a ∈ w, 0 < a) ∧
        BlockEq w (collatzStep^[i] n) (collatzStep^[i] n)
```

and with it the capstone

```lean
theorem bridge_unconditional {n k : ℕ} (hn : 0 < n) (hk : 0 < k)
    (hper : collatzStep^[k] n = n) :
    ∃ x : ℕ, ∃ w : List ℕ, Odd x ∧ w ≠ [] ∧ (∀ a ∈ w, 0 < a) ∧
      BlockReturns x w ∧ (∃ i : ℕ, collatzStep^[i] n = x) ∧
      (∃ j : ℕ, collatzStep^[j] x = n) :=
  bridge_of_block_decomp hC_holds hn hk hper
```

So the W7 bridge hypothesis `H1` now holds **unconditionally in the
lean-modular vocabulary** (the `W7Bridge` namespace, whose
`collatzStep` is FormalConjectures' definition restated identically —
the lab's disclosed shim device, as in the bridge module itself).
The W7 desk step `R1.H2` itself remains open: it still needs the
second hypothesis `H2` (RemainingCycles), which this lane did not
touch except through §4 below.

## 2. The proof, along the recorded route

The attack record named the route: the one-block step, then strong
induction over the odd subsequence. The module formalizes it in
distance form, which is what makes the induction go through:

- `exists_two_pow_mul_odd` — every positive natural is a power of
  two times an odd number (elementary strong induction; the module
  deliberately adds no imports beyond
  `CollatzModular.W7BridgeLemmas`, so no factorization API is used).
- `two_pow_mul_split` — for `a ≥ 1`, `2 ^ a * z = u + u` with
  `u = 2 ^ (a - 1) * z`.
- `iterate_block` — if `3 * y + 1 = 2 ^ a * z` at an odd point `y`,
  then `collatzStep^[j + 1] y = 2 ^ (a - j) * z` for all `j ≤ a`
  (one odd step followed by halvings, tracked exactly).
- `one_block_step` — the one-block step: from odd `y` there are
  `a ≥ 1` and odd `z` with `2 ^ a * z = 3 * y + 1` (one `BlockEq`
  step) and `collatzStep^[a + 1] y = z`.
- `block_decomp` — the collection induction, in distance form:
  between odd points `x`, `y` joined by `m` unaccelerated steps
  there is a positive word `w` with `BlockEq w x y` and
  `w.sum + w.length = m` exactly. Strong induction on `m`: peel the
  first block (consuming `a + 1 ≥ 2` steps) and recurse on the
  remaining distance. The one point that needs an argument beyond
  bookkeeping is `a ≤ m`: if the first block overshot the remaining
  distance, the endpoint `y` would be an even multiple
  `2 ^ (a - m) * z`, contradicting `y` odd — this is
  `iterate_block` read at `j = m`.
- `hC_holds` — Lemma A of the bridge module
  (`exists_odd_iterate`) supplies an odd point `x` on the periodic
  orbit; `x` has the same period `k` (iterates commute), and
  `block_decomp` over one full period gives the returning word;
  `w.sum + w.length = k > 0` gives `w ≠ []`.

Cross-checks against existing machinery, as directed:
`InverseBranchGateW4.lean` was read first — it is a pullback
(predecessor) gate and provides no forward-iterate block lemma, so
nothing in it is reused; the block/word vocabulary (`BlockEq`,
`wordOffset`, `BlockReturns`, `block_identity`,
`blockReturns_of_blockEq_self`) is the bridge module's own and is
reused verbatim.

## 3. The integrality form (frontier-scan identification, §22)

`docs/DENSITY-ROUTE-BRANCH-20261231.md` §22 records the WCAS
frontier scan's confirmed identification
(`wcas-collatz-frontier-scan-20261231`): at the word level, `hC`'s
return test is the reviewed CRT context filter with past word =
future word = `w`, which is the H2 integrality test
`x = S_w / (2 ^ A - 3 ^ k)`. The module states the Lean-visible
form of that identification:

```lean
theorem blockEq_self_integrality {w : List ℕ} {x : ℕ} (hw : w ≠ [])
    (hx : Odd x) (h : BlockEq w x x) :
    (2 ^ w.sum - 3 ^ w.length) * x = wordOffset w ∧
      3 ^ w.length < 2 ^ w.sum
```

Any returning word at an odd point forces
`3 ^ w.length < 2 ^ w.sum` and pins the return point to the unique
candidate `S_w / (2 ^ A - 3 ^ k)`, the divisibility
`2 ^ A - 3 ^ k ∣ S_w` being witnessed by `x` itself. (The
`3 ^ k < 2 ^ A` half uses `wordOffset_pos`: a nonempty word's
offset is positive, which is what kills the
`2 ^ A ≤ 3 ^ k` case against the return equation.) The scan's
bounded-length enumeration (699,048 words; only the known signed
cycle words integral) remains evidence, not proof: the universal
statement that no non-cycle word passes this test is exactly `H2`,
still open, untouched by this module.

## 4. Qualification receipts

Toolchain: fleet image `wst-lean:v4.35.0` (Lean 4.35.0, Mathlib
56a00585) on prod3 (`tbi-production-3`), staging
`w7-hc-attack-20261231/` on the recurrence share. Nothing was
compiled on prod4.

- New module alone: compile `cclosure3.out` rc 0; axiom audit
  `caudit1.out` rc 0 — all eleven theorems on standard axioms only:
  `two_pow_mul_split`, `wordOffset_pos`,
  `blockEq_self_integrality` on `[propext, Quot.sound]`; the other
  eight, including `block_decomp`, `hC_holds` and
  `bridge_unconditional`, on exactly
  `[propext, Classical.choice, Quot.sound]`. **sorryAx absent; no
  native_decide; no `sorry` anywhere in the module.**
- Chain recompile (the owed bookkeeping): the root
  `lean-modular/CollatzModular.lean` now imports
  `CollatzModular.W7BridgeLemmas` and
  `CollatzModular.W7BlockClosure` after the existing eight imports
  (root sha256
  `caba59ac1ed7421e5b32aa492785d9af07ce1765a3fd84e3a1ebeb40331bd206`).
  The detached chain driver compiled all ten chain modules in
  dependency order, then the root, then a root-level audit file
  (`import CollatzModular` + `#print axioms`): **every step rc 0**
  (CoreArith 3.1 s, ClosedForm 2.0 s, Realizability 2.9 s,
  PeriodicBlocks 3.1 s, DualBound 4.0 s, BridgeCorner 70.3 s,
  CandidateBoundW4 1.1 s, DisplacementGatesW4 4.1 s,
  W7BridgeLemmas 2.6 s, W7BlockClosure 3.0 s, root 2.8 s, root
  audit 2.1 s; receipts `chain-*.out` and `chain.log` in the
  staging folder). The root-level audit confirms, through the root
  import: `hC_holds` and `bridge_unconditional` on exactly
  `[propext, Classical.choice, Quot.sound]`, `block_decomp` the
  same, `blockEq_self_integrality` on `[propext, Quot.sound]`,
  and the bridge module's own theorems unchanged (`block_identity`
  on `[propext]`).
- A vm1 cross-check of the two W7 modules was launched detached
  (staging `run_lean_vm1.py`, lib dir `lib-vm1/`); vm1's podman lane
  is intermittent and its receipts had not landed when this record
  was written — the prod3 receipts above are the qualification of
  record, matching the bridge module's own prod3 qualification.

## 5. What remains open

- `H2` (RemainingCycles) — unchanged, still the sole hypothesis
  between the W7 reduction and the desk step `R1.H2`. Its narrowed
  form (no non-all-ones positive word with `2 ^ A > 3 ^ k` has
  `S / (2 ^ A - 3 ^ k)` a positive integer `≠ 1`) is now joined to a
  proved integrality theorem (§3): every actual return satisfies
  the integrality equation, so `H2` is purely the statement that
  the equation has no non-cycle solutions.
- The desk-form W7 file (`lean/desk/W7R1H2Reduction.lean`) is
  unchanged and proceeds in its own submission lane; this module's
  result is in the lean-modular vocabulary, and porting
  `hC_holds`/`bridge_unconditional` into the desk file's namespace
  is a mechanical restatement if the desk lane wants it (the
  statements are character-identical modulo the namespace).
