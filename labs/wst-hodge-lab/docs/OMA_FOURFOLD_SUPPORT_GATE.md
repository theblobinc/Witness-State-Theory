# OMA R2: fourfold middle-degree support gate

Date: 2026-12-28. Scope: the homological OMA statement, not a proof of the Hodge conjecture or the algebraicity of any unresolved Fermat character.

## Exact middle-degree split

For a smooth projective complex fourfold X, fix k=2, i.e. a rational 4-cycle with the OMA off-diagonal period-vanishing condition. Let S_j(c) mean that c is homologous inside X to a cycle supported on an algebraic subset of complex dimension at most j. The new Lean module `lean/drafts/OMAFourfoldSupport.lean` proves:

- `middle_iff_steps`: the middle-degree OMA target for all such X is equivalent to the conjunction of (i) every such cycle admitting S_3 and (ii) S_3(c) implying S_2(c) for every such cycle.
- `divisor_support_of_H3`: global R2.H3 implies (i), by taking the initial support to be X itself. Here the exact indices are n arbitrary, d=4, k=2, j=3.
- `surface_descent_of_H1`: global R2.H1 implies (ii), at d=4, k=2.
- `middle_of_H1_H3`: the two global hypotheses imply the fourfold middle-degree target, without H2.

The converse in the first item uses the explicit extension of three hyperplanes avoiding a surface support to four hyperplanes (prepend the zero form). This gives support monotonicity, not an irreducible or effective divisor construction. The name DivisorSupport refers to a subset of dimension at most three, which need not be pure dimensional.

These are conditional statements in the precise formal definitions upstream. Their axiom checks contain only propext, Classical.choice and Quot.sound. Importing the OMA statement with its admitted theorem does not use that theorem as a proof. No sorryAx is in the two audited WST theorems.

## Exact H2 replay

The registered upstream H2 was read at Git blob `9831cb8d80bdf16b753c43f948796d0502a3d813` from `lefttosolve2/open-math-agents`. The exact source is 456488 bytes. Source is not vendored. On our pinned Lean 4.35.0 / Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`, the unmodified proof fails to elaborate with both plain and categorized diagnostics including ENat.card normalization, the simplex type transition, Sigma.map' argument order, and ContDiff dependent-function elaboration. The upstream declaration OMA.solution is therefore **not independently kernel-verified in this environment**. This does not establish that the upstream argument is false; it establishes that this exact replay failed. The original source is preserved unchanged for reproducibility through its content address.

Reproduce from the canonical lab directory with:

```bash
python3 src/audit_oma_fourfold_support.py \
  --project ../../campaign/wst435/proj435 \
  --json-out witnesses/oma-fourfold-support-replay-20261228.json
```

Alternatively pass `--sources` to a directory containing the three exact pinned blobs under the module names in the script. All hashes, dependency commits, Lean version, diagnostics, and axiom lists are recorded in the JSON receipt. No H2 success is inferred merely from a source declaration; the harness additionally audits OMA.solution if it eventually compiles.

## Bearing on the live Hodge lab

The Fermat fourfold middle-degree census is not moved by the H2 support theorem: its below-middle condition 2k < d is false for k=2,d=4. The two relevant support steps are (A) construct algebraic three-dimensional support for the actual middle class, (B) descend to a surface support or prove the class is represented by an algebraic surface directly. The latter direct certificate would discharge both local obligations for that class, provided the correspondence to the exact character and rational cohomology class is established.

Do not mark the four remaining geometric seeds closed on the strength of this equivalence, an arithmetic section exclusion, Picard-rank evidence, or numerical period matching. For each seed keep the exact Fermat character, geometric divisor or multisection over a specified number field, correspondence and pushforward, and nonzero exact projection to the requested rational eigenspace as distinct verification gates. An exact cycle certificate in the existing lab's geometric model still needs a formal interface to the OMA support predicate if it is to discharge this particular Lean proposition. No such interface is asserted here.

## Later compatibility replay

The exact unmodified-source failure above is preserved. A separately recorded
compatibility port of the same H2 statement now compiles with only standard
Lean axioms; see OMA_H2_COMPATIBILITY_REPLAY.md. H1 and H3 remain open.
