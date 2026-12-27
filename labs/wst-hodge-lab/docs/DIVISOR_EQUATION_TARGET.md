# Explicit equations for the integral divisor: low-degree construction target

**Status:** exact finite arithmetic witness; conditional classical effectivity
argument; no defining equations of the new effective curve yet. This is not a
Lean-qualified geometric theorem or a claim about the general Hodge conjecture.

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

## 3. Smaller ansatz: quadratic/cubic complete intersection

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
