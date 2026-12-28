# Degree-114 A-model: explicit bitangent splitting field

Follow-up to FERMAT_114_EXPLICIT_FANO_MODELS.md. All polynomial
elimination below is exact. The accompanying Python replay is
src/fermat_114_bitangents.py. Geometry uses the classical theory
of smooth degree-two del Pezzo surfaces and is not kernel-verified.

Let K=Q(q), a=q^-5, b=q^4. The branch plane quartic is
F(u,v,w)=a*u*v*w^2+b*u*v^3+u^3*w+w^4.
Its generic smoothness was established by the exact q=1
specialization in fermat_114_fano_models.py.

One hyperflex line u=0 is already known. Every line other
than those in the chart v=l*u+m*w is u=0 or w=c*u.
The latter meet the branch at [0:1:0] simply, because
the polynomial on w=c*u has the term b*u*v^3 with b!=0.
It cannot be a bitangent. Thus the chart covers all other
bitangents. Substituting v=l*u+m*w and comparing with
(w^2+p*u*w+r*u^2)^2 gives

    p=(a*m+b*m^3)/2,
    r=(a*l+3*b*l*m^2-p^2)/2,
    2*p*r=1+3*b*l^2*m,
    r^2=b*l^3.

These are exact coefficient identities, not approximations.
Their cleared numerators in l have degrees 2 and 3,
leading coefficients -24*m*q^19 and -64*q^24.
The resultant divided by 512*q^48 yields a degree-27
polynomial R(q,m) recorded in the JSON receipt.
Its constant term is -4096*q^45, ensuring m!=0 at any root.
The linear subresultant gives l=-h0/h1 as a rational
function of q,m, also in the receipt.

At q=1 the degree-27 specialization of R is squarefree and
coprime to the linear subresultant coefficient h1. Both
degrees are preserved; these exact gcd checks prove the
corresponding generic discriminant and resultant are nonzero.
Thus each of the 27 distinct generic roots gives exactly one l
and a square restriction, with no degree-loss extraneous root.
Together with u=0 this accounts for all 28 bitangent lines,
and each splits into two exceptional curves of the double
cover over the following explicit algebraic extension:

    L = SplittingField_{Q(q)}(R(q,m)) (sqrt(-q)).

Indeed y1=+/-sqrt(-q)*(w^2+p*u*w+r*u^2) on each such line,
and y1=+/-sqrt(-q)*w^2 on u=0. All 56 exceptional curves
are therefore defined over L. This specifies a finite extension
by an exact polynomial, not the splitting field degree or a
minimal defining polynomial for a primitive element.

## Rational parametrization existence over the specified field

A smooth degree-two del Pezzo surface over an algebraic
closure is the blowup of P^2 at seven points in general
position. Hence seven pairwise disjoint exceptional curves
exist. Since all 56 are defined over L, such a configuration
can be contracted over L. The resulting form of P^2 has an
L-rational point: the original surface has
[y1:u:v:w]=[0:0:1:0], and its image under the contraction
is rational. A Severi-Brauer surface with a rational point
is split. Consequently the generic A-surface is L-rational.

Normalize the q-line in L, and take a smooth projective
curve T compactifying that normalization. Over the generic
point of T, the A-model is birational to P^2_L; spreading
the birational map gives a generically finite dominant
rational map T x P^2 -->> Y_A over a suitable number field
of constants. This is stronger than abstract uniruledness:
the splitting extension and parameter base are specified
by the exact resultant, and resolution of this map gives
the required ruled-source type for H^3. It does not supply
coordinates of the contraction or the graph itself.

To select seven curves explicitly, identify each line and
a sign of the square root. For distinct bitangent lines,
their intersection is off the branch curve (otherwise
both would be the unique tangent there). At the crossing
of their lines, the two lifted exceptional curves meet
iff their signed quadratic values agree, and are disjoint
otherwise. This turns the selection into exact comparisons
in L. The two lifts of the same line are not disjoint.
An explicit seven-curve independent set, its contraction
equations, and the subsequent exact H^3 projection remain
to be computed; the existence argument does not claim these
have been materialized. The B-model still needs its own
explicit parameter map. No project-wide conjecture closure
is inferred from this step.

Reproduce:
    python3 src/fermat_114_bitangents.py > witnesses/fermat-114-bitangents.json
Expected SHA256:
55632e3fffddf2c9c2d0d1eb52d6f0f69ea4923815e8629e736fdb6e33904123

References: Arithmetic and topology of classical structures associated with plane quartics, section 2.3, https://doi.org/10.1007/s40879-023-00711-3.
