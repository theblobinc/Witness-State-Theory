# Direct Bargmann orientation audit (only OMA R2.H3.R3.H1.R1.H1)

Source: collaborator's 2026-12-29 message, exact upstream child PR #402689,
head afa71475b28c6f9e0444b88ca639b256aff840fc, blob
9add7d7118db4a54389185cddf6649850ae06792. No H2 or parent theorem is
attempted.

## Findings

The proposed argument is a valid classical route when the local phase
identity, affine subdivision identities, continuity and compactness are
implemented. It is not yet a ~350-line kernel-verified proof. In
particular, the argument of a trace of arbitrary triples is NOT an
ordinary global real-valued singular cocycle.

For v=(a,b,c) use P(v)=1/2 [[1+c,a+ib],[a-ib,1-c]]. On the unit sphere
these are rank-one Hermitian projectors. Conversely all OMA nonzero
homogeneous projectors are of this form: recover a=2 Re(P01),
b=2 Im(P01), c=P00.real-P11.real and use the projector formula to
derive a²+b²+c²=1. Surjectivity can be proved by choosing homogeneous
coordinates explicitly in the two charts (if 1+c>0, use
[1+c,a-ib], otherwise [0,1]). All maps are continuous on their
respective domains; the projector map P(v) itself is globally
continuous. No sphere homeomorphism theorem is necessary.

For three vectors v,w,u exact multiplication gives

    T = Tr(P(v) P(w) P(u))
      = (1 + v·w + w·u + u·v - i det(v,w,u))/4.

Note the negative imaginary sign for the upper-right +i convention.
The inner products in the collaborator's trace factorization require
the conjugate order if the first argument is linear; the alternating
four-trace product identity is unaffected.

## Unified local cocycle criterion

Require all six pairwise dot products of the four unit vectors to be
nonnegative. This implies each face triangle satisfies Re(T) >= 1/4
and |Im(T)| <= 1/4 by Hadamard's bound. Each T is nonzero and its
principal argument is in [-pi/4,pi/4]. The alternating product of the
four traces (conjugating the odd faces) is a positive real number,
since each oriented inner-product edge appears once in each direction.
Consequently the alternating sum of arguments is a multiple of 2*pi,
and its absolute value is at most pi. Hence it is zero. No strict bound
and no 1/60 matrix perturbation estimate are necessary.

This criterion holds on each closed Bloch octant (all pairwise dot
products nonnegative), and on every sufficiently small simplex in
Bloch coordinates. Indeed for unit vectors v,w,

    v·w = 1 - ||v-w||²/2.

Thus diameter < 1 in Bloch coordinates suffices. Uniform continuity of
the Bloch coordinate map composed with each of the finitely many
active singular 3-simplexes gives a common subdivision depth.

## Ordered affine subdivision: verified finite data

Do not identify a reversed ordered affine edge with minus the original
edge in OMA's singular chains. They are distinct maps. Use exactly
the ordered simplex [v0,...,vn] and barycentric subdivision

    sd_n[v0,...,vn] =
      sum_{permutations p} sign(p)
        [v_p0, (v_p0+v_p1)/2, ..., mean(v_p0,...,v_pn)].

With m the center of a simplex, let C_m append m as the last vertex.
Then H_1[v0,v1]=-[v0,v1,m]. In degree 2 put

    H_2(c)=C_m(c+H_1(boundary c))

for each affine generator c (then extend linearly). Because
boundary(C_m q)=C_m(boundary q)+(-1)^(dim(q)+1)q, one obtains
the exact claimed chain homotopy. All terms, including degenerate
ordered simplexes, remain in the free chain model.

The accompanying exact Python replay checks sd1,sd2,sd3 have 2,6,24
terms, the chain-map equations in each dimension, H1/H2 have 1 and 4
terms, both homotopy equations, and the standard mesh bound in the
reference simplex. The general mesh proof is by nested barycenters:
if A is a subset of B with cardinalities a<=b, their centers differ
by (b-a)/b times the difference of the center of A and the center
of B\A; the factor is <=n/(n+1). Convexity bounds the remaining
distance by the parent diameter. This iterates for every affine
piece; exact finite reference checks alone do not prove uniform
continuity or the general iterated estimate.

## Octant cycle and nonboundary argument

For each sign vector e in {±1}^3, define an actual OMA singular
2-simplex by normalized barycentric combination of the signed coordinate
axes followed by P. The normalization is defined everywhere, because
the barycentric weights are nonnegative and sum to 1. The 8 simplexes
weighted by e0*e1*e2 have identical face maps in cancelling pairs;
the ordered 12-edge cancellation is exact. Each face trace has
Re(T)=1/4 and Im(T)=-(e0*e1*e2)/4, hence the signed total principal
argument is -8*pi/4=-2*pi, nonzero.

Extend the vertex phase by rational linear combination to a
real-valued functional on the actual ambient OMA degree-two chains.
It need not be globally closed, nor rational-valued. For a chain
whose active simplexes each lie in a closed octant, the homotopy
preserves each simplex's octant; its boundary evaluates to zero by
the local four-point identity. Thus subdivision preserves the phase
of the octant cycle. If the cycle were the boundary of a D-supported
3-chain, after sufficiently many subdivisions, every active
3-simplex would satisfy the local criterion. Chain-map commutativity
then forces the phase of the subdivided octant cycle to vanish,
contradicting its invariant nonzero value. Apply rational separation
to the actual filling-image submodule, as in OMAP1OrientationReduction.
This gives the rational functional the leaf asks for. It is not
appropriate to coerce arbitrary real phase directly to Q.

## Remaining Lean obligations (no new axiom)

- Construct the continuous octant maps, prove their images in D,
  and identify continuous face maps (not just vertices).
- Prove the projector/Bloch correspondence, the trace factorization,
  the sector estimate and the principal-argument addition lemma.
  OMAP1BargmannAlgebra.lean is an unqualified draft of several of
  these algebraic sublemmas with the real OMA HSpace.
- Realize ordered affine maps as continuous maps of OMA BarySimplex;
  lift the finite certificate to linear operators on actual Finsupp
  chains and establish their boundary and support lemmas.
- Prove shrinking mesh plus common depth, and iterate the local
  cocycle and homotopy argument for arbitrary continuous fillers.
- Apply rational separation and execute the pinned OMA checker with
  Lean 4.33.1, formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53,
  Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
  The existing WST sphere-rank proof is a separate route, and the
  4.35.0 WST qualification is not a substitute for this checker.

One potential simplification for future implementation is to use the
finite ordered low-dimensional subdivision identities above instead
of importing the 46-module WST sphere stack. The estimate and
chain-lifting proofs remain real Lean obligations; no proof is being
submitted to OMA until they close.
