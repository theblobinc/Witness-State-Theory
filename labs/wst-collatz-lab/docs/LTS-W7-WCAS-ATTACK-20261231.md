# W7 — WCAS attack on the two hypotheses behind the R1.H2 reduction

Work identity: `collatz-w7-wcas-bridge-20261231`. Date: Dec 31, 2026
(America/Whitehorse). Lab: WST Collatz lab (`labs/wst-collatz-lab/`),
with WCAS (`labs/wst-arithmetic-synthesis-lab/`) as the attacking lab.
MIT, (c) Us / TBI. Directed by Hugh in the main chat, Dec 31, 2026,
9:20 AM: "cant you use wcas to go further on those".

Subject: the two named hypotheses of the W7 desk-form reduction
(`lean/desk/W7R1H2Reduction.lean`, sha256 `89f48291…`), which reduces
desk step `CollatzConjecture.collatz_conjecture.R1.H2` (@Dugongue's
cycle step of reduction R1) to them. The W7 file itself is unchanged;
its submission proceeds in its own lane.

## 1. The exact statements (verbatim from the W7 file)

Vocabulary (namespace
`OMA.R_CollatzConjecture_collatz_conjecture_R1_H2_R1`;
`collatzStep` is FormalConjectures' unaccelerated step):

```lean
def wordOffset : List Nat → Nat
  | [] => 0
  | a :: w => 3 ^ w.length + 2 ^ a * wordOffset w

def BlockReturns (x : Nat) (w : List Nat) : Prop :=
  2 ^ w.sum * x = 3 ^ w.length * x + wordOffset w
```

**H1 — BridgeHypothesis:**

```lean
def H1 : Prop :=
  ∀ n k : Nat, 0 < n → 0 < k → collatzStep^[k] n = n →
    ∃ x : Nat, ∃ w : List Nat, Odd x ∧ w ≠ [] ∧ (∀ a ∈ w, 0 < a) ∧
      BlockReturns x w ∧ (∃ i : Nat, collatzStep^[i] n = x) ∧
      (∃ j : Nat, collatzStep^[j] x = n)
```

**H2 — RemainingCycles:**

```lean
def H2 : Prop :=
  ∀ x : Nat, ∀ w : List Nat, Odd x → w ≠ [] → (∀ a ∈ w, 0 < a) →
    (¬ ∀ a ∈ w, a = 1) → BlockReturns x w → x = 1
```

Headline: `theorem main : H1 → H2 →
OMA.R_CollatzConjecture_collatz_conjecture_R1.H2`, where the desk
step is `∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n →
n = 1 ∨ n = 2 ∨ n = 4`. The all-ones case of the split is discharged
inside W7 (`allOnes_not_blockReturns`), not assumed.

## 2. Inventory — what the programme already had (checked before deriving)

- **Corpus first** (standing discipline): `query_index.py --corpus
  wcas-crosslab`, query "nontrivial Collatz cycle return point witness
  word fixed point S over 2^A minus 3^k" — top hits were all
  `a_prev_eq1` segment-statistic notes (descent data). **No signature
  match for either hypothesis.** A grep of the WCAS crosslab-evidence
  store finds no occurrence of `RemainingCycles`; `BridgeHypothesis`
  occurs only in this lab's own W7 documents. Neither hypothesis is
  Realized anywhere in the programme; no atlas transport exists.
- **Inside W7 itself**: `blockReturns_fixed_point` (proved, part of
  the qualified W7 file) — any return point of a nonempty word
  satisfies `(2 ^ A − 3 ^ k) * x = S` with `2 ^ A = 3 ^ k + d`,
  `d > 0`; so `2 ^ A > 3 ^ k` and `x` is the unique candidate
  `S / (2 ^ A − 3 ^ k)`. This is the form reduction of H2 (§4).
- **`lean-modular/CollatzModular/PeriodicBlocks.lean`** — the §7
  periodic-block theorem at the affine level (the `R > U` exclusion,
  `U = S / (D − P)`): the same affine signature `(P, D, S)` as the
  cycle equation, aimed at non-descending blocks. Partial signature
  match for H2; no direct transport (different word class).
- **W4 line** (`DisplacementGatesW4.lean` qualified; G2-core census
  to length 22, 312,346,960 first-crossing words, core empty at every
  length): the same word-enumeration instrument over `(A, k, S)`,
  aimed at first-crossing (descent) words, not return words.
  Instrument match, statement mismatch for both hypotheses.
- **Inverse-branch gate** (`InverseBranchGateW4.lean`, verified +
  formalized Dec 31): per-prefix pruning of a least non-descender.
  Signature mismatch for cycles — it constrains prefixes of a descent
  counterexample, not return points.
- **P2 terminal-minimum cutoff windows** (the 8 permitted `(n, k)`
  windows): constraints on hypothetical minimal-depth *descent*
  failures. Mismatch for the cycle hypotheses.
- **Realizability engine** (`src/realizability.py`): constructs the
  minimal positive integer realizing a finite witness prefix, via the
  residue class modulo `2^{A_k}` — the computational counterpart of
  H1's orbit-to-word direction.

## 3. H1 (BridgeHypothesis) — REDUCED, with the reduction qualified

**Result: H1 is reduced to one strictly weaker, precisely named
remainder `hC`, and everything else in the reduction is proved in
Lean at the qualification bar.**

New module: `lean-modular/CollatzModular/W7BridgeLemmas.lean`
(sha256 `9892791c1c69b8b05311df776f609d753016a002a8d3cf744002857f7a99bf0d`),
namespace `W7Bridge`, with `collatzStep` restated identically to
FormalConjectures (the lab's disclosed shim device, as in W1/W2b/W3)
and `wordOffset` / `BlockReturns` copied verbatim from the W7 file.
It proves:

- `exists_odd_iterate` (**Lemma A, discharged outright**): every
  positive periodic orbit of the unaccelerated map contains an odd
  point. Proof: if every iterate `collatzStep^[i] n`, `i < k`, were
  even, every step would halve, giving `collatzStep^[k] n = n / 2^k
  < n`, contradicting periodicity.
- `iterate_mul_period` and `exists_iterate_back` (**Lemma B,
  discharged outright**): from `collatzStep^[k] n = n`, every
  `collatzStep^[k * m] n = n`; and any point `x = collatzStep^[i] n`
  of the orbit reaches back, `collatzStep^[j] x = n` for
  `j = k * (i + 1) − i`. The two points lie on the same cycle.
- `block_identity` (the arithmetic core): for the relational block
  form `BlockEq w x y` (each step exact: `2 ^ a * z = 3 * x + 1` for
  the step's landing point `z`, then the remaining word), the closed
  form `2 ^ w.sum * y = 3 ^ w.length * x + wordOffset w` holds, by
  induction on the word. Corollary
  `blockReturns_of_blockEq_self`: `BlockEq w x x → BlockReturns x w`.
- `bridge_of_block_decomp` (the capstone): **H1 follows from `hC`**,
  the single remaining hypothesis:

```lean
hC : ∀ n k : ℕ, 0 < n → 0 < k → collatzStep^[k] n = n →
  ∃ i : ℕ, ∃ w : List ℕ, Odd (collatzStep^[i] n) ∧ w ≠ [] ∧
    (∀ a ∈ w, 0 < a) ∧
    BlockEq w (collatzStep^[i] n) (collatzStep^[i] n)
```

**Qualification receipt**: fleet Lean (image `wst-lean:v4.35.0`,
Lean 4.35.0 / Mathlib 56a00585) on prod3 (`tbi-production-3`),
staging `w7-wcas-probe-20261231/` on the recurrence share: compile
`w7bridge3.out` rc 0; axiom audit `w7audit2.out` rc 0 —
`block_identity`, `blockReturns_of_blockEq_self` depend on
`[propext]` only; `exists_odd_iterate`, `iterate_mul_period`,
`exists_iterate_back`, `bridge_of_block_decomp` on exactly
`[propext, Classical.choice, Quot.sound]`; **sorryAx absent, no
native_decide**. The module is landed in the tree (path above,
sha-verified); wiring it into the root `CollatzModular.lean` import
list with a chain recompile is the one bookkeeping step still owed.

**What `hC` still needs (the precise missing construction)**: at an
odd point `x` of the periodic orbit, collect the word of accelerated
blocks between consecutive odd points of the unaccelerated orbit.
The construction is elementary: from odd `y`, one unaccelerated step
gives `3y + 1`, and `a = v2(3y + 1) ≥ 1` halvings give the next odd
point `y'` with `2 ^ a * y' = 3y + 1` exactly — one `BlockEq` step;
the orbit is periodic, so its odd points cycle and after finitely
many blocks the orbit returns to `x`, giving `BlockEq w x x` for the
collected nonempty positive word. Lemma A (proved) supplies the odd
point. The unformalized residue is the finiteness/collection
induction over the cycle's odd subsequence — bookkeeping over a
periodic orbit, not new mathematics. Next probe: formalize the
one-block step (`collatzStep^[a + 1] y = (3y + 1) / 2 ^ a`, odd,
for `a = v2(3y + 1)`), then iterate it by strong induction on the
remaining period.

**Computational confirmation at range** (probe §5): the unique cycle
reached from all starts `1..200,000` is `{1, 2, 4}`; H1's conclusion
was verified explicitly there (`x = 1`, `w = [2]`, `(i, j)` =
`(0, 0)`, `(1, 2)`, `(2, 1)` for `n = 1, 2, 4`); the block closed
form held on 50,000 genuine accelerated-orbit checks with 0 failures.

**Typed outcome for H1: REDUCED** — to `hC` exactly as stated above,
with Lemmas A and B and the closed form DISCHARGED at the
qualification bar.

## 4. H2 (RemainingCycles) — NARROWED (exact enumeration), obstruction named

**Form reduction** (from W7's proved `blockReturns_fixed_point`):
H2 is equivalent to the purely Diophantine statement — for every
non-all-ones positive word `w` with `2 ^ A > 3 ^ k` (writing
`A = sum w`, `k = length w`, `S = wordOffset w`, `d = 2 ^ A − 3 ^ k`),
the quotient `S / d` is not an integer `≠ 1`. (Any return point is
positive and equals that quotient; the quotient `1` is realized by
the trivial family `w = [2]^k` — the accelerated word of the trivial
cycle's odd member `1`.)

**Exact enumeration** (probe §5; exact integer arithmetic, prod3):
across **5,537,208 words** in three boxes — (i) all words of length
`k ≤ 10` with `A ≤ 21` (1,048,575 words, 1,042,617 of returning
type `2 ^ A > 3 ^ k`); (ii) all words of length `k ≤ 13` with every
witness `≤ 3` (2,391,483 words, 2,301,309 returning); (iii) all words
of length `k ≤ 20` with every witness `≤ 2` (2,097,150 words,
495,102 returning) — plus wide sweeps: length 1 with witness
`a ≤ 300`, length 2 with both witnesses `≤ 200`, and the trivial
family `[2]^k` checked to `k = 60` — the **only** words with
`d ∣ S` are exactly `[2]^k` for the lengths in range, and the
quotient is exactly `1` in every case. In range, H2's candidate
space is not merely devoid of realizers: the return equation itself
has **no** solution other than the trivial family. Computational
evidence at the stated ranges, labelled as such — not a proof of H2.

**Literature anchor (external, attributed)**: the classical results
on Collatz cycles — Steiner (1977, no 1-circuits beyond the trivial
cycle), Simons (2005, no 2-circuits), Simons–de Weger (2005, no
`m`-cycles for `m ≤ 68` odd terms) — already cover ranges beyond
this probe's boxes. The probe is a consistency check of our exact
vocabulary against those results (it agrees), not new range.

**Obstruction (precise)**: a full discharge of H2 needs a general
proof that `2 ^ A − 3 ^ k ∤ wordOffset w` (or quotient `= 1`) for
every non-`[2]^k` word — which is the no-nontrivial-cycles theorem
itself in return-equation form. No shortcut in the programme's
current machinery (candidate bound, displacement gates,
inverse-branch gate, cutoff windows) has the return-word signature;
all four are descent-side instruments. Next probe: extend the
enumeration by the quotient bound — a returning word's quotient
satisfies `x ≤ (3/2)^k · (max prefix ratio)`-type bounds, and the
inverse-branch congruence `4^b ∣ 3x + 1` at each step restricts the
witnesses of any return word whose quotient is a genuine orbit
minimum; combining the two should push the exhaustive box to
`k ≤ 30` at witness cap 3 and to larger `A` at small `k`.

**Typed outcome for H2: NARROWED** — candidate space in the
enumerated boxes measured to be exactly the trivial family
(numbers above); full discharge OBSTRUCTED by the named missing
witness (a general divisibility exclusion for return words).

## 5. Probe receipts

Detached exact-arithmetic probe on prod3 (`tbi-production-3`),
pid 2670624, script
`/srv/xavi-recurrence-vm1-prepare/w7-wcas-probe-20261231/probe-r2.py`
(sha256 `256a6f85639a48fa680a5c0b8f44574b0bc343d8720db82f853599136a8e4d6e`),
log `probe.log` in the same folder, completed rc 0. Contents:
word-enumeration boxes of §4 (counts and solution lists as recorded
there); cycle census `1..200,000` → unique cycle `{1, 2, 4}`;
closed-form identity on genuine accelerated orbits of all odd
`x < 10,000`, 10 blocks each: 50,000 checks, 0 failures; genuine
return hits in that range: exactly `(1, [2]^k)`, `k ≤ 10`; H1
conclusion verified on `{1, 2, 4}`; every found cycle has an odd
point. Lean qualification receipts: §3.

## 6. What this changes for W7

Nothing about the W7 submission: it posts as the reduction it is.
But the reduction's remaining content is now sharper on both sides:
H1 is one elementary formalization (the odd-subsequence collection)
away from discharge — no mathematical content is missing; and H2 is
confirmed, in exact return-equation form, to have no nontrivial
candidate in wide boxes, with its full discharge identified as the
classical cycle problem itself rather than a gap in our machinery.


---

## Addendum (Dec 31, 2026, ~2:00 PM) — hC DISCHARGED; bookkeeping cleared

Work identity `collatz-w7-hc-attack-20261231`; full record:
`docs/LTS-W7-HC-ATTACK-20261231.md`.

- **hC is proved.** New module
  `lean-modular/CollatzModular/W7BlockClosure.lean` (sha256
  `803041f36ea0ae09836b81e0b00a32e82efeefbc8695f7940d1acf6856bc92e2`)
  proves `hC_holds` (hC in the exact form `bridge_of_block_decomp`
  consumes) via the route this record named: `one_block_step`
  (`collatzStep^[a + 1] y = (3y + 1) / 2 ^ a`, odd, for
  `a = v2(3y + 1) ≥ 1`) collected by strong induction on the
  remaining period (`block_decomp`, distance form:
  `w.sum + w.length = m` exactly). Hence
  `bridge_unconditional`: **H1 holds unconditionally in the
  lean-modular vocabulary.** Qualification: fleet Lean
  `wst-lean:v4.35.0` on prod3, compile rc 0, axiom audit rc 0 —
  `hC_holds`/`bridge_unconditional`/`block_decomp` on exactly
  `[propext, Classical.choice, Quot.sound]`, sorryAx absent, no
  native_decide.
- **Bookkeeping cleared.** `W7BridgeLemmas` (and the new module)
  are wired into the root `CollatzModular.lean` import list (root
  sha256 `caba59ac1ed7421e5b32aa492785d9af07ce1765a3fd84e3a1ebeb40331bd206`);
  the full chain (ten modules + root + root-level audit) recompiled
  rc 0 at every step on prod3 (receipts in staging
  `w7-hc-attack-20261231/` on the recurrence share).
- **Integrality form proved** (frontier-scan §22 identification):
  `blockEq_self_integrality` — a returning word at an odd point
  forces `3 ^ w.length < 2 ^ w.sum` and
  `(2 ^ w.sum - 3 ^ w.length) * x = wordOffset w`, the H2
  integrality shape with the divisibility witnessed by `x`.
- **H2 is unchanged and now stands alone** as the only hypothesis
  between the W7 reduction and desk step R1.H2.
