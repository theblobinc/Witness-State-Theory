# Ramanujan–Bernoulli inversion probe — Dec 30, 2026

Hugh's question (Dec 30, 2026, 8:31 PM): "what if we invert the ramanujan
bernoulli taylor series part such that it yields no common taylor
coefficients at local or global parts."

This record settles the three readings of that question with exact
computation, then states what the answer does and does not bear on.
Conventions: `B_1 = -1/2`, and `f(t) = t/(e^t - 1) = sum_n B_n t^n/n!`.
Disjointness is judged positionally first (same index, equal rational
value) and by value-set intersection second. All arithmetic is exact
rational arithmetic (Python standard-library fractions); no floating
point is used anywhere. The probe script is
`witnesses/ramanujan-bernoulli-inversion-probe-20261230.py`
(sha256 `e0dd4b5034f52815467fa070833f7845471690b07dd1b59893a3364e7ec0a978`)
and the full output tables are in
`witnesses/ramanujan-bernoulli-inversion-probe-20261230.json`.

Receipts: the probe ran as fleet python on both compute nodes under
stable invocation ids — prod3 (tbi-production-3) invocation
`2d492eac94d756901202def256387ea7`, job
`wst-python-2d492eac94d756901202`, status passed, exit code 0; vm1
(vm1.theblobinc.com) invocation `0451ee7858e57b6a4caa5dd391dd7f86`,
job `wst-python-0451ee7858e57b6a4caa`, status passed, exit code 0.
Both run logs carry the identical sha256
`8ad0719fdf1d85a90c0ccca08584ca9f96916906eca329dc095e9baebd9b77a0`,
so the two nodes agree byte for byte on every number below. Before
any table was trusted, the Bernoulli numbers were asserted against
the known values `B_1 = -1/2`, `B_2 = 1/6`, `B_4 = -1/30`,
`B_6 = 1/42`, `B_12 = -691/2730`, and against the structural zeros
`B_n = 0` for odd `n >= 3`; all assertions passed on both nodes.

## Reading (a) — the reciprocal series: holds with correction

The reciprocal series is `(e^t - 1)/t = sum_n a_n t^n/n!` with
`a_n = 1/(n+1)`. The computation covered `n <= 60`.

Positionally, the hope of no common coefficients fails at exactly
one index in the range: `n = 0`, where `B_0 = 1 = a_0`. At every
other index from 1 to 60 the two coefficients differ, so `n = 0` is
the only positional coincidence. The near miss at `n = 1` is a
convention artifact: `B_1 = -1/2` against `a_1 = +1/2`, equal in
absolute value and opposite in sign, and the sign is exactly the
`B_1` convention choice. At odd indices `n >= 3` there is not even
a value-level meeting at the same position, because `B_n = 0` there
while `a_n = 1/(n+1)` is never zero.

As value sets, however, the two sequences meet at exactly three
values in the range: `1` (as `B_0 = a_0`), `1/6` (as `B_2 = a_5`),
and `1/42` (as `B_6 = a_41`). So the reciprocal series does not
merely fail to share coefficients positionally; two of the most
famous Bernoulli numbers reappear inside it at shifted positions.

The correction that matters more than either count is this: the two
series are not two parts that could be pried apart at all. They are
multiplicative inverses, `f(t) * ((e^t - 1)/t) = 1` identically, so
each coefficient sequence determines the other completely through
the convolution `sum_k (B_k/k!) * (1/(n-k+1)!) = 0` for `n >= 1`.
A positional coincidence count of one is therefore the wrong measure
of separation: the dependence between the two sides is total, and
it is carried precisely by the coefficients themselves.

Verdict on reading (a): **holds with correction.** The positional
disjointness Hugh asked about is as strong as it can be (it fails
only at the forced constant term), but the value sets still meet at
`1`, `1/6`, and `1/42`, and the inversion does not separate anything,
because the inverted series is the original series read through its
defining identity.

## Reading (b) — the compositional inverse: holds with correction

The generating function `f` itself has no compositional inverse
about `0`, because `f(0) = 1` rather than `0`. The repaired object
is `phi(t) = (e^t - 1)/t - 1 = sum_{n>=1} t^n/(n+1)!`, which has
`phi(0) = 0` and `phi'(0) = 1/2`. Its compositional inverse was
computed exactly through `n <= 40`. The first coefficients are
`c_0 = 0`, `c_1 = 2` (which is `1/phi'(0)`, as it must be),
`c_2 = -4/3`, `c_3 = 10/9`, `c_4 = -136/135`, `c_5 = 386/405`,
`c_6 = -524/567`, `c_7 = 38698/42525`, `c_8 = -16496/18225`, and
the full table is in the witness file.

Within the computed range the inverse is positionally disjoint from
both comparison series: no index `n` from 0 to 40 has
`c_n = B_n/n!`, and no index has `c_n = 1/(n+1)` either. As a bare
finite-range statement, the inversion Hugh proposed does yield a
coefficient sequence sharing no Taylor coefficient with the
Bernoulli side or with the reciprocal side.

The correction is that this disjointness does not amount to a
separation of local and global parts, for three reasons. First, the
object inverted is not `f` but a repaired neighbour of its
reciprocal, so the disjoint sequence belongs to a different function
than the one the question started from. Second, series reversion
mixes everything into everything: each `c_n` is a universal
polynomial in all of the input coefficients `1/2!, ..., 1/(n+1)!`,
so the inverse's coefficients are a recombination of the whole of
the original data, not a disjoint part of it. Third, the disjointness
is an empirical fact about 41 positions, not a theorem; nothing
structural prevents a coincidence at some larger index.

Verdict on reading (b): **holds with correction.** The computation
delivers exactly the coefficient-disjoint inverse Hugh described,
in range, and that is a genuinely clean finite fact; it does not
deliver a local/global split, because reversion destroys the
part-whole structure the split would need.

## Reading (c) — the Ramanujan-summation local/global swap: refuted as a separation device

The standing analysis said that in the Euler–Maclaurin picture the
Bernoulli numbers are the universal coefficients shared by the local
Taylor part and the global integral part — the bridge, not an
overlap. The held material confirms this in the strongest available
way, because the lab's own bridge file states the correspondence as
a theorem. In `RamanujanMonadRegularityContinuationBridge.lean`
(upstream rationalhodge, held in this lab's tree), Theorem 1
decomposes a discrete partial sum of a cubic polynomial exactly as
integral plus Bernoulli boundary tail plus an `N`-independent
Ramanujan constant, with `B_2` and `B_4` appearing as the boundary
coefficients that couple the discrete sum to the continuous
integral. The QCR ladder in this same lab makes the same point
computationally: its tail enclosure
`T_m(x) = 1/x + 1/(2x^2) + sum_j B_{2j}/x^(2j+1)` lands in exact
`2^-44` cells only because the Bernoulli correction terms are
present, and the ladder's own replay code derives those Bernoulli
numbers by convolution-inverting the reciprocal series
`(e^t - 1)/t`. In both places, deleting the shared coefficients
does not separate two parts; it severs the identity that makes
either side compute the other.

Verdict on reading (c): **refuted.** A coefficient-disjoint split
of the Ramanujan–Bernoulli series cannot separate local from
global parts, because the Bernoulli coefficients are the coupling
between them; the proposal removes the bridge and calls the two
banks separate.

## Bearing on the RamanujanMonadRegularityContinuationBridge line-105 goal: unrelated as a proof device

The Dec30e intake record (`docs/OMA_DEC30E_RATIONALHODGE_INTAKE.md`)
records that this bridge fails to compile on the fleet toolchain
(Lean 4.35.0) with an unsolved goal `(coeff 1) n = 0` at line 105,
and that seven downstream bridges are blocked solely by the missing
olean. Restated from the source file itself
(`upstream/rationalhodge/RamanujanMonadRegularityContinuationBridge.lean`),
the goal sits in Theorem 2,
`todd_bernoulli_generating_series_order4_reciprocity` (statement at
line 99, proof from line 107): in `Polynomial Q`, the product of
`exp_diff` — the degree-4 truncation of `(1 - e^{-x})/x`, namely
`1 - x/2 + x^2/6 - x^3/24 + x^4/120` — with the Todd polynomial
`1 + x/2 + (B_2/2)x^2 + (B_4/24)x^4` has coefficient `1` at degree 0
and coefficient `0` at degrees 1 through 4. The theorem is true, and
it is exactly the reciprocity between the Bernoulli–Todd series and
its reciprocal series at order 4. The failure is a proof-script
failure, not a mathematical one: the module was verified upstream
on Lean v4.33.1, and on 4.35.0 the `fin_cases`/`simp`/`norm_num`
combination leaves a general coefficient expression unnormalized
instead of closing it. What the goal needs is a coefficient
normalization repair in the proof script on the port lane.

This probe's disjointness results have no bearing on closing that
goal. The goal does not ask for a different decomposition of any
series; it asks Lean to normalize one polynomial coefficient to
zero, and coefficient disjointness between two power series neither
implies nor helps prove a coefficient identity in `Polynomial Q`.
What the probe does supply is independent exact confirmation, in a
much wider range, of the coefficient facts the theorem formalizes:
the reciprocity the bridge asserts at order 4 is the `n <= 4` shadow
of the identity our readings (a) and (b) quantify through `n = 60`
and `n = 40`. One caution is recorded with this assessment, per the
standing warning: this bridge is upstream rationalhodge Lean
material about monad regularity continuation and Todd reciprocity;
it is not the handbook's Ramanujan–Petersson or Selberg material,
and nothing in this probe touches those.

## Net answer to Hugh's question

Inverting the series can be made to produce no common Taylor
coefficients — reading (b) does it outright in range, and reading
(a) misses by a single forced position — but the coefficients were
never the overlap between the local and global parts. They are the
correspondence itself. Every route that makes the coefficients
disjoint does so by changing the function or by recombining all of
its data, and the two places this lab actually uses the
Ramanujan–Bernoulli machinery, the bridge decomposition and the
QCR ladder, both spend the shared coefficients as the coupling
that makes them exact.
