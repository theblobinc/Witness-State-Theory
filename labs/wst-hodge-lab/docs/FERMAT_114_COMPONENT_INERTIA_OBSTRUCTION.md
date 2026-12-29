# Degree 114: component obstruction via local Kummer inertia

## Result and scope

The previous two-binomial exclusion addressed full complete intersections,
whose deck symmetry may not fix each irreducible component. This note
excludes **individual surface components** for the same family with
elimination degrees $d,b\mid 6$, but without assuming $d\mid a_u$ or
$b\mid a_v$. The exceptional characters considered are the three seed words
and rho below. The result does not assert a general geometric obstruction
for elimination degrees divisible by 19, arbitrary non-binomial equations,
or arbitrary algebraic cycles.

Let (m=114=6\cdot19), (p=19), and write two distinct eliminated
coordinates as (z_1,z_2) and the four helper coordinates as (y_1,\ldots,y_4).
Take equations
$$
z_1^d=\lambda\prod_i y_i^{e_i},\qquad
z_2^b=\mu\prod_i y_i^{f_i},
\qquad \sum e_i=d,\quad\sum f_i=b,
\qquad d,b\in\{1,2,3,6\},
$$
where the coefficients are nonzero complex numbers. The residual Fermat
polynomial on the helper space is
$$
R=\sum_i y_i^{m}+\lambda^{m/d}\prod_i y_i^{(m/d)e_i}
+\mu^{m/b}\prod_i y_i^{(m/b)f_i}.
$$
A surface component meeting the dense torus must dominate a helper
hypersurface defined by an irreducible homogeneous factor (h\mid R):
the projection forgetting (z_1,z_2) is finite over the helper torus,
of degree (db). Thus this covers any choice of helper-only residual
equation, after taking a surface component. A component inside a coordinate
hyperplane has zero projection onto all the six-entry nonzero characters
here, since the full coordinate-specific diagonal action fixes it pointwise.

## 1. A 19-primary necessary condition for each component

If at least three of the pure monomials (y_i^m) survive in (R), every
irreducible factor (h) has those pure-coordinate terms as well: evaluating
the factorization at each corresponding coordinate point gives nonzero
values of all factors. The polynomial (R) is invariant under
(mu_{19}^4) since all its exponents are multiples of 19.

If the factor orbit of (h) is nontrivial under this diagonal action, it
has at least 19 members, so (deg h\le6). Its nonzero pure terms in
three coordinates then force any diagonal stabilizer of (h) up to scalar
to satisfy two independent linear congruences mod 19 on those coordinate
multipliers (the degree is invertible mod 19). Its orbit would have size
at least (19^2>114), a contradiction. Hence its hypersurface is invariant
under the entire helper (mu_{19}^4).

Lift this group to the full six-coordinate torus by requiring
$$
d t_{z_1}=\sum_i e_i t_{y_i},\qquad
b t_{z_2}=\sum_i f_i t_{y_i}
\pmod {19}.
$$
The inverse factors exist because (d,b\mid6). This is a group action
on the inverse image of (h=0) over the torus. Crucially it commutes with
the deck group (D=\mu_d\times\mu_b), which acts transitively on
irreducible components of the inverse image. Indeed the generic fiber is
a torsor for (D), and the components correspond to the orbits of the
Galois action on this torsor. A transitive abelian permutation group has
regular quotient by its stabilizer, and its centralizer is the same
regular quotient. Consequently every permutation induced by the lifted
19-primary group has order dividing both a power of 19 and (|D|=db).
It is the identity. Each irreducible component is invariant individually.

Therefore the projection of its class onto a character (a) may be
nonzero only if it is trivial on that lifted subgroup, i.e.
$$
 a_{y_i}+a_{z_1}d^{-1} e_i+a_{z_2}b^{-1} f_i=0\pmod {19}
 \qquad(i=1,\ldots,4).
$$

If fewer than three pure terms survive, both eliminated monomials must
be pure in different helper coordinates and cancel their pure terms.
Then (R) is the sum of the other two pure powers. The two binomial
equations and its residual factors split into linear pairs, so the
surface components are paired linear planes. Their character support
requires complementary pairs, which none of the four target words has.

## 2. Local inertia supplies the missing small-prime conditions

The exact mod-19 enumeration in the companion script does not assume any
divisibility of (a_{z_1},a_{z_2}) by elimination degrees. Every surviving
target candidate has both monomials nonpure (each involves at least two
helper variables), so all four pure terms in (R) survive.

Take a helper coordinate (i) with (e_i+f_i>0). The restriction of (R)
to (y_i=0) consists of the three remaining pure powers and at most one
mixed monomial. It is square-free on the remaining projective torus:
if there is a monomial (cN= c\prod y_j^{k_j}), with (\sum k_j=m),
the vanishing partial derivatives on the torus imply
$$
 m y_j^m=-c k_j N.
$$
If some (k_j=0), there is no singular point there; otherwise all ratios
(y_j^m/y_k^m=k_j/k_k) are fixed, so there are only finitely many singular
points in projective space. A repeated factor meeting the torus would
give a curve of singular points. No coordinate itself divides the
restriction, since all three pure terms survive. The case of no mixed
monomial is smooth.

Every irreducible factor (h) restricts to a nonzero homogeneous
polynomial with all three corresponding pure terms. Its restriction
therefore has a noncoordinate curve component; because the restriction
of (R) is square-free, the generic point of such a curve is smooth on
(h=0), and the function (y_i) has a simple zero there while the other
helper coordinates are units (in a projective affine chart).
A small loop around this divisor in the smooth torus base yields the
deck transformation
$$
(z_1,z_2)\mapsto
(\zeta_d^{e_i}z_1,\zeta_b^{f_i}z_2).
$$
Each lift of the loop stays in its original connected sheet-component,
so this transformation fixes each irreducible component. Equivalently
this is the tame inertia subgroup at the valuation of the simple zero,
with other monomials units. This argument does **not** require the full
cover to be irreducible.

Thus a second necessary character condition is
$$
 a_{z_1}e_i/d+a_{z_2}f_i/b\in\mathbb Z
$$
at every helper coordinate (automatic when (e_i=f_i=0)).
This is a congruence modulo 6 after clearing denominators.

## 3. Exact finite check

The script enumerates all 15 unordered pairs of eliminated positions
and every choice of the ordered degrees, followed by every composition
of the degrees into four helper exponents. There are 208,860 patterns
per word. The eliminating-position order convention loses nothing since
interchanging the equations just swaps the ordered degrees and exponent
vectors. Conditions are invariant under unit character multiplication.

| Word | Patterns | mod-19 survivors | Pure-monomial survivors | Inertia survivors |
|---|---:|---:|---:|---:|
| (1,7,78,79,86,91) | 208860 | 11 | 0 | 0 |
| (1,13,43,72,103,110) | 208860 | 19 | 0 | 0 |
| (1,13,43,80,102,103) | 208860 | 22 | 0 | 0 |
| (23,41,64,66,71,77) | 208860 | 11 | 0 | 0 |

Thus reducible splitting does not evade the obstruction in this
specified family. The earlier positive mixed control
((112,1,58,108,3,60)) with elimination positions (0,3) and both degrees 2
remains admissible under both necessary tests, as it should.

Replay:
```sh
python3 src/fermat_component_inertia.py --verify witnesses/fermat-114-component-inertia.json
```

The geometric monodromy argument is classical mathematical reasoning;
the finite search is exact integer arithmetic but does not kernel-verify
the geometric argument in Lean.

## 4. Extension to degrees dividing 114: one large-prime elimination cannot work

The local inertia argument is not inherently restricted to degrees dividing
6. Suppose both elimination degrees divide 114, and both monomials are
nonpure. Then all four pure terms of R survive. For any coordinate where
at least one exponent is positive, the same square-free restriction and
local monodromy proof gives

    a[z1] * e_i / d + a[z2] * f_i / b ∈ Z.

Each target entry is nonzero modulo 19. If exactly one degree d=19d' is
divisible by 19 (and 19 does not divide b), clearing denominators in these
conditions modulo 19 forces every e_i divisible by 19. Its binomial
equation splits into 19 factors of degree d', since

    z1^(19d') - λ y^e = ∏_{η^19=λ} (z1^d' - η y^(e/19)).

Every irreducible component lies in one factor, reducing the elimination
degrees to divisors of 6. Section 3 then excludes the component.

Pure monomial equations split into linear factors immediately. If a pure
elimination and a nonpure elimination with degree divisible by 19 are
present, reduce the pure one to linear. At most one helper pure term
cancels. For coordinates where the nonpure exponents are positive, the
residual restriction has at least two surviving pure terms and no mixed
term: it is a sum of two or three nonzero pure powers (the coefficient of
the pure helper power can change). Such a polynomial is square-free on
the torus. Each homogeneous helper factor restricts with the same pure
terms, giving the same transverse simple-zero locus and inertia
condition. Again the nonpure exponent vector is divisible by 19 and the
degrees reduce to divisors of 6. If both equations are pure, both reduce
to linear, already covered.

Consequently for this specific model with arbitrary d,b dividing 114,
any surviving exceptional component must have BOTH degrees divisible by
19, BOTH monomials nonpure, and BOTH exponent vectors nonzero modulo 19.
Their local inertia congruences force proportionality:

    a[z1]*(d/19)^(-1)*e_i + a[z2]*(b/19)^(-1)*f_i = 0 (mod 19).

If either vector is zero mod 19 then so is the other, giving another
degree reduction. These remaining two-large-prime cases are NOT excluded
by this note; the 19-primary torus stabilizer argument in Section 1 no
longer applies directly to them.
