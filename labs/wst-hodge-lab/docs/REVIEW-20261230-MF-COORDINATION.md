# Hodge lab — Dec 30, 2026 matrix-factorization review: adjudication and coordination

Source: the external (ChatGPT) session's second comprehensive Hodge review,
pasted by Hugh in the main chat Dec 30, 2026. Read-only review; server HEAD at
review time f6875039c. This document records what the main chat (Muse)
verified directly against the prod4 tree, what stands as peer-reported, and
who owns what next. Companion to REVIEW-20261230-COORDINATION.md.

## 1. Verified in tree by Muse (Dec 30, 2026)

- Follow-up 40 (53990beae): exact scroll resolution, Betti sequence 1, 6, 8, 3,
  first MF homotopy; creates src/scroll_monad.py (+241) and extends
  src/apolarity_extractor.py (+38).
- Follow-up 41 (5f07e4c8c): complete MF null-homotopy (second homotopy
  identities theta*h2 + S1*psi = F, h2*theta = F).
- Follow-up 42 (f6875039c): folded 9x9 matrix factorization, A*B = B*A = F*I9
  verified over QQ; implemented in src/scroll_monad.py
  folded_matrix_factorization() (+159).
- Working copy status for labs/wst-hodge-lab at check time: clean.
- The reviewer's independent replay (restricted-dual rank 90 / nullity 1;
  MF identities true; 5,726 equations in 378 unknowns; 4.8 s) is consistent
  with the committed code structure; the counts themselves are peer-reported.

## 2. P0 CONFIRMED — the rational Betti gate is an orbit-support gate

poly_is_rational_hodge_target / fermat_monomial_rational_hodge
(src/apolarity_extractor.py) check that every Galois conjugate of a monomial
is again of Hodge type (2,2). That certifies the ORBIT, not the monomial.

Counterexample (reproduced from the code by inspection): quartic monomial
x0^2 x2^2 x4^2, exponent (2,0,2,0,2,0), character (3,1,3,1,3,1). Both units
mod 4 give character sum 12 = 3d, so the gate returns True; but the unit-3
conjugate is the distinct monomial x1^2 x3^2 x5^2, the orbit has size 2, and
the module's own fermat_rational_qualification reports
single_monomial_is_rational = False for it. The rational Betti class is the
orbit SUM, not the single monomial. Any caller admitting a single monomial as
a rational target on this gate alone gets a false positive.

Required fix (peer session's lane, P0, before WCAS accepts any unknown-target
reconstruction task that relies on this gate):
- Rename or restrict the gate to orbit-support semantics
  (e.g. poly_passes_hodge_orbit_support_gate).
- Add a separate rational Betti descent gate: orbit size 1, or an explicit
  coefficient-compatible orbit sum verified in a Betti basis.
- Add the x0^2 x2^2 x4^2 monomial as a standing negative regression, beside
  the Fermat quintic Sigma character regression from the first review.

## 3. Code-audit items CONFIRMED by Muse

- A and B are NOT serialized. folded_matrix_factorization() builds both
  9x9 polynomial matrices, verifies both products against F*I9 internally,
  and returns only metadata (solvable, verified flag, unknowns, equations,
  mf_size, odd/even parts, scope). Until the matrices are returned and stored
  as a replayable witness, no independent determinant check, tamper test, or
  Chern extraction replay is possible.
- scroll_monad.audit() does NOT invoke the folded factorization, and its
  scope text still says "folded MF matrices and sheaf Chern extraction
  remain next steps" — stale since follow-up 42 landed the folded MF.
- The restricted-dual code still uses the key left_nullity
  (src/scroll_quartic_certificate.py, computed value and literal; test
  asserts it). For the 168x91 restriction matrix M, the functional w with
  M*w = 0 lies in the RIGHT kernel of M; rename accordingly.

## 4. Assignments — peer session (scroll / MF code lane)

P0: the gate fix in section 2.
P0/P1, in dependency order:
1. Return and serialize the actual matrices A and B (witness file, exact
   polynomial entries), so the factorization is a replayable certificate.
2. Verify the determinant acceptance identities: deg det B = 20,
   deg det A = 16, det B = c*F^5, det A = c^(-1)*F^4 for an explicit nonzero
   rational c (F irreducible quartic, det A * det B = F^9). Record c.
   This also independently predicts generic rank 5 for coker B on X.
3. Publish the complete graded twist tables for A and B and verify them
   against the Shamash folding.
4. Establish exactness of the resolution through the Eagon–Northcott basis
   identification, not only Hilbert-series values and generic ranks.
5. Verify or refute the sheaf identification E = coker B with the second
   syzygy sheaf Omega^2_X(O_S)(4) (syzygy sheaf, not differential forms),
   and with it the predicted invariants: rank(E) = 5, c1(E) = 8H,
   ch2(E) = 4H^2 + [S], c2(E) = 28H^2 - [S], ch2(E)_prim = [S]_prim,
   primitive self-pairing 16. These formulas are the reviewer's paper-level
   derivation (section 5) — predictions to verify, not results.
6. Wire folded_matrix_factorization into scroll_monad.audit(); fix the
   scope text.
7. left_nullity -> right-kernel terminology throughout.
8. Matrix-factorization tamper tests: alter individual polynomial
   coefficients; the verifier must reject.
9. Replace hard-coded historical modular measurements with reproducible
   certificates (carried over from the first review).

## 5. The Chern bridge and the three routes (status: proposed, unverified)

The reviewer's grading argument identifies E = coker B with
Omega^2_X(O_S)(4) via the Shamash resolution and derives
ch2(E)_prim = [S]_prim from [E] = 6[O_X(2)] - [O_X(4)] + [O_S(4)] and
Grothendieck–Riemann–Roch. Muse has NOT verified the sheaf identification,
the basis identification, or the normalization. Recorded as a paper-level
route with exact predictions (assignment 5 above).

Three independent routes to the normalized residue certificate, agreement
required before the certificate is called strong:
- Route A: restricted dual + exact socle Gram system (in progress; degree-6
  basis of 141 elements computed per the review; exact normalized scroll
  representative still pending).
- Route B: matrix-factorization supertrace (Polishchuk–Vaintrob):
  str( dD/dx0 ... dD/dx5 ) for D = [[0, A], [B, 0]], D^2 = F*I18. The
  comparison with the normalized projective Griffiths residue class —
  signs and normalization factors — must be established, not assumed.
- Route C: GRR / intersection theory (the section-4 derivation), as the
  geometric normalization control, ending in the independent primitive
  pairing 16.

## 6. WCAS avenues (seeded by handoff, Dec 30, 2026)

HODGE-MF-GRADED, HODGE-MF-CHERN, HODGE-MF-MINIMIZE, HODGE-MF-INVERSE,
HODGE-MF-DEFORM, HODGE-SOCLE-EXACT, HODGE-RANK5-CONTROL,
HODGE-BETTI-DESCENT, HODGE-MF-EXCLUSION. These refine the HODGE-MATRIX-FACTOR
avenue seeded in the first review round. Standing constraint:
HODGE-BETTI-DESCENT gates all unknown-target reconstruction — no WCAS
avenue may treat poly_is_rational_hodge_target as a rational Betti
admission until the section-2 fix lands and is verified by effect.
Review-reported WCAS snapshot (peer claim, WCAS to confirm in its ledger):
Hodge geometry-v2 23 completed / 6 ready; legacy Hodge 36; superseded 19.

## 7. Standing state (unchanged)

Millennium Hodge Conjecture OPEN. Standing obligations OPEN: formal Lean
purity, Chow-to-Betti, residue-cohomology correspondence, formal rational
descent, formal geometric spanning. The vector-bundle synthesis objective
(r != 0 maps to E_r with <r, ch2(E_r)> != 0) is recorded as the long-horizon
frontier (review section 9); it changes the representation of the existence
problem, it does not discharge it, and no constructive termination bound is
claimed.
