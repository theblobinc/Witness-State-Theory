# Local saturation of the selected Fermat sextic cycle lattice

2026-12-27. Scope: the specific 1752-generator lattice L from the translate
basis certificate. This is not a claim that the entire integral algebraic
cycle lattice has been generated. Geometry relies on the published
complete-intersection residue comparison and integral vanishing-cycle
theorem. No new general Hodge-conjecture proof is claimed.

## 1. Exact integer Gram and local Smith form

The full raw intersection matrix is computed from all twelve integer
coefficient components of the translated residues, using sparse integer
matrix products and the complementary-character pairing. All nonconstant
components vanish exactly. The rational primitive correction d_i*d_j/6
is restored, and division by 6^7 is checked entry by entry. An explicit
bound on every intermediate product excludes int64 overflow. The matrix
is symmetric with 1751 verified self-intersections (21, 66, 120 by family),
and h^2 has degree 6. The maximum absolute entry is 120.

Local Smith computation modulo p^k uses elementary row and column
operations at unit pivots; when no unit is left it divides the remaining
block and modulus by p. Unresolved invariants are errors, never counted
as zeros. The matrix need not be square. Precision 30 at 2 and 19 at 3
completely resolves the Gram valuations; their sums are 1740 and 2493,
matching the earlier exact discriminant. Initial precision 20 at 2 was
insufficient (a valuation-20 invariant), hence the larger precision.
Small examples are independently checked with SymPy exact Smith form.

## 2. Ambient integral inclusion

Reference: *More on G-flux and general Hodge
cycles on the Fermat sextic*, JHEP 06 (2024) 046,
https://doi.org/10.1007/JHEP06(2024)046, especially (2.13), (2.20),
(2.27), (2.28), (5.12)–(5.13), and Theorems 1–2.
The paper's theorem already proves the rational and Z[1/6] cases; it
uses a different selection of algebraic generators. Its denominator
bounds for that selection need not hold for our specific basis.

Use the affine chart x_5=1. Its 5^5 vanishing cycles map onto primitive
middle homology, and adjoining one actual plane P of degree one gives
generators of the full integral middle homology. This is an integral
generating presentation, not an independent 3126-element basis. The
full middle Betti number is 2606 (Euler characteristic 2610 minus the
four non-middle Betti numbers). Integral Poincare duality identifies
cohomology with the dual of this homology; the middle pairing is
unimodular.

The matrix M records the pairings of the selected algebraic generators
with these 3126 ambient generators. Since restriction to the dual of a
surjective generating map is a split integral injection, the nonzero
Smith invariants of M are precisely the inclusion invariants of L into
ambient cohomology, not just the Gram Smith invariants. The first 3125
columns are values of the exact period formula (2.27), with a uniform
choice of sign of the vanishing cycles. The last column records the
intersection with the selected plane P. The last row, for h^2, is zero
on vanishing cycles and one on P. Use the negative vanishing generator
convention to absorb the common residue-normalization sign fixed by
(2.20).

### Removing Gamma constants exactly

Write a_i in 1..5 with sum 18, and n_j for its multiplicities.
Using duplication and reflection, put g=Gamma(1/3). Then

    Gamma(1/6) = 2^(-1/3) sqrt(3) g^2 / sqrt(pi)
    Gamma(1/3) = g
    Gamma(1/2) = sqrt(pi)
    Gamma(2/3) = 2 pi / (sqrt(3) g)
    Gamma(5/6) = 2^(4/3) pi^(3/2) / (sqrt(3) g^2)

The exponent of g is 2*n_1+n_2-n_4-2*n_5 = 0, and the exponent
of pi is 3. Hence the product/pi^3 is the algebraic number

    c^(-n_1+4*n_5+3*n_4) (sqrt(3))^(n_1-n_4-n_5)

where c^3=2 and sqrt(3)=2*mu-i, mu=e^(pi*i/6).
The common denominator 27 clears negative powers of sqrt(3).
The residue comparison coefficient is det(Jac)/(3(2pi i)^2) up to
the common sign; its magnitude follows also from the pairing formulas
and the chosen linear period normalization. After insertion in (2.27),
the exact numerator is i times the above algebraic Gamma factor times
the residue coefficient and the six root differences. The overall
denominator, after clearing by 27, is 27*48*6^5.
The implementation retains all coefficients in the twelve-dimensional
integral ring, then checks all nonconstant components vanish and all
periods are integers. Every vanishing-cycle entry equals -1, 0, or 1.
The bound on every intermediate sum is 20901888.

## 3. Independent ambient consistency checks

The affine Pham form in our indexing is S^(tensor 5) plus its transpose
where S has diagonal 1 and first superdiagonal -1. Add the plane row
and column. The ambient generating Gram B and the enlarged pairing
matrix [[B,M^T],[M,G]] both have rank 2606 modulo 2 and modulo 3.
These checks use independent bit-packed field eliminators instead of
the local Smith routine. They are consistency checks, not by themselves
a proof of the integral period comparison. See also Pham/Looijenga and
Lairez, *Computing periods of hypersurfaces*, arXiv:1803.08068,
Section 4.5, for the integral generating presentation.

## 4. Index and integral Hodge lattice

The full ambient inclusion Smith valuation distributions are:

| valuation | 2 | 3 |
|---:|---:|---:|
| 0 | 1744 | 1219 |
| 1 | 4 | 471 |
| 2 | 1 | 53 |
| 3 | 2 | 7 |
| 4 | 0 | 2 |
| 9 | 1 | 0 |

The sums are 21 and 606. The earlier exact discriminant excludes all
other primes. Conditional on the integral generation and comparison
theorems this computes the entire saturation index of the selected L:

    [Sat(L):L] = 2^21 * 3^606
    disc(Sat(L)) = 2^1698 * 3^1281.

Because P has degree one, passing to the primitive degree-zero kernels
preserves this index. Orthogonally adjoining h^2 to the primitive
saturation has index 6 in the full saturation, giving primitive
discriminant 2^1699 * 3^1282.

This computes the index of the selected lattice only. It does NOT
compute the index of the subgroup generated by all algebraic cycles;
divided classes may or may not be algebraic integrally.

## 5. Explicit division certificates

The independent bit-packed solver returns a nonzero dependency of
period rows at each prime, verifies every integer pairing is divisible
by that prime and verifies self-intersection is divisible by its square.
The coefficients in the chosen independent L basis are not all divisible
by the prime. The witness therefore specifies classes in Sat(L) outside
L, using the same ambient comparison assumption. Row numbers are zero
based in the translate certificate order, with the final row h^2.
The primitive correction subtracts the indicated integral multiple of
h^2 or the selected degree-one plane without changing the class modulo L.
The p=2 witness uses 24 terms, divided squared norm 1260 and degree 72;
subtracting 12 h^2 gives primitive square 396. The p=3 witness uses 53
terms, divided squared norm 61 and degree 1; subtracting P gives
primitive square 82. These are not claims of algebraicity of the halves
or thirds.

## 6. Reproduction and storage

Dependencies: Python, NumPy and SciPy (exact bounded integer arithmetic),
SymPy for small independent unit-test checks. From the lab root, with
previous certificates available:

    PYTHONPATH=src python src/local_smith.py witnesses/translate-basis-certificate.json witnesses/exact-discriminant.json /tmp/raw-gram.npy /tmp/local-smith.json
    PYTHONPATH=src python src/vanishing_periods.py witnesses/translate-basis-certificate.json /tmp/raw-gram.npy /tmp/ambient-periods.npy /tmp/ambient-periods.json witnesses/exact-discriminant.json
    PYTHONPATH=src python src/division_witness.py /tmp/raw-gram.npy /tmp/ambient-periods.npy /tmp/division-witness.json
    PYTHONPATH=src python -m unittest discover -s tests -v

The binary matrices are regenerable scratch outputs, approximately 24
and 42 MB, and should not be committed. Compact JSON receipts pin the
little-endian signed 64-bit row-major hashes and numerical results.

Next: enlarge the generating set with additional genuine cycle
translates; compute the image of candidate geometric cycles in the
finite quotient Sat(L)/L; determine whether all quotient generators
can be realized by integral algebraic cycles. Formal Lean verification
of the geometry and integral period theorem is still outstanding.
