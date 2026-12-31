# Saturation generator hunt, first pass: the cone orbit

Date: Dec 31, 2026. work_id: hodge-saturation-generator-hunt-20261231.

## Question

The saturation orbit census (docs/SATURATION-ORBIT-CENSUS-20261231.md, Part 31
queue item 1) enumerated 567,000 distinct cycles across the eleven families in
the tree, of which 564,708 are not among the 2,292 selected generators of the
enlarged lattice L_new. The cone orbit is the largest unrepresented family:
466,560 distinct cycles, of which only the 45 independent orbit words of
witnesses/cone-completion.json are selected. The head question of the integral
line is whether the saturation of L_new is algebraic. A cone translate is a
genuine algebraic cycle by construction (a group translate of the cone seed),
so a cone translate whose class lies outside the integral span of the selected
generators would be a new generator, and one whose class lies in the saturation
but outside L_new would reduce the saturation index. This pass hunts for such
a translate among the cheapest cone-orbit classes first.

## Method

The selected generating set was rebuilt exactly as in
src/explicit_spanning_replay.py: 2,293 rows (the translate basis, the
hyperplane row, the added cycles of the enlargement, closure, new-family and
contact-conic records, and the 45 cone words), giving period rows of length
3,125 over the integers. Cone translates were generated with the lab's own
word action (src/orbit_closure.py, the ten generators G) applied to the cone
seed rebuilt as in src/cone_completion.py. As an anchor check, every selected
cone word of length at most four (21 of the 45; the remaining 24 selected
words have length five to seven) reproduces its recorded row in the replay
matrix exactly, and all 45 selected rows were excluded from the target set by
row hash against the replay matrix, not by word.

Each distinct non-selected translate was tested for membership in the span of
the selected rows over F3, F5 and F7 by exact echelon reduction (the selected
rows have rank 1,751 over each of the three fields, in the 3,125 period
coordinates). A second, integral test was attempted through functionals over
Z/9: the left null space of the selected matrix over F3 (dimension 1,374) was
lifted to integer functionals, and combinations annihilating the selected rows
modulo 9 were computed exactly; a target hit nontrivially by such a functional
would be certifiably outside the integral span. The F3 membership verdicts for
the first 80 targets were recomputed independently on vm1 with a stdlib-only
reducer written for this run (src/satgen_vm1_20261231.py), from an exported
copy of the same F3 echelon basis and sparse target rows.

## Results

The word enumeration at length at most four (11,111 words) collapses under
the cone seed's stabilizer to 714 distinct cycles, of which 21 are selected
words and 693 are non-selected translates. All 693 non-selected translates
were tested, with the following outcome:

- Every one of the 693 target classes lies in the span of the selected rows
  over F3, over F5, and over F7. No target is rationally independent of the
  selected set at any tested prime, and no target is separated from the
  selected span modulo 3. The vm1 replica agrees with the prod3 driver on
  all 80 targets it checked (80 of 80, all in-span).
- The Z/9 functional test is vacuous, and the reason is itself a computed
  result: the combination space of lifted F3-null functionals annihilating
  the selected rows modulo 9 has dimension 0. The obstruction matrix W (the
  1,374 by 2,293 matrix over F3 recording (Y.S mod 9)/3 for the lifted null
  basis Y) has full row rank 1,374, so no nontrivial combination of the
  lifted functionals annihilates the selected rows modulo 9. There is
  therefore no functional certificate at the Z/9 level, for or against any
  target, from this bank.

Per-target verdicts, in the hunt's taxonomy: no target is REALIZED as a new
generator in this pass. Every tested target is recorded with the verdict
IN-SPAN-AT-ALL-TESTED-LEVELS (F3, F5, F7), which means its class is not a new
generator at any tested level; its membership in the integral span over Z was
not decided, and it is not claimed to lie in L_new. The full per-target record
(word, row sha256, support size, and the three span flags) is in
results/saturation-generator-hunt-cone-20261231.json, and the failed-candidate
signatures are preserved there as training data.

Coverage, stated exactly: an earlier enumeration pass of this same work_id at
word length at most five (111,111 words) found 1,957 distinct non-selected
translates, so the length-five shell contains 1,264 further distinct
translates that are NOT-TESTED by this pass, and the remaining cone orbit
(466,560 cycles in total) beyond word length five is likewise NOT-TESTED.
The next cheapest tranche is the length-five shell; the decisive missing
instrument is an integral membership test (a Smith or Howell form of the
selected matrix, or a Z/27 functional bank), since the F3/F5/F7 tests cannot
see a class that is integrally outside the span but rationally and
modulo-small-prime inside it, and the Z/9 functional bank is empty.

## Receipts

- prod3 driver: src/satgen_driver_20261231-r6.py (sha256
  532745e8d3692c1844c45d8891a070d7595811db0e9ed992f8c46b0839c5d556),
  run detached on prod3 (PID 2338478) against the staged lab sources on the
  recurrence share (satgen-20261231/); log out/prod3.log on the share.
- Results: results/saturation-generator-hunt-cone-20261231.json (sha256
  d76ed980ef0eb0f58792127c3b05796841824e2dd92f3b0d02887ba5335dfcbf):
  693 targets tested, verdict counts {IN-SPAN-AT-ALL-TESTED-LEVELS: 693},
  basis ranks {3: 1751, 5: 1751, 7: 1751}, F3 left-null dimension 1,374,
  Z/9 functional bank size 0, anchor_ok true.
- vm1 replica: results/saturation-generator-hunt-cone-vm1-replica-20261231.json
  (sha256 aee701b541e7e4d02b983353e78ec5a11f7ce57ff4cc5e544522136c9a0932af):
  80 targets checked, 80 of 80 agreement with prod3.
- Two earlier driver runs of this work_id were stopped and replaced for
  recorded reasons (a full-matrix Gauss-Jordan phase that thrashed prod3's
  exhausted swap, and an unchunked modulo-9 product that died without a
  traceback on the same strained node); the enumeration counts of the first
  run (word length at most five: 1,957 distinct non-selected translates) are
  cited above from that run's log.

All statements in this record are computational evidence at the levels named.
Nothing here is a proof about the saturation in general.
