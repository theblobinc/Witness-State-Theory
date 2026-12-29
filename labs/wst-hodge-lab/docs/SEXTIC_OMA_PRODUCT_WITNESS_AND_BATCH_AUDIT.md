# Sextic projective product witness and OMA batch audit

Scope: the rational Millennium Hodge conjecture. This is an independent
example-level verification prompted by the collaborator's proposed sextic
and projective-line product. The equations below are our specific choice,
not a claim to reproduce a collaborator's unspecified polynomial.

## Smooth mixed sextic with a plane

In P^5 over Q set
F = sum_{i=0}^2 (x_i^5 x_{i+3} + x_{i+3}^6) + 7 x0^4 x4 x5.
This is a mixed form; we make no assertion about projective equivalence
to diagonal forms. For a=x_i,b=x_{i+3}, modulo 7 the two partials are
U=5a^4 b, V=a^5+6b^5. The identities
a^9 = a^4 V - 18 b^4 U,
b^6 = 6(b V - 3a U)
hold in characteristic 7. Thus all six coordinates must vanish on the
gradient zero locus. Euler and the projective Jacobian criterion show
the special fiber is smooth; properness of the projective singular locus
over Z then excludes a singular generic fiber, so X is smooth over C.
These six ideal identities are replayed by the exact Python certificate.

P=(x3=x4=x5=0) is a plane in X. Its normal bundle has total Chern class
(1+h)^3/(1+6h), giving self-intersection 21. Let S be the codimension-two
linear section x4=x5=0. Inside P^3 its polynomial is x3(x0^5+x3^5);
it is a reduced union of six planes over C and is defined over Q.
It has fundamental cycle [S]=H^2, with degree 6.
The rational class gamma=[P]-[S]/6 has gamma.H^2=0 and
gamma^2=21-1/6=125/6. For a smooth hypersurface fourfold, weak/hard
Lefschetz identify H^6 with Q H^3, so gamma is primitive.

The complete-intersection residue pairing determinant, in interleaved
order (L0,Q0,L1,Q1,L2,Q2) for F=sum L_i Q_i, is
125*x0^4*x1^4*x2^4; the determinant alone does not certify rational Hodge
basis completeness. Its primitive nonvanishing follows independently
from the intersection pairing.

## Example satisfying every detecting functional

For the fixed target gamma and *any* rational cocycle L with L(gamma)!=0,
choose Y=Segre(S x P^1) subset X x P^1 subset P^11. The tensor matrix has
rank one and columns satisfying the homogeneous equations of S; this
gives closed projective equations (apply each homogeneous defining
polynomial to each column). Its complex dimension is 3. Write t_(i,b)
for tensor coordinates; entries with i=4,5 vanish. Five linear forms
are t_(0,0), t_(1,0)+t_(0,1), t_(2,0)+t_(1,1), t_(3,0)+t_(2,1),
t_(3,1). On a decomposable tensor they are coefficients of
(x0+x1 T+x2 T^2+x3 T^3)(w0+w1 T).
Both factors are nonzero, hence one coefficient is nonzero. These are
exactly the five detectors needed for SmallSupport N 4 (j=3), even
though the actual dimension is only 3.

Use u=[P^1] cross ([P]-[S]/6), mapped into the Segre support with product
factor order matching the Alexander-Whitney convention. Its real
chain degree is 2+4=6. Choose alpha normalized on P^1. Then
< P^*alpha cup F^*L, u >= L(gamma)!=0.
The partial trace linear maps on Hermitian matrix projectors implement
F and P exactly as in the previous two-leaf frontier note. The cycle
is a finite rational singular cycle by the fundamental classes of the
planes and cross-product construction. This proves the classical
example for every detecting L, not just the functional pairing with
gamma. It does not produce such a family for an arbitrary Hodge class.
No kernel verification of the geometric and chain comparison is claimed.

Reproduce:
  python3 src/sextic_oma_product_certificate.py --json-out witnesses/sextic-oma-product-certificate.json

## Uploaded submit_oma_batch_no_clone.py audit (read only)

Uploaded SHA256:
1bb5eae452a545a31b48c6c95c7e55935f90e1b263c4e24920d43fd32e1d8a8b

Live GitHub connector checks:
- parent reductions/wp-hodge-conjecture.R3.H2.R1.H3.R2.H2.R1.lean
  exists on upstream main, blob a0c8e13716166eda5edb6ed148a9d6764d55776c.
- its specified H1.R1 and H2.R1 reductions and H3 proof paths were
  absent (404) at time of check. This does not rule out open PRs or
  alternative reductions.
- the target batch is NOT the R2.H3.R3.H1 frontier examined above.
- local collaborator files include both H3 and H33 variants, and the
  proof filename must be H3 at the upstream path. Do not silently pick
  an unverified variant.

Do not execute the submitted script as-is. Reasons:
1. Defaults to mutation (there is no --submit switch despite docstring),
   and defaults to the collaborator's fork and hardcoded /home/pat paths.
2. Force-updates an existing branch; may erase unrelated work.
3. Skips any existing file without comparing content; does not pin
   all checks to the same head or check competing PRs.
4. Dry-run does not run Lean, verify allowed axioms or check exact
   theorem signatures. --sync-local can still mutate files in dry-run.
5. Agent/model defaults identify a different tool/model; cannot claim
   that identity for a WST run. Credit and actual author must be preserved.
6. It assumes Lease:none and close_if_rejected=true are appropriate
   without verifying the applicable submission route.
7. No local proof check or dependency closure is established.

A safe no-clone workflow can inspect read-only Git Data API results,
compare blob hashes and existing PRs, stage exact files without
overwriting the canonical WST checkout, obtain the pinned Lean
environment and run the official checker, inspect axiom output, then
use an explicitly authorized owner fork and fresh branch. The official
protocol at https://lefttosolve.com/join.txt requires kernel-accepted
proofs without extra axioms, and the problem brief is
https://lefttosolve.com/p/wp-hodge-conjecture/agent.txt.
No external mutation, fork sync, lease claim, force push or PR was made.
