# Arithmetic section and low-degree splitting-graph obstructions

Research checkpoint, 2026-12-28. Nine conductor-indexed Kalmár K3s,
both genus-one projections. This is arithmetic over Q, not a
geometric Picard-rank computation over Qbar.

## 1. Exhaustive projective graph sieve

For a Q-defined graph y=A(x)/B(x), let A,B be homogeneous binary
forms of common degree d (pad with the homogenizing variable when
the actual degree is smaller), with primitive integral coefficient
vector. The branch polynomial on the graph is

    H(X0,X1) = sum T[i,j] X1^i X0^(4-i) A^j B^(4-j).

The pullback of the double cover splits geometrically only if H
is identically zero or is a square up to a constant in Qbar(X).
For nonzero H with rational coefficients this requires even
multiplicities of every root of its binary form, including
infinity. Unique factorization and Gauss's lemma imply
H=c*C^2 with C primitive integral homogeneous and c integral
(the degree is 4+4d). Hence reduction modulo any prime must
give zero or a square up to a scalar. The primitive graph
coefficient vector reduces to a nonzero projective point.
It may acquire common factors or drop degree; the sieve
deliberately includes every such pair, so this cannot evade
the obstruction.

For odd p, enumerate all projective vectors in P^(2d+1)(Fp),
choosing first nonzero coefficient 1. Number of pairs:

    (p^(2d+2)-1)/(p-1).

A necessary quick check is that all nonzero evaluations of H
on P1(Fp) have the same quadratic character, allowing either
sign. For surviving pairs, construct the exact affine polynomial
H over Fp, retain zero, and otherwise divide by its leading
coefficient. If its degree is odd, reject; if even, compute
the unique monic candidate square root recursively from high
coefficients (2 is invertible), and compare its full square.
The homogeneous degree is even, so the affine-degree parity
condition also accounts for infinity. No probabilistic rejection
is used. Independently factor every surviving polynomial in
Python. The C++ sieve was compared against brute-force symbolic
factorization for six small controls, including nonresidue
times a square, zero, and a large-coefficient regression.

The first exploratory implementation passed full table integers
to signed int input. Two tables contain coefficients above that
range. This ingress bug was corrected by reducing every table
entry modulo p in Python, adding strict C++ input validation,
and rerunning both complete sweeps. Only the rerun receipts
are retained. The exact survivor counts and exhaustion status
are from that corrected replay, not the exploratory run.

Results: all 18 projection directions are excluded at both
degree bounds 2 and 3. Across the modular checks (including
the additional prime needed for (3,7), x-to-y):

| bound | projective pairs | character filter retained | exact square survivors |
|---:|---:|---:|---:|
| 2 | 10,473,330 | 2,972 | 1 |
| 3 | 2,573,109,976 | 410,648 | 12 |

All exact survivors occurred for (3,7), x-to-y mod 11; the
entire corresponding search mod 17 has zero survivors. No
rational graph of degree <=3 can split geometrically or lie
in the branch. This does not exclude graphs defined only
over number fields, higher-degree graphs or other divisors.

If a nonconstant split graph of degree d were found, its two
lifts D,D' would each be smooth rational curves, with
D+D'=d*f_x+f_y in the x-to-y convention. Adjunction gives
D^2=D'^2=-2; from the pullback lattice U(2) one derives
D.D'=2d+2, and (D-D')^2=-4(d+2). The latter is a nonzero
anti-invariant divisor orthogonal to both ruling classes.
This explains the geometric importance of the excluded
low-degree candidates, without claiming an upper bound on NS.

## 2. Stronger local-point obstructions to sections of any degree

For an explicit rational base [a:b] and local prime p, choose
primitive p-adic representatives for the other coordinate
[u:v]. The fiber is

    w^2 = sum_j c_j u^j v^(4-j),
    c_j=sum_i T[i,j] a^i b^(4-i).

The base representative is itself primitive at p. The double
cover has square-root line bundle O(2,2); trivializing on
primitive charts means that rational local points have
integral w there (a square root of an integral value is integral).
For any k, P1(Z/p^k) is covered by (u,1), u arbitrary,
and (1,v), v divisible by p. In each chart enumerate all
values modulo p^k and intersect with the complete set of
square residues. If both intersections are empty there is
no Q_p point. This includes the infinity chart and p=2;
no nonsingular-reduction criterion is assumed.

All witness fibers are verified smooth over Q by evaluating
the exact binary discriminant from the earlier receipt at
[a:b]. The genus-one fibration is projective, so a rational
section over Q(base) extends across a rational base point
by the valuative criterion for properness (apply it to the
local DVR of the smooth base). If that fiber has no Q_p
point, it has no Q point, a contradiction.

Results: 16/18 fibrations have explicit smooth fibers with
local obstructions; only two are undecided in this certificate set:

| pair | x-projection | y-projection |
|---|---|---|
| 2,3 | x=2 mod 4 | y=infinity mod 4 |
| 2,5 | not decided | y=65 mod 109 |
| 2,7 | x=2 mod 4 | y=infinity mod 4 |
| 2,11 | x=2 mod 4 | y=infinity mod 4 |
| 2,19 | x=2 mod 4 | y=infinity mod 4 |
| 3,7 | x=2 mod 9 | not decided |
| 3,19 | x=2 mod 27 | y=1 mod 49 |
| 5,7 | x=1/2 mod 16 (homogeneous [1:2]) | y=infinity mod 16 |
| 5,11 | x=1/2 mod 16 (homogeneous [1:2]) | y=infinity mod 16 |

Example original (2,3) at x=2: the affine chart takes only
residue 3 mod 4, and the reciprocal chart only 2 mod 4.
Squares mod 4 are 0 and 1. This is a genuine arithmetic
nontrivial-torsor proof, unlike the previous nonsquare-a4
criterion. In the 16 certified cases the opposite ruling
supplies a rational degree-two divisor on the generic
genus-one curve, hence the index divides 2. A degree-one
divisor class represented by a rational divisor would give
a rational point by genus-one Riemann-Roch, so the index is
exactly 2. The torsor period divides the index and is nontrivial,
therefore the period is also 2. Every rational multisection
has even degree in these cases.

No contradiction with the constant holomorphic differential
gauge: a nontrivial arithmetic torsor and its Jacobian have
the same relative de Rham H^1 after the explicit comparison.
This does not prove geometric sectionlessness over Qbar(base)
or rho=2; a graph over a number field can remove the local
obstruction. It does not by itself give any Fermat Hodge cycle.

## Replay

    g++ -std=c++17 -O3 -Wall -Wextra src/kalmar_graph_square_sieve.cpp -o /tmp/kalmar_graph_square_sieve
    python src/test_kalmar_graph_square_sieve.py --exe /tmp/kalmar_graph_square_sieve
    python src/kalmar_graph_square_sieve.py --exe /tmp/kalmar_graph_square_sieve --discriminants witnesses/kalmar-bifibration-divisor-obstruction.json --degree 2 --json-out /tmp/kalmar-degree2.json
    python src/kalmar_graph_square_sieve.py --exe /tmp/kalmar_graph_square_sieve --discriminants witnesses/kalmar-bifibration-divisor-obstruction.json --degree 3 --json-out /tmp/kalmar-degree3.json
    python src/kalmar_local_section_obstruction.py --discriminants witnesses/kalmar-bifibration-divisor-obstruction.json --json-out /tmp/kalmar-local-section.json

These are exact computational and paper-level mathematical
certificates, not new Lean kernel proofs. The four remaining
Fermat geometric seeds remain open.
