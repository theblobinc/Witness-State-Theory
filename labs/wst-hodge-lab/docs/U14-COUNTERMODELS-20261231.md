# U14 — Countermodel hunt at the boundaries of the proper-support stack

Date: Dec 31, 2026. Work id: `hodge-u14-countermodels-20261231`.
Lane: Muse U14 countermodels lane (20-lane allocation, lane U14, per
`docs/COORD-20LANE-INTAKE-20261231.md` §6).
Computation: one self-contained Python-stdlib driver (exact integer
arithmetic only), run independently on prod3 and vm1; the two output
files are byte-identical (sha256
`e768a40eab6447ddbb8acce850e9d7fb1edc90dc1996f3f532c63dcba4a70c17`).
Driver and outputs are preserved on the recurrence share at
`u14-countermodels-20261231/` (driver sha256
`302dae81df307699f1c9ce5f9a7ca14ab1e7211187a9bbcabe88587b14c046d0`).
Nothing heavy ran on prod4. The saturation integral-membership edge
cases were excluded from this hunt, as briefed: that instrument is
separately named missing, and nothing here bears on it.

## 1. What was hunted

Three boundaries, in order of the brief:

1. The proper-support theorem's sharp edge. The extraction record
   (`docs/PROPER-SUPPORT-THEOREM-VERIFICATION-20261231.md`) states that
   the theorem's source-Hodge hypothesis (H2-source) is discharged by
   dimension alone exactly when the coverage predicate holds, that the
   threshold r ≤ 3 is sharp, and that at r = 4 the unique undecided
   shape is (s, j) = (4, 2) — a B-component source of dimension 4 in
   Hodge codimension 2. This lane independently recomputed the
   predicate over a wider grid than the original skeleton, tested the
   recorded closed form, and checked whether any actual host in the
   Fermat family realizes the (4, 2) shape as an obstruction.
2. The falsification precheck's boundary (GAP-PS-1): a host with
   H^{p,0}(X) ≠ 0 for some p > r admits no diagonal certificate at
   threshold r. The lane computed exact H^{p,0} data for Fermat
   hypersurface hosts by the character criterion and checked the
   exclusions the campaign relies on.
3. The question behind the brief — whether extra structure kills the
   (4, 2) shape in general — is answered at the level it can honestly
   be answered in §4.

## 2. Part A — the coverage grid: the recorded boundary is exact

For a source S_W of dimension s and codimension j, the classical
discharge of (H2-source) is: j > s (the pulled-back class vanishes), or
j = 1 (Lefschetz (1,1)), or j ≥ s−1 (hard Lefschetz reduces j = s−1 to
(1,1); j = s is a 0-cycle class). The undecided set at threshold r is
Undecided(r) = {(s, j) : 1 ≤ s ≤ r, 1 ≤ j ≤ s, not discharged}.

Independent recomputation for every r from 1 to 24 confirms, with no
exception:

- Undecided(r) = {(s, j) : 4 ≤ s ≤ r, 2 ≤ j ≤ s−2}, of cardinality
  (r−3)(r−2)/2.
- Undecided(3) is empty; Undecided(4) = {(4, 2)} exactly;
  Undecided(5) = {(4,2), (5,2), (5,3)}; Undecided(6) adds
  (6,2), (6,3), (6,4).
- On the full skeleton grid (d ≤ 30, 1 ≤ k < d, 0 ≤ s ≤ d;
  9,425 instances) the step-(1) degree identity
  2j − 2(d−s) = 2(s−k) holds in every instance; the number of
  (d, k, s) triples whose B-shape is undecided is 0 at threshold
  r ≤ 3 and 27 at r = 4 (d = 4…30 with j = 2, s = 4), and every one
  of the 27 has shape (s, j) = (4, 2).

Verdict: the extraction record's sharpness claim is CONFIRMED at the
finite-skeleton level by an independent implementation on two nodes.
No countermodel exists at the skeleton level: the boundary is exactly
where the record puts it, neither one shape earlier nor one later.

One phrasing correction, minor and in the safe direction. The
verification record's summary states the discharge in the host-level
form "j > s, or j = 1, or j ≥ r−1". Applied per component, that
uniform form is strictly weaker than the theorem's actual
per-component hypothesis (which tests j against dim S_W = s, not
against r): at r = 4 the shapes (2, 2) and (3, 2) are discharged by
the per-component hypothesis (j = s−1) but not by the uniform
j ≥ r−1 form; at r = 5 the gap is (2,2), (3,2), (3,3), (4,3). Any
summary that used the uniform form as if it were the component
condition would over-report undecided shapes — it errs toward
conditionality, never toward a false discharge — but future summaries
should quote the per-component predicate.

## 3. Part B — the precheck boundary on Fermat hosts

For a smooth hypersurface, weak Lefschetz forces H^{p,0} = 0 for
0 < p < d, so the precheck turns entirely on the top form H^{d,0}.
For the Fermat hypersurface of degree m in P^{d+1} the character
criterion makes H^{d,0} ≠ 0 equivalent to the existence of a
composition of m into d+2 parts each in [1, m−1]; this lane counted
those compositions exactly (integer DP) on the grid m = 2…12,
d = 1…8, plus the specials (19,4), (57,4), (114,4), (114,5), (228,4).
Named results:

- Sextic fourfold (m = 6, d = 4): H^{4,0} count 1 — nonzero, so the
  precheck excludes it at every r ≤ 3, as GAP-PS-1 records.
- Degree-114 Fermat fourfold (m = 114, d = 4): H^{4,0} count
  140,364,532 — nonzero, so the ambient Fermat side of the Fermat-114
  carrier is excluded at every r ≤ 3. (The carrier itself is a
  diagonal quotient of this Fermat; its invariant (4,0)-class is
  nonzero by the campaign's own character computations already on
  record. This lane verified the ambient half exactly and did not
  re-derive the quotient half.)
- Quintic fourfold (m = 5, d = 4): H^{4,0} count 0 — the precheck is
  silent about it, and the record correctly does not claim it as
  excluded. Passing the precheck is a necessary condition only.
- (m, d) = (7, 5): H^{5,0} count 1 — a dim-5 Fermat host the precheck
  excludes even at r = 4 (it would need r ≥ 5).

Across the grid, the Fermat hosts of dimension d ≥ 5 that pass the
precheck at r = 4 are exactly the Fano-range hosts m ≤ d+1 — the
passing/failing split is exactly the inequality m ≤ d+1 in every
grid cell (full lists in the preserved output JSON). None of these is known to admit a
diagonal decomposition at r = 4 at all (that is GAP-PS-3, open for
every host in the R3 chain), and the lowest-degree members are
rational or unirational, where a decomposition exists at far smaller
r and the (4, 2) shape never binds. Conclusion: no Fermat host in
the grid realizes the (4, 2) shape as an obstruction. The shape is a
genuine boundary of the dimension-only discharge, but within the
Fermat family it is not instantiated by any host this lane can
exhibit — the precheck-passing candidates owe their status to
vanishing top forms, not to any r = 4 geometry.

## 4. What a real countermodel would have to be

A countermodel to the naive extension of the theorem to r = 4 would
be a smooth projective fourfold carrying a rational Hodge class of
codimension 2 that is not algebraic — that is, a counterexample to
the Hodge conjecture in codimension 2. No such fourfold is known,
and no finite computation over Hodge data can produce one: a finite
search can only fail to find algebraic generators for a class, and
that failure never proves none exist. This lane therefore reports
the honest trichotomy for the (4, 2) shape:

- As a dimension-only discharge, it is REFUTED as a general
  extension — not by a countermodel but by the predicate itself:
  (4, 2) is the hard-Lefschetz self-dual codimension (j = s − j),
  which is the structural reason no classical reduction discharges
  it. The extraction record's conditional scoping at r ≥ 4
  (GAP-PS-2) is the correct one.
- As a statement about any specific source, it is decided by that
  source's geometry, not by dimension: the cases where codimension-2
  Hodge on a fourfold is classically controlled are exactly those
  where the source's (2,2)-classes are generated from lower-dimensional
  data (domination by products of curves and surfaces, quotient and
  correspondence structures of that type). If the U15 lane ever
  produces a decomposition for a host leaf 92 needs, the (4, 2)
  question will be settled by what its 4-dimensional sources are,
  and this lane's grid is the checklist to run them against.
- The campaign's reliance is therefore sound as recorded: nothing in
  the current stack uses the naive extension, and the finite
  boundaries that could be tested exactly — the coverage predicate,
  its sharp threshold, the degree identity, and the precheck's
  exclusions on the Fermat family — were tested and match the
  records on both nodes.

## 5. Verdict

NO COUNTERMODEL FOUND. The hunted boundaries hold exactly as
recorded: r ≤ 3 sharp, (4, 2) the unique undecided shape at r = 4,
the precheck's Fermat exclusions exact. The naive extension to
r = 4 is not a live option for the campaign — it is equivalent, for
the sources that would arise, to the codimension-2 Hodge conjecture
on fourfolds — and the one correction this lane files is phrasing:
quote the discharge predicate per component (against s = dim S_W),
not in the uniform j ≥ r−1 form. All findings are finite exact
computation or explicitly labelled classical context; nothing here
is a proof of any Hodge statement.
