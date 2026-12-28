# Finite triangulation route to integral evaluation

Status: a second classical route to the actual integral evaluation isomorphism,
with a new finite-PID split Lean draft. This avoids arbitrary-rank subgroup
freeness in the singular-chain construction but adds a finite
simplicial-to-singular comparison. The new draft is unqualified.

## 1. Finite ordinary chains rather than all singular chains

Let X be the smooth complex projective Fermat sextic fourfold. A smooth
compact manifold admits a finite smooth triangulation K (equivalently use
a suitable finite CW model). Use integral oriented simplicial chains C_i(K),
free abelian of finite rank. The actual simplicial-to-singular comparison
must induce isomorphisms on homology and cohomology, with commuting
evaluation pairing as explained below. It cannot be replaced by a rank count.
Classical background: [Hatcher, Algebraic Topology, §2.1 and §3.1](https://pi.math.cornell.edu/~hatcher/AT/AT.pdf).

Weak Lefschetz on integral homology gives H_3(X;Z)=H_3(P^5(C);Z)=0:
the inclusion of the smooth hypersurface induces the homology isomorphism
below complex dimension four. Thus H_3(C(K))=0. Write d=d_4:C_4→C_3
and e=d_3:C_3→C_2. Exactness is precisely im(d)=ker(e).

## 2. Derive the split differential in two ways

Both im(d) and im(e) are subgroups of finitely generated free abelian
groups, hence finite free, hence projective. The restricted surjections
d_r:C_4→im(d) and e_r:C_3→im(e) have linear sections u and v.
The map p(x)=x−v(e_r(x)) lies in ker(e)=im(d); its restriction to im(d)
is the identity. Then

    s(x) = u(p(x)), with p(x) viewed in im(d),
    d(s(d(a))) = d(a)

for every a∈C_4. This has no premise of arbitrary-rank PID freeness.
See the draft [HodgeFinitePIDSplit.lean](../lean/drafts/HodgeFinitePIDSplit.lean).
The draft assumes the actual exactness equation and explicit finite bases,
and uses Mathlib's finite submodule basis theorem and projective lifting
([PID](https://leanprover-community.github.io/mathlib4_docs/Mathlib/LinearAlgebra/FreeModule/PID.html),
[Projective](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Algebra/Module/Projective.html)).
Its compilation is not yet observed.

Alternatively, in finite integral matrix coordinates im(d)=ker(e)
is saturated: m x∈ker(e) and nonzero m imply m e(x)=0, and C_2
is torsion-free, so e(x)=0. Every nonzero Smith invariant of d is
therefore 1. If U d V = diag(I_r,0)=J, with U,V unimodular, take
s=V J^T U. Direct multiplication gives d s d = d. This is a
conceptual certificate route if explicit finite boundary matrices become
available; no such sextic triangulation matrices are claimed here.

## 3. Evaluation isomorphism given s

As in [INTEGRAL_EVALUATION_AND_PLANE_COMPARISON.md](INTEGRAL_EVALUATION_AND_PLANE_COMPARISON.md),
let Z4=ker d, B4=im d5. The projection π(x)=x−s(d(x)) takes C4
to Z4 and is the identity on Z4. Any homomorphism H4=Z4/B4→Z
extends along π to a cocycle on C4, with exactly the intended evaluations.
Conversely, if a cocycle f evaluates to zero on H4, then f|Z4=0 and
f(x)=f(s(d(x))); hence f=(f∘s)∘d is a coboundary. Thus evaluation is
surjective and injective over the integers, not just after tensoring
with Q. The existing split-differential construction can be instantiated
once its source and this draft are qualified.

## 4. Transfer via integral comparison

Let i:C(K)→C_sing(X) send each oriented simplex to its characteristic
singular simplex (after choosing a consistent vertex ordering).
The usual comparison induces H4(i):H4(K)≅H4^sing(X).
To avoid circularly importing the UCT merely for cohomology comparison,
use a chain homotopy equivalence: the mapping cone of i is exact and
its groups are free abelian. Classically an exact bounded-below chain
complex of free abelian groups is contractible (cycles free as subgroups,
or recursively split starting at its bottom). For the latter recursion
start with Z_bottom=C_bottom, free; surjectivity onto each projective
cycle group splits, making the next cycle group a direct summand of a free
group and hence projective; projectivity suffices for the subsequent
split, without proving the direct summand is free. This supplies a
contracting homotopy using projective splitting alone. The cone is
bounded below even though the singular complex is unbounded above.
Consequently precomposition i* induces H^4_sing(X)≅H^4(K).
An equivalent standard chain-level simplicial-to-singular comparison may
supply the homotopy directly.

The evaluation square commutes on actual representatives, since for a
singular cocycle f and a simplicial cycle z,

    (i* f)(z) = f(i z).

Hence the finite integral isomorphism transports to the genuine singular
evaluation map H^4_sing(X)→Hom(H4^sing(X),Z), after identifying both
categorical and quotient homology objects. This route does not assert
that a triangulation has been constructed in Lean, and no singular
comparison or weak Lefschetz premise has been qualified here.

## 5. Why this is useful

The infinite-rank PID submodule proof is no longer mandatory for this
route: finite subgroup bases are already exposed by Mathlib, and the
chain homotopy comparison can be built by projective splitting of the
bounded-below exact cone. The supported-duality/divisor route also needs
compatible triangulations, so the same finite topological infrastructure
serves two obligations. New proof obligations are triangulation, actual
chain comparison, weak Lefschetz, and the projective contraction of the
exact cone. The latter can be treated as generic chain algebra, not as a
geometric axiom. This is a parallel route, not a claim to have closed the
integral Betti or Pham comparison in Lean.
