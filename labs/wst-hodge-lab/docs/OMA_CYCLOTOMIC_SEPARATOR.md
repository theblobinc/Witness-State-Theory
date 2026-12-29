# OMA obstruction elimination by rational cyclotomic reconstruction

## Scope and upstream statement

This implements the first, rational-functional mechanism discussed with the
collaborator, not the Kalmár finite-field graph exclusion mechanism.
Upstream source: [OMA R2.H3.R3](https://github.com/lefttosolve2/open-math-agents/blob/main/reductions/wp-hodge-conjecture.R2.H3.R3.lean),
blob e53b59afc6e54c5a9a763621118ab45f0f4a4440, theorem `obstruction_iff`.
Its proof separates a rational chain from the submodule of actual
small-support cycles plus boundaries in X. The theorem has a proof in the
source; this checkpoint does not claim an independent Lean kernel replay.

Let H be rational homology in the target degree, B the boundaries in X,
and S_j the subspace of H represented by cycles on projective algebraic
carriers satisfying SmallSupport n j. Finite unions and rational linear
combinations preserve this support condition. For a cycle c, the OMA
obstruction is equivalent to a functional L on chains, zero on B and on
every such supported cycle, with L(c) nonzero. In particular its
restriction to cycles induces a rational functional on H vanishing on S_j.

## Cyclotomic orbit elimination lemma (mathematical proof)

Assume:
1. an actual algebraic automorphism g of X preserves the specified
   support condition and acts on H;
2. P is an idempotent rational linear combination of support-preserving
   algebraic automorphism actions, commuting with g;
3. V=P(H) is a rank-one module over K=Q[zeta_m], with g acting as
   multiplication by zeta_m; and
4. an actual cycle supported at the required dimension has projection
   v=P([a]) != 0 in V.

Then V is contained in S_j. Indeed P([a]) is a finite rational sum of
images of the original cycle on actual algebraic supports, so belongs to
S_j. The same holds for every g^i v. Under a K-module identification
V=K, the vectors v, zeta_m v, ..., zeta_m^(phi(m)-1)v form a Q-basis:
multiplication by the nonzero field element v is invertible, while the
powers of zeta_m form the usual cyclotomic power basis. Thus every
functional annihilating S_j annihilates V. For a target [c] in V this
contradicts L(c) != 0, and obstruction_iff yields the required
small-support representative with filling in X.

Equivalently write L(x)=Tr(a*x) on V using the perfect trace form.
The equations Tr(a*zeta_m^i*v)=0 for i=0,...,phi(m)-1 imply a=0.
This propagation is about the projected *geometric* cycle, not about
declaring an arbitrary field element a cycle. If the target has other
components, those components still need independent coverage. If a
module has multiplicity >1, one seed need not suffice. For an arbitrary
smooth projective X the required automorphism and rank-one modules
need not exist. The general Millennium theorem and the upstream H1
family construction therefore remain open.

## Exact degree-114 arithmetic control

Existing WST CM polarization uses K=Q(zeta_114), dimension 36, and
xi=-(zeta^6-zeta^-6)-(zeta^7-zeta^-7)+(zeta^9-zeta^-9)
 +(zeta^12-zeta^-12)-(zeta^13-zeta^-13)-(zeta^16-zeta^-16)
 +(zeta^18-zeta^-18). The accompanying program uses xi as an ABSTRACT
 test vector, not a newly constructed supported cycle.

For M the matrix with columns zeta^i xi in the power basis and
T_ij=Tr(zeta^(i+j)) computed by integer Ramanujan sums, the exact replay
gives det(M)=51104479969=226063^2; the mixed trace matrix H=T M is
symmetric, with determinant
594653515467258192953142098173071423616736213916468243848321361.
Its determinant factors as 3^18 * 19^34 * 226063^2.
Its Smith invariants are 1 (twice), 19 (16 times), 57 (16 times),
12885591 (twice). Modulo 5, 7, 11 and 229 it has full rank 36.
The bad-prime ranks are 18 at 3, 2 at 19 and 34 at 226063.
These are lattice rank effects, not rational obstructions.

The program also checks an explicit rational separator normalized to
evaluate to 1 on the missing final column when only the first 35
columns are admitted; it then checks the complete exact membership
witness after the final column is admitted. This is a control for the
DUO witness contract: finite-span separator != global separator.
Failure on a finite search is not evidence of an actual OMA
obstruction, whereas exact spanning of the target by authenticated
supported classes is sufficient to eliminate one.

## Next geometry gate

For each unresolved Fermat target, record actual carrier equations
(or an audited existence-level construction), support dimension,
chain/cycle class, rational algebraic projector, equivariance, and a
nonzero projection. An existing degree-114 CM support/transfer note
gives a classical existence-level argument using uniruledness,
weight-one Hodge structures and Lefschetz (1,1); the present computation
does not independently validate its final fourfold cancellation.
Apply this lemma to the final fourfold orbit only after the geometric
transfer and nonzero projection are established there. Do not derive
this gate from the norm of xi alone.

Replay:
    python3 src/oma_cyclotomic_separator.py > /tmp/oma-cyclotomic-separator-114.json

Requires SymPy; all numeric tests are exact. No external submission.
