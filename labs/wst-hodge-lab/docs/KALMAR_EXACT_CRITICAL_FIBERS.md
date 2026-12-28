# Exact singular-fiber locus of the nine Kalmár pencils

For unnormalized parameter z=t/M the branch is x²y²-zF(x,y).
The four edge quartics are squarefree and corner coefficients are
nonzero for each of the nine models. Thus for finite z != 0 there
are no singular branches on the toric boundary. The member z=0 is
degenerate and the member at infinity is the separately certified
smooth F branch.

In the torus, use P=F/(x²y²). Critical points of P satisfy
A=x F_x-2F=0 and B=y F_y-2F=0; the critical parameter is z=1/P.
Exact subresultant elimination gives the monic resultant R(x) of
degree 32 and a linear subresultant U(x)y+V(x).
For all models R is squarefree and coprime to x,U,V. Substitution
y=-V/U into both A and B, after multiplying by U^4, has zero
remainder modulo R over QQ. This establishes a bijective rational
univariate representation of the common torus zeros, because every
solution must be a root of R and of the linear subresultant.
Thus the critical parameter is D/N modulo R where

    D = x² V² U² mod R,
    N = U^4 F(x,-V/U) mod R.

Both D and N are units modulo R. The finite nonzero singular
parameter polynomial is specified exactly in resultant form

    Res_x(R(x), z N(x) - D(x)).

Its 32 roots are distinct: the powers 1,(D/N),...,(D/N)^31
span the degree-32 quotient algebra at a good prime (65521).
A nonzero modular Krylov determinant proves their independence over
QQ, and the squarefree R splits into 32 distinct points over C.
Consequently D/N takes distinct values at the 32 points.

At each critical point the logarithmic Hessian of P is, up to a
nonzero factor, the matrix with entries D_x A, D_y A, D_y B.
The numerator of its determinant was computed in QQ[x]/R after
clearing U^8 and checked coprime to R. Hence every critical point
is nondegenerate. The corresponding branch divisor has an ordinary
node, and its double cover has an ordinary double point (A1).
Each finite nonzero singular member has exactly one such point.

Results: 32 distinct finite nonzero singular parameters for each
pencil, 288 total nodal fibers counted across the nine pencils,
36 squarefree edge checks, 18 exact substitution checks and
288 nondegenerate critical points. No claim of numerical localization
or disjointness between different pencils is made.

The compact receipt contains hashes of each exact polynomial and
of the full approximately 1.9 MB coefficient record; the latter
is intentionally not duplicated in git and can be regenerated:

```sh
python src/kalmar_critical_fibers.py --pairs '2,3;2,5;2,7;2,11;2,19;3,7;3,19;5,7;5,11' --json-out /tmp/critical-compact.json --full-json-out /tmp/critical-full.json
```

These genuine discriminant loci furnish a target for distinguishing
apparent singularities of the order-32 scalar annihilator from
geometric singularities, and for later monodromy and differential
factor comparison. They do not identify a Fermat correspondence.
