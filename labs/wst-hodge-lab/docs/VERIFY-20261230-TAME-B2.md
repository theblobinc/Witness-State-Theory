# Tame-block reconciliation batch B2 — P2 components 001–011 (Dec 30, 2026, Muse's lane)

Node: **HDG-RANK-154** (STATE.md tech tree). Receipt:
`results/claude-tame-recon-b2-20261230.json` (this note's companion; per-block
records, invocation ids, and node result hashes live there).

## What was run

Batch B2 works the next unreconciled tame blocks in the manifest's recorded
order: prime-2 components **001–011** (eleven blocks). It covers the batch B1
staged on paper in the Dec 28, 2026 inventory reconciliation (P2 002–009) plus
components 001, 010 and 011. The four pilot blocks (P2 000, P2 120, P3 000,
P3 001) were already kernel-qualified by the peer lane and are not recounted.

Method — independent exact recomputation with Muse's own stdlib code (not
the lab's generator scripts), from the ground matrices published in
`witnesses/tame-block-rank.json` (sha256
`204f5c7212ffa4183f3237ec3b82d0a8ebdd56cb5b7364b54c2aa349d0bf3574`; the tree
copy was verified byte-identical to the published copy before use, and
`tame-block-lean-manifest.json` sha256
`ab6d502032644f0c3c083bedd5ea4b0886106ed91fe2b317065bb695de9d4544` likewise).
Per block:

1. GF(2) rank and determinant of the ground matrix by exact Gaussian
   elimination — must equal the recorded ground dimension and determinant.
2. Restriction-of-scalars structure: every 2×2 block of the ground matrix
   equals `[[a,b],[b,a+b]]`, the F2-embedding of `a + b·ω ∈ F4`,
   `F4 = F2[ω]/(ω²+ω+1)`.
3. F4 rank and determinant by exact F4 elimination — rank must equal the
   recorded component rank; the F2 determinant must equal the F4 determinant's
   norm (1 for every nonzero F4 element).
4. The manifest's row permutation is a genuine permutation and makes
   no-pivot elimination succeed (all pivots nonzero) — the property the
   generated Lean certificates rely on.
5. The two published records agree per block: manifest `ground_sha256` ==
   rank-file `ground_matrix_sha256`.

The computation ran identically on **prod3** and **vm1** (carrier pattern via
host_command; the fleet dispatcher's python pods cannot mount the lab tree,
so the batch data travelled inside the payload). Verdicts were identical on
both nodes for all eleven blocks. Invocation ids: prod3
`6cec7f088ec86bd46151f2dfe14a0f64`, vm1 `17173c9490805d1ec739410e91a7bda6`
(persisted before dispatch). Node result files on the recurrence share:
`tame-recon-b2-prod3.json` sha256
`15f3169eb92eee81de56654c44c1aef6b1646f3d0e1aa8a8e8518678cbf6d258`,
`tame-recon-b2-vm1.json` sha256
`69811b6ced5f7860e72f014874773e9a320019a8cb0ed8add91aec1a0928fc7f`.

## Verdicts

| Block | F4 rank | F2 ground dim | det over F2 | det over F4 | Verdict |
|---|---|---|---|---|---|
| P2 001 | 2 | 4 | 1 | 1 | RECONCILED |
| P2 002 | 2 | 4 | 1 | 1 | RECONCILED |
| P2 003 | 3 | 6 | 1 | 1+ω | RECONCILED |
| P2 004 | 2 | 4 | 1 | 1 | RECONCILED |
| P2 005 | 2 | 4 | 1 | 1+ω | RECONCILED |
| P2 006 | 3 | 6 | 1 | 1 | RECONCILED |
| P2 007 | 2 | 4 | 1 | 1+ω | RECONCILED |
| P2 008 | 3 | 6 | 1 | 1 | RECONCILED |
| P2 009 | 3 | 6 | 1 | 1 | RECONCILED |
| P2 010 | 6 | 12 | 1 | ω | RECONCILED |
| P2 011 | 2 | 4 | 1 | 1 | RECONCILED |

All five checks passed for every block on both nodes. No FAILED or BLOCKED
blocks in this batch.

## Counts after this batch

- Kernel-qualified (Lean compile + standard-only axiom audit): **4/154 —
  unchanged** (P2 000, P2 120, P3 000, P3 001). This batch does not move that
  counter; exact recomputation is a different tier from kernel qualification.
- Exact-reconciled (this method): **11/154**.
- Reconciled at either tier: **15/154**.
- Remaining: 139 blocks. Next batch in recorded order: P2 components
  012–021. HDG-RANK-154 stays Unresolved / Extendible in batches; the node's
  Lean kernel-qualification probe (fleet lean on VM1, per generated source)
  remains the route for converting exact-reconciled blocks to
  kernel-qualified ones.
