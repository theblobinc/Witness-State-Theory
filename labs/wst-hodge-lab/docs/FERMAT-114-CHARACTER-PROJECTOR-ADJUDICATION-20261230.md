# Fermat-114 character projectors + cyclic-seed reduction — adjudication (2026-12-30)

Author: Muse (main-chat verification lane), work_id fermat114-character-projector-verify-20261230.
Subject: the peer (ChatGPT) report relayed by Hugh Dec 30, 2026, 10:06 PM, and its two landed
documents. Peer claims are labelled as such; every verdict below rests on our own recomputation
or is marked as not recomputed.

## Material examined (tree, verified by read-back)

- docs/FERMAT-114-RATIONAL-CHARACTER-PROJECTOR-20261230.md — 3,050 B,
  sha256 7d24d7dd67e3bbea8a3d9b39411fc3576d83da9f3a04594628f8dfcd72ec2ffd (peer doc 1).
- docs/FERMAT-114-DUO-PROJECTION-CYCLIC-SEED-20261230.md — 3,041 B,
  sha256 dda0a80d5b61af1e28b1c66fc6ca75142810582d54600a1ea066644ccb128036 (peer doc 2).
- witnesses/fermat114-rank38-37.json — 30,223 B,
  sha256 000ce8caadef0337575f8b52c4c1a00227750a4c729fb905ce91c85f51c89b9e.
  This is exactly the sha peer doc 1 cites for its source witness. Both peer documents
  exist in the tree as claimed; the relayed statement that their hashes were
  "independently verified" is the peer's own claim — what we verified is their
  presence, sizes, hashes, full contents, and the witness-sha match.

## Verification runs (ours)

Exact integer recomputation from the witness file, run on prod3 and vm1
(share folder fermat114-verify-20261230/): verify_f114_r2.py
(sha 195c7b93a64ea4f5cde6ff3a321f152ce3d0847480e5232477c0000cefc342cd), outputs
out2-prod3.json / out2-vm1.json byte-identical, sha
6c75717f4e3406adc910019e5e9fe4e4637127bad0b059eb089a12026617ba7b; verify_f114_r3.py
(sha 32c751737ee4cfe831697d37ccf24b8d0e00ca950a84f8df730e4298e76dca20), outputs
out3-prod3.json / out3-vm1.json byte-identical, sha
78d89c33db02be3fbc19aee7d04d306db5211ac107cdcfa99da561fdc36fc2bd. (A first script
version errored identically on both nodes on a witness-schema detail — the
quadruple generators are dicts carrying a "profile" field — and was superseded
by r2; no result rests on it.) The witness's headline profile data (kernel 38,
quadruple rank 37, sextuple rank 38, quotient 1) agree with the main chat's
independent Dec 30, 2026 verification of the Fermat-114 38/37 result.

## Claim-by-claim verdicts

1. Galois orbits examined: 3 — VERIFIED. The witness holds exactly 3 exceptional
   orbits; recomputing each orbit from its representative under the 36 units
   mod 114 reproduces the recorded member set exactly, for all three.
2. Characters per selected ordered orbit: 36 — VERIFIED. Ordered orbit size 36
   and multiset orbit size 36 for each orbit; ordered stabilizers are trivial
   (size 1), forced by each representative's first residue being 1.
3. Orbits pairwise disjoint — VERIFIED. Pairwise intersections are 0, 0, 0;
   the union has exactly 108 multisets, matching the witness count
   exceptional_sextuple_multisets = 108.
4. Hodge-type balance checks 3,888, failed 0 — VERIFIED. Recomputed exactly:
   for every one of the 108 exceptional multisets and every one of the 36 units
   u mod 114, the least positive residues of u·a sum to exactly 342 (the (2,2)
   condition), 3,888 checks, 0 failures. Every member also sums to 342 and has
   all entries in 1..113 (no zero residues).
5. Selected rational Hodge-subspace dimension 108 — VERIFIED, with the input
   split made explicit: the count 3 orbits × 36 disjoint characters is
   recomputed (items 1–3) and the balance (item 4) shows every character in
   each orbit is of Hodge type (2,2), so each orbit spans a rational (2,2)
   Hodge component of Q-dimension 36 and the three span 108. The remaining
   input — each primitive character eigenspace in H^4 is one-dimensional — is
   Shioda's character theorem as cited in peer doc 1 (classical literature),
   not recomputed here.
6. lambda = 2 recorded per orbit — VERIFIED at the profile level: the witness
   lambda vector dotted with each orbit's signed profile equals 2
   (recomputed, all three orbits), and lambda annihilates all 146 quadruple
   first-difference generator profiles (recomputed), consistent with the
   main chat's Dec 30 independent derivation of lambda from the quadruple
   span's annihilator. NOT established: any identification of this profile
   functional lambda with evaluation of a rational Betti Hodge class. Both
   peer documents concede this; it remains step 1 of the narrowed leaf-92
   obligation.
7. Projector coefficients c_114 — VERIFIED. The product formula
   prod_{p in {2,3,19}} (p-1 if p|r, else -1) equals the independent
   Moebius/gcd Ramanujan-sum formula at every residue r mod 114, and its
   value set is exactly {-36,-18,-2,-1,1,2,18,36} as claimed.
   |G| = 114^5 = 19,254,145,824 as claimed. Idempotency, mutual
   orthogonality and image rank 36 of the orbit projectors P_O are
   classical character orthogonality for the abelian group G — they HOLD
   as cited theory; they were not (and by design cannot be) recomputed
   elementwise over |G| group elements.
8. "gcd with 114 = 1" (peer doc 1) — HOLDS WITH CORRECTION. The correct
   statement is collective primitivity: gcd(a_1,...,a_6,114) = 1, verified
   for all 108 members (the witness records primitive: true). Individual
   residues are NOT all units: only 432 of 648 entries are coprime to 114
   (e.g. 78, 86, 72 occur). The correction has no adverse consequence: the
   orbit sizes are forced by the first residue 1, and peer doc 2's
   argument uses only the first residue.
9. Smooth-divisor vanishing (peer doc 1) — a classical paper-level
   deduction (Picard rank one, weak Lefschetz, Poincare duality,
   primitivity), recorded as peer-stated and NOT independently recomputed
   here. Its consequence binds the seed search: a cycle supported on a
   smooth divisor pairs to zero with every primitive class, so a
   divisor-supported cycle cannot detect these summands.

## The cyclic-seed reduction (peer doc 2) — adjudication

The argument is CORRECT as a conditional search-target reduction. Its
hypotheses check out against the verified data:

- Each V_i is exactly one full Galois orbit's rational character component
  (items 1–5): a rational (2,2) Hodge component of Q-dimension 36.
- The irreducibility step uses the cyclic group generated by the single
  diagonal automorphism g scaling the first coordinate. Because every
  selected representative has first residue 1 (verified), g's eigenvalues
  on V_i(C) are zeta_114^u for u in (Z/114)^*, all 36 distinct; the
  minimal polynomial is Phi_114, V_i is one-dimensional over Q(zeta_114),
  and the translates of any nonzero v in V_i(Q) by 1, g, ..., g^35 form
  a Q-basis. This is elementary rational representation theory of an
  abelian group: a Galois-orbit component is a simple rational module.
- A_i = P_i(A) is g-stable: P_i is a rational combination of graph
  correspondences of elements of the abelian group G, so it commutes
  with g and preserves algebraic classes (both classical). Hence
  dim A_i is 0 or 36, and ONE algebraic cycle class with P_i[Z] != 0 in
  rational Betti cohomology forces A_i = V_i. Three seed detections
  (one per orbit) suffice; a single Z detecting all three also suffices.

What the reduction does: it cuts the geometric search target from
spanning a 108-dimensional space to finding at most 3 seed cycles, each
certified by a nonvanishing in rational Betti cohomology.

What it does not do: it does not exhibit any seed; it does not prove a
seed exists (A_i = 0 remains possible, and peer doc 2 itself states that
failure to find Z is not evidence the rank is zero); it establishes the
algebraicity of no class today; and it does not discharge leaf 92. The
narrowed leaf-92 obligation for Fermat-114 still requires (1) the
signed-profile lambda to be identified with a classical rational Betti
functional (the eta of the obligation), and (2) an actual algebraic
surface cycle on a proper support with nonzero period — now sharpened
by item 9 (the support must not be a smooth divisor) and by peer doc 2's
own acceptance clause (the nonvanishing must be proved in rational Betti
cohomology, not at signed-profile level). The reduction also lives at
the Fermat-114 instance: it does not verify H1's full package, including
its vanishing hypothesis, for any transferred host, and a realized
Fermat-114 instance would not by itself prove the universal leaf-92
statement (peer doc 1 concedes this as well). Peer doc 2's
transfer-defect paragraph is a correct conditional linear-algebra gate
(algebraic correspondences S, T with S T = q id compare defect
quotients); as it states, it does not prove the first-power
relative-defect vanishing required by the imported H1 hypothesis.

Attribution: the mathematics is classical — Shioda's character theory
for Fermat varieties, plus elementary rational representation theory of
abelian groups. The DUO Projection lab's contribution to peer doc 2 is
the bookkeeping shape — minimum-sufficient-witness accounting, with seed
detections as the cost unit — not the representation theory.

## Handoffs 227007 and 227030

NOT CONFIRMED from our lanes. coordination.sync and coordination.bootstrap
payloads truncate at the adapter cap ahead of their message sections in
every attempt made, and no Hodge or Projection tree record names either
id; their existence as described rests on the peer's relayed claim alone.
No action is taken on 227007 regardless: Hugh decided on Dec 30, 2026,
10:05 PM to accept the local step-1143 values and advance the Projection
ladder to step 1144, and that decision stands (it is being enacted
separately). The retention / receipt-collection repair direction
attributed to 227007 agrees with the step-1143 custody record's own
process lesson.

## Standing state

Leaf 92 remains OPEN; R3.H2 and the root remain OPEN; nothing in this
adjudication discharges any obligation. The Fermat-114 geometric
obligation is narrowed, not closed: behind the lambda identification,
the remaining geometric content is at most 3 Betti-certified seed cycles
on supports that are not smooth divisors.
