# Patrick Hodge Lean development: pinned replay and concrete OMA adapter

2026-12-28. Source: https://github.com/patrickkelavag1994-spec/hodgeconjecture/tree/d85ca204ce81d2c4cf3314458c5ad6ee1ef4048d/lean
(commit d85ca204ce81d2c4cf3314458c5ad6ee1ef4048d).
The source is not vendored: no redistribution license was found in the
common LICENSE locations. We pin the exact Git blobs and compile them
in a disposable module directory, not a separate WST Git worktree.

## Independent qualification

Production-4 uses Lean 4.35.0 (eb6cafb7290e8bd5f2937522d8d804f58f02bafc)
and the existing campaign/wst435/proj435 Mathlib cache. All nine
dependency Git revisions agree with Patrick's lake-manifest.json;
Mathlib itself is 56a005855ea17e0b0958f73ec801ae140b0a1679.
All four external modules passed exact source-blob compilation.
Seven modules passed the full second replay (four collaborator modules,
two upstream OMA modules, WST adapter); seven relevant theorem axiom
audits passed. The receipts record exact blobs, dependency revisions,
Lean version and actual output.

| External theorem | Independent axiom result |
|---|---|
| determinantBezout | propext, Quot.sound |
| closeFromBezout | propext, Classical.choice, Quot.sound |
| FiniteSearchSystem.all_certified | propext |
| all_certified_at_shioda_cutoff | propext, Classical.choice, Quot.sound |
| shiodaCutoff_small_degrees | propext, Classical.choice, Quot.sound |
| target_of_R2 | propext, Quot.sound |
| WST conditional_oma_target | propext, Classical.choice, Quot.sound |

No sorryAx, custom axiom, or native-decide trust axiom appears in these
theorem dependency lists. The upstream OMA statement intentionally
contains a sorry in its target theorem; compilation reports that warning.
It is imported for its definitions and target TYPE, not as a proof.
The independent adapter's axiom audit is the decisive check of this
distinction. Upstream R2 also emitted non-fatal deprecation warnings.

## What the additions actually contribute

The sextic determinant arithmetic and conditional additive-subgroup
closure match our existing HodgePrimeAnnihilatorArithmetic and
HodgePrimeAnnihilatorClosure lanes. This provides independent replay,
not new determinant residues for actual geometric cycle rows. The
required annihilator, image membership, and two determinant residue
hypotheses remain necessary.

FiniteSearchReduction packages sound finite-search-to-all-dimensions
induction. The arithmetic cutoff 2*(totient(m)-1), including cutoff 2
for m=6, is computed correctly, but the claimed mathematical reduction
to that cutoff has not been instantiated. In particular the five
independent obligations are complete candidate enumeration, sound
geometric certificate checker, complete finite base audit, a
dimension-decreasing split for every high-dimensional Hodge state,
and a cycle-level certificate combiner. Our fixed-dimension Fermat
character census does not alone discharge these. Stable joins and
cancellations must be justified by the actual algebraic correspondences
and descent; indecomposable states cannot be assumed to split.

The abstract OMAR2Reduction is a useful separation of cycle dimension
k and support bound j. It has the same conditional descent architecture
as the existing upstream concrete reduction. It did not originally
instantiate the OMA types.

## Our new concrete adapter

lean/drafts/OMAExternalR2Adapter.lean is original WST glue, compiled
against Patrick's exact R2System and the exact upstream statement and
R2 reduction. It binds an Input to a connected smooth projective
X and a rational chain c in X. IsHodge requires smoothness, cycle
condition and vanishing periods against the exact off-diagonal tests.
Represented x j is the actual OMA existential conclusion: algebraic
support Y subset X of bound j, a cycle a on Y, and a chain b in X
with boundary b = c-a. It preserves cycle degree 2k while lowering j.

The construction uses the proved upstream zero_case/trivial_support
boundary lemmas, and passes the three explicit H1/H2/H3 hypotheses
through the exact OMA types. The resulting theorem
WST.Hodge.ExternalOMAAdapter.conditional_oma_target has precisely the
type of the upstream main theorem, CONDITIONAL on H1,H2,H3. This fills
the missing type-level adapter in Patrick's README, not a new geometric
proof; upstream already contains a direct conditional R2 main theorem.

The exact upstream Git blobs replayed were:
- OMA statement, 3a83d9fa72d8630839eee225f00391912cac7dac
- OMA R2 reduction, 7b0280e074290122934c65030e3b17cc8d0f0d

The upstream R2.H2 proof source exists (blob
9831cb8d80bdf16b753c43f948796d0502a3d813); it was not independently
compiled in this checkpoint. H2 remains a parameter of the WST adapter.
H1 and H3 remain the geometric obligations; H3 is the universal
support-lowering gate. No arbitrary-variety Hodge conjecture, Fermat
seed, or new actual algebraic cycle is claimed.

## Reproduce

Give the replay harness read-only source directories containing Patrick's
pinned lean/ tree and the exact upstream statements/ and reductions/
files; it checks each source Git blob against the recorded identifiers.
It compiles all modules in a temporary directory using the existing
pinned project, then checks the theorem axiom declarations.

```sh
python3 src/audit_patrick_oma_replay.py \
  --patrick /path/to/patrick-source-snapshot \
  --oma /path/to/oma-source-snapshot \
  --project /datastore2/xavi-wg/math/Witness-State-Theory/campaign/wst435/proj435 \
  --json-out /tmp/external-oma-replay.json
```

Receipts:
- witnesses/external-patrick-hodge-lean-audit-20261228.json
- witnesses/external-oma-r2-adapter-audit-20261228.json

The adapter is retained in drafts because its external imports are
not part of the ordinary canonical Hodge lab module path. Its exact
replay is qualified as a conditional theorem in the pinned environment,
not promoted to an unconditional geometric result.
