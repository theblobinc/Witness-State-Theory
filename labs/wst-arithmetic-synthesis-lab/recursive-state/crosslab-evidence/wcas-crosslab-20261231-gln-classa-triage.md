# GLN Challenge.lean — sorry triage and Class A recount (Dec 31, 2026)

Work id: `gln-classa-sorry-attack-20261231`. Provenance: source file
`corpus/ext-tools/gln-main/Challenge.lean` (the `gln` project, Apache-2.0,
read-only; never modified by this lane), sha256
`7192667d9446d5714487fb3907e57df3184e74b949f0810ab0477fc7f0b54e1d`,
1,927,468 bytes. The staged analysis copy on the recurrence share
(`glnclassa-20261231/Challenge.lean`) was sha-verified identical to the
source before any analysis ran. Triage was executed independently on
prod3 and on vm1 from the same script and produced byte-identical
summaries on both nodes.

## Confirmed totals

Challenge.lean has 37,779 lines and exactly **516 lines containing
`sorry`**, confirming the standing count. A declaration-level parse
(namespaces tracked, `new_file` sections tracked) finds 5,163
declarations in the file, of which **510 declarations carry all 516
sorry lines** (six declarations carry two sorry lines each; the rest
carry one). By kind, the sorry-bearing declarations are 413 theorems,
81 instances, 10 lemmas, 5 definitions and 1 abbreviation, spread over
171 of the file's `new_file` sections.

## Classification method

A sorry-bearing declaration is **Class A** when it is self-contained:
neither its statement nor its proof text references any other
sorry-bearing declaration, so the only obstacle to resolving it is its
own sorry. Everything else is Class B (its resolution is blocked by, or
entangled with, at least one other sorry-bearing declaration). Because
textual reference detection is rule-sensitive, the recount was run
under three stated rules:

- **Aggressive short-name rule** (a reference counts when the last
  component of another sorry declaration's name appears as a token
  anywhere in the text, across namespaces — this over-matches):
  176 declarations (176 sorry lines) reference no other sorry-bearing
  declaration even under this rule. This is a conservative core: every
  declaration in it is self-contained under any of the rules tried.
- **Precise token rule** (a reference counts when the other
  declaration's full or as-declared name appears as a token, or its
  short name appears as a token within the same namespace):
  **Class A = 447 declarations carrying 451 sorry lines**; Class B =
  63 declarations carrying 65 sorry lines.
- **Statement-only variant of the precise rule** (references in the
  proof text ignored): 456 declarations (461 sorry lines) reference no
  sorry-bearing declaration in their statement. Separately, 458
  sorry-bearing declarations are not referenced by any other
  sorry-bearing declaration (dependency-graph roots).

Within Class A under the precise rule, 308 declarations have the sorry
as their entire proof (`:= sorry` or `:= by sorry`); the remaining 139
carry a partial proof with sorry steps inside it.

## Verdict on the standing Class A count of 349

The standing count of **349 is not reproduced** by any of the three
rules above (176, 447, or 456 declarations). The classification rule
that produced 349 was not preserved with the count, so this note
corrects the record: **Class A stands at 447 declarations (451 sorry
lines) under the precise token rule**, with the 176-declaration
conservative core recorded alongside it as the subset that is
self-contained under every matching rule tried. Any future tranche
planning should use 447 (precise) or 176 (conservative), not 349.

## Attack order

Class A declarations are attacked in file order (which respects the
dependency order trivially, since a Class A declaration has no
sorry-bearing dependencies), whole-proof sorries first. A sorry counts
as resolved only when the declaration compiles with exit code 0 on the
fleet toolchain (Lean 4.35.0, Mathlib 56a00585, image
`wst-lean:v4.35.0`) with its candidate proof in place and the axiom
audit for that declaration shows only the standard axioms
(propext, Classical.choice, Quot.sound) with sorryAx absent. Statements
are never weakened to close a sorry; declarations that resist are
recorded with their exact obstruction. Tranche results are recorded in
`gln-port/` (PROVENANCE.md and QUALIFICATION.md updates) and in the
lane summary `docs/GLN-CLASSA-TRANCHE1-20261231.md` in this lab's tree.

Staging and receipts: recurrence share `glnclassa-20261231/`
(triage scripts `triage.py` / `triage3.py`, outputs `out-prod3/`,
`out-vm1/`, `out2-prod3/`, extraction script `extract.py`, compile
driver `compile_tests.py`, per-test logs under `testlogs/`).
