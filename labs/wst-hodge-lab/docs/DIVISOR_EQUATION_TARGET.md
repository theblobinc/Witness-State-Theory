# Explicit equations for the integral divisor: low-degree construction target

**Update 2026-12-27:** explicit smooth characteristic-zero equations for the plus and minus representatives have now been found. See [EXPLICIT_DIVISOR_CONSTRUCTION.md](EXPLICIT_DIVISOR_CONSTRUCTION.md) for the exact equations, smoothness certificate, full period comparison and the direct explicit cone. The original search history below is preserved; the former equation-existence caveat has been discharged conditional on the residue-to-Betti comparison. The full geometric Lean theorem and general Hodge conjecture remain open.

## 1. Reduce the size of the target, not the class modulo known curves

On the complex smooth Fermat sextic surface S in projective 3-space, let H be
the hyperplane class. H^2=6, K_S=2H, chi(O_S)=11. The prior integral Hodge
class D has H.D=0, D^2=-234. By the Lefschetz (1,1) theorem, conditional on
the integral period identification already discussed in
[CONE_INTEGRALITY_REVIEW.md](CONE_INTEGRALITY_REVIEW.md), D is the first Chern
class of an integral line bundle. Since H^1(O_S)=0 and H^2(S,Z) is torsion-free,
the integral class determines its line bundle uniquely.

A direct twist D+8H has degree 48, square 150, arithmetic genus 124,
and chi=38. Serre duality and negative degree of K-D-8H give h^2=0, so
this is effective. We can do much better.

Search within the coset D+L, where L is the integral span of the known
lines and Aoki, diagonal and weighted curve families, using the negative
definite primitive pairing. Use single and pair moves in the exact
scaled Gram matrix (common denominator 31104); choose a good coset
representative, not claim a global minimum. The reproducible 300-trial
heuristic in src/divisor_shift_search.py reaches primitive square -12 at
trial 107 (zero-based), starting at -234. Its 44-unit L1 shift is
recorded in witnesses/divisor-small-shift.json. The signed known-curve
divisor C (37 nonzero summands) has degree 12. Every summand has explicit equations in the
12-dimensional coefficient basis of Q(mu,c), mu^4-mu^2+1=0 and c^3=2.
The exporter checks the polynomial factor identities and Jacobian
determinants of the transformed equations.

Define

    E+ = D + C - H,
    E- = 2H - E+ = 3H - D - C.

Both have degree 6, primitive square -12 and full square -6. Adjunction
gives arithmetic genus 4. Riemann–Roch gives chi(O(E+))=chi(O(E-))=2.
By Serre duality,

    h^0(E+) + h^0(E-) = 2 + h^1(E+) >= 2.

Consequently at least one is represented by an effective Cartier
divisor E, whose Hilbert polynomial in P^3 is 6t-3. No assertion of
irreducibility, reducedness, smoothness, or both classes being effective
is made. The reconstruction has no division: D=E+ - C + H if the
plus class is realized, or D=3H - C - E- if the minus class is realized.
The nonzero order-three coset of D is preserved up to sign.

## 2. A finite equation-construction target

The full list of 324 intersection numbers with signed-family representatives,
converted to **actual effective curves**, is exported for both signs.
Each has degree 6 and intersects the 108 lines as follows: 20 intersection
numbers zero, 68 one and 20 two. We do not assume the intersections are
transverse or that E shares no components with a known curve.

Since the known curves span the primitive rational Hodge space and H
supplies degree, these pairings determine the Hodge class uniquely by
nondegeneracy. Under the integral torsion-free identification, matching
degree and all pairings identifies the integral target. This provides a
verification criterion independent of a proposed equation ansatz.

The Gotzmann expansion of 6t-3 is the sum of six linear binomial terms
(t+1),(t),(t-1),(t-2),(t-3),(t-4) and six constants 1. Thus the
Gotzmann number is 12. The saturated homogeneous ideal of any such E
is 12-regular, and degree-12 sections generate its ideal sheaf.
There are 455 monomials of degree 12 in four variables; the degree-12
ideal has dimension 386. On S, subtract the 84 multiples of the sextic
equation, giving a 302-dimensional subspace of the 371-dimensional
degree-12 coordinate ring of S. These dimensions concern degree 12,
not a minimal number of ideal generators.

A bounded Hilbert-scheme search can therefore use a 302-plane in this
explicit space, enforce Hilbert polynomial/multiplication conditions
and the Cartier condition. Its target intersection constraints can
be imposed without a transversality assumption. For an effective
Cartier candidate E and each known Cartier curve B, the product of
their ideal sheaves is I_(E+B), and Riemann–Roch gives

    P_(E+B)(t) = P_E(t) + P_B(t) - E.B.

Thus each of the 324 prescribed numbers is an exact Hilbert polynomial
condition on the product ideal. Their constant terms are supplied in
witnesses/divisor-equation-target.json. This is a bounded algebraic
search specification, not an actual point of the Hilbert scheme.
Existence follows from the conditional effectivity argument; equations
of a specific point still must be extracted.

## 3. Quadratic/cubic complete intersection (historical search stage)

For an integral representative this form is necessary, as derived below.
The new explicit construction now realizes a smooth integral representative;
the following paragraph records the earlier search perspective.

A degree-6 genus-4 (2,3) complete intersection would be a convenient
representative, but this ansatz does not cover arbitrary effective Cartier
divisors. Write q,g homogeneous of degrees 2,3. Require regular sequence
and F=qA+gB (deg A=4, deg B=3). For each of the 20 lines with target
intersection length 2, if the candidate contains no such line and q
does not vanish identically on it, the restriction g|line must be in the
two-dimensional space q|line times binary linear forms. This gives 40
linear conditions on the 20 cubic coefficients for fixed q. Four linearly
independent trivial cubics q*x_i always solve them; a genuine additional
cubic requires matrix rank <=15.

src/divisor_quadric_screen.py implements the necessary restriction
condition and exact modular rank. The diagonal quadric screen over F_13
uses mu=2 and tests all 2380 projective diagonal quadrics for each sign.
125 contain at least one designated line and are deferred. Of the
remaining 2255, 2251 have rank 16; the four rank-15 survivors are the
coordinate squares x_i^2. No new representative was found in this
screen. It does NOT exclude characteristic-zero solutions, general
quadrics, reducible candidates, or candidates sharing a designated
line. Next search non-diagonal quadrics using rank-minor equations and
independently check any candidate's exact polynomial containment,
purity and full intersection/period witness.

## 4. Lean and verification gates

lean/HodgeDivisorData.lean is generated by src/export_divisor_lean.py.
It requests kernel reduction (decide, not native_decide) of the 216
shifted coordinates and 216 coordinates of the independent 3D relation,
144 Pham relations for both vectors, degree and RR/genus arithmetic;
the numerical effectivity disjunction is proved from an explicitly
supplied natural-number cohomology-dimension identity. The generated
summands are exact Python-derived integer data; their geometric
interpretation is not proven by the Lean module.

lean/HodgeConeGeometry.lean adds a universal homogeneous join identity,
ideal containment and a rational nonzero-multiple extension lemma with
explicit hypotheses. These do not implement projectivization or a
Chow-to-Betti theory.

Full formalization still needs actual projective schemes, Cartier
divisors, integral Betti cycle classes, the Pham presentation and
residue comparison, the Lefschetz (1,1) theorem, RR/Serre duality,
proper pushforward/flat pullback for the cone and lattice spanning.
Do not replace these with unrestricted axioms and call the result a
formal Hodge theorem. The revised sparse arithmetic module has now compiled on Production-4
with 29 audited declarations; cone geometry, the concrete quotient
coordinate-ring morphism, and its affine Spec morphism are also qualified. See [LEAN_QUALIFICATION.md](LEAN_QUALIFICATION.md)
for exact source-bound receipts and precise scope. The full geometric
formalization remains outstanding.

Replay:

    PYTHONPATH=src python src/divisor_equation_target.py witnesses/divisor-small-shift.json /tmp/target.json
    cmp /tmp/target.json witnesses/divisor-equation-target.json
    PYTHONPATH=src python src/divisor_quadric_screen.py /tmp/target.json /tmp/quadric.json
    cmp /tmp/quadric.json witnesses/divisor-quadric-screen.json
    PYTHONPATH=src python src/export_divisor_lean.py
    PYTHONPATH=src python -m unittest discover -s tests

References: Aoki and Shioda, *Correction and Supplement to the Paper
“Generators of the Néron–Severi Group of a Fermat Surface”*, Comment.
Math. Univ. Sancti Pauli 59 (2010), 65–75; Schütt, Shioda and van Luijk,
*Lines on Fermat surfaces*, J. Number Theory 130 (2010),
https://doi.org/10.1016/j.jnt.2010.01.008 (rational vs integral generation
context; the coprime-to-6 result does not apply directly to sextics).

## 5. Non-diagonal quadric screen and entire binomial family exclusion

The extended F13 screen enumerates the union of all projective
quadrics with at most three nonzero monomials, all quadrics with
coefficients in {0,1,-1} up to scalar, and all diagonal quadrics.
The two binary-cubic restriction equations are implemented in
src/divisor_quadric_fast.cpp with exact modular row reduction;
src/divisor_nondiagonal_screen.py independently replays all surviving
ranks using the existing Python checker. No C++ binary is published.

For each sign the 48,494 canonical quadrics give the same distribution:
1,135 containing a designated line (deferred); 44,807 rank 16;
2,552 rank at most 15. Among survivors there are four rank-one,
2,542 rank-two, zero rank-three, and six rank-four quadrics.
The rank-at-least-three candidates and SHA-256 of the full ordered
survivor list are recorded in the compact JSON witness. The rank-four
candidates all have the shape x1*x2 + k*x0*x3 with k^6=-1 in F13.

There is a characteristic-zero argument excluding the **entire
nonzero-k binomial family**, not just these finite field residues.
Parametrize the smooth quadric by
x0=ac, x1=ad, x2=bc, x3=-k^(-1)bd. Restricting F gives

    (a^6+b^6)c^6 + (a^6+k^(-6)b^6)d^6.

If k^6=1 this factors as the product of a^6+b^6 and c^6+d^6;
all components are known Fermat lines. No integral sum of these
components can realize the nonzero order-three divisor coset.
If k^6 != 1, over C(a/b) the polynomial in c/d has the form
T^6 + (a^6+k^(-6)b^6)/(a^6+b^6). At a simple zero of the
numerator the denominator is a unit, so Eisenstein over the
corresponding discrete valuation ring proves irreducibility.
There is no vertical fibre component (the two coefficients have no
common zero). The (6,6) curve is irreducible, of projective degree 12,
so cannot contain an effective degree-six curve. This rules out the
full indicated binomial family in characteristic zero.

Rank-one/two quadrics and deferred candidates are not resolved by this
argument; general non-diagonal characteristic-zero quadrics, non-CI
curves and the bounded Hilbert-scheme construction remain open.
No explicit new divisor equation is claimed.

## Integral representative reduction to a (2,3) complete intersection

This narrows the geometric search **if the effective degree-six genus-four
representative is integral**. It does not justify assuming that it is
integral, reduced, or irreducible. The same argument also excludes a
representative scheme contained in a plane without an integrality
assumption.

Let E be either effective Cartier representative from the RR pair, so
deg E=6, E^2=-6, arithmetic genus 4. If its scheme were contained in a
plane, the corresponding hyperplane divisor H would contain E.
Since H and E have degree 6 and every nonzero effective divisor has
positive degree, H-E would be zero. But H^2=6 differs from E^2=-6.
Thus the scheme is nonplanar.

Suppose E is integral. A Cartier divisor on a smooth surface is
Gorenstein, with dualizing sheaf omega_E=(K_S+E)|_E=O_E(2H+E).
Its degree is 6. For j=2,3, omega_E(-jH) has negative degree
(6-6j). On an integral projective curve a negative-degree line bundle
has no nonzero sections; curve Serre duality thus gives
H^1(E,O_E(jH))=0. Curve Riemann--Roch yields h^0(O_E(2H))=9 and
h^0(O_E(3H))=15. The restriction maps from the 10-dimensional
quadrics and 20-dimensional cubics respectively have kernels of
dimension at least 1 and 5. A quadric q in the first kernel is
irreducible, because an integral nonplanar curve cannot be contained
in the union of two planes (or a double plane). The subspace q times
linears has dimension 4, so a cubic c in the second kernel exists
outside that subspace. Thus (q,c) is a regular sequence with
complete-intersection curve of degree 6 containing E. This curve is
pure, and E has the same degree; their generic lengths coincide,
so the inclusion is equality (unmixedness excludes a finite-length
difference). Therefore every integral effective representative must
be a (2,3) complete intersection, including a possible singular
irreducible quadric.

This promotes the (2,3) search from a convenient ansatz to a necessary
search for the integral case. It leaves reducible and nonreduced
representatives, and their possible planar components, genuinely open.
It does not eliminate the remaining characteristic-zero quadrics.
The geometric Riemann--Roch, Serre duality, adjunction and purity results
used here require their usual hypotheses and are not formalized by
the numerical Lean bridge.

## Exact line-component exclusion (both effective signs)

For each of the 108 known Fermat lines L, the target intersection E.L is
0, 1, or 2. If L occurs with multiplicity m, write E=mL+R where R
does not contain L. Since L^2=-4 and 0 <= R.L <= deg R=6-m
(the upper bound follows by intersecting R with a general plane
through L), E.L <= 6-5m. Hence m=1 and a line with E.L=2 cannot
occur at all. A target made entirely of known lines is already
excluded by its nonzero order-three coset.

For a hypothetical nonempty set S of line components and any known
line J outside S, positivity gives
E.J >= sum_{L in S} L.J. Whenever the inequality fails, J is forced
to be in S. Iterate this monotone rule starting from each of the
88 possible single line components. There is no loss of candidates:
every actual component set must contain the closure of each of
its members.

The 108 x 108 incidence matrix is independently reconstructed
directly from the exact linear equations. Edges encode
x_j=mu^k x_i with mu a primitive twelfth root; a connected component
of the union graph has one free coordinate exactly when all cyclic
exponent sums vanish. Two distinct lines meet iff there is one free
coordinate. Distinct intersecting lines have local intersection
multiplicity one on the smooth surface, and self-intersection -4.
Each line meets 22 others, an additional incidence check.

For **each** sign, all 88 starts are excluded: 40 force an impossible
line with E.J=2 (possibly also exceeding the degree budget); the other
48 exceed the five-line budget. The only feasible component set is
empty. All forced chains are stored in
witnesses/divisor-line-components.json. The 20 lines whose target
intersection is two and which were used in the quadric restriction
screen cannot be components of E, whether or not q contains them.

Thus neither effective representative has any of the 108 known
Fermat lines as a component, even if reducible or nonreduced.
This is conditional on the exact target intersections and the
classical lattice comparison. It does not show that E is integral:
degree partitions without line components remain possible, including
2+4 and 3+3 or multiple components of degree >=2.

References for the curve RR and duality step:
Stacks Project, tag 0BS6, https://stacks.math.columbia.edu/tag/0BS6;
effective Cartier divisors, tag 01WQ,
https://stacks.math.columbia.edu/tag/01WQ.

The 176 forced chains and coverage checks were also exported to
lean/HodgeLineComponentData.lean, which compiled with kernel decide
(26 audited declarations, 2 axiom-free, other 24 standard propext,
no native_decide or sorryAx). This qualifies the finite chain data,
not the geometric comparison or the general implication for divisors.
