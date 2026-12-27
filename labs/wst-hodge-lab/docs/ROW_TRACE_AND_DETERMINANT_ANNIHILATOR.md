# Compact row-local rank certificates and determinant annihilators

2026-12-27. Exact computational replay and unqualified Lean proof drafts;
not a new geometric proof or kernel qualification.

## Compact certificate

For either field F_p (p=2 or 3), start with the previously selected,
ordered 1752-by-1752 minor. At pivot j, record the normalized row P_j
once. For original row i, replay all pivots in the same order. At i=j
require a nonzero pivot v and literal equality v*r=P_j (every nonzero
element in these two fields is self-inverse). For i≠j apply
r←r−r_j P_j. Require the terminal row to be exactly e_i.
Check the initial bitplanes for validity.

The row checks are not independent mathematical assumptions about the
pivot data: at each step, the check of row j establishes that P_j is
the actual normalized pivot. Thus a simultaneous successful replay of
all rows identifies a sequence of reversible elementary operations.
The zero kernel follows from the identity endpoint. The ordered list
of row indices must be exactly 0,...,1751, preventing omission or
duplication. The semantic draft proves this by induction on the shared
trace with a family of intermediate rows. Circuit acceptance is not
substituted for the proof of this semantic implication.

The Python exporter independently replayed every row:
1752 mod 2 plus 1752 mod 3, all 3504 passed. Both initial and both
terminal packed digests match the earlier interpreter's witnesses.
The 110 chunks per prime (16 rows per chunk except the final 8) plus
shared pivot data, assemblies and determinant endpoints total 5,574,268
bytes of generated Lean source versus 154,394,512 bytes of the prior
whole-array blocks (about 27.7 times smaller). These are generated
inputs, not compiled proof objects. The two row-replay regression tests
include altered pivots, invalid bitplanes and singular input rejection.

Reproduction (from lab root; use separate output directories):

    mkdir -p /tmp/minors
    python src/rank_certificate_interpreter.py witnesses /tmp/rank.json /tmp/minors
    python src/export_row_trace_lean.py /tmp/minors/explicit_mod2.npy 2 /tmp/row2 --chunk 16
    python src/export_row_trace_lean.py /tmp/minors/explicit_mod3.npy 3 /tmp/row3 --chunk 16

Compile HodgePackedAtom and HodgePackedRowTrace first, then RowTraceData,
RowChunk*, RowTraceAssembly, and the determinant endpoint with
HodgePackedAtomSoundness and HodgePackedRowTraceSoundness. Each prime needs a
separate Lean search path. Record actual source/dependency hashes, toolchain,
exit codes and declaration audits. Literal definitions and kernel proofs,
not witness hashes, must bind the matrix to the theorem. The generated
matrix still needs identification with the evaluations of the actual cycles.

## Qualification diagnostics

A 90-second isolated Production-4 qualification of the existing
HodgeCertificateInterpreter.lean returned Lean rc=124 after 90.983 seconds,
not a pass. A separate experimental Init-only adaptation of the old array
checker returned rc=1 in 0.574 seconds: an unavailable Option.some_bind
lemma and kernel decide reduction stuck at Array.anyM.loop even on toy
matrices. The old source is unchanged; the new lightweight atom and
list-based row checker are separate drafts. A new remote qualification
was requested, but receipt readback timed out. At the time of the initial attempt no new module was counted; the subsequent receipts below supersede that status.

## A shorter arithmetic endpoint

Let H be the torsion-free integral Hodge lattice (the intersection of
the integral Betti lattice with the rational Hodge subspace), L the
subgroup spanned by actual cycle classes, and dim_Q H_Q=n=1752.
For either selected integer minor M, write B:Z^n→H for the corresponding
cycle combination map and e:H→Z^n for the selected integral evaluations,
so e∘B=M. Both maps extend rationally; a nonzero modular determinant
implies det M≠0 over Q. The adjugate makes e_Q surjective and equal
dimensions make it injective, hence e is injective.

For each h in H,

    e(B(adj(M)e(h))) = M adj(M)e(h) = det(M)e(h).

Injectivity yields det(M) h=B(adj(M)e(h)) in L. This needs neither
a basis of H nor a construction of H/pH and its reduction kernel.

The earlier certificate gives det(M2)≡1 mod 2 and det(M3)≡1 mod 3.
Let d2=1−2t2 and d3=1−3t3 denote those integer determinants.
They annihilate H/L. So do
1−(2t2)^10 and 1−(3t3)^9 by the geometric-series identity.
The Fourier argument gives 2^10 3^9 H⊆L.
Multiplying the first new annihilator by 3^9 and adding t2^10 times
2^10 3^9 proves 3^9 H⊆L. Adding t3^9 times 3^9 to the second
annihilator proves H⊆L. In fact any nonzero residue mod 3 is sufficient:
if the determinant is 2 mod 3, double that annihilator first.

The new draft HodgeDeterminantAnnihilator isolates this quotient-free
argument and the rational projection/adjugate lemmas. It requires
the same genuine cycle, dimension and evaluation comparisons as the
prior relative-classical argument; it does not establish them or remove
the need for the Chow cycle-class map. It is not a qualified Lean module.
The new row endpoint targets determinant nonvanishing, not its exact
residue; the scaling alternative above suffices for eventual integration.

## Handoff

First qualify the small list atom/checker with source-bound receipts.
Next qualify semantic soundness and one literal full-width row/chunk,
measure kernel time and memory, then schedule the 220 chunks independently.
Only after the assembly and determinant endpoints qualify, bind the
decoded minors to actual cycle evaluations and instantiate the arithmetic
lemma with the geometric Betti/Chow data. Global scheme gluing and actual
cycle correspondence remain separate open obligations.

## Qualified checker, real-width pilots and dependency correction

The delayed Lean 4.35.0 receipt returned successful exits for the separate Init-only atom and list checker. Both subsequent pilot modules also passed: four actual rows (0,7,8,1751) at full width 1752 through the first eight actual pivots of each prime, rc0 in 2.789s and 1.045s respectively. The qualified sources are now in lean/. Regenerate via `emit_pilot(matrix,prime,out)` from the exporter; both pilot hashes reproduce exactly. See the [receipt](../witnesses/lean-packed-list-qualification.json). These are partial traces, not full determinant proofs.

New HodgePackedAtomSoundness isolates pointwise field semantics from old Array replay. HodgePackedRowTraceSoundness imports only the atom semantics and lightweight list trace, proves the unit-row endpoint directly and does not import the obsolete replay checker. The general proof remains unqualified.

The exported matrix R has cycle rows and evaluation columns: the map e B is Rᵀ, not R. Since det Rᵀ=det R, both the earlier proof and the new `det_annihilates_cycle_rows` use the same determinant. For a mod-3 residue of 2, use 2 det R, with 2(2−3t)=1−3(2t−1). The new quotient endpoint applies this to the image of the cycle-class map and descends along the rational-equivalence subgroup. It does not define geometric Chow or Betti groups.

For the bounded kernel run after regenerating each prime directory:

```sh
python src/qualify_row_trace.py --lean /path/to/lean --generated /tmp/row2 --prime 2 --work /tmp/row2-qualified --jobs 2 --limit 1
# Omit --limit to run all chunks; supply --mathlib-project /existing/project for semantic and determinant endpoints.
```

Use a new work directory per invocation. The runner validates the published manifest, pins sources, writes per-module checkpoint receipts, and reports a full minor qualified only after all chunks, assembly and semantic determinant endpoint pass. A partial run is intentionally not a full successful exit. The prior 56-block alternative is retained.

## Range-sharded qualification and core modular soundness

The new [core soundness and sharding package](PACKED_CORE_SOUNDNESS.md) qualifies 17 more general declarations and provides explicit start/stop intervals and artifact-bound assembly. The old prefix-only limit was insufficient for fleet sharding. The full natural-residue trace theorem is a draft, as are the Mathlib determinant and geometric endpoints. Use the new range/shard commands instead of duplicating prefixes; explicit successful shards exit 0 without asserting a full minor.
