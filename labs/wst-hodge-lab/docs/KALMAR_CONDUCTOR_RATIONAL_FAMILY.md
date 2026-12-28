# Rational exponent generating functions and conductor-indexed K3s

For distinct primes p,q, put c_ij=K_phi(p^i q^j), where K_phi is
the weighted ordered-factorization recurrence in the supplied K3
prototype. In the ring of formal power series,

```
Phi_p(x) = sum_i phi(p^i)x^i = (1-x)/(1-p*x)
Phi_q(y) = (1-y)/(1-q*y)
C(x,y) = 1/(2-Phi_p(x)Phi_q(y))
       = (1-p*x)(1-q*y)/[1+(1-2p)x+(1-2q)y+(2pq-1)xy].
```

The first identity follows directly from the prime-power totient
formula. For the second, factorization steps are all nonzero
exponent vectors with weights phi(p^a)phi(q^b), and concatenation
takes their formal geometric series. Thus the full exponent-grid
series is rational, as opposed to the Dirichlet series in s. This
extracts a genuine algebraic object from the combinatorics; the
finite truncation remains a deliberately chosen branch model.

For p=2,q=3 the expression is
(1-2x)(1-3y)/(1-3x-5y+11xy). Its 5x5 table is the supplied smooth
K3 branch. The independent recurrence and denominator coefficient
identity are checked over the full 5x5 grid for every pair.

To tie candidate selection (not geometry) to the four remaining
Fermat seed degrees, take all unordered pairs of distinct prime
factors of 70,110,114,168. This yields 9 pairs:
(2,3),(2,5),(2,7),(2,11),(2,19),(3,7),(3,19),(5,7),(5,11).
The corresponding 9 (4,4) branch divisors all passed exact
four-chart resultant and Bezout smoothness checks (36 total),
and their double covers are K3 by the standard formula.
Each has 13 exact local normalized toric period coefficients.
The general CT and tail-bound argument is the same as in the
original K3 toric period lane.

None of these 9 candidates has a certified map/correspondence to a
Fermat residual orbit. Factoring the conductor is a ranking and
parameter-selection mechanism, not a geometric witness.
Next: exact elimination of the multivariate differential system
along the selected pencils, differential-module comparison, and
construction of a nonzero projected algebraic surface correspondence.

Replay:
```sh
python src/kalmar_conductor_surface_family.py --terms 12 --json-out /tmp/kalmar-conductor-surfaces.json
```
