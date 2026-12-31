# R3 engineered ambient-null Tate cycles (classical construction)
2026-12-30; conditional on the stated smooth host/chain comparisons.
Full companion note R3-ETALE-SYMMETRIC-HOST-TATE-CORRESPONDENCES-20261230.md
SHA256 5623224d1377cf25cb8a46393fd517b5103cb6826031bb3b7ec0ad10b4c1fee3.
No Lean or frontier qualification.

## A genuine ample complete-intersection family

A=E^r with product polarization theta, r=4t+1, T=E^t in first t
factors. In each complementary coordinate take k distinct zeros of
a degree-k bundle section, k>=3. Let Z be T times the product grid,
M=k^(r-t) disjoint translates. L of class k theta has sections
vanishing on Z obtained by multiplying any one complementary
coordinate's chosen vanishing section by arbitrary sections on
all others. Off Z they generate; at Z their first conormal jets
span by simple zeros. Thus c=r-2t generic sections of I_Z L
cut Y0 smoothly: along Z the failure of full normal rank has
codimension (r-t)-c+1=t+1>dim Z, and elsewhere Bertini applies.
They form ample complete intersection, connected by weak
Lefschetz/connectedness, with smooth intermediates.

Pull back [2]:A->A. Y is smooth connected ample CI of class ku theta,
ku=4k, and G=A[2] acts freely by translations. Every downstairs T
lifts to N=4^(r-t) disjoint translates, so total R=MN=(4k)^(r-t).
Their normal sequence is 0->N_Z/Y->O^(r-t)->L_up^c->0, with
selfintersection s=(-1)^t binom(c+t-1,t) ku^t t! !=0.
Distinct translates pair zero and all ambient push classes coincide.
The relative difference space therefore has dimension R-1.
Example t=2,r=9,k=3: R=35,831,808, rank=35,831,807, s=4320.

Each character idempotent e_chi=|G|^-1 sum_g chi(g) Gamma_g
is algebraic, rational and orthogonal. The orbit is G/T[2],
and nontrivial characters trivial on T[2] yield signed sums of
relative cycles (one per orbit, norm N*s). Trivial character
differences between orbits yield further classes. Their rational
dual matrix units and tensor amplification are in
R3-TATE-MATRIX-UNITS-20261230.md.

## Augmentation of the actual upstream H3 host

Use the upstream R3.H2.R1.H3.R2 H3 construction (pinned
c4e456b0e76043ca9ba346212c889fa4e6ea92c2, blob
7a9e0cdf689f716efb2562687cfdbbd440ade13f): its V of dim d=2t
contains the ruling-difference factor. Inside V x A impose
S={v0} x Z, all base centers disjoint and projecting injectively
to A. Take r general sections of a sufficiently high power of the
same ample exterior line class H+m theta vanishing on S, H equal
on the two rulings. High ideal twists generate first normal jets;
multiplication by very ample sections separates any two off-base
points and their first jets. Along S rank-drop codim t+1>t, elsewhere
Bertini. For projection to A, two distinct off-base points over
one a have incidence dimension 2d+r<2r; each section imposes two
independent conditions. One base point and one off-base has dim
t+d<r, one condition per section. Two base points cannot share a.
Vertical tangent pairs off-base have dim 2d+r-1<2r; at base vertical
directions are normal, incidence dim t+d-1<r with one derivative
condition per section. Thus generic cuts are proper injective
immersions over A, hence closed embeddings. Projection to V
still has positive degree by integrating the base-class top power.
Pullback id_V x [2] preserves embedding by base change, positive
degree and smooth connected ample CI. Centers lift as above, now
s_host=(-1)^t binom(r+t-1,t) ku^t t! (r cuts in V x A).
The ruling-difference transfer is still ambient-null by interchange
symmetry on the two ruling factors; normalized pushforward to V
gives cohomological splitting.

Write i:Y->A. Projection formula yields i_*i^*=lambda L^(r-d)
(lambda>0). In cohom degree j>=d, HL gives the whole ambient
shifted target. In degree j<d, weak Lefschetz lifts from V x A;
push after multiplying by the CI divisor class has theta exponent
>=r-d, so lies in image of L^(r-d). Hence im i_*=im i_*i^*
in all degrees; duality gives the kernel identity. Tensor powers,
Hodge semisimplicity and CM ambient divisor generation give classical
all-powers ambient realization. These are not shell qualification.

Actual geometric cycles may be added in this host but do not by
themselves control rational Hodge dimensions. Lifted positive-degree
classes from V restrict trivially to constant-v0 centers. The general
half-defect margin remains open; no claim about degree114 or frontier.
