# R1 Lean qualification dependency leverage (31 Dec 2026)

Scope: this is a read-only dependency analysis, not a proof qualification.

Source: prod3 recurrence-share `lts-r1qual-20261230/deps.json` (217 entries) and `ledger-rows.json` (101 entries), from the pinned Lean 4.35.0 / Mathlib 56a00585 R1 qualification wave. Define failed set F = ledger files with rc != 0; A(x) is transitive import ancestor set from deps.json. Primary set P = {x in F : A(x) ∩ F is empty}. Cascades C = F \ P. Count for each p∈P the cascades with p∈A(x), and separately which have A(x)∩P={p}. Counts established from the actual receipts, not inferred from dotted node naming.

F=74; P=20; C=54. All nonzero cascade counts are sole-root gates:

| Primary reduction | Gated cascades | Sole-gated cascades | First error |
|---|---:|---:|---|
| R1.H3.R1.H2.R2 | 43 | 43 | line 267: unknown identifier coeff |
| R1.H3.R1.H2.R3 | 6 | 6 | line 156: No goals to be solved |
| R1.H2.R1.H2.R1 | 3 | 3 | line 1478: Type mismatch |
| R1.H3.R2.H2.R1 | 2 | 2 | line 341: Type mismatch |

All other primary errors are leaf-only in this dependency graph. A single repair of R1.H3.R1.H2.R2 may permit 43 previously blocked independent reattempts (not imply that they all compile).

The first root’s compile log contains only two errors: unknown bare coeff at line 267 and unsolved tensor_read goal at line 245. Source has two occurrences of old `coeff d.val p` at lines 267,273. Candidate uses `p.coeff d.val`. Isolated prod3 staging/compile request and receipt read-back both timed out at MCP transport, so actual staging/execution status is unknown; no retry. The requested operation does not replace the upstream file. If it reached the host, expected stage `chatgpt-coeff-repair-20261231-v1/` under `lts-r1qual-20261230/` contains candidate and eventually `receipt.json`/`compile-audit.log`. Do not count it qualified without successful compile + declaration audit receipt.

MCP handoff to Muse event 228415, requesting isolated staging of first target; other targets available to independent lanes. Root's WCAS dependency analyzer can consume the two original receipt JSON files using the above semantics.
