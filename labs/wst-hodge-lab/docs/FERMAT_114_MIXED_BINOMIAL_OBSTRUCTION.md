# Mixed non-toric complete intersections at degree 114

## New positive construction

Put n=m/2=57, t^57=-2 and i^2=-1. In the Fermat fourfold X^4_114,
take the following three equations:

    x0^2 = t*x1*x2,
    x3^2 = t*x4*x5,
    (x1^57-x2^57)+i*(x4^57-x5^57) = 0.

This is a genuinely mixed degree-(2,2,57) complete intersection in
P^5, not a coordinate-block union or pure monomial parametrization.
It is the even-degree extension of the sextic type-3 construction
(see *More on G-flux and general Hodge cycles on the Fermat sextic*,
eqs. 2.18 and 3.3,
https://scispace.com/pdf/more-on-g-flux-and-general-hodge-cycles-on-the-fermat-sextic-o5e3khtxa0.pdf).
No novelty is claimed for the general construction before checking
Aoki's literature. Its application here provides a genuine equation
search control, not another combinatorial certificate.

Writing A=x1^n-x2^n and B=x4^n-x5^n, the geometric-sum identity
for the first two equations and A^2+B^2=(A+iB)(A-iB) give
F=sum f_j*g_j exactly over Q(t,i). The existing exact CI checker
verifies height three, determinant coefficients 65 and 88 at
p=137 (t=8,i=37), and socle product 103 mod 137 for

    (112,1,58,108,3,60).

This character has NO complementary pair. Nonzero intersection
therefore follows by the classical complete-intersection residue
theorem. This is stronger than a linear or disjoint-block control.

The determinant support can also be identified in full. Replace
the last two rows of the Jacobian determinant by dA and dB; the
linear row transformation contributes a nonzero factor. Then a
row permutation yields the product of the two three-variable
determinants det Jac(f1,g1,A) and det Jac(f2,g2,B).
Each three-variable support is exactly

    T(a)=(-2*a,a,a+57) mod 114, a != 0,57,

by the earlier quadratic-distribution support identity (its
four-variable determinant is a nonzero scalar times x3^56
times this determinant). Nonzero support holds for every choice
of t: the 57 roots of t^57=-2 differ by a 57th root of unity,
which is absorbed by multiplying x1,x4 by an even power of zeta_114,
leaving A and B unchanged. Thus all root choices have the same
support. This gives 12,544 ordered characters, 11,888 of them
having no complementary pair. Under permutations and units they
give 53 orbits, 48 of them with no complementary pair.
These characters are already reachable arithmetically by two d2
surface words joined and canceled at (57,57); the result is explicit
mixed equations and an independent intersection check, not a new
claim of arithmetic closure.

## Stronger negative result: all two-elimination fourfold CIs

The following result excludes an entire class of potential mixed
equations for each of the four remaining degree-114 frontier words.
It is not a generic theorem about arbitrary complete intersections.

Consider arbitrary positive d1,d2 and nonzero complex coefficients
c1,c2, distinguished coordinates z1,z2 and the remaining four
helper coordinates x1,...,x4. Suppose the candidate full CI is

    Z = V(z1^d1-c1*x^e, z2^d2-c2*x^f, h(x)),
    |e|=d1, |f|=d2,

where e,f are arbitrary nonnegative integer vectors; h is an
arbitrary nonconstant homogeneous polynomial in helper coordinates.
There is no degree bound or factorization restriction on h and
no bound on the coefficient field. Assume this full CI is
contained in X^4_m; use its scheme-theoretic fundamental cycle.

### 1. Reduction of the elimination degrees

If d_j does not divide m, at any helper torus point on h=0 the
nonzero values of z_j range over all d_j-th roots and their m-th
powers are not all equal. Holding all other coordinates fixed
contradicts containment of the entire CI in the Fermat hypersurface.
So there are no helper torus points and every component is contained
in a helper coordinate hyperplane. Such a component class is fixed
by scaling that zero coordinate, hence projects trivially onto
every character with all residues nonzero. The same conclusion
holds if some c_j=0. Consequently for a nonzero full-CI projection
we may assume d1,d2 divide m.

For d_j|m the independent d_j-th root rotation of z_j preserves the
full CI. The character restriction must therefore be trivial,
i.e. d_j divides a_zj. For each of the four degree-114 seeds, no
coordinate is divisible by 19. Hence d1,d2 can only be 1,2,3,6.

After eliminating z1,z2 the residual polynomial is

    R(x)=sum_i x_i^m + c1^(m/d1)*x^(m*e/d1)
                      + c2^(m/d2)*x^(m*f/d2).

Every irreducible factor of h divides R: every projective helper
point of h=0 lifts to the two monomial equations over C, so
containment implies R vanishes there. This argument does not
require an explicit decomposition F=sum f_j*g_j.

### 2. Large-prime factor-orbit lemma

Let m=p*q, p prime and p>q, and suppose R is homogeneous of degree
m in C[x1^p,...,x4^p], with at least three nonzero pure terms x_i^m.
Then **every irreducible factor of R belongs to C[x1^p,...,x4^p]**.

Proof: G=(mu_p)^4 acts on irreducible factors up to scalar. If
a factor f0 has a nontrivial orbit, its size is at least p;
since the product of all distinct orbit factors divides R,
the degree s of f0 is at most m/p=q<p. On every coordinate
axis i where R has a nonzero pure term, f0 also has a nonzero
term x_i^s (by evaluation on that axis). The differences of
exponent vectors between three such pure terms span rank two
over F_p, since s is a unit mod p. The stabilizer of f0 up to
scalar must annihilate these two independent differences; hence
the orbit has size at least p^2, contradicting deg R=m<p^2.
Thus every factor is fixed up to scalar. All its monomial
exponents have the same residue vector mod p. A nonzero entry
of this residue vector implies a common variable factor, which
cannot divide R with its three surviving pure terms. Therefore
the residue vector is zero and f0 belongs to the stated subring.

Apply this lemma with p=19, q=6: the residual polynomial R is
in the 19-power subring, because d_j divides 6. At most two of
the four pure helper terms can disappear. If exactly two disappear,
both added monomials are pure and cancel distinct helper powers.
Each eliminated coordinate then forms a complementary linear
pair with its canceled helper coordinate (factor the monomial
binomial; all roots have m-th power ratio -1). The two remaining
helper powers sum to zero and factor into linear pairs as well.
Every component is a paired linear plane. Such a CI cannot
support any of the no-pair seed characters. Otherwise at least
three pure terms survive and the lemma applies, showing even
an arbitrary h (including repetitions of factors) belongs to
the 19-power subring up to a scalar.

### 3. Exhaustive diagonal-character test

The last equation h is now fixed under independent mu_19
rotations of the helper coordinates. In additive exponent
notation, let k_i=(m/19)*b_i for arbitrary b_i in Z/19.
Extend these rotations to the eliminated coordinates by

    k_z1=(m/(19*d1))*sum_i e_i*b_i,
    k_z2=(m/(19*d2))*sum_i f_i*b_i.

All quantities are integers because d_j divides m/19.
The binomial equations scale by common scalar factors, so
every such rotation stabilizes the full CI. Triviality of the
character on these elements is equivalent to

    a_xi + (a_z1/d1)*e_i + (a_z2/d2)*f_i = 0 mod 19

for each helper i. No coefficient values enter this necessary
condition.

The executable exhausts all 15 choices of unordered distinguished
coordinate indices (the two equation roles are symmetric), every
divisor d_j of 114 dividing the corresponding a_zj, and every
composition of d_j into four nonnegative exponents. It tests
both equations jointly, with no disjointness assumption.

| Character | Patterns tested | Congruence matches |
| --- | ---: | ---: |
| (1,7,78,79,86,91) | 3860 | 0 |
| (1,13,43,72,103,110) | 3860 | 0 |
| (1,13,43,80,102,103) | 3860 | 0 |
| (23,41,64,66,71,77) | 3860 | 0 |

All four words are all-unit Hodge, have no complementary pair,
and have no residue divisible by 19. The zero counts are exact
integer computations. The proof is a geometric stabilizer argument
rather than absence of a modular residue coefficient. Thus no
full CI of the displayed two-elimination type, over ANY coefficient
field, can have a nonzero projection onto the four frontier
characters. This does not exclude an individual irreducible
component of a reducible CI: the stabilizer may permute those
components. Nor does it exclude equations involving both eliminated
variables in the last equation, or general mixed equations with
no monomial elimination structure.

The method extends to degree m=p*q with p>q, and characters with
no coordinate divisible by p, subject to the same two-elimination
hypotheses. It gives a rigorous prefilter for future large-prime
Fermat search rather than a universal Hodge statement.

## Replay

Requires the previous fermat_exact_ci_search.py in the Python path.

    python3 src/fermat_mixed_binomial_search.py --json-out fermat-114-mixed-binomial-search.json
    python3 -m unittest -v test_fermat_mixed_binomial_search.py

The exceptional beta cycle itself is still not explicit. Since the
four frontier classes and beta are linked by the established
correspondence bridges, this excludes an attractive direct seed
equation family but supplies no missing cycle. Next viable equation
targets are CI constructions with coupled nonlinear eliminations
and non-CI components whose individual projector classes can be
certified. The classical residue and diagonal cycle-action
arguments are mathematical, not newly kernel-verified Lean theorems.
