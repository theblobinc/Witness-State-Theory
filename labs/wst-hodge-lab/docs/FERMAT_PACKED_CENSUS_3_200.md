# Packed Fermat profile census to 200; odd range and prime-square audit

2026-12-28. Extends the previous exact census in
[FERMAT_PROFILE_CENSUS_3_100.md](FERMAT_PROFILE_CENSUS_3_100.md).
Finite classical rational proof-route coverage, conditional on the
same previously cited geometric inputs; no integral or Lean
qualification, no general-Hodge or priority claim.

## Exact streaming packed profile

For the first sorted triple L and last sorted triple R of a Hodge
six-word, put D=(m-R[2],m-R[1],m-R[0]). Then L and D have equal
unit residue-sum profiles and ordinary sum s<=floor(3m/2).
Conversely any ordered pair of sorted triples L,D with equal
profiles and L[2]+D[2]<=m produces exactly one Hodge six-word
by reflecting D. These assignments are inverse.

Encode the residue profile of an entry as an integer with one
base-2^b digit for each unit representative 2u<m, where
b=bit_length(3m). Three entries sum without carry. Hence profile
equality is exactly integer equality, not a probabilistic hash.
For each ordinary triple sum, enumerate its triples, group by the
integer key, and join within the group subject to the order constraint.
Only one ordinary-sum bucket is resident at once. The packed census
also records every indecomposable orbit, including whether its
residue gcd with m is 1. The classification of a sorted six-word
as no-VP/no-ZST is independent of whether it admits a later
stable or surface-splitting rescue.

The first-entry-only ZST condition equals the all-triples condition
on sorted words of ordinary sum 3m: if a zero-sum triple does not
contain the first position then its complementary triple does.
This explains the absence of hidden-ZST divergence in this census,
without inferring additional geometry.

## Sweep results

| Range | Degrees | Labelled Hodge directions (sum over varieties) | Residual |
|---|---:|---:|---:|
| 3–100 | 98 | 486,579,929 | 17,280 |
| odd 101–199 | 50 | 2,755,451,860 | 0 |
| even 102–200 | 50 | 3,471,720,420 | 135,360 |
| 3–200 | 198 | 6,713,752,209 | 152,640 |

193 of 198 degrees are fully covered by the sufficient classical
criteria. All 73 requested odd degrees 55–199 are covered:
2,920,762,980 labelled directions, zero residual. This is an
independent finite computation, not a textual verification of the
collaborator's cited preprint or its priority. All requested degrees
54–100 were already covered except 70; the new census exactly
reproduces every previous degree record and witness.

| Requested prime square | Sorted Hodge multisets | Hodge directions | Indec orbits |
|---|---:|---:|---:|
| 121 | 37,820 | 25,276,800 | 0 |
| 169 | 102,340 | 69,861,120 | 0 |
| 289 | 508,080 | 354,597,120 | 0 |

All three admit the complementary-pair construction. The separate
[prime-power classification](FERMAT_PRIME_POWER_CHARACTER_CLASSIFICATION.md)
establishes the arithmetic pattern for all powers of primes p>=7
and classifies the 5-power exception.

## Explicit unresolved frontier

| Degree | Galois-permutation representative | Labelled directions | Effective degree |
|---:|---|---:|---:|
| 70 | 1,20,24,42,61,62 | 17,280 | 70 |
| 110 | 1,24,62,71,81,91 | 28,800 | 110 |
| 110 | 1,31,55,71,81,91 | 5,760 | 110 |
| 114 | 1,7,78,79,86,91 | 25,920 | 114 |
| 114 | 1,13,43,72,103,110 | 25,920 | 114 |
| 114 | 1,13,43,80,102,103 | 25,920 | 114 |
| 140 | 2,40,48,84,122,124 | 17,280 | 70 |
| 168 | 1,25,79,121,127,151 | 5,760 | 168 |

There are seven gcd-primitive orbit records and one scaling of the
70 orbit. The extended chain probe tries every positive integer
lift with level <=600, depth 8, and node cap 10,000; all eight
remain unresolved under those bounds. This is not a general
exclusion of stable transfer, alternative auxiliary dimensions, or
other geometry. These are gaps in the search, not counterexamples.

## Independent collaborator package review

The uploaded Python engine already includes a nested two-pair
implementation, using keyword `twopair_depth`. The separate
uploaded tests instead call `nested_depth` and
`nested_twopair_depth`, so the original test invocation fails
with two TypeErrors before performing any mathematics. In an
isolated copy only, rename the two keyword arguments to
`twopair_depth`. The embedded exhaustive audit at degrees 3–22
passes, and both adapted regression tests pass (63.5 seconds):
the exact degree-50 nested identity reproduces and its full
17-orbit atlas has no OPEN entries. No original uploaded code
was overwritten or imported into the public source tree.

An independent direct atlas enumeration agrees with the packed
sets and canonical indec representatives at degrees 22,32,50,54,66,70:
respectively 30/3, 80/13, 308/17, 1000/74, 1458/91, 658/33
(multisets/orbits). The uploaded degree-32 Lean fragment's 13
literal table entries were parsed, all 12 cancel1 and one cancel2
validated, and the supplied Python mirror of checkAllIndec6
returned true with no uncovered entries. Eleven of the 13
entries are gcd-primitive; two are imprimitive residue words.
This is not a Lean build: neither the fragment nor the geometry
bridge was kernel-verified here. Do not merge the fragment into
an unrelated Lean snapshot or apply the already-patched update
blindly. The prior degree-50 result is independently reproduced,
not counted as new proof progress.

## Reproduction

From the Hodge lab root, run:

    python3 src/fermat_packed_profile_census.py --degrees 3-100 --workers 4 \
      --compare-prior witnesses/fermat-profile-census-3-100.json \
      --json-out /tmp/packed-profile-3-100.json
    python3 src/fermat_packed_profile_census.py --degrees 101-199 --odd-only \
      --workers 6 --json-out /tmp/packed-profile-odd-101-199.json
    python3 src/fermat_packed_profile_census.py --degrees "$(seq -s, 102 2 200)" \
      --workers 6 --json-out /tmp/packed-profile-even-102-200.json
    python3 src/fermat_packed_profile_census.py --degrees 121,169,289 \
      --workers 2 --json-out /tmp/packed-profile-prime-squares.json

The complete receipts are under witnesses/; two large JSON
receipts are gzip-compressed and base64 text enveloped in ordered
parts to keep them portable through the repository connector.
For exact reconstruction:

    cat witnesses/packed-profile-3-100.json.gz.b64.part1 | base64 -d | gzip -d > /tmp/packed-profile-3-100.json
    cat witnesses/packed-profile-even-102-200.json.gz.b64.part1 witnesses/packed-profile-even-102-200.json.gz.b64.part2 | base64 -d | gzip -d > /tmp/packed-profile-even-102-200.json

The manifest lists each original receipt SHA-256 and verification
counts. The existing literal verifier checks 269+21+727 rescued
orbit records and 266+4+737 stable edges over degrees 3–200.
The prime-power counts checker verifies 51 applicable distinct
degree rows (including the requested squares), and the lifted
probe reproduces the eight explicit residual records.

    python3 src/verify_fermat_prime_power_counts.py /tmp/packed-profile-3-100.json \
      /tmp/packed-profile-even-102-200.json witnesses/packed-profile-odd-101-199.json \
      witnesses/packed-profile-prime-squares.json
    python3 src/fermat_lifted_frontier_probe.py /tmp/packed-profile-3-100.json \
      /tmp/packed-profile-even-102-200.json

All calculations ran in isolated workspace, without modifying
the shared cluster checkout or concurrent formal geometry lanes.
