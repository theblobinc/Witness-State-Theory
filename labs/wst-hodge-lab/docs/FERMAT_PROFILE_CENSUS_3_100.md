# Exact Fermat fourfold profile census: degrees 3–100

2026-12-28. A finite arithmetic extension of the classical rational
proof route in [FERMAT_STABLE_TRANSFER_AND_COLLABORATOR_REVIEW.md](FERMAT_STABLE_TRANSFER_AND_COLLABORATOR_REVIEW.md).
No priority claim, no new geometric comparison theorem, no integral
saturation, and no Lean qualification. In particular, the degree-70
residual below is **not** a counterexample to the Hodge conjecture:
it is a gap in this particular sufficient-certificate search.

## Exact meet-in-the-middle enumeration

For degree m, let U be the units modulo m. A primitive rational
middle Hodge character is a six-word a with each residue in 1..m-1
and sum of least positive residues of u*a equal to 3m for every u in U.
Sort the word. Each sorted word has a unique split into its first three
entries L and last three entries R. Write P(T) for the vector whose
u-coordinate is the sum of the least positive residues of u*T.

Then a is Hodge if and only if P(L)+P(R) is the constant vector 3m.
For each u, the test at m-u follows from the test at u because all six
residues are nonzero. Thus retain exactly the units 2u<m, including 1.
Enumerate all nondecreasing triples, hash them by P(T), and join groups
with complementary profiles, retaining precisely L[-1]<=R[0].
This enumerates each sorted word once, without omission or heuristic
pruning. Its labelled multiplicity is 6! divided by the product of
the factorials of its residue multiplicities. Every output is also
checked against the full unit set. Generating the profile table costs
O(m^3 phi(m)) arithmetic operations, rather than generating O(m^5)
partial words. Joining groups adds output and collision costs.

The original classification and stable rescue routines are unchanged.
For each unresolved orbit, explicitly expand the set of sorted Galois
conjugates and sum their labelled multiplicities; this must agree with
the census's accumulated orbit count. The existing independent literal
validator checks all saved transfer identities, grades, terminal
certificates and lifts. Its scope is arithmetic, not Lean geometry.

## Results

| Range | Degrees | Labelled rational Hodge characters (sum across varieties) | Outside original direct tests | Residual after stable rescue |
|---|---:|---:|---:|---:|
| 3–60 | 58 | 81,971,729 | 568,800 | 0 |
| 61–80 | 20 | 130,995,400 | 1,180,800 | 17,280 |
| 81–100 | 20 | 273,612,800 | 995,040 | 0 |
| 3–100 | 98 | 486,579,929 | 2,744,640 | 17,280 |

97 of 98 tested degrees have complete coverage by the stated sufficient
classical criteria, including 39 of the 40 newly tested degrees.
These sums count labelled character directions on distinct Fermat
varieties, not a cohomology dimension of a single variety.
In the 3–100 sweep, there are 269 rescued orbit records, 266 verified
stable edges, 766,353 sorted Hodge multisets and one residual orbit.
The newly tested range contributes 201 rescued orbit records and
200 verified stable edges.

The previous committed 3–60 certificate matches every degree record
exactly, including the orbit representatives and literal rescue
witnesses (ignoring only the newly added multiset-count field).
Independent direct five-entry enumeration matches the complete sets
of sorted multisets at 16 control degrees:
3,4,5,6,8,12,15,20,24,33,35,61,66,70,72,78.
A second full execution reproduced all batch-combined degree records.

## Exact degree-70 frontier

Representative: (1,20,24,42,61,62). The 24 units modulo 70 give
24 different sorted conjugates, each with six distinct residues,
giving 24*720 = 17,280 labelled characters.
The direct census has 10,948 Hodge multisets and 6,801,681 labelled
Hodge characters at degree 70. The original three direct constructions
leave 51,840 labelled characters in six orbits. Five orbits (34,560
labelled directions) are rescued by the existing method; only the
representative above remains. Other degrees in the range may rely
on stable chains or coordinate-power descent.

An additional bounded candidate probe at levels 70, 140 and 210
checks lifted two-pair chains (depth 6, node cap 10,000), and exchanges
of three or four original residues with equal full-unit profile.
For these exchanges it tests whether the target replacement has an
existing six-word certificate, then screens the matching auxiliary
word for the stated terminal patterns (or for eight-words, two
surface factors, a complementary pair and known fourfold, or
a surface/fourfold split). These are exploratory candidate screens,
not newly accepted geometry. There are no hits:

| Level | Eligible triple exchanges | Eligible quadruple exchanges |
|---:|---:|---:|
| 70 | 20 | 681 |
| 140 | 20 | 1,329 |
| 210 | 24 | 2,157 |

Counts include indexed choices and are not distinct orbit counts.
The negative probe is bounded; it does not exclude arbitrary levels,
alternative geometric constructions, auxiliary words or transfer methods.
The next frontier is an explicit algebraic-cycle construction (or
a new verified geometric reduction) for this orbit, not more repeats
of the identical sufficient tests.

## Replay

From labs/wst-hodge-lab in a checkout containing the previous stable
transfer source:

    python3 src/fermat_profile_census.py --start 3 --end 100 \
      --direct-check 3 4 5 6 8 12 15 20 24 33 35 61 66 70 72 78 \
      --compare-prior witnesses/fermat-stable-rescue-3-60.json
    python3 src/verify_fermat_stable_rescue.py witnesses/fermat-profile-census-3-100.json
    python3 src/fermat_frontier_probe.py --max-lift 3

Receipts (SHA-256, exact bytes):
- witnesses/fermat-profile-census-3-100.json:
  0ddedfd5dd46576d16797b3ba8867bb89d57011c05f047b4772f02dc2b3d6688
- witnesses/fermat-frontier-probe-70.json:
  0cfa091ed99aba161c3a2f920137f5d9f4649f84241e68903ebc70c37cde0e26
- previous committed witnesses/fermat-stable-rescue-3-60.json:
  bb7dcd73bf80dc62a64e7a99aacafe29f30f35232a205f480bd14371fdb44974

This work is independent of the concurrent sextic formal geometry
and corpus maintenance lanes. No shared host checkout or STATE.md was
edited; the calculations ran in an isolated workspace. Accepting the
published geometric inputs and the prior soundness derivation is
necessary for interpreting coverage as rational algebraicity.
