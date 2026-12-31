# W2b — One sieve step of @Twalways's mod-8192 elimination, formalized

work_id: `collatz-lts-w2b-sieve-step-20261231`. Date: Dec 31, 2026
(America/Whitehorse). Status: **QUALIFIED at the standing bar;
SUBMISSION-READY** (held, not posted — the LeftToSolve desk is paused;
see the status note at the end). Credit: the sieve, its 145-class
eliminated list, and the H1/H2 split are @Twalways's work; the Lean
formalization and its kernel receipts in this note are ours.

## The step that was formalized

Source: `labs/wst-collatz-lab/upstream/open-math-agents-collatz/reductions/CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1.lean`
(upstream HEAD `41854acd`), whose step H1 is the finite mod-8192 Terras
sieve of the LeftToSolve step
`CollatzConjecture.collatz_conjecture.R1.H1.R1.H1.R1.H2.R1`. Its statement,
verbatim from the reduction file (lines 36–47):

```lean
def H1 : Prop :=
  ∀ r : ℕ, r ∈ ([191, 207, 231, 255, 303, 383, 463, 539, 543, 615, 623, 679, 719, 799, 879, 935, 1019, 1071, 1087, 1135, 1191, 1215, 1231, 1247, 1327, 1435, 1563, 1567, 1647, 1703, 1727, 1787, 1823, 1855, 1983, 2015, 2031, 2075, 2079, 2095, 2203, 2239, 2271, 2331, 2351, 2431, 2587, 2591, 2607, 2663, 2907, 2975, 3039, 3067, 3119, 3135, 3143, 3295, 3455, 3483, 3551, 3559, 3675, 3687, 3835, 3903, 3911, 3967, 4063, 4079, 4091, 4159, 4199, 4223, 4251, 4327, 4455, 4479, 4507, 4559, 4711, 4859, 4927, 4955, 4975, 5023, 5031, 5103, 5115, 5183, 5191, 5275, 5327, 5371, 5439, 5531, 5607, 5615, 5723, 5743, 5787, 5799, 5871, 5883, 5919, 5951, 5959, 5979, 6047, 6127, 6215, 6299, 6335, 6375, 6447, 6559, 6607, 6631, 6683, 6687, 6747, 6815, 6983, 7003, 7023, 7071, 7079, 7215, 7239, 7259, 7375, 7391, 7399, 7495, 7631, 7655, 7771, 7791, 7847, 7911, 7967, 8007, 8047, 8103, 8159] : List ℕ) →
    ∃ t : ℕ, t ≤ 21 ∧
      ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 0)).card ≤ 13 ∧
      3 ^ ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 1)).card <
      2 ^ ((Finset.range t).filter (fun i => collatzStep^[i] r % 2 = 0)).card
```

The single elimination step taken here is the **t = 19 tranche** of that
list: the 60 eliminated classes whose least contraction witness is the
prefix of length t = 19. Every one of these 60 classes has exactly
e = 12 even iterates and o = 7 odd iterates among its first 19 iterates,
so each contracts by the same uniform count check, 3^7 = 2187 < 4096 =
2^12, with e = 12 ≤ 13 and t = 19 ≤ 21. (The remaining 85 classes of the
145 have least witness t = 21 with (e, o) = (13, 8); they are not part of
this step.) The 60 classes are:

231, 383, 463, 615, 879, 935, 1019, 1087, 1231, 1435, 1647, 1703, 1787,
1823, 1855, 2031, 2203, 2239, 2351, 2587, 2591, 2907, 2975, 3119, 3143,
3295, 3559, 3675, 3911, 4063, 4327, 4479, 4559, 4711, 4975, 5031, 5115,
5183, 5327, 5531, 5743, 5799, 5883, 5919, 5951, 6127, 6299, 6335, 6447,
6683, 6687, 7003, 7071, 7215, 7239, 7391, 7655, 7771, 8007, 8159.

This tranche was chosen because it is the largest subset of the 145 that
is eliminated by one uniform prefix length and one uniform (e, o) count
pair, which makes its statement and its proof obligation fully
self-contained: no per-class case analysis is needed beyond the kernel's
own evaluation.

## The formalization

Four modules, landed in `labs/wst-collatz-lab/lean/` (narrow imports:
`Mathlib.Data.Finset.Basic`, `Mathlib.Data.Finset.Card`,
`Mathlib.Data.Finset.Range`, `Mathlib.Algebra.Ring.Parity`,
`Batteries.Data.List.Basic`):

- `SieveStep8192Base.lean` — `collatzStep`, defined exactly as in
  FormalConjectures (`if Even n then n / 2 else 3 * n + 1`), and
  `ContractsWithin21`, the H1 contraction predicate above stated
  verbatim in form. sha256
  `6e7adba8cd993778d5f5b0f01410dd99dad7394a70a170942a09d8ae90e83371`.
- `SieveStep8192T19ShardA.lean` — the first 30 tranche classes
  (`residuesT19A`), a `List.Forall` certificate over `Fin 22` in
  @Twalways's own certificate form, proved by `decide +kernel`, and the
  shard theorem `sieve_step_8192_t19_shardA`. sha256
  `e03e6635c2c81dd8de45292e52b0037b9df3994980dcb3d3c2bad4de0915c512`.
- `SieveStep8192T19ShardB.lean` — the remaining 30 classes
  (`residuesT19B`), certificate and theorem
  `sieve_step_8192_t19_shardB` in the same form. sha256
  `3d6c1f906c628834c029660c3fb66bf0ac631c755ef66dad8fe3fd3caa5fc62d`.
- `SieveStep8192T19.lean` — the headline lemma
  `CollatzSieve8192.sieve_step_8192_t19 : ∀ r : ℕ, r ∈ residuesT19 →
  ContractsWithin21 r`, assembled from the two shards by list-append
  membership. sha256
  `dba871450a6631502ba5853cc986ebf83c9ebc125369612a2ba96e772baf8eb6`.

The factorization is the two shard certificates: the direct
`decide +kernel` over all 60 classes was split into two independent
30-class kernel decisions so the shards compile in parallel; each shard
theorem and the assembled headline lemma were separately axiom-audited
by `#print axioms` in the same compile run. No `native_decide` and no
`sorry` appear anywhere in the four modules.

## Compile and audit receipts

All compilation ran on prod3 (`tbi-production-3`) in the fleet image
`docker.io/library/wst-lean:v4.35.0` (Lean 4.35.0, Mathlib 56a00585) under
podman, against byte-identical copies of the landed sources (sha256
verified on the recurrence share before compiling). No compute ran on
prod4. Receipts:

- Base module: exit code 0 in 7.1 seconds; olean sha256
  `cf79843befbf3d60fc4600a493884b52712cc6723e8dbe8b447e84013fc47ab0`.
- Shard A: exit code 0 in 12.6 seconds, compiled in parallel with shard
  B; axiom audit line: `'CollatzSieve8192.sieve_step_8192_t19_shardA'
  depends on axioms: [propext, Classical.choice, Quot.sound]`; olean
  sha256 `a43a2f16700427087569bfe992a6ce9080645de6889d9ce7170d8632c269325f`.
- Shard B: exit code 0 in 13.6 seconds, compiled in parallel with shard
  A; axiom audit line: `'CollatzSieve8192.sieve_step_8192_t19_shardB'
  depends on axioms: [propext, Classical.choice, Quot.sound]`; olean
  sha256 `d0b9b0dafb0d5e331799a9f64426b87205c5401a0a202469122cfbe3a69900ce`.
- Assembly module: exit code 0 in 6.0 seconds; axiom audit line:
  `'CollatzSieve8192.sieve_step_8192_t19' depends on axioms: [propext,
  Classical.choice, Quot.sound]`; olean sha256
  `b0d8fabfe6dfe87cf78f5701a8269a797f9ae4ca33b9f7bbac3c8be10ab6408b`.

In every audit, `sorryAx` is absent and the axiom set is exactly the
standard three, so the module set meets the qualified bar. A vm1
cross-node compile was attempted twice and did not run: the first
attempt's SSH connection to vm1 timed out, and the second reached
podman but failed with a locked podman database (exit code 125) while
another lane's image work held it. The two shard compiles therefore ran
in parallel on prod3 instead; the vm1 state is recorded here rather than
silently dropped.

## Tranche verification receipt

Independently of the Lean kernel, an exact-arithmetic checker
(`staging/w2b-sieve-20261231/check_tranche.py`, run on prod3) parsed the
145-class list out of the upstream reduction file and the two shard
lists out of the landed Lean sources, and recomputed every least
contraction witness. Its output: the upstream list has 145 unique
classes; the two shards have 30 classes each, are disjoint, and their
union of 60 unique classes is a subset of the 145; every tranche class
has least witness (t, e, o) = (19, 12, 7); across all 145 classes the
only least witnesses are (19, 12, 7) (60 classes) and (21, 13, 8)
(85 classes). Verdict printed by the checker: `TRANCHE CHECK PASS`.

## Status and credit

The sieve step, the eliminated list, and the H1/H2 decomposition are
@Twalways's, and step H1 already stands solved on the desk by his proof.
This W2b artifact is our own kernel-checked formalization of one
elimination step of that sieve — the t = 19 tranche — so that the step's
logic, and not only its outcome, carries a kernel receipt in our tree.
It discharges no open desk step, and it does not duplicate the W1 lane's
re-verification of the two solved sieves or the W2 lane's death-depth
census over the 367 surviving classes, neither of which it recomputes.

Under Hugh's automatic-posting authorization for qualified Collatz
results (Dec 30, 2026, 11:57 PM), this item is recorded as
**SUBMISSION-READY** and held while the desk is paused: no claim, lease,
or submission was attempted.
