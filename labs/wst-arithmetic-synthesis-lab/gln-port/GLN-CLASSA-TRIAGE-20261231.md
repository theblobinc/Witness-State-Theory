# GLN Challenge.lean — Class A sorry triage, landed record (Dec 31, 2026)

Work id: `gln-classa-sorry-attack-20261231`. This record lands the triage
produced by the first (report-less) run of this lane into the port's own
records. The triage itself was executed by that run and staged on the
recurrence share in `glnclassa-20261231/`; the recovery check
(`labs/wst-collatz-lab/docs/LANE-RECOVERY-CHECK-20261231.md`, sha
`8b785d15…`) verified its state as PARTIAL: triage complete, extraction
complete, both compile waves fully negative, nothing landed in the tree.
This record is the tree landing of the triage. The tranche attack that
builds on it is recorded separately in
`GLN-CLASSA-TRANCHE1-20261231.md`.

## Source

`corpus/ext-tools/gln-main/Challenge.lean` (the `gln` project, Apache-2.0,
read-only; never modified), sha256
`7192667d9446d5714487fb3907e57df3184e74b949f0810ab0477fc7f0b54e1d`,
1,927,468 bytes. The staged analysis copy on the share
(`glnclassa-20261231/Challenge.lean`) is sha-identical to the source.

## Confirmed totals

Challenge.lean has exactly **516 lines containing `sorry`**, confirming
the standing count. A declaration-level parse (namespaces and `new_file`
sections tracked) finds 5,163 declarations, of which **510 declarations
carry all 516 sorry lines** (six declarations carry two sorry lines each).
By kind, the sorry-bearing declarations are 413 theorems, 81 instances,
10 lemmas, 5 definitions and 1 abbreviation, spread over 171 of the
file's `new_file` sections.

## Classification

A sorry-bearing declaration is **Class A** when it is self-contained:
neither its statement nor its proof text references any other
sorry-bearing declaration. Because textual reference detection is
rule-sensitive, the count was run under three stated rules:

- **Aggressive short-name rule** (a reference counts when the last
  component of another sorry declaration's name appears as a token
  anywhere in the text, across namespaces — this over-matches):
  **176 declarations / 176 sorry lines** are Class A even under this
  rule; 169 of them are whole-proof sorries. This is the conservative
  core, self-contained under every rule tried.
- **Precise token rule** (a reference counts when the other
  declaration's full or as-declared name appears as a token, or its
  short name appears as a token within the same namespace):
  **Class A (A_full) = 447 declarations / 451 sorry lines**; Class B =
  63 declarations / 65 sorry lines. Of A_full, 308 declarations are
  whole-proof sorries (`:= sorry` or `:= by sorry`).
- **Statement-only variant of the precise rule** (proof-text references
  ignored): **A_stmt = 456 declarations / 461 sorry lines**, of which
  310 are whole-proof sorries. Separately, 458 sorry-bearing
  declarations are not referenced by any other sorry-bearing
  declaration (dependency-graph roots).

**The standing Class A count of 349 is not reproduced** by any of the
three rules (176, 447, or 456). The rule that produced 349 was not
preserved with the count. Class A stands at **447 declarations (451
sorry lines)** under the precise token rule, with the 176-declaration
conservative core recorded alongside. Tranche planning uses 447
(precise) or 176 (conservative), not 349.

A crosslab staging note carrying the same counts is at
`recursive-state/crosslab-evidence/wcas-crosslab-20261231-gln-classa-triage.md`.

## Cross-node discrepancy — reconciled

The triage script (aggressive rule) was run independently on prod3 and
on vm1, producing:

- `glnclassa-20261231/out-prod3/triage.json`, sha256
  `42a80c9acfec45663aabfc50926207f2e58024f317b2d205c186fbe9a5ecbdf1`
  (262,401 bytes)
- `glnclassa-20261231/out-vm1/triage.json`, sha256
  `bd93cd1d7e6d74137a0b3b2354ac02035164d63dd467178fbf87b7cf9047764d`
  (262,382 bytes — 19 bytes smaller)

The two files are **not byte-identical, and the difference is exactly
one line**: line 3, the `summary.source` field, which records each
node's own local mount path of the shared staging file
(`/mnt/store/.xavi-nfs/xavi-recurrence-vm1-prepare-v1/glnclassa-20261231/Challenge.lean`
on prod3 versus `/srv/xavi-recurrence-vm1-prepare/glnclassa-20261231/Challenge.lean`
on vm1). The 19-byte size difference is exactly the path-length
difference. Every other byte — the declaration inventory, the
classification, all counts, and the recorded `source_sha256`
(`7192667d…`, identical in both) — agrees. **Reconciliation: the
analytical content of the triage is cross-node identical and
authoritative; the prod3 copy is taken as the canonical reference copy
by convention only, and no analytical claim in this record depends on
the differing field.** The precise-rule recount (triage2) was run on
prod3 only: `out2-prod3/triage2.json` sha256
`9cc98b63a1bb549cbd6eb534b2bd91a7710fe21abf44a794159c2b7c239d52f4`,
summary `out2-prod3/triage2-summary.txt` sha256
`f7322dd62f718c6e92936d56ad681778703197fd3c214c5ace15b520575dcca9`.
The declaration parse it builds on is the cross-node-verified one
above.

## Negative compile evidence (predecessor waves, preserved)

Extraction produced 60 candidate test files (`tests/`, wave 1) and 48
(`tests3/`, wave 3), each replacing a whole-proof sorry with one of five
generic automation candidates (`by aesop`, `by simp`, `by simp_all`,
`by omega`, `by trivial`, `inferInstance`, `by constructor <;> aesop`,
by kind). **Both waves failed completely: zero closures.**

- Wave 1: `test-results.json` sha256
  `3eebf6be507b373f7f190cd7d96e341afe945ceefaa54b9527aeaec87c91d1fb` —
  53 recorded tests, 34 rc 1 + 19 rc 2, every one FAIL; sorryAx in 20.
- Wave 3: `test-results3.json` sha256
  `b802d3f3c68ca45b9e34503c345f79714a0e237e30871a4ad5975d4e82c63689` —
  48 tests, 42 rc 1 + 6 rc 124 (timeout), every one FAIL; sorryAx in
  27.

Per-test first errors and axiom lines are preserved in both results
files and in `testlogs/` + `testlogs3/` on the share. The failure
diagnosis and the corrected extraction shape are in the tranche record
`GLN-CLASSA-TRANCHE1-20261231.md`.
