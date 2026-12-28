# Kalmár geometric frontier: additional RDP reductions and two-parameter graph exclusions

2026-12-28. Extends KALMAR_GEOMETRIC_PICARD_BOUNDS.md. No new divisor
class or exact geometric Picard rank is claimed.

## Geometric upper bounds

The good-prime bounds from the previous checkpoint and the new odd-prime
RDP reductions combine as follows. All lower bounds are 2 (ruling lattice).

| Candidate | Previous upper | New best upper | New controlling prime, if improved |
|---|---:|---:|---:|
| 2,3 | 8 | 8 | unchanged |
| 2,5 | 14 | 14 | unchanged |
| 2,7 | 14 | 14 | unchanged |
| 2,11 | 16 | 12 | 7 (D4+A1) |
| 2,19 | 14 | 12 | 5 (A1) |
| 3,7 | 16 | 14 | 5 (D4) |
| 3,19 | 16 | 10 | 5 (D4) |
| 5,7 | 14 | 14 | unchanged |
| 5,11 | 16 | 14 | 7 (D4) |

The new data do not improve the original (2,3) surface's bound 8.
For that model its second D4 reduction at 5 gives the weaker bound 14.
Three models (2,5),(2,11),(5,11) have identical characteristic-3 tables
and two D4 singularities; the full degree-12 complement polynomial is

    (T-3)^4 (T+3)^2 (T^6+3T^5+15T^4+45T^3+135T^2+243T+729).

Its cyclotomic degree is 6 and its resolved upper bound is 16.
These are not independent special-fiber observations. Also, characteristic-5
tables for (2,3) and (3,7) are transposes, explaining identical traces
over the first six extensions.

### Proof obligations and arithmetic

The script verifies all four affine branch singular ideals by Groebner
bases. If a chart has known singular points, it certifies that powers
of both products of distinct coordinate-linear factors lie in the
ideal; testing the resulting finite Cartesian set recovers precisely
the stated points over the algebraic closure. At each point the
lowest homogeneous branch term has degree 2 or 3, with distinct
projective tangent directions (verified by squarefree univariate
polynomial of full degree). An ordinary double branch point gives
an A1 double-cover singularity and its minimal resolution replaces
the point by a smooth conic. Over a finite field this conic has q+1
points, contributing q to the corrected point count. An ordinary
triple branch point gives D4 as established in the previous note,
with one central component and arms permuted by Frobenius as the
three branch tangent directions. An orbit of size d contributes d
fixed components precisely when d divides the extension degree n.
The correction from replacing a D4 point is q times the number of
fixed components: the central component and each rational arm are
P1, and each fixed arm intersects the central component once.

Thus after subtracting the two ruling traces and all exceptional
traces, the quadratic character sum is exactly the trace on the
remaining complement of dimension D=20-e, where e counts exceptional
curves geometrically. The ruling lattice and ADE exceptional
lattices are orthogonal and nondegenerate. The resolved K3s are
smooth, proper, crepant resolutions. The generic fibers of the flat
proper models are smooth by the previous good-prime checks, with normal
special fibers having only these isolated RDPs. Artin simultaneous
resolution and smooth proper specialization (references in previous
note) therefore transfer the resolved upper bound to characteristic zero.
This is paper-level use of classical theorems, not a Lean proof.

The same exact cyclotomic moment sieve as the previous note now uses
dimension D, with cyclotomic degree k congruent to D modulo 2
because the noncyclotomic residual eigenvalues come in conjugate
pairs. The output bound is 2+e+k, not 2+k. No use of the Tate
conjecture, and no assertion that a non-excluded moment vector is
realizable. In the double-D4 cases enough traces determine the
complete reciprocal polynomial uniquely; exact Newton checks,
real Weil interval test and full cyclotomic division confirm the
reported bound. The other rows use only necessary trace conditions.

## Two-parameter geometric splitting-graph exclusions

The previous monomial sieve allowed only selected constant translations.
This step eliminates arbitrary algebraic translations AND nonzero
algebraic scale parameters, simultaneously. For each model, both
projection directions, d=1,2,3,4 and all four inversion charts, consider

    y=(x^d+b)/a,   a,b in Qbar, a != 0.

Inversion in either coordinate is accounted for by reversing the
appropriate coefficient table, since the corresponding fourth-power
homogenization factor is a square. Clearing a^4 and normalizing by
the nonzero constant highest coefficient T44 gives a monic polynomial
in x of degree 4+4d. A square in Qbar(x) must be a polynomial square.
Its monic square root of degree n=2+2d is uniquely forced by the first
n coefficients; the remaining n tail equations are in Q[a,b].
If these equations have a common zero (a,b), each pairwise resultant
in b involving the first equation must vanish at a. The exact gcd of
these resultants, with powers of a removed, is 1 for every tested chart.
This excludes all such parameters independently of number-field degree
or height. The 288 chart-degree-direction checks (some overlap) all
passed. For d=1 this includes every Mobius graph sending at least one
of 0/infinity to one of 0/infinity. General Mobius graphs, polynomials
with arbitrary intermediate coefficients, and higher multisections
are not covered. The full output is replayable; the compact receipt
stores its SHA256.

## Collaborator bridge audit

Replayed the supplied kalmar_quartic_jacobian_bridge.zip; 3 unit tests
and 7 exact checks passed. The actual supplied report2 I,J match, not
merely the generated fixture. The supplied map agrees with our earlier
explicit universal map, including dU/V = -(1/3) dy/w. The new Lean source
was not compiled (no Lean executable in this local environment);
the exact identity replay does not verify the Lean code.

The subsequently uploaded 10-message.txt contains I,J,Delta and the
same scalar coefficient arrays as report2 (lengths 43,42,41).
The previous independent audit of all these arrays still applies:
the correct/delivered constant term ratios 4,4,1 are incompatible with
a common rescaling and even after separate rescalings 41,38,40
coefficients disagree. The supplied bridge settles the differential
normalization, not those scalar-array errors. The earlier gauge
hypothesis and unsupported no-section deduction are not reinstated.
We retain the corrected exact scalar operator, the de Rham basis change,
and the certified period transport already committed. No matched
Fermat cycle or global continuation follows just from the new bridge.

## Replay

From lab root:
```sh
g++ -O3 -std=c++17 src/kalmar_frobenius_count.cpp -o /tmp/kalmar_count
python src/kalmar_rdp_reduction_bounds.py --exe /tmp/kalmar_count --json-out /tmp/rdp.json
python src/kalmar_geometric_translated_power_graphs.py --json-out /tmp/graphs.json
sha256sum /tmp/graphs.json
```

The optional --cached-counts-dir is for re-analysis of previously
generated point-count receipts, not fresh point-count verification.
The original run counted the required new points, then re-used
identical mod-p tables; the final sieve/chart re-analysis reproduced
the committed result byte-for-byte. The next priorities remain
explicit non-ruling divisors over number fields, general rational
graphs and multisections, lattice discriminant comparisons, and
explicit correspondences to seeds 70,110,114,168. An anti-invariant
correspondence to a purely Tate Fermat target still requires a nonzero
anti-invariant divisor class, not merely a matched period.
