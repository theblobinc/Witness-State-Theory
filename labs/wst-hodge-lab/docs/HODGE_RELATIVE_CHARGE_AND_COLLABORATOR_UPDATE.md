# Relative charge replay and collaborator checkpoint

2026-12-29. Goal: Millennium rational Hodge, not a wider Fermat census.

## Repository review (read-only)

* patrickkelavag1994-spec/hodgeconjecture @ 085e74d6893127b2949cca055cb4609cf1fea2ac:
  TotientSeashell.lean introduces signed factor-depth weighting and the
  totient cutoff. Its stated missing decomposition/combine assumptions
  remain; the finite (2,3) grid does not prove geometric realization.
  In fact for twist -1 the weighted recurrence has a closed form:
  extend phi(1)=1, then phi * K_- = epsilon under Dirichlet convolution;
  phi = id * mu, hence K_- = 1 * (mu id), i.e.
  K_-(n) = product over p|n of (1-p). This follows by finite divisor
  convolution, not analytic continuation. It is an arithmetic control,
  not a geometric transfer.
* patrickkelava1994-bot/rationalhodge @ 693a4d19a9ce1f06ca9a98397edcfbdfb51e175e:
  uploaded scripts for OMA P1 orientation, including the ancestor
  build recipe and proposed Bloch-sphere/Bargmann cocycle proof.
  This is useful for the singular-chain comparison leaf; an uploaded
  script and its claims are not evidence of a successful pinned check.
  Its fetch fallback mixes a pinned commit and main, so record actual
  file hashes before treating a compilation as pinned.
* kimihiro64/hodge-tensor @ 69f363c780fe3de83cf00b0051412dc6fd4a3c03:
  new partial HodgeBridge modules AmbientReadout, LocalDirections,
  NaturalReadout, ScalarAtlas, ScalarMultiplication, StableCharges.
  AmbientReadout uses the range of the map to relative homology as a
  finite charge space, its kernel as the image of homology of an open,
  and factors a period functional when the quiet hypothesis kills that
  kernel. The linear algebra is directly relevant; the quiet hypothesis
  and geometric existence are separate. We have not built/audited
  all its imported dependencies for axioms.
* lefttosolve2/open-math-agents: Hodge-specific commit
  84bb8ee907ca07d138da5efa9fe73c7cc0048eb7 is a reduction to
  primitive detection and cap lemmas. Its H1 explicitly asks for an
  actual SmallSupport Y and a cycle y with B(y) nonzero, given a
  primitive Hodge input a with B(a) nonzero. H2 lifting, H3 cap
  descent and H4 annihilator propagation are separate hypotheses.
  This is exactly the detector interface targeted by our relative gate,
  not a proof of universal support existence. Head 99017b273ee85343c614ac4e9cabc57bb5879c33 is a
  Bloch proof, not a Hodge closure.
* WST main previously 05a1f66a46ff4136b5d71627a96c08f86f156dd6.

## Exact relative-charge formulation

For a closed algebraic support Y included in X, the relative homology
sequence gives ker(j: H_q(X,Q) -> H_q(X,Y;Q)) = im H_q(Y,Q).
Let Q = im(j). A functional lambda descends to Q iff it kills all
supported classes. The induced functional on Q extends to H_q(X,Y)
over Q by linear algebra. Thus a nonzero value on the kernel is exactly
a supported detector. A zero relative charge of a target class is
exactly reconstructibility from H_q(Y). The open U in hodge-tensor
is not automatically a closed algebraic support Y; that identification
is NOT made here.

For an injective matrix chain map F, choose quotient matrices Q_i with
kernel im F_i and right inverses R_i. The quotient boundaries are
Drel = Q_low D_X R_mid and Urel = Q_mid U_X R_up.
Verify Drel Q_mid = Q_low D_X, Urel Q_up = Q_mid U_X, Drel Urel=0.
The new script cross-checks the resulting charge rank against the
existing supported-image rank and relative target filling against
reconstruction. To verify descent, solve exact rational equations
lambda = mu Q_mid + beta D_X, mu Urel = 0. The ambient coboundary
correction beta cannot in general be dropped. For noninjective
reduced maps use their mapping cone, not a degreewise quotient;
the script explicitly rejects such maps.

For the full simplicial family on CP1 x CP1, quotient out the actual
support subcomplex by deleting its coordinates. Six union supports
have relative H2 rank zero; six vertical-only supports have relative
H2/charge rank one, with horizontal test functional descending.
These are true simplicial quotient checks, not only reduced rank
calculations. Exact target reconstruction and topological comparison
for the explicit family were separately checked by the frontend.

The primitive test a-b does not descend for the union because it
detects actual supported classes. A descending functional is an
exclusion certificate only for that supplied support. Neither relative
homology nor factorization of a quiet period produces the missing
universal geometric support.

Replay: python3 src/hodge_relative_charge_gate.py --json-out /tmp/relative.json
