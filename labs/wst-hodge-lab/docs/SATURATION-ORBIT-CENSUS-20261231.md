# Saturation orbit census — complete symmetry orbits of the existing cycle families

Date: Dec 31, 2026. work_id: hodge-saturation-orbit-census-20261231.
This is Part 31 (integral line) queue item 1: enumerate the complete symmetry
orbits of the existing cycle families, as the basis for generator hunting
(queue items 2–3: identify additional independent integral generators; reduce
the saturation index incrementally). Enumeration only — nothing here asserts
algebraicity of any unrepresented cycle; every cycle counted is a group
translate of a seed cycle that is already in the tree, and group translates of
algebraic cycles are algebraic by the lab's own construction, but membership
in the saturation lattice L_new is a statement about the SELECTED generating
set, recorded separately below.

## Method

Group: the Fermat sextic fourfold's monomial symmetry group as recorded in
the lab's own machinery — the five diagonal sixth-root shifts and the five
adjacent transpositions of `src/orbit_closure.py` (generator list `G`),
equivalently the label action of `src/fourfold_cold_replay.py`
(`word_action`, `coefficient_transform`). The group is the wreath product
(Z/6)^5 ⋊ S6 of order 7776 × 720 = 5,598,720, acting on a cycle through its
residue polynomial (the complete-intersection determinant of
`src/cycle_certificates.py` and the family modules) via
`coefficient_transform` (variable permutation with sign, diagonal phase
multiplication by sixth roots of unity in Q(μ, ∛2)).

A cycle descriptor is (family, permutation, translate index) — the tree's own
parameterization (`witnesses/translate-basis-certificate.json` and the
added-cycle records). The group acts transitively on the descriptor set of
each family (shifts move the translate arbitrarily at fixed permutation;
adjacent swaps generate S6), so each family forms exactly ONE orbit; the
content of the census is the orbit's size in distinct cycles, because many
descriptors name the same cycle (the seed's stabilizer is large).

Counts were produced by two independent methods and cross-checked on two
nodes:

(E) Exact (primary): orbit size = |G| / |Stab(seed)|. The stabilizer was
computed exactly: permutations were filtered by an exact coefficient-class
multiset invariant (coefficients taken modulo {±μ^k}), and every surviving
(permutation, shift) pair was verified by exact polynomial equality. The
phase orbit (identity permutation, all 7,776 shifts) was enumerated in full
as a set of canonical polynomials, and again as a set of evaluated period
rows (`fourfold_cold_replay.transform`); both enumerations agree for every
family. The number of phase-orbits among permuted seeds is derived as
orbit size / phase-orbit size (the phase group is normal in G, so the phase
orbits inside one full orbit all have the same size).

(H) Hash cross-check: phase-orbit canonical identifiers from two independent
64-bit polynomial hashes (all seed terms when ≤ 700, else a deterministic
700-term subsample; subsampling can only merge classes, never split them).

Node cross-check: the full computation ran on prod3 (numpy driver) and an
independent stdlib-only reimplementation ran on vm1 (direct dictionary
arithmetic; the transform re-derived from `vanishing_periods.py` line 16 and
`fourfold_cold_replay.py` line 78). The two nodes agree on every reported number: all eleven orbit sizes, stabilizers, and phase-orbit sizes are identical between the prod3 run (output sha256 a3ba21b6045bcd3af7fb7ac66467943fa9ede4927b706be7668b7dd56b57e53d) and the vm1 run (output sha256 77f7b5c777c3d7125241f2e5ec7d5c9df8c13a3a4904b247a41308f103afcc8a). The hash cross-check (H) also agrees with the exact method (E) on the number of phase-orbits among permuted seeds for every family (derived vs hash, in table order: 15/15, 180/180, 90/90, 60/60, 180/180, 180/180, 60/60, 90/90, 60/60, 10/10, 360/360).

Sanity anchors reproduced: the selected-descriptor counts per family match
the ledger exactly (linear 1,001 + 2 enlargement = 1,003; Aoki–Shioda
720 + 2 + 8 closure = 730; type-3 30 + 4 = 34; contact families
45/300/30/45/60 = 480; cone words 45), and the mod-3 primitive rank of the
selected set reproduces the tree's records (the mod-3 primitive rank of the selected descriptor rows is 1,706 before the cone words and 1,751 with them — exactly the tree's recorded values (1,707 and 1,752 with the hyperplane row added), and the selected set has 2,292 distinct cycle rows, i.e. 2,293 matrix rows with h², matching Part 44's 2,293 × 3,126 post-cone matrix).

## Families in tree, with defining data

Original three seed families (ledger Parts 27–30), defined in
`src/cycle_certificates.py` (`factors`): linear (three linear factors;
degree 1), aoki-shioda (quadratic + Aoki–Shioda cubic pair + linear;
degree 6), type3 (two quadratics + cubic pair; degree 12).

Five contact-conic families (ledger Part 33), defined in
`src/contact_conic_cycles.py` (`KINDS`, degrees 12/6/12/12/12):
aoki-diagonal, weighted-linear, aoki-weighted, diagonal-weighted,
weighted-weighted — from the weighted contact-conic identity combined with
the Aoki and diagonal identities.

Two cubic-pair families, defined in `src/cubic_pair_cycles.py`:
cubic-triple-linear (degree 6), cubic-triple-pair (degree 12). Their
selected-descriptor count in L_new is zero (the new-family search found no
rank gain in their orbits, ledger Part 33 era records in
`witnesses/new-family-search.json`); they are enumerated here because they
are families in tree.

The cone family: the projective cone over the explicit degree-six divisor
D on the Fermat sextic surface (ledger Parts 35, 43–44), as one polynomial
seed (rebuilt exactly as in `src/explicit_spanning_replay.py` from
`src/divisor_explicit_norm.py` equations and the shift terms of
`witnesses/divisor-equation-target.json`). Its selected representatives in
L_new are the 45 independent orbit words of `witnesses/cone-completion.json`
(the word-action control was re-verified: every word's direct polynomial
transform evaluates to the recorded label action).

Missing data, named: none for the families above — every family's defining
data is in tree. The surface curve families (line, aoki, diagonal, weighted
in `src/surface_curves.py`) are ingredients of the cone construction, not
fourfold cycle families, and are not enumerated separately.

## Results

| family | degree | seed terms | phase-orbit size | |Stab(seed)| | distinct cycles in orbit | selected in L_new | unrepresented |
|---|---|---|---|---|---|---|---|
| linear | 1 | 125 | 216 | 1728 | 3240 | 1003 | 2237 |
| aoki-shioda | 6 | 20 | 72 | 432 | 12960 | 730 | 12230 |
| type3 | 12 | 16 | 72 | 864 | 6480 | 34 | 6446 |
| aoki-diagonal | 12 | 24 | 108 | 864 | 6480 | 45 | 6435 |
| weighted-linear | 6 | 20 | 108 | 288 | 19440 | 300 | 19140 |
| aoki-weighted | 12 | 16 | 108 | 288 | 19440 | 30 | 19410 |
| diagonal-weighted | 12 | 24 | 162 | 576 | 9720 | 45 | 9675 |
| weighted-weighted | 12 | 16 | 162 | 384 | 14580 | 60 | 14520 |
| cubic-triple-linear | 6 | 30 | 108 | 864 | 6480 | 0 | 6480 |
| cubic-triple-pair | 12 | 36 | 162 | 3456 | 1620 | 0 | 1620 |
| cone-over-D | 0 | 150 | 1296 | 12 | 466560 | 45 | 466515 |
| **total** | | | | | **567,000** | **2,292** | **564,708** |


Totals: 567,000 distinct cycles across the eleven families. The cross-family test found no shared phase-orbit identifiers between any two families and no collisions among the 2,292 selected rows, so the family orbits are pairwise disjoint as far as both tests reach and the total is the sum of the orbit sizes.

## Represented vs unrepresented (the generator-hunting frontier)

Every family's orbit is a single orbit, so "represented in L_new" is a count,
not a sub-orbit: the selected generating set L_new uses 2,292 of the
567,000 distinct cycles in these orbits. The remaining 564,708
distinct cycles are concrete, already-defined algebraic cycles (translates
of the seeds) whose classes are NOT in the selected generating set as
individual generators. They are the first hunting ground for queue item 2:
any of them whose class lies in Sat(L_new) ∖ L_new is a candidate additional
generator, testable by the exact pairing/divisibility checks the lab already
uses (the saturation index to reduce is 3^45 on L_new per ledger Part 33,
before the Part 35 cone completion; the cone's 45 words already brought the
selected set to full rank 1,752 mod 3 in the spanning replay). The largest
unrepresented reservoirs are the cone-over-D orbit (466,515 unrepresented of 466,560 — the selected 45 words are a vanishing fraction of it), then aoki-weighted (19,410), weighted-linear (19,140), weighted-weighted (14,520), and aoki-shioda (12,230); the two cubic-pair families are entirely unrepresented (6,480 and 1,620).

Scope: this census counts distinct cycles as period rows / residue
polynomials under the lab's residue-comparison model. It is an enumeration
result, not an algebraicity result and not a saturation result.
