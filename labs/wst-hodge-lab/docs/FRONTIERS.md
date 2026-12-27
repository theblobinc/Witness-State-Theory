# FRONTIERS — WST Hodge lab

Frontier ledger for the recursive frontier programme (Hugh, Dec 27, 2026).
A frontier is a hypothesis with a receipt pending, never a result; a
literature-covered case is never labelled a discovery. Entries land the
same run their evidence does, sha-verified on read-back.

## F1 — C2 implies C3 on the sextic character census

- Pattern: in the T-A quotient (5 realized classes of bound 8), no class
  with C2 true and C3 false is realized; the fully_paired family (1,001)
  sits entirely inside C3.
- Structure: theorem, not coincidence. If a 6-multiset over Z/6 is
  closed under x -> 6-x with matched multiplicities (C2), then either
  some complementary pair x != 3 occurs, and that pair sums to 6 (C3),
  or every entry is 3, and 3 + 3 = 6 (C3).
- Deciding test: the case split above (proof) + the exhaustive T-A
  histogram (no (T,F,*) class). Both landed Dec 27, 2026.
- Status: VERIFIED (elementary proof + exhaustive confirmation).
  Lean candidate: a decide-lemma in the HodgeDescent DP style, queued
  with the obligation modules.
- Literature status: elementary; no literature claim.

## F2 — Every unpaired sextic character carries a zero-sum triple

- Pattern: the (F,F,F) signature class is empty on the census; the
  unpaired family (no complementary pair at all) is exactly the
  (F,F,T) class, 30 tuples.
- Structure predicted: C4 is forced by the Hodge admissibility
  conditions even when pairing fails completely; the 30 tuples form
  2 permutation orbits, {1,1,4,4,4,4} and {2,2,2,2,5,5}, merging into
  1 orbit under permutation + Galois negation.
- Deciding test: family x signature cross-tab against src/characters.py
  tags — landed Dec 27, 2026: unpaired = (F,F,T) 30 exactly,
  (F,F,F) count 0. Honest qualification: the family tags are defined
  from C2/C3, so the refinement is definitional; the empty (F,F,F)
  class and the single combined orbit are the substantive content.
- Status: VERIFIED computationally. A proof (finite case split in the
  HodgeDescent style) is queued with the obligation modules.
- Literature status: finite check on the Fermat sextic census
  (Shioda 1979; JHEP 06 (2024) 046); no novelty claimed.
