# Localized Thom classes: low-degree construction by finite trivializations

**Status (2026-12-28 UTC):** classical relative cohomological
construction at explicit product/suspension, relative Mayer–Vietoris
and orientation premises. No Lean qualification or complete geometric
cycle-class proof. This isolates the smaller topological interface
needed by [the Cartier comparison](INTEGRAL_CARTIER_CAP_AND_HYPERPLANE.md),
without requiring the full Thom isomorphism in every degree.

## 1. The exact target in degrees two and four

Let \(E\to B\) be an oriented real rank \(r>0\) vector bundle over a
locally path-connected base, with a **finite** open orientation-preserving
trivializing cover. Put \(E^\times=E\setminus 0_B\). On an oriented
fibre \((E_b,E_b^\times)\), identify the relative integral group of
degree \(r\) with \(\mathbb Z\) by the positive orientation generator.
The desired low-degree assertion is
\[
H^j(E,E^\times;\mathbb Z)=0\quad (j<r),\qquad
\Psi:H^r(E,E^\times;\mathbb Z)\cong H^0(B;\mathbb Z),
\]
where \(\Psi(\alpha)\) is the locally constant function of the fibre
coefficients. The Thom class \(u_E=\Psi^{-1}(1)\) is then
uniquely characterized by the positive fibre generator at every
point. Finite trivializations suffice for the smooth algebraic
line and rank-two complex bundles in the sextic and graph-resolution
arguments: algebraic vector bundles are locally free on Zariski
opens, and the quasi-compact algebraic base has a finite cover,
also open analytically. The real fibre orientations are the complex
orientations. Constructing those actual bundle charts and their
analytic comparison in Lean remains a separate prerequisite.

For the normal line over the smooth divisor locus \(r=2\).
For the two hyperplane sections of the sextic and of a reference
plane \(r=4\). We need no all-degree cup-isomorphism theorem to
compare two localized classes in these respective degrees.

## 2. Trivial bundle: relative disk, sphere and suspension

For an arbitrary trivializing open \(V\), the pair is
\((V\times\mathbb R^r,V\times(\mathbb R^r\setminus0))\).
Radial deformation to a disk followed by the inclusion of the
sphere into the punctured disk identifies its singular relative
cohomology with \(H^*(V\times D^r,V\times S^{r-1})\): the maps
on both spaces in the pairs are homotopy equivalences, and the
relative long exact sequence gives the comparison. This does
not require compactness of \(V\).

The disk/sphere pair has a collar, so the quotient comparison
identifies the last group with reduced cohomology of
\((V\times D^r)/(V\times S^{r-1})\), which is the pointed smash
\(V_+\wedge S^r\), with \(V_+=V\sqcup\{*\}\) (a disjoint
basepoint, **not** the one-point compactification). For the collar
pair the quotient is the ordinary iterated reduced suspension model.
The suspension isomorphism gives
\[
H^j(V\times D^r,V\times S^{r-1})
\simeq \widetilde H^{j-r}(V_+).
\]
In particular it is zero below \(r\), and in degree \(r\)
it is \(H^0(V;\mathbb Z)\). Inclusions of a fibre and of a smaller
trivializing open commute with these identifications by naturality.
The orientation normalizes the fibre generator; a linear transition
in \(\mathrm{GL}_r^+(\mathbb R)\) acts as \(+1\) on the fibre group.
Thus the degree-\(r\) description is independent of the choice
of oriented chart. The required formal base case consists of
relative homotopy invariance, collar quotient comparison, and
the suspension isomorphism (or equivalent relative product chain
comparison); no multiplication of cohomology classes is used here.

## 3. Finite gluing using only the lower vanishing and degree r

Write \(B=U\cup V\) with \(U\) the union of the first \(s-1\)
trivializing opens and \(V\) the last open. The overlap has a
trivializing cover of at most \(s-1\) intersections of those opens
with \(V\). Induct simultaneously on the number of cover members.
The base case is the preceding trivial pair; the empty base has
zero cohomology and causes no exception.

Use the relative open-cover Mayer–Vietoris sequence for
\((E,E^\times)\), with the open subpairs over \(U,V,U\cap V\).
For \(j<r\), both the degree-\((j-1)\) intersection group and the
degree-\(j\) direct sum group vanish by induction, hence the ambient
degree-\(j\) group vanishes. In degree \(r\) the precise segment is
\[
0\longrightarrow H^r(E,E^\times)
\longrightarrow H^r(E_U,E_U^\times)\oplus H^r(E_V,E_V^\times)
\xrightarrow{\mathrm{res}_U-\mathrm{res}_V}
H^r(E_{U\cap V},E_{U\cap V}^\times).
\]
By induction and fibre restriction, the kernel on the right is
exactly the pairs of locally constant integer functions on \(U,V\)
agreeing on their intersection. They glue uniquely to a locally
constant integer function on \(B\), even if the opens or overlap
are disconnected. This gives \(\Psi\), and proves uniqueness and
existence of the global Thom class without invoking a five lemma
for the all-degree product map. The method is the low-degree
portion of the standard Thom construction; see [Hatcher,
Algebraic Topology §4.2, Cohomology of Fiber Bundles](https://pi.math.cornell.edu/~hatcher/AT/ATch4.4.pdf#page=23)
and its Mayer–Vietoris induction.

If \(f:B'\to B\) is a bundle pullback with the inherited orientation,
the pullback of the finite cover is still finite and the fibre
coefficients of \(f^*u_E\) are all \(+1\). Uniqueness gives the
pullback rule. The same argument for bundle orientation-preserving
isomorphisms requires no independent scalar normalization.

## 4. Actual section with a singular or nonreduced divisor

Let \(L\) be the actual complex line bundle of the Cartier
divisor, and \(s\) its section. The class
\(\alpha=s^*(u_L)\in H^2(M,M\setminus|D|)\) is a pullback by a
map of pairs. On the reduced smooth divisor locus \(D_i^\circ\),
a tubular-neighborhood equivalence for the oriented complex normal
line and excision identify supported degree-two classes with
the relative group of this normal bundle. Evaluate \(\alpha\)
on a small oriented transverse disk at any point of \(D_i^\circ\).

The local holomorphic section is \(z^{m_i}v(z)\) in an oriented
complex trivialization, with \(v\) everywhere nonzero on that disk.
The map of relative disk pairs has winding \(m_i\). To see the
integer directly, the unit factor can be homotoped through
nonzero boundary values to a nonzero constant by
\(v(tz)\), \(t\in[0,1]\). The power map on the circle lifts the
angle parameter to \(m_i\theta\), hence induces multiplication
by \(m_i\) on the integral orientation generator; the connecting
map from the punctured disk gives the same degree on relative
\(H^2\). There is no passage to rational or de Rham classes.
Consequently the two localized classes agree if their normal
fibre values agree at every point. This is exactly the criterion
used to compare the section's multiplicities with the resolution
pushforward class, once the supported duality/local cap
identification is established.

Forgetting supports in \(L\) and pulling back by the zero section
defines its oriented Euler class. The absolute section and zero
section are homotopic by \(t\,s\), so forgetting the support of
\(s^*u_L\) gives that Euler class. For a complex line the Euler
class of the underlying oriented real plane is \(c_1(L)\). The
complex-line Euler/Chern identification is a standard characteristic
class theorem, not established in the current Lean sources.

## 5. Rank four and the actual hyperplane square

For \(L_1\oplus L_2\), the product of the two fibre Thom
generators is the rank-four positive generator in the ordered
complex orientation. Once the relative cup product and its
support-union comparison are available, pull both rank-two
Thom classes back to the direct-sum total space and cup them:
the support is the intersection of their zero loci, the zero
section of the sum. Fibre restriction and the just-proved
uniqueness identify this product with \(u_{L_1\oplus L_2}\).
Pullback along the zero section then gives
\(e(L_1\oplus L_2)=e(L_1)e(L_2)\), so for two copies of
\(\mathcal O(1)\) the Euler class is \(h^2\). This uses exact
relative cup support semantics (and the product orientation
normalization), not merely the ordinary cup construction in
the current draft.

A transverse pair of actual coordinate sections can now be
compared with that top Euler class by the local complex
orientation and Thom/cap identification. For a reference plane
the local zero count is one positive point; for the fourfold
it is the smooth Fermat surface cut by \(x_0=x_1=0\). These are
the geometrical applications described in the prior Cartier note,
not newly qualified Lean results.

## 6. Concrete formal dependencies

The proof above deliberately narrows the interface to:

1. actual relative singular cochain complexes and long exact
   pair/triple sequences, followed by excisive open-cover
   Mayer–Vietoris;
2. trivial disk/sphere product comparison (collar quotient and
   suspension) and integral fibre orientation;
3. induction on a finite orientation-preserving trivializing
   cover, with the degree-\(r-1\) vanishing ensuring uniqueness;
4. naturality under bundle pullback and the normal-disk local
   winding/degree statement;
5. actual supported dual-cell/singular-cap comparison,
   tubular neighborhood, and the Euler/Chern and relative-cup
   orientation identities.

The [relative pair](../lean/drafts/HodgeRelativePairExact.lean)
and [triple](../lean/drafts/HodgeRelativeTripleExact.lean) draft
constructions, [ordinary cap/cup](SINGULAR_ALEXANDER_WHITNEY_CAP.md),
[finite orientation](FINITE_TRIANGULATED_ORIENTATION.md) and
[supported dual-cell route](SUPPORTED_DUAL_CELL_COMPARISON.md)
are separate prerequisites. No mathematical conclusion from this
note should be counted as kernel-qualified until the actual
singular and geometric inputs are verified. The projected rank
blocks, Pham/residue evaluation, unconditional sextic theorem
and general Hodge conjecture are unaffected.
