# GLN toolchain port probe — verdict note (Dec 30, 2026)

**Question.** gln-main (prod4 `corpus/ext-tools/gln-main`) is written against
Mathlib rev `d13f23b723b8a846827a245b89c10fc7d3f11612`, toolchain
`leanprover/lean4:v4.34.1`. The fleet Lean toolchain is Lean 4.35.0 + Mathlib
`56a005855ea17e0b0958f73ec801ae140b0a1679`. Does a dependency-closed subset of
gln modules compile under the fleet toolchain, and if not, what breaks?

**VERDICT: (b) — mechanical fixes suffice (at subset scope).**
9 of 11 attempted modules compile as-is. The single genuine failure is one
typeclass-synthesis site in the Compatibility shim root (see below); it blocks
that 4-file chain and nothing else in the subset. Nothing in the subset
suggests Mathlib-rev alignment (option (c)) is required: the skew
`d13f23b7…` → `56a00585…` manifests as isolated per-site drift, not systemic
breakage. Scope caveat: the subset is 13 ForMathlib files chosen small
(leaves + two chains) out of 767 ForMathlib files / 129,497 tree files;
large proof-heavy modules may show deeper drift (tactic behaviour, defeq).
This verdict is evidence about the skew's magnitude, not a whole-tree
guarantee.

## Toolchain identity (verified in-image)

Compiles ran on prod3 with the node's podman copy of the fleet Lean image:

- Image: `docker.io/library/wst-lean:v4.35.0`, podman-local digest
  `sha256:8495e38c8a8a9410d16e5ffa351f05d9508bbc0f148d013929c58b5200931a42`.
  (The k3s fleet pin in `corpus/ext-tools/runtimes/fleet-config.json` is
  `docker.io/library/wst-lean@sha256:fb9f3713c433110e3d2a389cc4bd23eaaeab1e813fe4941616a2446e34d0f9a5`
  — a different package digest for the same declared toolchain; content
  identity was verified directly, next bullets.)
- Image label `wst.declared-env`: `Lean 4.35.0 / Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679`.
- `/opt/mathlib/.git/HEAD` inside the image: `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- `lean --version` inside the image: `Lean (version 4.35.0, x86_64-unknown-linux-gnu, commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc, Release)`.
- Compiles used the image's own `LEAN_PATH` (Mathlib build lib + dependency
  package libs) with the probe build dir appended.

## Staging lane (substitution recorded plainly)

The prescribed lane — write the subset into the PVC snapshot
(`wst-ext-tools-snapshot-v1/wst-lean/`, root-owned, needs the "lean-snap
snapwrite" sudo pattern) and dispatch via `k3s_dispatch.py` — was NOT used.
The earlier `sudo -n id` probe on prod3 (tag `sudotest1`, invocation id
`c241349e39585b763fb5b1cfda63524b`) was interrupted with outcome UNKNOWN; a
state check this run found it absent from the active ops queue (queue held
one unrelated pending item) and not confirmable from command history, and
`sudo` on this lane enters the approval path (an approval challenge was
issued for a `sudo -n -l` probe, left to expire unused). Per instructions the
fallback was taken: **carrier compile on prod3** — the subset was staged on
the recurrence share (`glnprobe-20261230/`, prod4 view
`/srv/xavi-recurrence-vm1-prepare/`, prod3 view
`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/`) and compiled with
`podman run --rm -v <share>:/work <image> lean --root=/work/src -o
/work/build/<module>.olean /work/src/<file>`, in dependency order. The
toolchain under test is identical (above); only the dispatch vehicle
differs. gln-main was read-only throughout (files copied out, shas below).

Import-graph inputs preserved first (prod4 `/tmp` is ephemeral):
`recursive-state/gln-census/gln-fm-graph.json` sha256
`39d459184a11a44b2d47118abe2fd965987651cfb9043196087dfb5b16f8827c`,
`gln-fm-sum.txt` sha256
`901e2260f3b6778d28eac795f569a69dfbab7ce6ff66a7498b15a2609c1f8738`,
`gln-fm-chains.txt` sha256
`dfa878c2a1ff7d3614139af1a5d7e104a80a189710ad4b902a440809bd8429cb`
(copies sha-verified against the `/tmp` originals). Compile logs are in
`recursive-state/gln-census/compile-logs-20261230/`.

## Subset and per-module results

Source sha256 = sha of the file in gln-main (staged copies verified equal).

| Module | Style / imports | Source sha256 (first 12) | rc | Wall | Result |
|---|---|---|---|---|---|
| ForMathlib/Preliminaries.lean (745 B) | `module`, `public meta import Lean.Elab.Command` | `8fb1ac2cfa84` | 0 | 3 s | PASS |
| ForMathlib/Combinatorics/LabelPair/Defs.lean (216 B) | `module`, public import Mathlib.Order.Fin.Basic | `29008330ad41` | 0 | 3 s | PASS |
| ForMathlib/NumberTheory/HeckeCharacters/TotallyPositive/Defs.lean (270 B) | `module`, public import Mathlib.Data.Real.Basic | `9e4abe70be21` | 0 | 2 s | PASS, 1 deprecation warning (below) |
| ForMathlib/Algebra/RealProducts.lean (307 B) | plain `import Mathlib` (blanket) | `b453923c36cf` | 0 | 51 s | PASS |
| ForMathlib/NumberTheory/LSeries/DirichletCharacter.lean (2,251 B) | plain `import Mathlib` (blanket) | `7b47fe83d42e` | 0 | 17 s | PASS |
| ForMathlib/Algebra/CampbellHausdorff/Defs.lean (1,502 B) | `module`, 6 narrow public imports | `dd0be3c37616` | 0 | 2 s | PASS |
| ForMathlib/Lie/Recoupling/Whitehead.lean (10,925 B) | plain, 3 narrow imports | `2b8ad882e6d6` | 0 | 5 s | PASS |
| ForMathlib/Algebra/Kronecker/Family/Defs.lean (79 B) | `module`, 2 narrow public imports | `83317ba91852` | 0 | 3 s | PASS (chain root) |
| ForMathlib/Algebra/Kronecker/Defs.lean (416 B) | plain imports incl. intra-gln chain import | `e9ca78b0ad27` | 0 | 5 s | PASS (chain compiles in dependency order; plain import of a module-produced olean works) |
| ForMathlib/Compatibility/Declarations.lean (166,134 B) | `module`, public import Mathlib (blanket) | `9597ac03fb21` | 1 | 26 s | **FAIL — exactly 1 error** in a 147,226-byte log with 706 warnings (below) |
| ForMathlib/Compatibility/Statements.lean (57,801 B) | `module`, blanket + Declarations | `03d6261df333` | 1 | 3 s | FAIL — import failure (cascade, below) |
| ForMathlib/Compatibility/ShortNames.lean | `module`, blanket + Statements | `3549d0a18826` | — | — | NOT RUN — blocked by the Declarations failure (transitive import) |
| ForMathlib/Compatibility/Basic.lean (328 B) | `module`, ShortNames | `efd23623fb51` | — | — | NOT RUN — blocked by the Declarations failure (transitive import) |

(One Preliminaries attempt before this table failed at the olean-write step
because the build subdirectory did not exist — a staging defect, fixed by
pre-creating build dirs; the re-run above is the recorded result.)

### The one genuine error (verbatim)

```
ForMathlib/Compatibility/Declarations.lean:1510:2: error: failed to synthesize
  HasUniqueDiv M
```

Site: the proof of
`CompatibilityTheory.MvPolynomial.weightedHomogeneousComponent_zero`
(Declarations.lean lines 1509–1510), whose proof is
`apply _root_.MvPolynomial.weightedHomogeneousComponent_zero <;> assumption`.
Under fleet Mathlib `56a00585…`, the upstream lemma
`MvPolynomial.weightedHomogeneousComponent_zero` carries a `HasUniqueDiv M`
instance argument that `assumption` cannot synthesize from the theorem's
local context; under gln's rev `d13f23b7…` it evidently could (or the lemma
did not demand it). Classification: **failed typeclass synthesis** — one
site, in the largest and most rename-sensitive file in ForMathlib (166 KB of
deprecation shims; the other 706 log lines are warnings, including many
deprecation "updated constant has a different type" notices that still
elaborate).

Fix (mechanical, one site): supply the missing instance in the shim
theorem's context — e.g. add `[HasUniqueDiv M]` to the theorem's binders
(or a local `letI`/`haveI` instance derivation before the `apply`) so the
`assumption` step finds it. Whether the ported shim should instead track the
upstream lemma's new signature is a per-file porting decision, but the change
is local and mechanical either way.

### Cascade (verbatim)

```
ForMathlib/Compatibility/Statements.lean:1:0: error: object file '/work/build/ForMathlib/Compatibility/Declarations.olean' of module ForMathlib.Compatibility.Declarations does not exist
```

Classification: **import failure**, purely consequential — Statements is
untested past its import line until Declarations compiles.

### Non-blocking drift observed

- TotallyPositive/Defs.lean:3:0 warning (verbatim):
  `'Mathlib.Data.Real.Basic' has been deprecated: please replace this import by import Mathlib.Basic.Real.Basic`
  Compiles today; deprecated-module imports are a tree-wide hygiene item for
  the port, not a blocker.
- Declarations' 706 warnings are dominated by deprecation notices (the shim
  working as designed against renamed/changed Mathlib constants) and linter
  warnings. They do not block compilation.

## What this implies for batch order

1. **Fix the Compatibility shim chain first.** It is a hub: direct textual
   importers across the whole gln tree number Declarations 53, Statements
   89, ShortNames 125, Basic 4 files. One instance-supply fix at
   Declarations.lean:1510 unblocks the chain root; the remaining three
   chain files then need their own compile pass (Statements is 57.8 KB of
   the same shim style — expect the same warning-heavy profile, unknown
   error count until run).
2. **Mathlib-only leaves next** (96 in ForMathlib): every leaf shape probed
   here passed, in both `module` and plain styles, narrow and blanket
   imports, including a meta-programming file. Expect a near-total pass;
   budget ~2–5 s per narrow file, 17–51 s per blanket-import file (import
   load dominates).
3. **Small dependency-closed chains in dependency order** (46 computed in
   `gln-fm-chains.txt`): the Kronecker 2-chain compiled cleanly end-to-end,
   including a plain-style file importing a module-style file's olean.
4. **Then widen by family**, keeping per-file rc + first-error records in
   this same format; treat any new failure class (unknown constant /
   namespace, tactic failure) as data for the port ledger, not as a verdict
   change unless a systemic class appears.

All subset claims above are LEAD-grade for the wider tree and
receipt-backed for the 13 files listed: logs in
`recursive-state/gln-census/compile-logs-20261230/`, staged sources and
oleans on the recurrence share under `glnprobe-20261230/`.
