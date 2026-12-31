# GLN Challenge.lean — Class A tranche 1: diagnosis and closures (Dec 31, 2026)

Work id: `gln-classa-sorry-attack-20261231` (re-dispatch; the recovery
check `labs/wst-collatz-lab/docs/LANE-RECOVERY-CHECK-20261231.md`
found the first run PARTIAL — triage on the share only, both compile
waves negative, nothing in the tree). The triage is landed in
`GLN-CLASSA-TRIAGE-20261231.md`. This record carries the failure
diagnosis and the narrow-tranche attack: ten whole-proof A_stmt
targets chosen from the triage for tractability (statement
self-contained, proof expected to be a projection, a constructor
application, an extensionality step, or a single named lemma), each
attacked with per-item crafted proofs. An eleventh item
(`instAwayAinfCastAinfP`, line 1927) was added during the attack when
it was identified as the named blocker inside the tenth target's
axiom cone; it is reported with the same honesty rules.

## Toolchain

All compiles ran against the **fleet toolchain `wst-lean:v4.35.0`
(Lean 4.35.0, Mathlib pin 56a00585)** — the port's standing toolchain,
under which the batch-1 modules and the QUALIFIED 66 were produced
(see QUALIFICATION.md). The gln project's own toolchain is Lean
4.34.1 with its own Mathlib pin; it is not available as a fleet
image, and the port's qualification standard is defined on the fleet
toolchain, so closures are claimed against the fleet toolchain.
Statements are never modified: each test file is the cumulative
Challenge.lean prefix (lines 1..sorry_line) with only the target
declaration's whole-proof `sorry` replaced by the candidate proof.
Prefix byte-identity and declaration-head (statement) byte-identity
against the source were verified mechanically for every built file
(builder manifests on the share, `glnclassa2-20261231/build-manifest-r1..r5.json`).
A closure counts only when the compile is rc 0 **and** `#print axioms`
for the target lists exactly a subset of {propext, Classical.choice,
Quot.sound} with sorryAx absent.

Execution: detached podman shards with identities recorded before
launch (driver pid files in `glnclassa2-20261231/` on the recurrence
share). Round 1 split prod3 (driver pid 2645015, six files) / vm1
(pid 750016, four files). The prod3 batch stalled under node load —
containers idle at ~0% CPU for over thirteen minutes, two podman
wrappers gone without receipts, SSH banner timeouts on the node — and
was terminated; every file it held was re-run on vm1, so no verdict
below depends on the stalled batch. All receipts are vm1 receipts.

## Diagnosis — why the predecessor's extracted candidates failed as a class

The preserved first errors of both predecessor waves (101 recorded
tests; census run for this record over `test-results.json` and
`test-results3.json` in `glnclassa-20261231/`) classify into three
classes:

**F1 — extraction/context failure (dominant in wave 1).** The
extractor built each test file from the file header (everything
before the first `new_file` block) plus ONLY the target's own
`new_file` block. Challenge.lean is cumulative: later blocks use
definitions and namespaces established in earlier blocks. 20 of 53
wave-1 tests failed with `unknown namespace` (e.g.
`AdelicSymplecticBasics`, opened at line 30 and used by the block at
line 533) before the target declaration was ever reached; 20 more
recorded rc 2 with no error line captured and 3 failed on
infrastructure (`no such file or directory`). Only about a quarter of
wave-1 tests ever elaborated their target's statement. The
extraction shape, not the mathematics, killed this wave. The
corrected shape — full cumulative prefix — is what this tranche uses;
with it, every one of the ten targets' statements elaborated.

**F2 — automation mismatch (dominant in wave 3).** Where statements
did elaborate, the five generic candidates (`by aesop`, `by simp`,
`by simp_all`, `by omega`, `by trivial`, `inferInstance`,
`by constructor <;> aesop`) are not proofs of these statements:
wave 3 shows 14 `simp made no progress`, 9 `aesop made no progress`,
10 instance-synthesis failures, 6 `omega could not prove the goal`,
3 unsolved goals and 6 timeouts. Several targets are one-step
projections or constructor applications of data already present in
the declaration's own context (a structure field, as with
`instFactPrimeL := ι.pr`, or a class whose only field is
instance-implicit, as with the two `NumberField` instances) —
invisible to generic automation, which never tries those terms.

**F3 — kernel-level entanglement invisible to the textual triage.**
The Class A test is textual (name tokens in statement/proof text).
It does not see (a) typeclass synthesis pulling sorry-proved
instances into a proof term; (b) definitions whose bodies
transitively contain sorries — e.g. `PadicHodge.σC` is defined
through `(isometry_gal g).continuous`, so statements about `σC` are
kernel-entangled with the `isometry_gal` sorry although their own
text is sorry-free (two such targets were excluded from this tranche
on exactly this ground); (c) the triage's own full-name computation,
which dropped an outer namespace and mangled a subscript in
`WeilDeligneTheory.WeilDeligneRep₂.instNonempty` (recorded as
`WeilDeligneRep.instNonempty`), corrupting `#print axioms` lines.
sorryAx appears in 20/53 wave-1 and 27/48 wave-3 entries; in failed
entries this is partly an artefact (a failed proof is admitted with
synthetic sorries), so F3 is only measurable on candidates that
actually close their goal — this tranche measures it directly at
`ainfExtension_algebraMap` (below).

## Results — ten targets

| # | Target (line) | Verdict | Closing proof |
|---|---|---|---|
| 1 | SymmetricPowerDeduction.instNumberFieldSubtypeOmMemIntermediateFieldRatK (412) | **CLOSED** | `by haveI := F.fd; exact ⟨⟩` |
| 2 | SymmetricPowerDeduction.instFactPrimeL (446) | **CLOSED** | `ι.pr` |
| 3 | AutomorphicRepresentationsGL.ext_ev (562) | **CLOSED** | `by ext1 v; exact h v` |
| 4 | AutomorphicRepresentationsGL.ev_update_self (594) | **CLOSED** | multi-line: `classical` / `dsimp only [ev, upd]` / `exact Function.update_self v x _` |
| 5 | AutomorphicRepresentationsGL.ev_update_ne (596) | **CLOSED** | multi-line: `classical` / `dsimp only [ev, upd]` / `exact Function.update_of_ne h _ _` |
| 6 | AutomorphicRepresentationsGL.instNonemptyRp (694) | **CLOSED** | `⟨{ Y := ℂ, π := 1 }⟩` |
| 7 | WeilDeligneTheory.WeilDeligneRep₂.instNonempty (1202) | **CLOSED** | structure term: ρ := 1, N := 0, smooth := ⟨⊥, inferInstance, fun g _ _ => rfl⟩, nil := ⟨1, by simp⟩, rel := fun w => by simp |
| 8 | WeilDeligneTheory.Pt.instNumberFieldSubtypeQbMemFldK (1294) | **CLOSED** | `by haveI := x.fd; exact ⟨⟩` |
| 9 | PadicHodge.p_ne_zero (1862) | **CLOSED** | `by exact_mod_cast (Fact.out : p.Prime).ne_zero` |
| 10 | PadicHodge.ainfExtension_algebraMap (1979) | **NOT QUALIFIED** — goal closed three ways, axiom cone entangled (F3) | see below |
| 11 | PadicHodge.instAwayAinfCastAinfP (1927) | **NOT QUALIFIED** — goal closed, axiom cone entangled below it (F3) | `inferInstanceAs (IsLocalization.Away (p : Ainf p) (Localization.Away (p : Ainf p)))` closes the goal but not the audit |

Per-item receipts (compile rc, wall time, axiom list, file sha256)
are in `challenge-closures-receipts-20261231.json` beside this
record; the closing prefix files are in `challenge-closures/`, named
by target, byte-identical to the compiled test files (sha-verified).

### Failure mechanisms recorded for the non-closures and dead ends

- The two `NumberField` instances reject `⟨F.fd⟩` / `⟨x.fd⟩`
  ("Constructor `NumberField.mk` does not have explicit fields") and
  reject `{ finiteDimensional := F.fd }` ("`finiteDimensional` is not
  a field of structure `NumberField`"): in this Mathlib the class's
  only field is instance-implicit, so the field data must be supplied
  through local instance synthesis (`haveI`) and the constructor
  taken with no explicit fields (`exact ⟨⟩`).
- `ext_ev` with `by ext v` over-applies extensionality: after
  intro-ing v it applies the value type's own ext lemma, leaving
  `(a v).toCompletion = (b v).toCompletion`, which `h v` does not
  match. One ext step (`ext1`), or `Subtype.ext` + `funext`, closes
  it (both verified).
- `p_ne_zero` with `by simp` reduces the goal through
  `Nat.cast_eq_zero` to `¬p = 0` over ℕ and stalls: simp does not
  use the `Fact p.Prime` hypothesis. Naming it
  (`(Fact.out : p.Prime).ne_zero`) closes the goal two ways.
- `ev_update_self` / `ev_update_ne`: unfolding `ev`/`upd` (by simp
  or dsimp) leaves a RingHom structure literal applied to the
  `upd` constructor value; the `Function.update` lemmas cannot match
  until the coercion application is reduced, and any candidate that
  *names* a `Function.update` lemma outside the goal first fails on
  `DecidableEq (Pl K)` synthesis (the index type has no decidable
  equality instance; `upd` itself was defined under
  `open Classical`). `rw [Function.update_self]` after dsimp fails
  differently: the pattern `update f v x v` does not occur in the
  dsimp'd goal, where the update sits unapplied inside the
  constructor value. The closing shape supplies the classical
  instance first (`classical` as its own tactic line — the one-line
  form `by classical; …` is a parse error in this toolchain), then
  dsimp-unfolds, then applies the update lemma by `exact`, whose
  defeq check performs the coercion reduction. The `simp only`
  variants under `classical` still stall on the unreduced coercion
  application.
- `ainfExtension_algebraMap`: `by simp [extP]` closes the goal but
  the axiom audit still shows sorryAx. The restricted route tells
  the real story: `simp only [extP, IsLocalization.map_eq]` (the
  current Mathlib name; the older `IsLocalization.map_algebraMap`
  no longer exists) reduces the goal to
  `algebraMap (↑f x) = algebraMap (f x)`, and adding
  `AlgHom.coe_toRingHom` closes it — **with sorryAx still in the
  audit**. A minimal, fully-named proof (one file-local definition,
  two Mathlib lemmas) cannot import sorryAx by itself, so the
  entanglement sits in the statement's own instance cone. The named
  culprit is `PadicHodge.instAwayAinfCastAinfP` (line 1927), the
  block's `IsLocalization.Away` instance for AinfP, itself a
  whole-proof sorry that enters the statement through typeclass
  arguments — invisible to the textual Class A test. Attacking it
  directly (eleventh item): the neighbours at lines 1921/1923/1925
  prove their instances by `inferInstanceAs` over the unfolded
  `Localization.Away` type, and the same proof closes this goal
  (rc 0, two forms) — **but its audit also still shows sorryAx**,
  while plain `inferInstance` fails synthesis outright (AinfP is a
  plain def and is not unfolded). So the entanglement extends below
  the named instance, into the ambient Ainf/Fl/PreTilt construction
  layer, whose block contains further foundational whole-proof
  sorry instances (e.g. lines 1864 and 1866). A per-declaration
  axiom probe built to localize the exact layer
  (`probe1979.lean`) was lost to a container stall on vm1 and
  produced no receipt; the verdict rests on the completed proof
  routes recorded in the receipts file. **Repair path for a future
  tranche: excavate the PadicHodge block's foundational sorry
  instances bottom-up (1864, 1866, 1927, then re-audit), after
  which items like this one should qualify.**

## Standing after this tranche

- Challenge.lean itself is read-only and unchanged (516 sorry lines,
  510 sorry-bearing declarations). **9 of this tranche's 11 attacked
  declarations are closed at the port's qualification bar**, each
  landed as a standalone prefix file in `challenge-closures/` whose
  target declaration is sorry-free with a clean axiom list. The
  remaining two (1979, 1927) are goal-closed but not qualifiable;
  their full attempt histories are in the receipts file.
- The QUALIFIED module count in QUALIFICATION.md is a module-ladder
  count and is untouched by this tranche: it stood at 66 at the
  tranche's start and at 70 by its end, the increase being the
  parallel drift-port run's own update (142/142 compiled, FAILED 0,
  per QUALIFICATION.md's totals line). Challenge closures are
  declaration-level and are counted separately in QUALIFICATION.md
  so the two quantities stay distinct.
- Remaining Class A population after this tranche: 447 − 9 = 438
  declarations under the precise rule (451 − 9 = 442 sorry lines),
  less any F3-entangled items that textual Class A cannot see —
  this tranche proved at least two such items exist (1927, 1979)
  and that the entanglement can be multi-layered.
