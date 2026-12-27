# A smaller independent bad-prime spanning certificate

2026-12-27. This develops the optional tame-component route proposed in
GEOMETRIC_COMPARISON_REVIEW_20261227.md. It is an independent rank calculation
on the same signed explicit-cycle data, not a new proof of the geometric
comparison. The full original certificate work continues.

## 1. Tame and wild separation

Let p be 2 or 3, q=6/p. Write each element of G=(Z/6)^5 uniquely as
g=q w+p t with w∈(Z/p)^5 and t∈(Z/q)^5. Extend the 5^5 affine
evaluations by the coordinate norm relations to all 6^5 labels. This
uses the integral presentation already identified classically; its
actual Lean singular-chain identification remains open.

Over k=F4 if p=2 (omega a primitive cube root), and k=F3 if p=3
(omega=-1), define

    v_a(w) = sum_t omega^(-a·t) v(qw+pt).

The full tame projection P_a v has coordinates on all G determined
by v_a(w): shifting t by u multiplies the projected function by
omega^(a·u). The sum is unnormalized; q^5 is invertible in k.
Orthogonality of finite character sums gives complementary idempotents
after division by q^5. In particular distinct tame components are
linearly independent. Because the span of all actual cycle translates
is stable under the diagonal action, each projection is in that
span over k. Thus, for each a, a nonzero d_a-square minor in the
projected rows gives at least d_a independent directions in that
component. Summing the dimensions gives a lower bound for the
primitive evaluation span.

For p=2 the Frobenius map sends component a to 2a modulo 3.
The full conjugate projected arrays are checked, so a nontrivial
orbit of size two contributes twice the representative F4-rank
to the dimension of the F2-space (scalar extension preserves rank).
The trivial component already takes values in F2. For p=3 every
component is over F3. This lower bound does not assume that the
selected rows themselves are stable: it uses all translates,
which remain genuine algebraic cycles.

## 2. Independent exact ranks

Reconstruct the actual equation matrix from explicit_spanning_replay,
check the published reduced signed source hash, then compute the
partial DFT on the tame axes directly with integer F3 arithmetic
or F4 binary coefficient table. No previous rank minor or pivot list
is used. For each component the independent rectangular elimination
selects a square minor, and a second prime-field rank algorithm
checks it.

For F4 minors, multiplication by each field entry is represented
on the two-coordinate F2 basis (1,omega). The resulting binary
matrix is nonsingular iff the original F4 matrix is nonsingular.
This is a field-linear restriction-of-scalars argument, not a
change to the signed source lattice.

| Prime | Components (representatives) | Weighted rank | Largest prime-field minor | Literal minor entries |
|---:|---:|---:|---:|---:|
| 2 | 122 | 1751 | 40 | 36341 |
| 3 | 32 | 1751 | 141 | 113221 |

Every component reaches its independently enumerated character
count. The full primitive rank is therefore at least 1751 over
both bad primes, conditional on the comparison with actual
integral periods. The existing hyperplane-square row is zero on
the affine generators and has value 1 on the reference plane,
so the total rank is at least 1752. By the classical Hodge
dimension this is equality. The saturated integral Hodge lattice
embeds in the integral Betti lattice; full evaluation rank modulo
each bad prime plus the already constructed 2/3-primary annihilator
gives saturation via the qualified conditional closure theorem.
This argument allows all algebraic translates, not just the
selected original rows.

The total prime-field minor entries are 149562, compared with
6139008 in the two previous literal full-width minors (about 41
times fewer). This comparison counts only the minor entries;
it does not count the additional cost of verifying the tame DFT,
source reconstruction, or mathematical projection bridge.

## 3. Kernel path and limits

154 small literal Lean block modules are deterministically generated.
For each, a row permutation makes all standard pivots nonzero;
the manifest records the original and permuted matrix hashes and
the row permutation. The exact row-local certificate uses existing
qualified HodgePackedRowTrace and kernel decide (no native_decide).
The original block checks remain distinct from these projected
blocks. Pilot compilation on Production-4 succeeded for P2 blocks
000 and 120 and P3 blocks 000 and 001, with source and dependency
artifact hashes and two standard-only audits per block. No other
block is counted. These prove the literal row-check statements;
the generic determinant bridge is available but not yet instantiated
for all blocks. In particular the DFT input binding, direct-sum
rank argument and extension-field expansion must be formalized
and linked to actual cycle rows before the alternative can replace
the full signed minor gate. No claim of proof of the general Hodge
conjecture or unconditional geometric sextic theorem.

## Reproduction and fleet execution

    python src/tame_block_rank.py witnesses /tmp/tame-block-rank.json
    python src/export_tame_block_lean.py /tmp/tame-block-rank.json /tmp/tame-blocks
    PYTHONPATH=src python -m unittest discover -s tests -p test_tame_block_rank.py
    python src/qualify_tame_blocks.py --lean /path/to/lean --lab . --generated /tmp/tame-blocks --work /tmp/qualify-p2-2-10 --prime 2 --start 2 --stop 10 --jobs 2

The range runner compiles the core from source, verifies the published
manifest, checks per-source SHA and records each exact artifact and
audit. Ranges are half-open, and the four already-qualified pilot
blocks must be deduplicated. The large generated sources are reproducible
and not included; the compact literal witness and module manifest
are published. Separate pilot receipts record the four source-bound
kernel passes.


## 2026-12-27 — full independent signed source and kernel-qualified five-axis DFT

- Complementing the parallel factorized source replay, a separate direct six-variable determinant reconstruction, signed descriptor action, independent linear-plane topology and reference-plane column produce **all 17,830,368 primitive evaluations** (2,293 × 7,776). Seven distinct explicit cone determinants (54,432 seed entries) and 45 signed cone orbit rows (349,920 entries) use no saved D or division by three. The previous engine is loaded only afterward: all 7,167,918 raw signed entries and all full norm-extended primitive entries match literally. All 14,858,640 norm sums vanish. Reduced signed matrix SHA and both signed minor hashes match; 1,321,008 nonlinear selected entries at p=2 and 1,597,824 at p=3. This is an arithmetic replay conditional on classical geometric comparison, not actual formal Betti/Chow.
- Direct CRT sums on full signed profiles, independent of both axis DFT and parallel factorized computation, compare **154/154 projected blocks and 149,562/149,562 ground literals** entrywise. Three targeted regression tests pass, plus the full replay and inventory test.
- Production-4 Lean 4.35.0 qualified **HodgeTameLocalDFT**, **HodgeTameTensorDFT** and **HodgeTameProjectionPilot**: local cyclic inverse and translation, orthogonality/Frobenius, full five-axis inversion, and nine field entries computed by the Lean transform from 1,343 literal signed integers. The input pilot's initial client timeout is reconciled by terminal rc0, 35.415 seconds and source/olean readback. Local/tensor/pilot 12+20+9 = 41 audited declarations, one axiom-free and 40 standard-only. **48 shared modules / 310 declarations (33 axiom-free, 277 standard-only; zero unexpected)**; full source-bound inventory regeneration/test pass.
- Pilot covers complete p2 block-zero 1×1 and block-one 2×2 F4 projected matrices plus four p3 block-zero entries. This is not 9 additional rank blocks. Prior projected rank **4/154**, original distinct 39/220, combined 32/220, exact-input 25/220 (700,800 signed entries) remain last verified. Full projected source binding, scalar-field/direct-sum/determinant bridge, actual Pham/residue comparison, UCT, global geometry, fundamental classes and Chow surjectivity remain open. General conjecture open.

[Full signed replay and DFT proof](INDEPENDENT_PRIMITIVE_AND_TAME_BINDING.md).


## Qualified direct-sum endpoint follow-up

See [TAME_GROUND_DIRECT_SUM.md](TAME_GROUND_DIRECT_SUM.md) for the exact ground-field trace-dual convention, full cross-block zero replay, qualified conditional packed direct-sum endpoint and source sharding. Concrete all-block assembly and genuine geometric binding remain open; 4/154 rank blocks are last verified.
