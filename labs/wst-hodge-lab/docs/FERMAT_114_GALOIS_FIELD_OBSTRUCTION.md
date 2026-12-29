# Degree 114: Galois closure and abelian/real coefficient-field obstructions

This strengthens FERMAT_114_MINIMAL_REALIZATION_FIELDS.md. It is a
paper-level Galois descent consequence of the previously proved
Jacobi fields and their faithful orbit characters. No algebraicity
or existence of a cycle is presumed.

Let K=Q(zeta_114), U=Gal(K/Q)=(Z/114)^*. For each of the six
tracked normalized Jacobi orbit characters w, write E=E_w for its
kernel field and G=Gal(E/Q), N=Gal(E/K). By the preceding field
calculations E=E_Theta K(R_w^(1/57)), where R_w is rational,
[E:K]=114 and E_Theta/K is quadratic. The two relative extensions
have coprime degrees and N has odd subgroup A=C_57. The extension
E/Q is Galois. For the joint six-orbit kernel field, A=C_3 x C_19^2,
the quadratic factor is the same, and [E:K]=2166.

For an actual algebraic cycle over a number field L, its rational
Tate-twisted cohomology class is G_L-invariant. The rational orbit
projection (sum of unit-conjugate character projectors, defined over
Q as a cohomological endomorphism) is G_Q-equivariant. The previous
faithfulness checks say each nontrivial element of individual N
has no fixed nonzero vector of that projected orbit. Therefore if
the projection is nonzero, H=Gal(E/(E intersect L)) intersects N
trivially. For the joint case the same conclusion applies if every
tracked projection is nonzero, since the six characters jointly
have trivial kernel on N. No statement about a formal linear
combination over unrelated coefficient fields is implied.

## 1. Full kernel field is necessary in the Galois closure

Suppose L/Q is Galois. Then H is normal in G. Since N is normal,
[H,N] is contained in H intersect N=1. Hence H centralizes A.

The conjugation action of G on A is its cyclotomic quotient u in U
acting on each odd Kummer root by multiplication by u (modulo its
order), since the radicands are rational. This action is faithful:
a unit modulo 114 equal to 1 modulo 57 must equal 1 modulo 114.
In the joint case the orders 3 and 19 have lcm 57. Thus H is
contained in N and must be trivial. Consequently E is contained
in L.

For any L, apply this to its normal closure L^normal, over which
the cycle is still defined. The result is

    E_w subset L^normal
    [L:Q] divisible by 4104 if L/Q is Galois (individual case)
    [L:Q] divisible by 77976 if L/Q is Galois (joint case).

The previously proved degree divisibility 228 and 4332 for
possibly nonnormal fields is unchanged. A Galois field of
definition must be much larger than those lower bounds.

## 2. Maximal abelian subfield of E

The commutator subgroup [G,G] is contained in N because U is
abelian. Let a in A be any translation and c a lift of -1 in U
(e.g. complex conjugation). Then [c,a] is the translation -2a
in additive notation. Multiplication by -2 is bijective on A,
so A is contained in [G,G].

For the quadratic factor, use s=sqrt(-3), t=sqrt(-19),
alpha^2=-3-4s. Its splitting field over Q is contained in E_Theta
and has dihedral group of order 8, as established in the field
note. On (alpha,st/alpha,-alpha,-st/alpha) the two sign-flip lifts
are x=(1,2,3,0), y=(0,3,2,1) in zero-based permutation notation.
Their commutator is the nontrivial central involution x^2.
Lift these elements to G; the commutator maps nontrivially to
Gal(E_Theta/K). Combining with A already in [G,G] proves

    [G,G] = N,      E^([G,G]) = K.

Thus E has maximal abelian subfield exactly K. In particular
no cycle defined over any abelian number field, including an
arbitrarily large cyclotomic field, can have nonzero projection
on a tracked individual exceptional orbit. Such a field could
not contain E, since its Galois group is nonabelian.

## 3. Totally real fields

If L were totally real then its normal closure would be totally
real, whereas the necessary subfield E contains the nonreal
cyclotomic field K. Hence no totally real number field can be a
field of definition of a cycle with nonzero projection.
A subfield embedded in R is not necessarily totally real: the
earlier quartic x^4+12x^2-192 has both real and nonreal roots.
This distinction is essential.

## Scope and replay

These are constraints on actual field-defined cycles and their
projected classes. They do not exclude complex cycles, cycles
over suitable nonabelian fields, or algebraicity of the orbit.
To apply a field filter to a proposed component rather than
the full intersection, use the component's field of definition,
not merely that of its ambient equations.

The finite permutation and translation calculations are replayed by

    python3 src/fermat_114_galois_field_obstruction.py --json-out /tmp/field-obstruction.json
    cmp /tmp/field-obstruction.json witnesses/fermat-114-galois-field-obstruction.json

The checker is not a Lean proof of descent or of the preceding
Jacobi field theorems.
