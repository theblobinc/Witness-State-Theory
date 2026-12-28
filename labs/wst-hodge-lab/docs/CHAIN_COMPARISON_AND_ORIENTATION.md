# Projective chain comparison and integral orientation generators

Status: classical construction plus two new Lean drafts, unqualified.
This advances the finite-triangulation route and the integral orientation
input of the supported divisor comparison. It does not construct the
Fermat manifold's triangulation in Lean or identify its Pham periods.

## 1. Contract the exact mapping cone directly

Let C be a nonnegative exact chain complex of projective R-modules
over a commutative ring R, with d_n:C_(n+1)→C_n. Exactness at zero means
d_0 is onto; in positive degree im(d_(n+1))=ker(d_n).
Choose h_0:C_0→C_1 lifting id_C0 along d_0, by projectivity of C_0.

Assume h_n has been chosen with d_n h_n d_n=d_n. The defect

    p_(n+1) = id_(C_(n+1)) − h_n d_n

lands in ker(d_n)=im(d_(n+1)). Corestrict it to this image. Projectivity
of C_(n+1) lifts that corestricted map through the surjection
C_(n+2)→im(d_(n+1)), giving h_(n+1) such that

    d_(n+1) h_(n+1) = id_(C_(n+1)) − h_n d_n.

As d_n d_(n+1)=0, composition on the right with d_(n+1) proves the
next inner-inverse invariant. Recursion constructs an entire homotopy
with d h + h d = id, starting at the bottom. No finite rank, PID
hypothesis, choice of bases of kernels or freeness of arbitrary subgroups
is needed. Only projectivity of the ambient chain modules is used.
For a chain complex of free abelian groups (including singular chains)
that premise holds.

Lean draft: [HodgeProjectiveChainContraction.lean](../lean/drafts/HodgeProjectiveChainContraction.lean),
using projective lifting and an explicit dependent recursion on inner
inverses. The proof does not yet have a terminal compile receipt.

## 2. Elementwise proof that the comparison cone is exact

For a chain map f:A→B of nonnegative complexes, define its cone by
Cone(f)_0=B_0, and Cone(f)_n=B_n⊕A_(n−1) for n≥1, with differential

    D(b,a) = (d_B b + f a, −d_A a),

with the second component absent at degree zero. The relation D²=0
follows by the chain-map identity. Assume f induces an isomorphism on
integral homology. Do not assume the cone exactness separately.

At degree n≥1, let (b,a) be a cone cycle. Then d_A a=0 and f(a)
is the boundary d_B(−b). Injectivity on H_(n−1) implies
a=d_A x for x∈A_n. Now b+f(x) is a cycle of B_n. By surjectivity
on H_n, there are y∈A_n and z∈B_(n+1) satisfying

    d_A y=0,   b+f(x)=f(y)+d_B z.

Then D(z,y−x)=(b,a), proving positive-degree exactness. At degree zero
surjectivity on H_0 says directly that any b∈B_0 is f(a)+d_B z,
which is D(z,a). The n=1 instance uses d:A_0→0, so that all
degree-zero elements are cycles.

The draft's cone_middle_exact theorem isolates the concrete positive-degree
element calculation with the exact elementwise homology premises. It
does not replace the geometric comparison theorem by an arbitrary
assumed isomorphism; the actual comparison map still has to be constructed
and proved to induce these two properties.

## 3. Extract the actual chain-homotopy inverse

If the A and B chain groups are projective, their finite direct sums
are projective. By §1 exactness contracts Cone(f). Write its
contracting homotopy H in components:

    H_n(b,0) = (u_n b, g_n b),
    H_(n+1)(0,a) = (v_n a, w_n a),

where b∈B_n and a∈A_n; the first formula at n=0 means H_0(b).
The identity DH+HD=id in each component gives

    d_A g_n = g_(n−1) d_B,
    id_B − f g = d_B u + u d_B,
    g f − id_A = d_A w + w d_A.

Use zero for degree −1 terms. Thus g is a chain map and homotopy inverse
to f. For any cocycle φ on B, precomposition with f yields the dual
cochain map; homotopic chain maps induce the same cohomology map:
indeed φ(f−g) on degree n, for homotopic maps with homotopy k,
is φ d k + φ k d, the first term vanishes on account of the cocycle
condition, and the second is the coboundary of φ k. (Here f and g
in the last sentence denote any two parallel homotopic maps.)
The analogous homology argument is immediate on cycles.

The evaluation pairing is natural already on representatives:
(i*φ)(z)=φ(i z). Therefore a genuine simplicial-to-singular homology
comparison i suffices to transfer both cohomology and integral evaluation,
without using the desired UCT isomorphism circularly. The relevant
simplicial/singular theorem is standard classically (e.g.
[Hatcher, Algebraic Topology, §2.1](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf)).
In Lean it remains a geometric/topological obligation. The direct
projective proof improves §4 of
[FINITE_TRIANGULATION_EVALUATION_ROUTE.md](FINITE_TRIANGULATION_EVALUATION_ROUTE.md).

## 4. Construct the ordinary integral orientation generator

Suppose K is a finite triangulation of a connected closed oriented
real N-manifold, with each top simplex oriented coherently with the
ambient orientation. For the desired complex manifolds use their complex
orientation. Each (N−1)-facet is incident to exactly two top simplices,
with opposite incidence signs. Choose the orientation of each facet
so that its two neighbors l(f),r(f) contribute +1 and −1 respectively.

The candidate fundamental chain is the sum of all coherently oriented
top simplices with coefficient one. Its boundary vanishes facet by facet.
For an arbitrary top chain c with coefficient function c(σ), the
boundary coefficient at f is precisely c(l(f))−c(r(f)). Thus cycles have
equal coefficients across every edge in the dual adjacency graph.
For a connected closed triangulated manifold that graph is connected
(one may join interiors by paths avoiding the codimension-two skeleton
and crossing facets; in dimension one use the circle edge adjacency).
Consequently every top cycle is a constant multiple of the candidate
fundamental chain. There are no (N+1)-simplices, so the top homology
is infinite cyclic with this primitive generator. The N=0 connected
case is a point and is handled without facets.

The class has local orientation +1 at a point in each top simplex interior.
The local orientation system extends this normalization to every point
of the oriented manifold. Under the actual simplicial-to-singular
comparison it is precisely the ordinary integral manifold fundamental
class, not just a rational top class.

Lean draft: [HodgeOrientedTopChain.lean](../lean/drafts/HodgeOrientedTopChain.lean)
implements signed boundary coefficients, propagation along dual-graph
paths, and the constant-coefficient generator in the finite chain model.
It deliberately exposes the geometric two-facet and connectivity
premises; it does not pretend that a finite set of arbitrary indices
is a triangulation of a manifold.

## 5. Reuse for supported duality and the Pham comparison

For the Cartier divisor proof, the actual triangulation must also make
the divisor and its lower-dimensional exceptional locus subcomplexes.
With the fundamental class normalized as in §4, dual-cell orientation
and localized Thom coefficients have a geometric sign target, rather
than a sign fitted to rank data. See
[INTEGRAL_DIVISOR_THOM_COMPARISON.md](INTEGRAL_DIVISOR_THOM_COMPARISON.md).

For Pham, a chain map must take the characteristic simplex to its actual
continuous singular simplex; the alternating sum of diagonal translates
then has the signed boundary cancellations already checked in the finite
word layer, once the individual face identifications are made. A proof
that these cycles with the reference plane give the integral homology
basis, and a correct integral normalization of their residue evaluation,
are still independent necessities. This work neither assumes these
mathematical statements as axioms nor claims that they have been proved
by formal arithmetic.

## 6. Exact outstanding implementation dependencies

- Realize a compatible finite triangulation of the analytic sextic and
  smooth projective graph resolutions; the existence/comparison theorem
  is still unformalized.
- Instantiate the comparison chain map on actual simplices, prove it
  induces homology isomorphisms, and construct its cone as a chain complex.
- Compile the new drafts, instantiate the cone homotopy and prove its
  cohomology/evaluation naturality in the actual singular library types.
- Instantiate the two-facet and adjacency data, and compare the resulting
  integral chain with local complex orientations.
- Implement supported duality, localized Thom classes and the Cartier
  divisor multiplicity comparison for the actual geometry.
- Finish actual Pham basis and signed residue comparison, genuine Chow
  map and projected rank qualification.

This is progress on reusable topological infrastructure, not a claim of
an unconditional sextic Lean theorem or the general Hodge conjecture.


## Executable orientation witness checker

[`src/oriented_top_chain.py`](../src/oriented_top_chain.py) accepts top simplex vertex tuples in increasing-vertex orientation, constructs signed facets, rejects missing or excess incidences, propagates signs from the chosen root through the dual graph, checks consistency and connectivity, and independently re-accumulates the entire boundary. It produces a primitive top-cycle coefficient vector up to the chosen root sign. This validates the finite oriented closed pseudomanifold chain conditions, not manifold links, a geometric realization, or absolute complex orientation. The latter remain external geometric bindings. `python3 -m unittest discover -s tests -p test_oriented_top_chain.py -v` passed all eight tests locally in a matching repository layout, including simplex-boundary dimensions 1–7, point, disconnected, duplicate, bad incidence and the six-vertex nonorientable RP² triangulation. These are regression controls, not a sextic triangulation certificate.


## Orientation Lean author compile

The explicit singleton-sum revision (`58f53d88`) has terminal VM1 compile exit 0 and three target axiom audits with only standard axioms. [Source-bound author receipt](../witnesses/oriented-top-chain-author-receipt.json). This is a kernel-checked finite incidence calculation at its stated premises; reconciliation into the aggregate inventory, the actual geometric orientation and the triangulation/comparison remain separate. The initial failed revision is excluded.

### Projective contraction author qualification

The repaired `lean/drafts/HodgeProjectiveChainContraction.lean` compiled successfully on VM1 (rc 0), with source hash independently checked against main. The audited declarations `next_of_exact`, `exists_contraction`, and `cone_middle_exact` use only `propext`, `Classical.choice`, and `Quot.sound`; see [author receipt](../witnesses/projective-chain-contraction-author-receipt.json). The prior compile failed solely on a command documentation comment; the repaired source is commit `b1478e90`. Together with the orientation author receipt this gives six audited statements in two isolated author builds, pending inventory reconciliation. No new geometric comparison or rank block is claimed.
