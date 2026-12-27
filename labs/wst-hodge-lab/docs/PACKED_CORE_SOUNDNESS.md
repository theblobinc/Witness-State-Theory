# General core Lean soundness and distributed replay

2026-12-27. This package proves the structural and arithmetic properties
of the actual packed list checker in Lean core, independently of
Mathlib, with the same immutable source of the previously qualified
toy and real-width prefix checks.

## Exact general proofs

* HodgePackedTraceStructure: concatenation of traces; actual own-pivot
  nonzero, range and normalization checks; other-row update; rowCheck
  result and validity extraction (6 declarations).
* HodgePackedBitLaws: valid packed rows encode residues in range; addition
  and multiplication by a field coefficient agree coordinatewise with
  natural arithmetic modulo p for p=2 or p=3; both preserve validity
  (5 declarations).
* HodgePackedModularDot: modular congruence respects addition and
  multiplication; bounded dot products are linear for actual packed
  operations; every nonzero pivot in F2 or F3 squares to 1, so
  multiplication by the pivot reflects zero (6 declarations).

All 17 declarations have successful source-bound Lean 4.35.0 receipts,
standard axioms only. None enumerates the full matrix or assumes
geometric cohomology.

The core trace soundness proof takes a family of rows a and b, a pivot
schedule pair s and the actual checked transition on every row.
The pivot row is exactly scale(v,a_j), v nonzero. Every other row
adds an arbitrary field multiple of that normalized pivot row.
The modular dot-product nullspace is preserved in both directions:
if all new rows annihilate x, the normalized pivot annihilates x;
pivot cancellation implies the old pivot annihilates x, so the
added multiples make no difference to the remaining rows. Conversely
if all old rows annihilate x the same calculation shows all new
rows annihilate x. Induction through the list of pivots preserves
the nullspace; the literal unit-row endpoint forces all coordinates
of x to be zero modulo p. This theorem is about natural representatives;
the separate Mathlib bridge to ZMod p and matrix determinant still
requires qualification. In particular nothing here identifies the
input with singular Betti cohomology.

## Distributed execution protocol

Each prime has 110 original chunk modules. Regenerate the published
manifest before running. A worker receives a half-open **chunk
ordinal** interval, not a matrix row interval. Example:

    python src/qualify_row_trace.py --lean /path/to/lean \
        --generated /tmp/row2 --prime 2 --work /tmp/shard2-00 \
        --start 0 --stop 28 --jobs 2
    python src/qualify_row_trace.py --lean /path/to/lean \
        --generated /tmp/row2 --prime 2 --work /tmp/shard2-01 \
        --start 28 --stop 55 --jobs 2

The remaining disjoint intervals [55,83) and [83,110) cover mod 2;
use the same four ranges for mod 3, with separate output directories.
An explicitly selected successful shard can return zero without claiming
a full minor. Each receipt binds the published manifest, exact Lean
executable and version, runner, exact source, audited declaration set,
compiled artifacts and their dependency artifact hashes.

Transfer each authorized worker's **complete work directory** (including
the .olean files) to an authorized assembly worker. Then use:

    python src/qualify_row_trace.py --lean /path/to/lean \
        --generated /tmp/row2 --prime 2 --work /tmp/assembled2 \
        --import-shard /tmp/shard2-00 --import-shard /tmp/shard2-01 \
        --import-shard /tmp/shard2-02 --import-shard /tmp/shard2-03 \
        --mathlib-project /existing/pinned/project

The assembler rejects missing/overlapping chunks, mismatched primes,
toolchain or manifests, modified sources/artifacts, unexpected axioms
and mismatched core dependency artifacts. It copies the source and
compiled artifacts into an isolated work directory and invokes Lean
on the literal assembly and semantic determinant endpoint. A JSON
receipt is not treated as a proof. Hashes establish integrity, not
authentication of an arbitrary receipt producer; use the authorized
fleet. Core .olean products must agree byte-for-byte across shards;
if not, diagnose build/toolchain differences before assembly. The
full-rank flag is reserved for successful determinant endpoint
compilation, not a complete set of computational or prefix witnesses.

The runner and receipt-assembly functions have adversarial Python
tests; full distributed Lean execution remains a separate gate.
