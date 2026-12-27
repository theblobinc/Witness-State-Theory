# Degree-seven Fermat fourfold: integral rank validation

This is an extension of the sextic lab, not a priority claim.
A recent preprint, *The Chaise Longue Theorem*,
[Valency record](https://hub.valency.io/works/W_j27ztzeb_v1),
reports a much broader theorem for prime degrees. We treat the present
calculation as independent finite-case arithmetic validation.

Let X_m be the smooth complex Fermat fourfold of degree m. For m=7,
the rational primitive middle Hodge characters are exactly the tuples
a in {1,...,6}^6 for which the representative residues of k*a have
sum 21 for every k=1,...,6. Enumerating them gives 1860.
Enumerating the 15 perfect matchings of six coordinate slots with
opposite character entries gives a set of exactly the same 1860
characters (the two sets are compared, not just their cardinalities).
The full middle Hodge lattice has rank 1861.

Use the integral plane/Pham calculation of Degtyarev–Shimada,
[arXiv:1405.4683](https://arxiv.org/abs/1405.4683), Thm. 2.2.
Up to a row sign and indexing of translates, each evaluation is the
product of three copies of d(t)=delta_(t,0)-delta_(t,1), evaluated
on the differences of the coordinate labels for that matching, with
an independent offset per pair. All 15*7^3=5145 planes are present,
evaluated on the 6^5=7776 affine generators. The discarded signs
do not affect integral span. The matrix, evaluated directly modulo 7,
has rank 1860; the selected 1860-square minor has determinant 1
modulo 7 and has been replayed independently of the full rank search
(as a standalone matrix). The computed upper bound is the rational
character census. This is the new degree-prime check; it is not an
inference from the absence of a rational support deficit.

For primes p other than 7, work over an algebraic closure of F_p.
The discrete Fourier transform on (Z/7)^5 is invertible since its
order is a unit. For a fixed matching, the full group of translates
of the plane separates the Fourier support. On a supported character
the Fourier coefficient is a power of 7 times three factors
1-zeta^a, each nonzero because zeta has order 7 and 1<=a<=6.
Thus the plane translates span the character directions of that
matching in every characteristic p != 7. Their union has size 1860.
Restriction from all 7^5 labels to the affine labels {0,...,5}^5
does not lower the rank: on the full-label row functions each
coordinate orbit sum vanishes, so a label 6 is recovered as minus
the sum of labels 0 through 5. This follows directly for the
first-difference product, and is valid integrally. Rank is unchanged
under extension of F_p to its algebraic closure. Hence the primitive
evaluation rank is 1860 at every prime.

The extra column pairing with a degree-one plane is independent:
h^2 is an integral sum of seven planes (cut the Fermat equation
by two paired linear equations and factor the remaining binomial),
has zero primitive evaluations, and plane pairing 1. The full
evaluation rank is therefore 1861 at every prime. The integral
generation of the homology by the affine Pham translates and one
degree-one plane, as in the sextic argument, implies that reduction
of the plane subgroup surjects onto the Hodge lattice modulo every
prime. Since it already spans rationally, its quotient in the
Hodge lattice is finite, and no prime divides its order.

This is the same classical comparison-based proof pattern as in
EXPLICIT_INTEGRAL_SPANNING.md, with the good-prime Fourier argument
replacing the original discriminant computation. The finite rank
certificate is qualified by exact replay, not yet by Lean; external
review of the mathematical argument remains welcome.

Replay:

    PYTHONPATH=src python src/fermat_septic_rank.py /tmp/septic.json
    cmp witnesses/fermat-septic-rank.json /tmp/septic.json

The witness stores selected row and column indices, determinant
and reduced matrix hash. No dense binary matrix is stored.
The next genuinely deficient degrees in the lab census are 8 and 9:
2580 and 2880 primitive characters respectively are not in the
linear-plane support. Those require new nonlinear constructions.
