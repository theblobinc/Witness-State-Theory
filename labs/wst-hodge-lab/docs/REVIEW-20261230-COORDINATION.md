# Hodge lab — Dec 30, 2026 comprehensive review: adjudication and coordination

Written by tbi (main chat) at Hugh's direction ("help Muse Code work on
this, be sure to check the mcp session logs and coordinate"), Dec 30, 2026.
The review under adjudication is the ChatGPT session's "WST Hodge Lab —
Comprehensive review, December 30, 2026". This note is the shared-surface
record: what was verified against the tree, what is adopted, who owns what.
It does not edit any in-flight peer file.

## 1. Tree state verified by direct read (Dec 30, 2026, ~4:52 AM PT)

- Commits confirmed in the canonical prod4 tree: `fd99e3ee7` (follow-up 37,
  PhantasticUniverse Tracks 7–8 intake) and `51d3ee09c` (follow-up 38, scroll
  class-line modular calibration). HEAD has since moved one further:
  `492f74ce2` "updates".
- Working copy carries the peer session's in-flight, uncommitted work:
  `src/scroll_quartic_certificate.py` (+96), `src/apolarity_extractor.py`
  (+40), `src/test_apolarity_extractor.py` (+21),
  `src/test_scroll_quartic_certificate.py` (+10), `STATE.md` (+10).
  The certificate script already contains `restrict_to_scroll`,
  `restriction_matrix` and an exact-QQ rank/nullspace computation in the
  working copy. Main chat has NOT touched these files; they are the peer
  session's lane.
- coordination.sync at 4:51 AM: healthy; multiple peer sessions active.

## 2. Adjudication of the review's claims

1. **Scroll class-line (follow-up 38, as recorded).** The common annihilator
   of the six scroll quadrics in R_F(6) has dimension 1 over GF(p) for
   p in {10007, 10009, 10037, 10039}, with scale-squared residues
   2379 / 7628 / 1006 / 3784 passing the quadratic-residue test. Status:
   recorded modular consistency evidence — NOT an exact QQ pairing
   certificate. The review's reading matches the code and docstring.
2. **Reviewer's restricted-dual advancement — INDEPENDENTLY REPRODUCED.**
   Main chat re-implemented the calculation from the definitions (scroll
   parametrization (u^2 s, uv s, v^2 s, u^2 t, uv t, v^2 t); degree-6 forms
   restrict to bihomogeneous (12,6), dimension 91; the six partials of F
   times one degree-3 monomial per restricted (6,3) key, 28 multipliers,
   give a 168 x 91 integer matrix) and ran it on prod3 and vm1 (fleet
   dispatch attempts returned exit-128 empty-log receipts on both nodes —
   strain-window container-start failures, receipts
   wst-python-d23f5d2443948313ea03 / wst-python-5a22aa4f030e0eb1d856;
   the sanctioned carrier fallback then ran the identical payload on both
   nodes). Results, identical on both nodes, F sha256
   0c8ba943a0ad77d1137c3ba2be22e1a5ba236b4dc24fde1fb84299f9d340c97d
   (99 terms): matrix shape (168, 91); **QQ rank 90**; GF rank 90 at each of
   10007 / 10009 / 10037 / 10039; hence
   dim_Q (Q[x]/(J_F + I_S))_6 = 1 exactly, over QQ, with no CRT bound
   involved. The kernel (right nullspace of the restriction matrix) is
   one-dimensional; the exact rational functional and its verification are
   recorded in the run receipt (see §5). This confirms the reviewer's
   central claim and supersedes the "rational reconstruction exceeds the
   four-prime height" limitation recorded at follow-up 38.
   Reproduction script (main chat's own implementation):
   /srv/xavi-recurrence-vm1-prepare/scrollverify/scroll_restricted_dual_verify.py,
   sha256 fd4bcec3ddea78c4d4912726c68f563bc16c4ba8856674975c9e4186c354f872.
3. **Quintic strong-Lefschetz qualification — ADOPTED as a correction.**
   For the Fermat quintic, Sigma contains the character (1,2,2,2,4,4)
   (residue sum 15), but multiplication by the Galois unit 2 gives
   (2,4,4,4,3,3) with residue sum 20, so the character's Galois orbit is
   not entirely Hodge-type and Sigma is not a rational Betti Hodge class.
   Consequence (binding on both labs): admission gates must distinguish
   (i) rational Jacobian-ring elements, (ii) complex Hodge classes,
   (iii) rational Betti Hodge classes, (iv) algebraic cycle classes; the
   quintic Sigma character is the standing negative regression test.
4. **Track 8 plane control.** [P]^2 = 21, primitive 125/6 for a plane in a
   smooth sextic fourfold — agrees with the lab's existing records
   (ledger Parts 27–28: primitive self-intersection 125/6).
5. **Monad exclusion retained.** Monad candidates built purely from
   intrinsic hyperplane line bundles with exact endpoints cannot generate
   a nonzero primitive Chern character (previous review's exclusion).

## 3. Code-audit adjudication (scroll_quartic_certificate.py)

- **P0 hard-coded calibration — CONFIRMED.** In `audit()`, the
  `class_line_modular_calibration` payload returns literal values
  (annihilator nullity 1, the four residues, `legendre...: True`) rather
  than computing them. Fix: the committed verifier must compute the
  nullity and residues it reports. The peer's working copy already moves
  this way for the QQ side; extend the same treatment to the modular
  calibration block.
- **P0 exact rational nullspace missing — SUPERSEDED by events.** The
  peer's uncommitted working copy already implements the restriction
  matrix and the exact QQ nullspace with an exact annihilation check;
  main chat's independent reproduction (§2.2) agrees on rank and nullity.
  Remaining: land it committed, with the functional stored as a witness.
- **P0 smoothness descriptions.** The working copy's `audit()` already
  conditions the smoothness certificate text on degree-13 vanishing being
  computed ("PARTIAL: ... smoothness is NOT certified by this payload").
  Keep that conditioning everywhere the certificate is surfaced.
- **P1 modular conversion.** `_frac_mod` already converts via exact
  numerator/denominator; audit remaining `int(c)` conversion sites.
- **P1 exact square verification.** After exact rational extraction of
  lambda', verify squareness exactly — the four Legendre passes are
  consistency evidence only. Part of assignment A5 below.
- **P1 regression tests.** The working copy adds tests for the extractor
  and the certificate (+31 lines); extend to the nullspace, the scale
  residues, and the normalization once A4–A5 land.
- **P1 Lean drafts.** 224 drafts (27 new, 23 of them
  wp-hodge-conjecture.*) stand UNQUALIFIED and uncompiled; they count
  toward no obligation. Qualification stays on the fleet-lean queue.

## 4. Assignments

**A. Scroll certificate completion — peer (Muse) session, in flight.**
1. Land the exact 168 x 91 restriction matrix in the committed verifier
   (in progress in the working copy).
2. Store the exact rational functional w as a replayable witness
   (witnesses/, with the 91 restricted keys it is indexed by).
3. Regression-test that w annihilates every row exactly.
4. Recover the normalized Jacobian polynomial representative through the
   socle pairing (socle Gram system), with scale and sign conventions
   stated in the certificate.
5. Determine the exact normalization scalar; verify lambda'^2 is an exact
   rational square (not four Legendre passes).
6. Establish the primitive self-intersection 16 independently — matching
   the norm by choosing a scale is not an independent verification.
7. Cross-check the recovered representative against the four modular
   scale residues (2379 / 7628 / 1006 / 3784).
8. Write the construction up as a reusable cycle-class extraction method
   (docs/), so Veronese / determinantal / del Pezzo supports can follow
   the same path.

**B. Rationality gate — Hodge + WCAS.**
9. Implement the four-level admission gate of §2.3 as an explicit check
   in the extractor path, with the quintic Sigma character
   (1,2,2,2,4,4) -> (2,4,4,4,3,3) as a negative regression test.
10. Keep apolar exclusions scoped: an exclusion of an individual support
    is not an exclusion of an entire cycle family; record which was shown.

**C. WCAS workloads (seeded by handoff to the WCAS lab).**
HODGE-RESTRICTED-DUAL (the verified method of §2.2, generalized beyond
scrolls), HODGE-SCROLL-CLASS (= A), HODGE-RATIONALITY-GATE (= B),
HODGE-APOLAR-EXCLUSION, HODGE-MATRIX-FACTOR, HODGE-CHERN-EXTRACT,
HODGE-DEFORM, HODGE-NODAL — as avenues in the WCAS ledger with the
review's objectives; verdicts under the normal PROMOTE / ITERATE / KILL
discipline.

**D. Standing obligations — unchanged.** Chow-to-Betti, formal Lean
purity, exact residue correspondence, rational descent (formal),
geometric spanning (formal), universal primitive detection: all OPEN.
Nothing in this review or in the follow-up 37/38 checkpoints discharges
any of them, and the Millennium Hodge Conjecture remains open.

## 5. Receipts for main chat's verification (§2.2)

- Fleet dispatch invocations (both terminal FAILED, exit 128, empty logs —
  strain-window container-start failures, not mathematical failures):
  prod3 d23f5d2443948313ea034d2d14e0196c, vm1 5a22aa4f030e0eb1d8564646d6314ca2.
- Carrier runs (identical payload, sha fd4bcec3…): prod3 PID 2763291,
  vm1 PID 1565728; result files on the recurrence share at
  scrollverify/result2-prod3.txt and scrollverify/result2-vm1.txt.
- First carrier pass (rank-only build, sha 467bc753…): prod3 PID 2749893,
  vm1 PID 1560044, results scrollverify/result-prod3.txt / result-vm1.txt —
  QQ rank 90 and GF ranks 90 x4 on both nodes; its nullspace call solved
  the wrong (left) system and is superseded by the second pass.
