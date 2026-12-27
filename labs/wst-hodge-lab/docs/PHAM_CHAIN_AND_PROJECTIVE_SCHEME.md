# From the actual Pham simplex to the global projective scheme

This is a classical construction and a partially implemented Lean proof path.
It is not a source-bound compilation certificate or a proof of the integral
Pham presentation or residue comparison.

## Singular chain on the actual complex Fermat fourfold

Fix complex numbers eta and zeta with eta^6 = -1 and zeta a primitive sixth
root of unity. On the real standard four-simplex with barycentric
coordinates t_0,...,t_4, nonnegative and summing to 1, define

    sigma(t) = [ eta t_0^(1/6) : ... : eta t_4^(1/6) : 1 ].

This is an honest singular four-simplex in the affine chart x_5 != 0 of the
complex projective point space already defined in HodgeFermatSingularBetti:
the sixth powers sum to -sum(t_i)+1=0, the final coordinate is 1, and the
nonnegative sixth-root functions are continuous including at zero.

Let T_i multiply coordinate i by zeta, leaving the other coordinates
unchanged (0 <= i <= 4). These are commuting homeomorphisms of the
projective quotient, since they preserve the sextic and commute with scalar
multiplication. Their inverse maps multiply by zeta^-1. Singular chains
carry the induced commuting chain maps, and the singular homology functor
therefore gives commuting integral automorphisms.

In the free integral singular chain group define

    c = (1-T_0)(1-T_1)(1-T_2)(1-T_3)(1-T_4) sigma.

For the i-th face t_i=0, T_i fixes every point of sigma restricted to that
face. Because all T_j commute, the signed face contribution of c is zero:
it factors through (1-T_i) applied to that fixed face. Thus boundary(c)=0
as a literal integral singular-chain equality, not just after tensoring
with Q. The chain has 32 signed terms, and no division is involved.

For the lab's Pham basis, this cycle must be matched to the chosen Pham
generator, including its orientation and the phase convention. Then
construct the full diagonal orbit, prove the norm relations and the
projective relation, and prove that the quotient gives the actual
primitive H_4 with the integral basis already computed. Boundary
cancellation alone does not prove those assertions.

Lean drafts:
- HodgeFermatDiagonalAction: concrete homeomorphisms and actual singular
  homology functor action/inverse.
- HodgePhamSimplex: the nonnegative sixth-root parametrization of the
  actual standard simplex and its singular-set representation, including
  vanishing of each coordinate on its opposite face.
- HodgePhamFaceCancellation: future step, form the actual singular chain,
  prove the boundary equality and identify its class in the Pham
  presentation. No such qualified module is claimed here.

## Global projective scheme by the ideal-sheaf construction

A useful alternative to building the ambient scheme by manually gluing
six affine charts is to take the actual Mathlib Proj of the graded ring

    C[x_0,...,x_5]

with its total-degree grading, then its global reduced closed subscheme
defined by the vanishing ideal sheaf of the zero locus of the sextic.
Mathlib's IdealSheafData.subscheme constructs the glued scheme and the
inclusion morphism using compatible affine quotient rings.

HodgeFermatProjectiveScheme drafts this actual construction. It defines
the reduced closed locus, not an arbitrary assumed Scheme. It still needs
kernel qualification, and the equality of the resulting local ideals with
the scheme-theoretic principal hypersurface ideals (rather than their
radicals) must be proved. The smooth Fermat hypersurface is classically
reduced, but that theorem is not assumed by these definitions.

This construction does not define the rank-two projective bundle over
the Fermat surface or prove its chart transition maps, and does not
establish the proper cone morphism. It supplies the intended global
ambient target for those subsequent operations.

## Binding and remaining geometry

The exact signed entry equality must use the oriented homology class of
the actual c above and its translates, the plane degree coordinate, and
the actual fundamental cohomology class of each named algebraic cycle.
The previously qualified literal rank endpoint cannot replace any of
those identifications. In particular, the classical residue determinant
formula is a geometric comparison, not an arithmetic property of a
signed integer array.

The general Hodge conjecture remains open. The Fermat sextic integral
candidate still requires all identified geometric comparison premises and
the full kernel certificate assembly.
