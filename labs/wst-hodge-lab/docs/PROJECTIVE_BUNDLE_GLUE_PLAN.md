# Actual projective join gluing and fundamental-cycle comparison

This is a classical geometric instantiation with an explicit local atlas.
It supports, but does not purport to be, a completed Lean scheme gluing proof.
It uses the projectivization-of-lines convention throughout.

Let S be the Fermat sextic surface in P³, L=O_S(-1) the tautological
sub-line-bundle of O_S^4, and v a fixed nonzero isotropic vector in
the two remaining coordinates. Define E=L⊕O_S and embed E in
O_S^6 by (a,t)↦(a,tv). The disjoint-support condition gives an inclusion
of a rank-two subbundle. Its projectivization of lines Y=P_S(E) is
a genuine projective bundle. The bundle inclusion induces a morphism
j:Y→X to the Fermat fourfold: the homogeneous sextic on a vector
(a,tv) is the sum of its two disjoint-support Fermat polynomials,
both zero. Equivalently, the induced sextic section of O_Y(6) is
identically zero. The map is proper, since Y is projective over the
projective surface S. The exceptional section is the subbundle
O_S⊂E and is contracted to [0:v].

## Atlas and transition conventions

On the base open U_i=(x_i≠0), normalize the base vector
a^(i)=x/x_i. Write a fibre line as [s_i:t_i], representing
(s_i a^(i),t_i). On U_i∩U_j put λ_ij=x_j/x_i, which is a unit. Then

    a^(j)=λ_ij⁻¹ a^(i), [s_j:t_j]=[λ_ij s_i:t_i].

The fibre charts s_i≠0 and t_i≠0 have coordinates p_i=t_i/s_i and
q_i=s_i/t_i. They change on base overlaps by

    p_j=λ_ij⁻¹p_i, q_j=λ_ij q_i,

and on the fibre overlap by p_i q_i=1.
The base triple-overlap identity λ_ij λ_jk=λ_ik gives both fibre
coordinate cocycles. Inversion is compatible with rescaling because
(λ⁻¹p)⁻¹=λ p⁻¹.
The gluing is **along actual open immersions**: the overlap of the two
affine fibre charts over R=O(U_i) is Spec R[p,p⁻¹], which is
Spec (R[p])_p. Its two maps to the affine charts are the localization
map on one side and that map transported across the inverse-coordinate
ring isomorphism on the other.

HodgeAffineOverlapOpens.lean isolates the Mathlib lemma for Spec of an
away-localization and the resulting basic open. This is a proposed
concrete bridge between the previous Laurent quotient-ring cocycle and
the geometric overlap gate. The remaining Lean work is to identify the
existing explicit Laurent quotient with the localization by their universal
properties, transport the second open immersion via the inversion
equivalence, instantiate Scheme.GlueData with base and fibre overlaps
and verify the induced morphism j.

## Fundamental cycles and proper pushforward

For any pure one-dimensional closed subscheme D⊂S let W=p⁻¹(D)⊂Y,
where p:Y→S is the projective bundle projection. Locally W≃D×P¹.
In particular W has pure dimension two (including scheme
multiplicities; this conclusion does not require D to be reduced).
Every irreducible component of W is the bundle over a unique
irreducible component of D, and the generic multiplicity is the
multiplicity of that component of D: over a generic point, the
flat polynomial extension followed by localization of its Artinian
local ring preserves its length.

On the complement of the exceptional section, j is an isomorphism
onto the projective cone over S minus its vertex. Indeed, a point
outside the vertex has a nonzero base-coordinate tuple, recovering
the point of S; the vertex coordinate recovers the fibre line in L⊕O.
These formulas are regular on the base affine charts, not just
inverse on closed points. On the open subset of W this gives the
same scheme isomorphism to the cone over D minus its vertex. Each
component has a dense open there, so the pushforward of the fundamental
cycle is the fundamental cycle of the cone with the **same**
multiplicities; every generic degree is one. No two-dimensional
component is contracted by j.

For the explicit smooth sextic-curve divisor, this classical bundle
construction gives a genuine pushforward representative. Independently,
the regular complete-intersection equations already cut the very same
cone scheme. Formal comparison with Betti fundamental classes and
residue determinants still requires actual cycle-class functoriality
and the published comparison theorem, not just these ring identities.
