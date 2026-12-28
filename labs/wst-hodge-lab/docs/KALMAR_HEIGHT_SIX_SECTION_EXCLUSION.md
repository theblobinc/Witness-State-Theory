# Kalmár Jacobian height-six section exclusion

2026-12-28. Complements KALMAR_HEIGHT_FOUR_SECTION_EXCLUSION.md.
All nine Kalmár double covers in both fibration directions now have a
prime-field reduction excluding sections of Shioda heights four AND six.
This is not a geometric rank theorem or a Fermat correspondence.

## Geometry of the height-six ansatz

Use the existing Weierstrass K3 over the base P1:
V^2=U^3-27 I U-27 J, with coefficient forms of homogeneous degrees 8 and 12.
At the primes used, 4 I^3-J^2 is squarefree of degree 24; the fibers are
irreducible (24 I1 fibers, infinity smooth), including after algebraic
closure. These checks use the explicit GF(p) discriminant test.

For P distinct from O, Shioda height is 4+2(P.O), as shown in the
height-four note. Height six means P.O=1. On the smooth proper model
the specialization argument of that note preserves P.O: an effective
section closure specializes to a section plus kF, and the section
self-intersection -2 forces k=0. With P.O=1 the specialized section
cannot be O (whose self-intersection is -2). Thus a degree-one residue
field exclusion also excludes such a section over the number field,
without assumptions about integrality of the original rational functions.

Over F_p the intersection divisor on the base has degree one, so it is
a single rational point of P1 with multiplicity one. Move it to infinity.
For a finite point a use x=a+1/t; for infinity use x=t. In the transformed
chart, the invariants are I_a=t^8 I(a+1/t), J_a=t^12 J(a+1/t). These are
polynomials of degrees at most 8 and 12; they are exactly the homogeneous
base change, not a change of the elliptic curve's isomorphism type.
Away from infinity the section avoids O and has regular affine coordinates.
At O the standard local parameter gives pole orders two and three for
Weierstrass coordinates. The transition at infinity has weights 4 and 6.
Consequently the polynomial coordinates after moving the pole satisfy
deg U=6 and deg V=9 with nonzero leading coefficients. Conversely an exact
solution of those degrees gives a section with exactly one intersection
with O (the parameter has a simple zero at infinity), all finite coordinates
regular. This argument also covers nodal fibers, since O is in the smooth
locus. No additional pole possibilities are omitted.

## Exact enumeration and replay

For p>=7, evaluate U at seven distinct finite points. The evaluation tuple
determines U uniquely by interpolation. Select the seven nodes with the
smallest allowable sets of U-values (where the cubic RHS is a square,
including zero). Enumerate their Cartesian product. Require that the
leading coefficient of U is a nonzero square: V_9^2=U_6^3. Check all remaining
finite points. Recover U by interpolation, form the full degree-18 RHS,
recover the unique normalized leading-square-root V, and accept only
if its whole polynomial square equals the RHS. Each accepted U contributes
two sections, V and -V. Every one of the p+1 possible pole charts is searched.
The C++ code uses only small modular integers and exact polynomial operations;
the driver checks the returned hits independently with Python arithmetic.
At p=7, the infinity chart is additionally searched directly over every
one of the 7^7 coefficient tuples, without interpolation.

| Surface | x-base common exclusion prime | y-base common exclusion prime |
|---|---:|---:|
| 2,3 | 7 | 13 |
| 2,5 | 11 | 11 |
| 2,7 | 7 | 17 |
| 2,11 | 17 | 11 |
| 2,19 | 11 | 11 |
| 3,7 | 17 | 17 |
| 3,19 | 11 | 11 |
| 5,7 | 7 | 11 |
| 5,11 | 11 | 11 |

22 good-reduction runs, 270 pole charts, 65,590,789 interpolation tuples
screened (not counting direct cross-checks), five independent direct
coefficient-enumeration chart controls. Both projections of (3,7) at
p=11 have two signed height-six sections, explicitly recorded and
verified; they are not asserted to lift. Both have zero height four and
six at p=17. The other nonempty height-four controls remain recorded.

It follows that every nonzero rational section has Shioda height >=8;
the same bound holds over any number field admitting a degree-one prime
over the corresponding common exclusion prime. This is a low-height
arithmetic obstruction, not a proof that nonzero sections exist or that
there are none over Qbar. Higher heights, extension fields, actual new
divisor classes, exact geometric Picard ranks, and the four Fermat seed
correspondences remain open. No Lean/kernel qualification is claimed.

Replay from the lab root:
```
python3 src/kalmar_height_six_sections.py --json-out /tmp/kalmar-height-six.json
cmp /tmp/kalmar-height-six.json witnesses/kalmar-height-six-sections.json
PYTHONPATH=src python3 -m unittest -v src/test_kalmar_height_six_sections.py
```
