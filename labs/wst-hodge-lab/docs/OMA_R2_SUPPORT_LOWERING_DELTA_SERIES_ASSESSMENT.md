# R2 support lowering, R3 delta series, and the remaining detector problem

2026-12-29 assessment of the associate's PDE / delta-series suggestion.
No proof of the rational Hodge conjecture is claimed.

## Short answer

Yes: `R2.H3.R3.H1.R2.H2` still has to be done for this project. It is
not discharged by the Dec29c leaves, by the conditional cycle-constructor
scaffold described in the worker report, or by a dimension-series identity
by itself.

The exact target is single-variety support lowering.  Given
`k + 1 <= j`, `j + 1 <= d`, `j + 1 <= 2k`, a smooth Hodge-type
`2k`-cycle `c`, a homologue supported on an algebraic set of dimension
`j + 1`, and a boundary-closed rational functional `L` with `L c != 0`,
one must produce one algebraic `Z subset X` with `SmallSupport n j Z`
and one cycle `a0` in `Z` such that `L a0 != 0`.

That is a geometric detector-existence statement.  At fixed middle
degree, the lab's classical reduction in
`MILLENNIUM_HODGE_MIDDLE_DEGREE_REDUCTION.md` shows why this is the
Millennium core rather than a bookkeeping leaf.

## What the constructor scaffold does and does not do

The reported `correspondence_pool_implies_R2_H3_R3_H1_R2_H2` direction is
useful only as a conditional reduction.  The remaining premise is the
pool/seed assertion usually written `hPool`.

There is also an important formulation trap already isolated in Lean.
If `r` is orthogonal to the *same* full algebraic span `Alg_j`, then a
requested seed `z0 in Alg_j` with `B(r,z0) != 0` is impossible.  This is
`seed_conflicts_with_residual_orthogonality` in
`lean/drafts/OMAPrimitiveRelativeCharge.lean`.  Thus `hPool` cannot be
read, for a nonzero residual in that formulation, as a construction
recipe.  It can only be discharged by changing to the meaningful
relative statement:

1. let `S` be the span of algebraic detector cycles already certified;
2. take a residual `r` orthogonal to the current span `S`, not to all
   of the eventual algebraic span;
3. geometrically produce an eligible algebraic cycle
   `z0 in Alg_j \ S` (or at least outside `S`) with `B(r,z0) != 0`;
4. add it to the pool and repeat; the span rank strictly increases.

The existing relative-charge theorems make exactly this finite step
sound once an actual supported detector is supplied.  They do not show
that such a detector exists for every residual.

## Where the delta/combinatorial series actually enters

The most literal appearance of the associate's series language is the
R3 self-product branch, not the R2 statement in isolation.  The R3
nodes explicitly contain a binomial convolution of the form

`h_j = sum_{l=0}^j binom(j,l) 2^l u_{j-l}`,

together with the central count

`sum_{l=0}^m binom(m,l) binom(l, floor(l/2)) u_{m-l}`

for the near-zero weights of an abstract `sl2` pair `D, U`.
Exponential generating functions give `H(t) = exp(2t) U(t)`, so the
integer series can be recovered by the exact binomial inversion

`u_j = sum_{l=0}^j binom(j,l) (-2)^l h_{j-l}`.

This is useful as a consistency and defect test.  It is not, alone,
a construction of cycles:

- choosing `u` by inverting a supplied dimension sequence `h` is
  tautological unless `u`, `D`, and `U` come from actual algebraic
  correspondences or another independent geometric construction;
- nonnegativity of the recovered `u` is only a necessary numerical
  condition in the intended model;
- equal Hodge and algebraic dimensions at finitely many product levels
  do not produce a supported cycle, and do not prove equality at the
  next level;
- the required rank estimate for `D` and the pairing/isotropy statement
  still have to be tied to the actual supported-cycle subspace, not to
  an abstract representation selected after the dimensions are known.

The product of a combinatorial series with an all-integer series is
therefore best treated as candidate *generation and accounting*: it can
organize tensor/Kunneth multiplicities and propose operators, but the
geometric content is the proof that those operators are induced by
algebraic correspondences and that at least one generated eligible word
has nonzero pairing with the residual.

## If "PDE" means a differential/difference equation

A period, Picard-Fuchs, Gauss-Manin, generating-function, or finite
difference equation can be a real search mechanism in a concrete
family.  To close the universal R2 leaf, however, a proposed equation
would have to supply all four inputs below, for arbitrary smooth
projective `X` in the quantified range:

1. **Algebraic operators.**  The delta/correspondence words must be
   induced by explicit algebraic maps or correspondences, with a proof
   that each output representative is supported on an algebraic set of
   the claimed dimension.
2. **A supported representative.**  A nonzero cohomology/period
   coefficient is not enough; the output must be an actual cycle on one
   `SmallSupport n j Z`, with the chain, smoothness/cycle, and boundary
   comparisons used by the OMA definitions.
3. **Nonzero detection.**  At least one generated eligible word must
   satisfy `L a0 != 0` for the given `L`, not merely have the right
   dimension, weight, or generating-series coefficient.
4. **Universal coverage.**  The argument must show that the generated
   pool cannot remain entirely in the residual annihilator.  That
   coverage assertion is precisely the hard detector-existence step;
   assuming it under a series or pool name is circular.

Finite families with lots of symmetry — Fermat-type, abelian, product,
or explicitly diagonalizable correspondence algebras — are the right
positive controls for this mechanism.  They do not settle the universal
quantifiers without an additional theorem producing such structure on
an arbitrary support.

There is a concrete warning against overly uniform families.  Smooth
ample hyperplane pullbacks miss primitive middle classes: in the
existing audit, `i_* i^* r = m h r = 0` for primitive `r`.  A series
built only from those operators can satisfy attractive dimension
identities while pairing zero with exactly the residual that matters.

## Finite admission gate added

`src/hodge_delta_series_gate.py` is an exact finite screening gate for
candidate proposals.  Its input is deliberately explicit:

- Hodge and algebraic dimension series on product levels;
- a target and detecting pairing in certified coordinates;
- seed vectors with support dimensions;
- exact rational operation matrices, each with a claimed support
  dimension change.

It computes both binomial inverses and the dimension defect, then
searches operation words within stated bounds.  The outcomes are kept
separate:

- `detector_found_in_supplied_pool`: one recorded eligible word has
  nonzero pairing (finite coordinate model only);
- `pool_annihilated_no_detector`: the supplied generated span is killed
  by the detecting pairing, so no series manipulation inside that pool
  can create a detector;
- `inconclusive_within_search_bounds`: neither outcome is justified.

Seven regression tests in `src/test_hodge_delta_series_gate.py` cover
binomial inversion, a partial-trace positive control, support-bound
enforcement, exact-input rejection, and the key negative control in
which all supplied dimensions agree while the pool is annihilated.
Reproduce with:

```
cd src
python3 -m unittest -v test_hodge_delta_series_gate.py
python3 hodge_delta_series_gate.py --control trace_lowers_to_detector
python3 hodge_delta_series_gate.py --control annihilated_series_pool
```

The controls are synthetic linear algebra.  They validate the logical
gate, not any geometric cycle construction.

## Exact status of the named R3 nodes

- `R3.H2.R1.H3.R2.H1` and `.H3` are hypotheses of the R2-style
  self-product reduction (Segre-host comparison and transfer).  No
  direct proof of either was staged in Dec29c.
- `R3.H2.R1.H3.R2.H2` has the staged `H2.R1` reduction.  Its child
  pairing node `H2.R1.H3` was proved in Dec29c, but its direction and
  estimate children remain.
- The further staged `H2.R1.H1.R1` and `H2.R1.H2.R1` files are
  reductions, not unconditional discharges of their parents.  Their own
  children remain the real work: geometric direction/comparison data,
  the dimension/`sl2` estimate tied to actual correspondences, and the
  relevant period-separation assertions.

Consequently the series proposal should be aimed first at producing
auditable candidate data for those estimate/direction children.  It
does not bypass the R2 detector problem.

## What is needed from the associate to advance this

Please request the literal artifacts rather than reconstructing them
from names or summaries:

1. `HodgeJackpotMasterScaffold.lean` and
   `HodgeDeRhamLefschetzAndCycleConstructor.lean` at a pinned
   repository/branch/blob, or as raw files for the inbox.
2. The pinned Lean 4.33.1 compile log, lint output, and `#print axioms`
   output for every theorem being relied on.
3. `hPool` fully unfolded, plus one non-vacuous finite example showing
   which span is the current span and which span is the full algebraic
   span.
4. The precise meaning of `PDE` and of each `delta` symbol in the new
   proposal: diagonal class, finite difference, derivative, the `D`
   operator in the R3 `sl2` data, or another definition.
5. For a first test, one explicit variety/residual where the proposed
   series produces a new eligible supported cycle, including equations
   or correspondences, support dimension, cycle representative, and
   pairing value.  Run that data through the delta-series gate before
   attempting a universal Lean statement.

Until those artifacts arrive, the correct lab status is: R2.H2 open;
conditional constructor recorded; delta-series mechanism admitted as a
candidate generator/screen, not as a solution.
