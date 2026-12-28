# Certified elliptic-period enclosures and Taylor transport

Research checkpoint, 2026-12-28. Original weighted-Kalmár model (2,3)
only. This is the genus-one fibration in x, not the entire K3-family
rank-20 system in z. The exact order-two operator from the direct
quartic reduction is the input. No new Fermat algebraic class is claimed.

## 1. Direct integration with rational error bounds

The affine branch equation is w^2=F(x,y), where F is the weighted
totient Kalmár table. For x=0 and x=1/50, the code isolates all four
simple roots with disjoint rational disks. At each disk, Rouché compares
the shifted linear term of F against the sum of the constant and all
higher-order terms using rigorous complex modulus bounds. This proves
one root per disk and exhausts the degree-four polynomial.

Two positively oriented rectangles enclose branch-root pairs {0,1}
and {0,2}. Their vertices are rational. Their lifts are closed loops
on the two-sheeted cover because each encloses two simple branch points.
They are distinct periods, not two discretizations of one cycle.

For a segment y=c+d*t, -1<=t<=1, put
P(t)=F(x,c+d*t)/F(x,c)-1. Recursively bisect until the dyadic upper
bound for sum |P_k| 2^k is <=1/2. Thus on the complex disk |t|<=2,
the branch g_alpha=(1+P)^(-alpha), for alpha=1/2,3/2,5/2, is analytic
and |g_alpha|<=8. Its Taylor coefficients through degree 320 follow
the exact recurrence from (1+P)g'=-alpha P'g. The uniform omitted tail
for |t|<=1 is <=8*2^(-320), by Cauchy. Multiply the polynomial numerator,
integrate the truncated polynomial termwise, and add the numerator
supremum times the tail times length 2. The factor d and the appropriate
inverse square root of F(x,c) are enclosed with dyadic arithmetic.

The three integrands are

    1/w,
    -F_x/(2 w^3),
    3 F_x^2/(4 w^5) - F_xx/(2 w^3).

The branch is glued at segment endpoints: enclosures of adjacent roots
certify a strictly positive or negative real dot product; after the
necessary sign adjustment they overlap. They must be the same exact root
because the two possible roots are opposite and nonzero. The first/last
endpoint also agrees. Derivatives are under the fixed contour, not
moving endpoints.

All interval operations use Python integers on scale 2^384, with outward
rounding, including reciprocal and integer square root. The rectangle
L1 norm upper bound is conservative; the maximum component magnitude
lower bound is conservative in the opposite direction. No floating-point
arithmetic enters the decisions or error bounds.

## 2. Results

The following decimal numbers are rounded-up summaries of rational
certificate bounds. The stored endpoints are exact integer numerators
over 2^384; the residual ratio is an exact rational.

| x | Enclosed roots | Segments | Relative ODE residual upper bound |
|---|---|---:|---:|
| 0 | 0,1 | 66 | 6.46e-95 |
| 0 | 0,2 | 71 | 5.93e-95 |
| 1/50 | 0,1 | 68 | 6.73e-95 |
| 1/50 | 0,2 | 74 | 6.16e-95 |

In every case the complex monic ODE residual enclosure contains zero;
the width of every real or imaginary period/derivative component is
below 6.74e-94. The denominator of the relative residual bound is the
sum of rigorous lower bounds on the magnitudes of the three ODE terms.
The periods' real-linear independence determinant excludes zero at both
fibers, and the complex Wronskian at x=0 excludes zero (imaginary part
about 0.03853073350796, up to the chosen initial sheet conventions).

## 3. Certified graft from 0 to 1/50

Use step h=1/200 and ordinary-point disk radius R=1/100 at each of
0, 1/200, 1/100, 3/200. For the exact integer polynomial triple A2,A1,A0,
expand in u=(x-center)/R. Let a=A2, b=R A1, c=R^2 A0 in this coordinate.
The lower bound L=|a0|-sum_{j>=1}|aj| is positive at each step, so
there is no ODE singularity on the whole closed disk. Moreover

    M=max(1,(sum |bj| + sum |cj|)/L)=1

at all four centers. The first-order system for (f,f_u) has row-sum
norm at most M; the analytic solution with initial bound B has
max-component bound B exp(M) <= B*2^ceil(2M) on the disk (radial
Picard iteration / Gronwall). The Taylor recurrence from
a f_uu + b f_u + c f=0 is evaluated with outward dyadic intervals at
u=1/2. Independent Cauchy bounds apply to f and f_u; after truncation
through degrees 320 and 319, their tails are at most B*4*2^-320
and B*4*2^-319 respectively. Rescale f_u/R to obtain f_x.

To show the same contours persist throughout the real path, isolate
the four roots uniformly in fixed disks of radius 1/64. Eight real
subintervals of width 1/400 give 32 strict Rouché checks using
interval coefficients; minimum certified margin exceeds 0.0179.
Disks are disjoint from the two contours and each contains its
corresponding endpoint isolation disk. Thus the contour lifts continue
throughout the path, with only a possible global choice of sheet.
For each cycle, the transported period and its derivative overlap
the independently integrated terminal enclosures with precisely one
sign; both signs selected are +1. The negative signs are excluded.
Terminal transported component widths are <2.99e-93 and <2.75e-93.

The certificates provide an independent analytic error-bounded graft
of two independent solutions of the exact order-two equation. They
do not identify a period of a Fermat fourfold or an algebraic
correspondence, do not establish a rational section of this fibration,
and do not transport the rank-20 whole-K3 pencil.

## Replay

Run from the lab root (the checked-in receipt directory is witnesses/):

    python src/kalmar_elliptic_period_enclosure.py --exact witnesses/kalmar-elliptic-fiber-compact.json --json-out /tmp/kalmar-elliptic-period-enclosure.json
    python src/kalmar_elliptic_taylor_transport.py --exact witnesses/kalmar-elliptic-fiber-compact.json --contours /tmp/kalmar-elliptic-period-enclosure.json --json-out /tmp/kalmar-elliptic-taylor-transport.json

The two receipts bind their input files by SHA-256. The direct
enclosure and transport routines are separate from the earlier numerical
quadrature and do not use the collaborator's supplied operator.
