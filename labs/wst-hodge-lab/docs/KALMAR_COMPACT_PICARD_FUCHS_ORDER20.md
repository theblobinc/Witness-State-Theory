# Compact K3 period reduction: exact order 20 right factor

2026-12-28. The preceding 32-dimensional determinant presentation
is a valid torus annihilator but contains redundant directions.
The present computation yields a rational order-20 scalar annihilator
for the actual holomorphic period, in the same exact determinant form.
No individual-period minimality, irreducibility, or Fermat bridge
is claimed.

## Enlarged primitive support

Use z=t/M, Q=1-zP and N/Q^(r+1/2) dx/x dy/y, N supported on
E_r=[-2r,2r]^2. An x-divergence primitive A/Q^(r-1/2) dy/y may
have support [-2r+1,2r-1] x [-2r+2,2r-2], and the y-divergence
has the transposed rectangle. Indeed the exact numerator

    G_(r,x,A) = 2Q D_x A - (2r-1) A D_x Q

has identically zero outer x coefficients, even at the extended
extremes: for a_x=±(2r-1), b_x=±2 with matching sign, the
coefficient (2r-1)b_x-2a_x vanishes. The y case is identical.
The earlier restricted square omitted these valid primitives.

At r=2 there are 70 primitive columns and 81 numerator rows. At r=3
there are 198 primitive columns and 169 rows. Exact mixed derivative
(curl) syzygies are obtained from a potential monomial H supported
on [-(2r-3),2r-3]^2:

    A = 2Q D_y H - (2r-3) H D_y Q
    B = -2Q D_x H + (2r-3) H D_x Q
    G_(r,x,A) + G_(r,y,B) = 0.

The last identity is exact coefficientwise in z (degree <=2); it
expresses commuting torus derivatives. The enlarged supports hold by
the same extreme-coefficient cancellation. There are 9 independent
such syzygies at r=2 and 49 at r=3; independence is certified by
nonzero modular pivot minors. Hence divergence ranks are at most
61 and 149 respectively. The selected independent divergence
columns attain these ranks in every pencil. Thus they are complete
within the enlarged allowed supports, over Q(z), not a guessed
rank. The compact quotient dimensions are 81-61=20 and 169-149=20.

The 81x81 lower matrix has 61 divergences and 20 monomials. The
169x169 upper matrix has those 20 monomials multiplied by Q and
149 divergences. Both invertible at z=17 mod 65521 for all nine.
Repeat at z=23 mod 65519 using independently selected bases.

## Scalar reduction and exact right factor

Use the same determinant formula as the order-32 certificate:
V20'=C20 V20, I=b20 V20; ell_0=b20,
ell_(k+1)=ell_k' + ell_k C20. First 20 derivative rows form W20.
The two independent modular controls in each pencil prove det W20
nonzero over Q(z), by 20! invertibility and the formal fundamental
matrix expansion. Thus the exact monic operator

    L20 = D_z^20 - (ell_20 W20^(-1)) dot (1,D_z,...,D_z^19)

annihilates the actual toric period. Every coefficient is a finite
rational matrix-inverse expression, not an interpolated series.

To relate to the previous L32, reduce each of the 32 old basis
monomials at pole 2 using the new lower matrix. The last 20
coordinates form a 32x20 matrix T, so V32=T V20. The full rational
matrix identity T'+T C20=C32 T follows by differentiating the
lower reduction identity: the derivative of
A/Q^(r-1/2) is (r-1/2) P A/Q^(r+1/2). Its numerator support is
still in the enlarged primitive rectangle at the next pole.
Since all upper allowed divergences span exactly the selected
upper divergence space, projecting annihilates every such derivative.
The equality of the two projections is the stated identity.
The same lower projection gives b32 T=b20. The modular cross-system
control checks the matrix identity directly, and rank(T)=20.

Therefore L32 annihilates the full formal system V20. Right divide
L32 by monic L20 in Q(z)[D_z]. The remainder has order <20 and
annihilates the full formal system. Since W20 is invertible,
the remainder's coefficient row vanishes. This proves right
divisibility, in paper-level differential algebra, without expanding
either operator. The order-12 left quotient has not been computed.
The exact relations and nonzero minors are machine replayed;
the differential algebra argument is not Lean formalized.

## Compact anti-invariant cohomology

For the smooth double cover of P1 x P1 the (4,4) branch has genus 9.
Its deck involution fixes that branch. By topological Lefschetz,
trace on H² = Euler(branch)-2 = -18. Because b2(K3)=22, the
invariant rank is 2 and anti-invariant rank is 20. The invariant
classes are the pullbacks of the two rulings (intersection 2).
The holomorphic two-form is anti-invariant. The enlarged support
is consistent with regularity at the toric boundary: for x near 0,
Q^(-r-1/2) contributes x^(2r+1), N contributes no worse than
x^(-2r), and dx/x has one pole. The same applies at all edges.
The forms are meromorphic only along the ramification curve, whose
cohomology is fixed by the involution. The residue/Gysin sequence
shows the anti-invariant part comes from compact cohomology.
We do not infer that the individual period has minimal order 20
or that the compact module is irreducible.

## Local monodromy spectra (geometry, not numerical continuation)

The certified 32 finite nonzero singular parameters in each pencil
have one A1 ordinary double point, with nondegenerate parameter
smoothing. Classical Picard-Lefschetz on surfaces gives
T(v)=v+(v,delta)delta, delta²=-2. The vanishing class is
anti-invariant (orthogonal to both global ruling classes).
Thus the anti-invariant local monodromy has eigenvalues
(+1)^19,(-1)^1, determinant -1 and order 2. Local exponent
classes modulo integers are 0 (19 times), 1/2 (once).
This records 288 local reflections across the models, not their
global matrices or pairwise intersection pairings.

At z=infinity put u=1/z and w'=sqrt(u) w. The transformed
double cover w'²=u x² y²-F has smooth limiting branch; the original
pencil has the quadratic twist. Monodromy is the deck involution,
and on its anti-invariant rank-20 space is -Id (all local exponent
classes 1/2 modulo integers). The rescaled pencil is smooth at
infinity; the original period normalization nonetheless has this
nontrivial quadratic twist. Product of determinants gives det T0=+1
at the degenerate zero fiber; Jordan form and integer local exponents
remain open. No claim of global monodromy identification or
minimal indicial polynomial is made.

Classical inputs: Picard-Lefschetz formula (e.g. D. Jost,
University of Michigan notes, https://websites.umich.edu/~dajost/Cubics/Sections/5%20Monodromy%20and%20Lefschetz.pdf);
topological Lefschetz fixed-point and surface adjunction formulas.

## Conductor gate

For each residual seed the faithful labelled Galois orbit has size
phi(m)=24,40,36,48 for m=70,110,114,168 respectively (first entry
1). A faithful unital action of Q(zeta_m) on a dimension-20
rational vector space would make that space a field module, so
phi(m) must divide 20. None does. This excludes naively identifying
the whole faithful cyclotomic action with one compact anti-invariant
K3 module. It is not an obstruction to a geometric correspondence
or cycle class: the fundamental class of an algebraic surface need
not identify its transcendental periods with the full Fermat
character orbit. Proper conductor pieces or other geometric routes
remain open.

## Replay

```sh
python src/kalmar_compact_gauss_manin.py --pairs '2,3;2,5;2,7;2,11;2,19;3,7;3,19;5,7;5,11' --json-out /tmp/compact.json
OPENBLAS_NUM_THREADS=1 python src/kalmar_compact_cyclic.py --certificates /tmp/compact.json --json-out /tmp/cyclic.json
OPENBLAS_NUM_THREADS=1 python src/kalmar_compact_relation_certificate.py --old witnesses/kalmar-exact-gauss-manin.json --compact /tmp/compact.json --json-out /tmp/relations.json
python src/kalmar_compact_monodromy.py --fibers witnesses/kalmar-critical-fibers-compact.json --cyclic /tmp/cyclic.json --json-out /tmp/monodromy.json --compact-cyclic-out /tmp/cyclic-digest.json
```

The full cyclic record is hashed in the compact version rather than
duplicating the large exact modular derivative matrices in git.
