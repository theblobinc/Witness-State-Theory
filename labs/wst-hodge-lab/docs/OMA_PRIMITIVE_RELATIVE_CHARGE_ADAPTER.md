# OMA primitive relative charge adapter and collaborator audit

2026-12-29. The Millennium rational Hodge conjecture remains the target.
No proof of universal support existence is claimed.

## Actual upstream obligation

Inspected upstream [R3.H2.R2.H2.R2](https://github.com/lefttosolve2/open-math-agents/blob/84bb8ee907ca07d138da5efa9fe73c7cc0048eb7/reductions/wp-hodge-conjecture.R3.H2.R2.H2.R2.lean), blob c47b93940b0f1391f442cff62f8cc2121ec3431a.

H1 takes a smooth projective X, integers k,m with m>0, d=2k+m+1,
a nontrivial ambient two-cocycle alpha, and a smooth rational
diagonal-cycle a of degree 2(k+m) whose m-fold cap cut is an X-supported
boundary. The functional B must kill X-supported boundaries and every
one-cut higher Hodge cycle for every permitted ambient cocycle beta.
If B(a) is nonzero, H1 requests a continuous singular cycle y supported
on some Y⊆X satisfying SmallSupport n (k+m) Y, with B(y) nonzero.

In particular H1 does NOT require B(y)=B(a), a support for a itself,
a reconstruction a=y+boundary, or a smooth y. Its extra cap annihilation
hypothesis is essential for the matching linear formulation.

## 1. Actual supported charge, not a parallel chain model

New Lean file OMAPrimitiveRelativeCharge.lean imports the actual upstream
statement. For any degree q define S(X,Y) to consist of all singular
chains c expressible as y + boundary(q)b, with ChainIn Y y, IsCycle y,
and ChainIn X b. Closure under rational linear operations is proved using
the actual OMA Finsupp boundary and ChainIn. The charge is the quotient
map by this submodule (defined on all ambient chains); zero is equivalent
to the displayed actual decomposition. On X-cycles for Y⊆X this
restricts to the image of the standard map H_q(X) -> H_q(X,Y); the
topological chain-to-homology comparison is not formalized here.

The file also proves:

* a nonzero B(a) with zero charge yields one actual supported detector
  when B annihilates X-boundaries;
* a boundary-closed B descends to the charge quotient iff it is quiet
  on every Y-supported cycle (not just a supplied finite matrix basis).

This supplies a sound endpoint for finite relative-charge verification.
The actual support and chain comparison must still be provided.

## 2. Exact primitive pool quotient

For l=k+m write P for the span of all actual OMA chains y on one
eligible SmallSupport n l Y subset X, with IsCycle y. Let D consist
of all actual X-supported boundaries. Let C consist of the single-cut
chains cap(l,beta)u precisely as quantified in H1. Define

    S = span_Q(P_generators union D union C)
    q(a) = mkQ_S(a).

There is an exact equivalence (fixed primitive input a):

    q(a)=0
      iff every rational B killing D and C with B(a) != 0
          detects some one eligible support.

Forward direction: if every eligible support is quiet, B kills the
entire generating set of S, contradicting a in S and B(a) != 0.
Reverse: if a is outside S, a rational linear separator that kills S
and reads 1 on a is obtained by extending the dual of the singleton
span of the nonzero quotient class. It is closed on D, quiet on C
and on all supports, contradicting the supposed detection property.

This is a weaker target than reconstructing a on one particular Y
and an exact match for the universal H1 detector. It needs neither
an irreducible component extraction nor union-support closure. A
recursive support engine can accumulate valid charges modulo the
actual higher caps. A bounded candidate list is NOT the quantified
set of all eligible supports.

OMAPrimitiveH1Interface.lean gives the explicit wrapper
PrimitiveChargeProducer iff the upstream H1, retaining the exact
cap, cut, and period hypotheses. It requires the actual upstream
R3.H2.R2.H2.R2 module. It is a conditional interface/equivalence,
not a solution to H1.

## 3. Three new collaborator files: source audit

### OMAGuard.lean

The command elaborator looks up an existing theorem and imported
catalogue target, checks universe parameters, constructs the expected
proof/disproof/conditional-reduction type, then tries kernel admission
of a theorem whose term is the candidate constant. A reduction passes
only after its hypotheses are explicit in the type.

Useful type guard, but not an axiom audit. A theorem that depends on
sorryAx or an admitted theorem can still have a correct type. It is
necessary to separately audit transitive axioms via #print axioms.
The source was inspected, not compiled here.

### HodgeJackpotMasterScaffold.lean

Contains concrete Segre partial-trace maps, orbit projector algebra,
a projective-algebraicity argument and a hyperplane-avoidance
SmallSupport argument. The positivity/rank/orthogonality work is
conditional on the stated vector-space data. The Segre product
witness is a structure with an actual supported cycle and nonzero
pairing fields; assembling it does not construct these fields.
The P1OrientationWitness similarly packages hypotheses rather than
itself producing a chain/cochain.

The universal separation theorem is useful and is reproduced in
the new adapter for the exact primitive pool plus caps. It says that
a universal separating-functional detector condition forces
algebraic-span membership; it does not establish the detector condition.

### HodgeDeRhamLefschetzAndCycleConstructor.lean

The smooth-image union construction and pushforward lemmas are valuable
provided the source SmoothProj, algebraicity of the union, maps, and
supported component cycles are supplied. The named Lefschetz bridge
explicitly assumes hSheafLefschetz11, including the de Rham comparison,
divisor-resolution cycles, and supported boundary relation. This is
not discharged merely by the classical Lefschetz (1,1) theorem:
the singular-chain realization and period comparison have to be
formalized against the upstream hypotheses.

The single-support extraction lemma is correct as a linear span
argument. Its conclusion is one eligible support set, not necessarily
irreducible (SmallSupport does not imply irreducibility).

The Fourier closure theorem assumes hPool. In particular, for a
nonzero residual r orthogonal to Alg_j, it assumes z0 in Alg_j and
B(r,z0) nonzero. Those fields are already incompatible with
orthogonality, regardless of the orbit projector, m, group, positivity
or Galois invariance. The new theorem
seed_conflicts_with_residual_orthogonality isolates that fact.
Thus hPool must be supplied by a genuine geometric existence theorem;
one cannot use the same contradictory residual assumption itself as
a recipe constructing z0. The proposition can hold vacuously when
there are no nonzero orthogonal residuals.

The uploaded files contain no textual theorem-level sorry in these
sections (comments discuss the policy), but this does not establish
the pinned build or transitive axiom status.

## 4. Replay instructions

Base adapter: use exact upstream statement blob 3a83d9fa72d8630839eee225f00391912cac7dac
(as in the prior standalone OMA compatibility check). Compile its
OMAStatements/S_wp_hodge_conjecture.olean, then compile the base adapter
with that root added to LEAN_PATH. All declarations print their axiom
dependencies. Record environment and result; local Lean is unavailable
in the agent workspace.

Full H1 wrapper: compile the exact upstream
OMAReductions.R_wp_hodge_conjecture_R3_H2_R2_H2_R2 ancestor chain
in its pinned OMA environment, compile OMAPrimitiveRelativeCharge.lean
to OMAPrimitiveRelativeCharge.olean, then check
OMAPrimitiveH1Interface.lean. Do not recreate a local stand-in for
the upstream H1 and call that pinned verification. Its #print axioms
lines separately test the final equivalence.

As of authoring, the new files have not been compiled. Treat them as
drafts until actual Lean validation. No upstream submission.

## 5. Next mathematical obligations

* Produce actual OMA simplex/support certificates for new algebraic
  correspondences; verify their geometric maps and support predicates.
* Validate cap generation on explicit fourfolds with genuine primitive
  classes. In particular verify exact identification of algebraic cycles
  with OMA continuous singular chains and of the polarization with OMA cap.
* Seek a proof that primitive charge always vanishes after allowing all
  genuine algebraic supports, boundaries and caps. The equivalence
  above identifies the missing theorem; does not solve it.
