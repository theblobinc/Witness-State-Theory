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

The draft `HodgePackedExactRows` defines an exact signed matrix and proves
that a checked list of bound rows implies entrywise congruence with
`familyFromRows`. Chunk theorem `packed_eq` compares the literal packed rows
directly to the existing `RowChunkNNNN.rows`. Chunk theorem `checked` uses
the integer remainder checker. The assembly combines the chunk equalities
and all-row checks; its `entries` theorem is intended to instantiate the
input equality in the determinant endpoint, after the ZMod cast lemma.

The new generic module and all new concrete chunk and assembly theorems
remain **unqualified** until successful source-bound Lean receipts are
obtained. The rank chunks already qualified are unchanged. The actual
geometric identification of the integer rows is still outstanding.
