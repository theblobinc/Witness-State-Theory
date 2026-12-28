# Signed totient deformation: Kummer boundary and obstruction to divisor transport

December 28, 2026. Inspired by the supplied collaborator archive
totient_seashell_lean.zip (SHA-256
8891de5333a2778c315fccfc3ae680588bed035eb14a334cb15af4fc3cdf8fcc).
Its Lean source SHA-256 is
13eb7aefe636aaeee1add40c083b8bc5169b8e02237252c95d310e4ac294bd26.
This note extends the signed recurrence; it is not a proof of the Hodge conjecture.

## Constructive recurrence

The new independent WST Lean module HodgeKalmarTwistedRecurrence.lean
defines a total function K_z(n) on natural numbers, with K_z(0)=0,
K_z(1)=1 and for n>1

    K_z(n)=z sum_{d|n,d>1} phi(d) K_z(n/d).

Well-founded recursion terminates since n/d<n for d>1. The kernel
verified both its recurrence and uniqueness for every integer z; the
two printed axiom lists contain only propext, Classical.choice and
Quot.sound. This strengthens the collaborator's uniqueness-only
specification. The Python stage uses the corresponding polynomial
recurrence in a formal variable z. At z=+1 it reproduces the exact
previously verified nine unsigned 5x5 grids.

## The signed boundary is a Kummer surface

For distinct primes p,q write the formal divisor-weight series

    G_p(x)=(1-x)/(1-px)
    G_q(y)=(1-y)/(1-qy)
    F_z(x,y)=1/[1-z(G_p(x)G_q(y)-1)].

The first two formulas are the generating functions for phi(p^i),
phi(q^j), respectively, including phi(1)=1. Multiplicativity gives
the two-variable formula by formal convolution; all denominators have
constant term 1. At z=-1 the series separates:

    F_-1=(1-px)(1-qy)/[(1-x)(1-y)].

After taking the 5x5 coefficient box, its polynomial is exactly A_p(x)A_q(y),
where A_l(t)=1+(1-l)(t+t^2+t^3+t^4).

Each quartic is separable with nonzero leading coefficient. Their roots
are finite, four distinct on either axis. In the double cover of P1 x P1,
the signed branch is the union of four vertical and four horizontal
lines, with 16 transverse crossings. Its singular double cover
w^2=A_p(x)A_q(y) is the quotient of the genus-one double covers
E_p: u^2=A_p(x) and E_q: v^2=A_q(y) by simultaneous deck involution,
via w=u v. After choosing branch points as origins over Qbar the
involutions are [-1]. Resolve the 16 A1 singularities: this is the
Kummer K3 of E_p x E_q. Both curves have rational points at coordinate
zero. Each individual branch root is over a number field of degree
at most four; each crossing and its exceptional curve are defined
over the compositum of two such fields, of degree at most 16.
This supplies actual boundary divisors over number fields, not divisors
on the original unsigned smooth surface.

## Exact geometric Picard rank of the resolved boundary

For each pair the script finds an odd good prime with one elliptic curve
ordinary and the other supersingular. These properties are preserved
by extension and isogeny; a hypothetical isogeny over Qbar would
specialize after a finite extension at that good prime, which is
impossible. Thus Hom(E_p,E_q)=0 over Qbar for all nine pairs.
The standard product-abelian-surface formula gives rho=2, and resolving
the Kummer quotient adds 16 independent exceptional classes, so
rho=18 on each resolved signed boundary (paper-level algebraic
geometry using exact arithmetic witnesses).

| Pair | Good prime | trace E_p | trace E_q | Boundary rank |
|---|---:|---:|---:|---:|
| 2,3 | 73 | 4 | 0 | 18 |
| 2,5 | 19 | 1 | 0 | 18 |
| 2,7 | 11 | 4 | 0 | 18 |
| 2,11 | 7 | -1 | 0 | 18 |
| 2,19 | 31 | -10 | 0 | 18 |
| 3,7 | 11 | -5 | 0 | 18 |
| 3,19 | 31 | 7 | 0 | 18 |
| 5,7 | 11 | -3 | 0 | 18 |
| 5,11 | 19 | 0 | -4 | 18 |

## Every branch crossing smooths at first order

Let D be the derivative of the 5x5 branch polynomial with respect to z
at -1. Its class in Q[x,y]/(A_p,A_q) has invertible multiplication matrix:
the 16x16 determinant is nonzero on all nine rows. Equivalently its
value is nonzero at all 16 geometric crossings. An independent
formal-series check uses

    (d/dz)F_z at -1 = F_-1 - F_-1^2.

Write B_l for the degree-four truncation of A_l^2. On the crossings
D=-B_p(x)B_q(y). The multiplication determinant is therefore the
fourth power of each univariate resultant against the corresponding
monic A_l, multiplied together. Both are nonzero; the exact
resultants agree with the determinant calculation. This is a genuine
first-order smoothing parameter for every local A1 equation, not a
numerical period analogy.

## The 24 obvious boundary curves do not transport individually

There is a direct polarization obstruction. Let h be the sum of the
two pullback ruling classes. On the smooth unsigned surface h is
ample (pullback under a finite map of O(1,1)). On the resolved
signed boundary every exceptional curve E is orthogonal to h and
has E^2=-2. Suppose an integral algebraic class L on the smooth
surface specializes to that particular E in a comparison preserving
intersection pairing and relative h. Then L^2=-2 and h.L=0.
K3 Riemann-Roch gives chi(L)=1, so at least one of L or -L has a
nonzero effective representative. Neither can have zero ample
degree. Contradiction.

Likewise the eight rational strict transforms of the ramification
lines have square -2 and ruling pairings (0,1) or (1,0).
If such a class transported algebraically, Riemann-Roch and
positive h-degree would force that sign effective. Zero pairing
with one nef fiber class forces its effective components to be
vertical in the corresponding pencil. The previously checked
unsigned pencils have only irreducible fibers; their fiber classes
have pairing 2 with the opposite ruling. The pairing 1 is impossible.

This is conditional on an intersection- and polarization-preserving
comparison as appropriate for a simultaneous resolution and transport;
no such global comparison or period continuation is asserted here.
It excludes lifting each of these 24 individual classes in that
sense, not arbitrary integral combinations, nor all other classes.
The rank 18 boundary must not be assigned to the unsigned surface.
For the original (2,3) unsigned model the earlier good-reduction
bound rho<=8 already shows a particularly large gap.

The correct next geometric task is to study combinations and their
Noether-Lefschetz/period constraints, and then specify an algebraic
correspondence with an exact nonzero projection to a Fermat orbit.
The four unresolved geometric seeds are not closed by the boundary model.

## Replay

Run from the lab root:

```sh
python3 src/kalmar_signed_kummer_boundary.py --json-out /tmp/kalmar-signed.json
cd ../../campaign/wst435/proj435
lake env lean ../../../labs/wst-hodge-lab/lean/drafts/HodgeKalmarTwistedRecurrence.lean
```

Compare /tmp/kalmar-signed.json with the committed witness JSON.
