# Millennium Hodge target: fixed-middle-degree frontier and exact residuals

Scope: the rational Clay Hodge conjecture, not the integral conjecture or
Grothendieck generalized Hodge conjecture. No submission or Lean closure is
claimed. This note uses classical Hodge theory.

## 1. Uniform middle-dimensional reduction (all smooth projective varieties)

For a smooth projective X of dimension d, a rational Hodge class alpha in
H^(2p)(X,Q) and k=d-p, set m=|d-2p| and T=X x P^m. Let eta be the hyperplane
class of P^m. If d>=2p, its dimension is 2k, and
gamma=pr_X^*alpha * pr_P^*eta^m is a middle-degree rational Hodge class.
The projection pushforward sends gamma to alpha, since integral eta^m=1.
If d<2p, T has dimension 2p and gamma=pr_X^*alpha is middle-degree.
Push forward gamma*pr_P^*eta^m to recover alpha. Pullback, multiplication
by eta^m and proper pushforward preserve algebraicity. Thus the rational
middle-degree Hodge conjecture on arbitrary even-dimensional smooth
projective varieties implies the full Millennium conjecture. The converse
is immediate. This is a classical reduction, not a proof of that conjecture.
It does not restrict the varieties to hypersurfaces.

## 2. Fixed-k equivalence for the OMA H1 geometric obstacle

Upstream interface:
https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/wp-hodge-conjecture.R2.H3.R3.lean
H1 uses k+1<=j, j+1<=d, j+1<=2k; c is a Hodge-type real-degree 2k
cycle in smooth X, homologous to a cycle on a projective Y of dimension
at most j+1. It asks for a degree 2k+2 cycle on a Segre family of total
dimension at most j+1 detecting L(c).

Assume only the rational middle-degree HC on all smooth projective
2k-folds, for this fixed k. Resolve each component of Y. By Deligne's
weight-image theorem and strictness, the image in H_(2k)(X,Q) equals the
image from the direct sum of smooth projective resolutions. Polarizable
pure rational Hodge structures are semisimple: the surjection to its
image splits as Hodge structures, so the Hodge class c lifts to a tuple
of Hodge classes of homological type (-k,-k). Components of dimension
s<k have zero H_(2k); for k<=s<=j+1<=2k, pad the smooth resolution W by
P^(2k-s). In cohomology its lift beta has degree 2(s-k) and the product
beta*eta^(2k-s) has degree 2k on a 2k-fold. The fixed-k middle conjecture
gives algebraic cycles there, and projection pushforward yields actual
k-dimensional rational cycles on W. Push to X. This realizes c and
the product with P^1 has dimension k+1<=j+1. Use the explicit Segre
maps, support-polynomial certificate and Alexander-Whitney cross product
from LTS_HODGE_TWO_LEAF_FRONTIER_20261229.md: the pairing equals L(c).

Conversely, suppose H1 for this k on all smooth X, and use the existing
conditional slicing reduction with its classical ordinary topology
premises. For a smooth 2k-fold, every Hodge cycle starts supported on X.
For k>=2 use H1 repeatedly to lower support s=2k down to k+1 (s=j+1;
the last H1 call uses s=k+2). At each stage if c were not in the span of
lower-supported homology, rational linear separation would give an L
vanishing on that span but not c, contradicting the sliced witness.
Finite sums remain supported on a finite union. For s=k+1 the weight
lifting argument above has codimension at most 1 on resolutions, so
Lefschetz (1,1) and fundamental classes realize the lifts. For k=0,1
middle HC is already classical. This gives a classical equivalence at
fixed k, subject to the stated comparison with the OMA chain definitions
and ordinary topology; it is not a Lean equivalence theorem. In
particular the first unknown fixed-k case is k=2 on smooth fourfolds.
No generalized Hodge conjecture is necessary for this implication.

## 3. Primitive residual on a smooth support

For W smooth projective dimension s=j+1, p=s-k, the actual H1 range
ensures 2p<=s. Put h=c1(O_W(1)). Lefschetz decomposition gives
H^(2p)=P^(2p) + h H^(2p-2). For a smooth hyperplane D the Gysin map
contains h H^(2p-2) by the projection formula (restrict a class then
push it back). Thus any functional pulled back from X detecting that
subspace already has a lower-support witness from D. No algebraicity
of the preimage class on D is needed to build the intermediate H1
product chain. If the functional annihilates this subspace, only its
primitive restriction matters. The primitive projection is a rational
Hodge map; do not assert it is an algebraic correspondence.

For primitive rational (p,p) classes the signed pairing
Q(v,w)=(-1)^p integral_W v*w*h^(s-2p) is positive definite by
Hodge-Riemann. Given a certified rational primitive Hodge basis and
independent genuine primitive algebraic columns A, the Gram matrix
G=A^T Q A is invertible. For a target v set
  r=v-A G^(-1) A^T Q v,
  lambda=r^T Q.
Then lambda A=0 and lambda v=lambda r=Q(r,r). If r=0 the target is
realized by the supplied cycles; if r is nonzero the exact separating
functional focuses search on a new cycle w with lambda w !=0. Its
addition increases rank; at most dim(V) successful additions suffice.
Nonzero r is not a counterexample to HC: it only separates from the
current finite library. For OMA, lambda on W is not automatically a
functional on X; one must use the actual pushforward, or do separation
in X when its middle primitive basis is known. A primitive component
of an algebraic class cannot be counted as algebraic unless its
projection is itself justified by algebraic cycles.

References: Claire Voisin, The Hodge conjecture,
https://webusers.imj-prg.fr/~claire.voisin/Articlesweb/voisinhodge.pdf
(weight-image theorem and resolution); Hodge-Riemann bilinear relations:
https://pure.mpg.de/pubman/item/item_3118468_1/component/file_3118469/Williamson_The%2BHodge%2Btheory_oa_2017.pdf .

The residual tool implements only the exact rational linear algebra, not
the computation of the rational Hodge lattice or verification of the
input cycle geometry. Its six regression tests include a certified
primitive plane direction from the mixed cubic (norm 8/3) as a
one-dimensional subspace, not a claim that it exhausts all rational Hodge
classes on that cubic; other test matrices are synthetic controls.

Reproduce: python3 -m unittest discover -s src -p test_hodge_primitive_residual.py -v
