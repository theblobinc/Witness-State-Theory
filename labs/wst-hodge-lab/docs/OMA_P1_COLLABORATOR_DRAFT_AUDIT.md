# OMA P1 collaborator update — intake audit

Scope: only OMA.R_wp_hodge_conjecture_R2_H3_R3_H1_R1.H1 for the
Bargmann orientation work. The separately supplied R3 batch submission
utility is reviewed, not executed. No upstream PR is opened.

## Received drafts

The two pasted shell scripts contain a Lean here-document for the same
proposed proof. Extract the payload after the cat marker, before the
closing EOF when present. The first is 1069 lines (extracted SHA-256,
excluding the EOF delimiter, no added terminal newline:
20b2fb9bbbfea57eecb744ab5b5c6654a40036859b80bf6e8b417f1a14cf6f66).
The second is 1577 lines (same normalization:
eb803d1704568547b9b7151107999200b99fb7e646162ba3a90ca91b0d9d8d52).

- First draft: four actual sorry placeholders in sd3Aff_support_nested,
  including the explicitly abandoned induction_linear support argument.
  Namespace closes, but no theorem of the upstream H1 type.
- Second draft: replaces that support argument with direct Finsupp
  linear-combination support, develops nested barycenters, sd3_contracts,
  continuous octant maps, support and boundary cancellation, and the
  nonzero phase calculation. No executable sorry found in the received
  fragment. However the text ends mid-identifier 'hτ_' in the tactic
  proof of omegaChain_sd2_z_oct, without the closing heredoc or namespace,
  without fundamental_cycle_not_boundary, a theorem inhabiting upstream
  H1, or #print axioms output. It cannot compile as received.
- Claims in the prose header that H1 is proved are not verification.

No changes to the source received from the collaborator were made.

## Independent exact check of their convention

The previous WST replay used increasing nested barycenters (center-last).
The newest draft uses decreasing nested barycenters via affCone, which
prepends the center. Reversal of an ordered affine simplex cannot be
silently identified with a sign in the actual singular chain module.

The new standalone replay constructs exactly the collaborator convention:
sd_0=id, sd_n(c)=C_first(center(c),sd_(n-1)(boundary c)).
For the standard 1-simplex, this equals [m,v1]-[m,v0].
H1=-C_first(m,c); H2=-C_first(m,c+H1(boundary c)).
All dimensions 1..3 satisfy exact ordered boundary commutation, all
needed homotopies have the expected 1 and 4 terms, nested subsets strictly
decrease, and reference simplex sup-norm mesh is 1/2, 2/3, 3/4 respectively.

This establishes the finite affine identities independently of the
uncompiled Lean code. The lifting to OMA continuous maps and uniform
continuity of arbitrary singular maps must still be kernel checked.

## Exact completion of the mathematical argument

The latest draft's local phase theorem only requires Re(T)>0 on all four
faces. This is sufficient: each angle lies strictly between -pi/2 and
pi/2, so the signed sum is strictly between -2pi and 2pi. Its exponential
is 1 by the positive four-trace product and it is therefore zero.
Our stronger pi/4 sector criterion is optional, not needed to repair
this particular mathematical statement. The 1/32 small-mesh estimate in
the draft also suffices: two telescoping terms, each at most 8/32.

The tail of omegaChain_sd2_z_oct is an ordinary additive calculation:
finish the last octant face positivity argument; the single filling
evaluation is zero. By linearity the entire H2Chain filling evaluates
to zero. Apply omegaChain to H2Chain_boundary after the cycle's boundary
vanishes, so evaluation of the next subdivided cycle equals the preceding
one. Iterate from the explicit octant evaluation -2*pi.

To conclude the non-boundary lemma, suppose b is a finite D-supported
3-chain with boundary 2 b = z_oct. For every active generator s in b,
uniform continuity on compact BarySimplex 3 supplies delta_s > 0 such
that dist(x,y)<delta_s implies dist(s x,s y)<1/32. Choose a common
positive delta (minimum over the finite support), then m such that
(3/4)^m<delta. Empty-support case is automatically zero. The received
sd3_contracts lemma applies to individual single generators; lift it
to arbitrary finite chains by the linearity of sd3Chain iterates and
the direct support-of-linear-combination lemma. Each active descendant
is an affine precomposition of an original supported simplex, so all
its vertices remain in D, and its vertex images are pairwise close.
Apply the local phase identity on every active 3-simplex and extend
linearly. Thus omegaChain(boundary 2(sd3Chain^[m] b))=0. The received
sd3Chain_boundary_iter identifies this boundary with sd2Chain^[m] z_oct.
The invariant phase is -2*pi, contradiction.

Finally use the exact fillingImage submodule and separation from
OMAP1OrientationReduction.lean:
    FundamentalExistence := ∃ z, ChainIn D z ∧ IsCycle z ∧ z ∉ fillingImage
    orientation_of_fundamental : FundamentalExistence → upstream.H1
The actual projective set definitions agree definitionally. The real-valued
phase is NOT itself the rational functional required by H1.

## Source and toolchain provenance

The supplied bootstrap script prefers existing local files and arbitrary
cached bytes, then tries the exact PR commit, then falls back to moving
main. Its up-to-date check is based on file mtimes. This is not a pinned
replay. A proof receipt must rebuild the actual ancestor chain from the
fixed commit afa71475b28c6f9e0444b88ca639b256aff840fc (or the actual OMA
checker inputs), record all source digests, compiler version, and
Mathlib version. OMA pin at that commit:
Lean 4.33.1, formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53,
Mathlib 0df444a360eaa60ab8c11dca51a86af692955474.
The uncompiled source fragments do not constitute a successful replay.

## Submission script audit (separate R3 branch)

The supplied submit_oma_batch_no_clone(1).py is a side-effectful fork/PR
utility for the R3.H2.R1.H3.R2.H2.R1 branch, unrelated to the P1 orientation
leaf. It must not be run as a proof checker:
- default execution mutates GitHub; the documented --submit flag does
  not exist. --branch-only still mutates refs.
- --sync-local performs local writes even with --dry-run.
- existing target-branch refs are overwritten with force:true.
- checks only that selected paths are absent from main; it does not check
  open PRs for competing submissions on the same mathematical obligation.
- no source digest or pinned checker verdict is required for payload.
- a failed merge-upstream is swallowed, and a batch creates a single PR
  without validating the current upstream submission rules.

Read-only GitHub checks at this snapshot: parent R3.H2.R1.H3.R2.H2.R1
exists on main (blob a0c8e13716166eda5edb6ed148a9d6764d55776c).
All three exact proposed paths were not found on main. Nevertheless
PR #398282 already submits the H3 proof and PR #402894 submits a proof
of the H1 obligation itself (not the proposed H1.R1 reduction).
Both were open. PR #402689, the P1 orientation parent reduction, is
also open. Do not interpret path absence as a free or completed target.
Review actual candidate proof checks and coordinate before submission.

No GitHub writes from the supplied utility were performed. In particular,
there is no evidence of an upstream accepted result from this intake.
