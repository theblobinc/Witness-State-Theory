# Seed-cycle purity and independent intersection normalization

**Scope:** classical mathematical argument for the three explicit seed schemes
already used by the sextic lab, backed by exact polynomial checks. This is
not a Lean certificate of scheme theory or a new proof of the Hodge conjecture.

## 1. Triangular presentation

Work over a characteristic-zero field K containing m, r, i with
m^6 = -1, r^3 = 2, i^2 = -1, e.g. C. Let a,b,c,d,e,f be the homogeneous
coordinates and X the smooth Fermat sextic in P^5_K. The equations below
are the first factors of the existing complete-intersection certificates,
up to permutations and multiplication by a unit. The second factors
certify F = sum f_j g_j, so each scheme is contained in X.

| Seed | Free variables | Successive monic equations |
|---|---|---|
| Linear | b,d,f | a = m b; c = m d; e = m f |
| Aoki–Shioda | b,c,f | a² = r b c; d³ = i(b³+c³); e = m f |
| Type 3 | b,c,f | e³ = i(b³+c³) − f³; a² = r b c; d² = r e f |

In the cubic relations the original equation is multiplied by -i,
a unit with inverse i. No radical or irreducibility assumption is needed.

For any commutative ring A and monic polynomial p of degree n,
A[T]/(p) is free on 1,T,...,T^(n−1): monic division gives both existence
and uniqueness of the remainder, and p is a nonzerodivisor
even when A has zero divisors (compare the top coefficient).
Apply this three times, with the unintroduced variables still polynomial
variables. The ordered generators thus form a regular sequence, and
the graded quotient is finite free over the three free variables.
The respective module ranks are 1, 6, 12.

In particular the homogeneous quotient has dimension 3. Every minimal
prime contracts to zero in the polynomial base by flat going-down,
and its integral quotient has dimension 3. Thus every projective
component has dimension 2, hence codimension 2 inside X. The regular
sequence also gives a Cohen–Macaulay quotient, without embedded
components. These arguments hold after extension to C. The fundamental
cycle includes scheme multiplicities if needed; reducedness is not asserted.

The Hilbert series follows from the free graded basis:

    H(t) = product_j (1+t+...+t^(d_j-1)) / (1-t)^3.

Its degree is the product of d_j, including multiplicities.
The values are 1, 6 and 12. The Python certificate checks homogeneity,
monicity, triangular dependencies, unit normalization, the original
Fermat factor identity and the Hilbert numerators.

## 2. Independent unprojected and primitive intersection checks

In P^5 the seed Z is a regular complete intersection of degrees d_j.
The conormal map of X into P^5 is locally a direct summand of the
conormal of Z: differentiating F = sum f_j g_j on Z gives
dF = sum g_j df_j. Because X is smooth, the g_j cannot all vanish
at any point of Z. Locally one g_j is a unit, and F replaces f_j
in the regular sequence. Consequently Z is regularly immersed of
codimension two in X, even if Z itself is singular.

The normal sequence is exact:

    0 -> N_(Z/X) -> direct_sum O_Z(d_j) -> O_Z(6) -> 0.

The Chern-class identity gives

    c2(N_(Z/X)) = (sum_(j<k) d_j d_k - 6 sum_j d_j + 36) H^2.

The self-intersection formula for a regular immersion yields
[Z]^2 = integral_Z c2(N_(Z/X)), with integral_Z H^2 = deg Z.
In X, integral_X H^4 = 6. Thus the primitive class
[Z]_prim = [Z] - (deg Z/6) H^2 has square
[Z]^2 - (deg Z)^2/6.

| Seed | Degrees | Degree | c2 coefficient | [Z]^2 | Primitive square |
|---|---|---:|---:|---:|---:|
| Linear | 1,1,1 | 1 | 21 | 21 | 125/6 |
| Aoki–Shioda | 2,3,1 | 6 | 11 | 66 | 60 |
| Type 3 | 3,2,2 | 12 | 10 | 120 | 96 |

These three values agree exactly with the existing residue-based seed
self-pairings. This is an independent check of the normalization and
sign of the three seed **self**-intersections; it is not a proof of
the full residue-to-Betti correspondence or all mixed/projected pairings.

## 3. Qualification boundary and reproduction

    PYTHONPATH=src python -m unittest discover -s tests -p test_cycle_purity.py -v
    python src/cycle_purity.py

The committed witness is source-hash bound to cycle_certificates.py.
The exact arithmetic checks pass; the argument above establishes
seed purity and degree in ordinary mathematics using standard
commutative algebra and intersection theory. The Lean scheme-level
proof of regular sequences, purity, fundamental cycles, normal bundles
and self-intersection remains to be written and qualified. The actual
Chow/Betti comparison, Galois descent and complete geometric spanning
obligations remain open in this lab.

References: Stacks Project, [Cohen–Macaulay rings](https://stacks.math.columbia.edu/tag/00N7),
[flat maps satisfy going down](https://stacks.math.columbia.edu/tag/00HS),
[proper intersections and regular immersions](https://stacks.math.columbia.edu/tag/0AZL),
[Gysin maps for local complete intersection morphisms](https://stacks.math.columbia.edu/tag/0FEZ).
