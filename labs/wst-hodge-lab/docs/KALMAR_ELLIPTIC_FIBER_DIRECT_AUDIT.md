# Two distinct period lanes: direct quartic x-fiber order two

The newly supplied KALMAR_ANALYTIC_LANE1.md, kalmar_picard_fuchs1.py,
kalmar_pf_graft_check1.py and kalmar_picard_fuchs_report1.json relate
to the genus-one fibration of the **fixed** Kalmár K3 over x.
Our order-20 operator is for the **whole K3 pencil** over deformation
parameter z. They are complementary, not competing operators.
The supplied original files remain unchanged.

## Audit and correction

The supplied report's binary quartic invariants and Jacobian
connection are useful, but three issues invalidate the torsor gauge
diagnosis:

1. Independent primitive normalization of A2,A1,A0 alters their
   relative scales. Moreover int(int(v)/g) goes through floating
   point in the supplied code, corrupting large supposedly exact
   integers. Corrected/delivered constant term ratios are 4,4,1
   and 41,38,40 coefficients still mismatch after even these
   separate rescalings.
2. The segment integral under the y(t) parameterization omits the
   factor dy/dt=r2-r1, and square-root branch control on a segment
   requires care. A moving endpoint test is not an exact proof.
3. A nonsquare a4 only excludes rational points at infinity
   over Q(x); it does not prove no rational section elsewhere.
   The genus-one torsor question remains open, and no nonconstant
   differential gauge follows from this observation.

## Direct exact reduction (all nine models)

Set F=sum a_i(x)y^i, w²=F and h=2a4 y²+a3 y. The basis forms
omega=dy/w and eta=h dy/w are respectively holomorphic and
second-kind: at infinity y=1/t, the residue term of eta cancels
on both sheets. Their x-derivative numerators over w³ are
P=-F_x/2 and P=h_x F-h F_x/2. For either P take
H = (-2P/F_y) mod F using the inverse of F_y in Q(x)[y]/(F).
Then

    Q=(P-H_y F+H F_y/2)/F = A+B h.

The quotient and both identities were exactly checked. The
connection in this basis gives the scalar monic order-two equation
by eliminating eta. A single integer scale/content normalization
of the entire coefficient triple gives degrees 42,41,40 in every
case. For the original 2,3 model, exact rational functions from the
supplied Jacobian connection give *identically* the same monic
operator as this direct quartic reduction. Thus no x-dependent
gauge is required for the holomorphic-period scalar equation.
This conclusion concerns the equation, not a proof of a rational
section or a specified normalization of a torsor-to-Jacobian map.

All nine models also have a squarefree degree-24 binary quartic
discriminant and exact resultant Res_y(F,F_y)=a4*Delta/27.
The degree shows no degeneration at x=infinity; the 24 simple
critical fibers are nodal for each fixed smooth K3 (216 counted
across models, distinct from the 288 nodal fibers of the z-pencils).
For the original pair we recomputed two correctly normalized
40-coefficient rational Taylor series and replayed all recurrence
equations. An independent high-precision contour around two branch
roots computes I,I',I'' by differentiating the integrand on a
fixed contour, tracking the square root with a factored branch.
At x=0 and 0.02, 512 nodes give corrected relative ODE residuals
6.50e-72 and 1.19e-71; delivered coefficient lists give about
0.588 and 0.600. These are numeric controls, not certified
enclosures; the underlying differential identity is exact.

## Replay

```sh
python src/kalmar_elliptic_fiber_exact.py --pairs '2,3;2,5;2,7;2,11;2,19;3,7;3,19;5,7;5,11' --report /path/to/kalmar_picard_fuchs_report1.json --json-out /tmp/elliptic-full.json --compact-json-out /tmp/elliptic-compact.json
python src/kalmar_elliptic_graft_control.py --exact /tmp/elliptic-full.json --report /path/to/kalmar_picard_fuchs_report1.json --json-out /tmp/graft.json
```

The complete 2,3 row and reproducible hashes for the other eight
are in the compact receipt. Omitting the optional report argument
still computes exact original quartic operators independently.
The supplied report hash is included in the literal audit.
Neither fiber period comparison nor z-family monodromy proves
a Fermat geometric cycle correspondence.
