# DECISION — D1 Valbuena qualification: port approved at the 1,530-file scope

Dec 31, 2026, 1:36 PM (America/Whitehorse). Hugh approved the port at the
1,530-file scope recommended by the scoping record
(`docs/D1-VALBUENA-QUALIFICATION-SCOPING-20261231.md`, §6): qualify by port on
the fleet toolchain (Lean 4.35.0, Mathlib `56a00585`, image
`wst-lean:v4.35.0`), at the author's own extension-build scope — the 51
extension modules plus their required native closure, i.e. the 1,530 files
staged unmodified under `src/` in this folder — following the scoping record's
work queue Q1–Q6. The native replay (fallback D1-NATIVE: install Lean
4.30.0-rc2, build Mathlib `5450b53e` from source, compile in the author's
environment) is held as the fallback, to be scoped only if the port stops on a
meaning-changing drift in a load-bearing module.

Port discipline (binding, per the approval and the programme's standing
rules):

- The staged originals under `src/` stay unmodified. Ported copies live in
  `ported/` with per-file provenance (source sha256, ported sha256, every fix
  listed) in `QUALIFICATION.md`.
- Mechanical fixes only: instance arguments, renamed identifiers, deprecated
  imports, and equivalent mechanical drift repairs (friction classes F1–F3 of
  the scoping record). A fix that would change a statement's meaning stops
  that module at DRIFT-STOP with the reason recorded; the module is flagged
  for the D1-NATIVE fallback decision. No statement is ever silently altered.
- Qualification standard per module: clean compile rc 0 on the fleet image;
  the qualification event for the branch is the Q5 axiom audit of the five
  entry points and the main theorem (standard axioms only, sorryAx absent,
  statements byte-compared against the staged sources).
- Heavy compute runs on prod3/vm1 only, as detached batches with receipts;
  prod4 holds this tree as storage and coordination only.
- Per-module status is tracked in `STATUS.json` in this folder
  (PENDING / COMPILING / COMPILED / FIXED-COMPILED / DRIFT-STOP /
  BLOCKED-DEP), updated from batch receipts.

Port lane opened Dec 31, 2026 under work identity
`collatz-d1-port-launch-20261231`.
