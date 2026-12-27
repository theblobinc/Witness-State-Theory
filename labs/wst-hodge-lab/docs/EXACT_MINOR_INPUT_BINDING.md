# Exact signed input binding for the sextic rank certificates

## Scope

The qualified general integer remainder checker and row-trace kernel theorem
currently refer to integer and modular rows supplied as parameters. Here we
supply exact signed **literal** entries for both selected 1752-square minors,
without modifying their published row trace manifests. The source matrix is
the 2293-by-2606 integral Pham-basis evaluation matrix with SHA-256
`1c49a20c52831fdaf259265ff8248eeea8bbf90d1572667e358783c21352f995`.
The integer data are from the existing classical residue/Pham comparison;
neither a source hash nor a checked congruence is a proof of the Betti comparison.

For each selected minor choose a common integer offset `o`, and encode its
row using bitplanes `b_k`. The exact entry at column `j` is
`o + sum_k 2^k * bit(b_k,j)`. All entries were independently decoded in Python
and matched the original signed values. The modular bitplane digest of each
selected minor also matched its existing published row trace manifest.

| Prime | Entries | Integer range | Offset | Bitplanes |
|---:|---:|---:|---:|---:|
| 2 | 3,069,504 | -4 to 21 | -4 | 5 |
| 3 | 3,069,504 | -25 to 21 | -25 | 6 |

The new generated modules (110 chunks plus one assembly per prime) total
9,201,747 bytes, kept outside Git. The small published
`witnesses/exact-minor-binding-manifest.json` records every source hash and
the unchanged rank-chunk provenance. All six Python regression tests passed.

## Reproduction

In the lab directory, use the existing deterministic cycle descriptors and
published witnesses to rebuild the signed matrix where it is not available:

```sh
python src/export_exact_minor_binding.py --regenerate-witnesses witnesses \
  /tmp/explicit-signed-evaluations.npy witnesses/pham-integral-basis.json \
  witnesses/packed-row-trace-manifest.json 2 /tmp/exact-binding-2
python src/export_exact_minor_binding.py \
  /tmp/explicit-signed-evaluations.npy witnesses/pham-integral-basis.json \
  witnesses/packed-row-trace-manifest.json 3 /tmp/exact-binding-3
python -m unittest discover -s tests -p test_exact_minor_binding.py
```

The reconstruction command uses the existing `explicit_spanning_replay`
and `pham_integral_basis` implementations, checks the full existing witness,
and refuses to overwrite an existing matrix. The generator itself was run
against the previously reconstructed exact matrix; the new combined CLI
regeneration path has not been replayed in this batch.

## Lean proof boundary

The qualified `HodgePackedExactRows` defines an exact signed matrix and proves
that a checked list of bound rows implies entrywise congruence with
`familyFromRows`. Chunk theorem `packed_eq` compares the literal packed rows
directly to the existing `RowChunkNNNN.rows`. Chunk theorem `checked` uses
the integer remainder checker. The assembly combines the chunk equalities
and all-row checks; its `entries` theorem is intended to instantiate the
input equality in the determinant endpoint, after the ZMod cast lemma.

The generic module now qualifies (four standard-only declarations), and the first modulo-3 concrete chunk qualifies (two standard-only declarations, 28,032 entries). The remaining concrete checks and assembly are unqualified. The rank chunks already qualified are unchanged. The actual
geometric identification of the integer rows is still outstanding.


## Distributed qualification

Run the new bounded runner using already-qualified rank shard directories:

```sh
python src/qualify_exact_minor_binding.py --lean /path/to/lean \
  --rank-generated /tmp/row3 --exact-generated /tmp/exact-binding-3 \
  --prime 3 --rank-shard /path/to/rank-shard --start 5 --stop 9 \
  --work /tmp/new-exact-shard --jobs 4 --timeout 300
```

Use multiple `--rank-shard` arguments for disjoint rank receipts. For final
assembly, additionally provide every completed `--exact-shard` directory and
omit the start/stop bounds. The runner copies actual verified artifacts and
compiles the assemblies, rather than treating JSON or hashes as proof. It
rejects duplicates, stale toolchains, inconsistent dependencies, tampered
sources/artifacts and nonstandard axioms. Ten synthetic integrity tests pass;
fleet integration of the standard runner remains to be exercised.


## Combined-prime import contract

The isolated prime families originally share `RowTraceData`, `RowChunkNNNN`, `RowTraceAssembly`, `ExactChunkNNNN` and `ExactMinorAssembly` names. Preserve modulo 3 unchanged, and run `src/namespace_minor_certificates.py` on the published generated rank/exact directories for modulo 2. The new `witnesses/prime2-namespace-map.json` records original and transformed source hashes for every module. Numeric literals and checks are unchanged, round-trip token renaming is exact, and old isolated proofs remain valid. Renamed artifacts need fresh compilation; the older rank and exact shard runners do not yet import the namespace map. `lean/drafts/HodgeSexticLiteralAssembly.lean` is the intended simultaneous arithmetic endpoint, conditional on geometric evaluations and annihilator. Its concrete imports have not been qualified.

The second isolated signed pilot, modulo 2 ordinal 7, passed (120.404 s, two standard-only declarations), bringing the isolated exact input count to 2/220.


The paired namespaced runner now exists: `src/qualify_namespaced_minor.py --lean /path/to/lean --generated /tmp/namespaced-p2 --work /tmp/new-p2-shard --start 0 --stop 4 --jobs 4`. Its input is the complete transformed-source directory with `namespace-map.json`. It compiles each renamed rank and exact pair, checkpoints each result, and supports reassembly using repeated `--import-shard` arguments, with exact source/artifact/dependency provenance checks. Seven synthetic tests and actual full source-map validation pass. The first renamed rank pilot passed; the renamed paired exact pilot remains pending at this snapshot. Do not reuse old p2 rank artifacts under new names.


Terminal follow-up: the modulo-2 renamed pilot (ordinal 7) and modulo-3 standard shard [6,9) passed. The combined namespace now has five concrete signed chunks (140,160 entries) with separate receipts. The standard mod3 runner was exercised successfully in the fleet; standard paired modulo-2 runner integration is still pending.


### Paired namespaced modulo-2 shard terminal follow-up

- VM1 paired runner [8,11) terminal `qualified_shard=true`; `qualified_full_input=false` as expected for a proper subset. Rank and exact chunks for ordinals 8,9,10 (row starts 128,144,160) each compile rc0. Source/olean hashes matched terminal receipt and canonical namespace-map hashes; all six have only standard axioms. Readback `c817094a715b4fecb10b48e588d236d4`, receipt hash `9cba73122fdde1f1fcd385e18b9d344b149915d55f5cc25e32ed1f19a31901f1`; compact binding receipt `witnesses/p2-namespaced-paired-8-11.json`.
- Updated combined-namespace rank **15/220**, distinct isolated rank remains **22/220** (these p2 ordinal ranks were previously qualified in legacy namespace); exact input **8/220**, all compatible, **224,256 signed entries**. Three newly matched pairs. No new general-module declarations counted; inventory remains 31/208. This is the first terminal standard paired shard; full endpoint still outstanding. The synchronous transport timed out but subsequent durable receipt readback proves success; do not rerun this range.
