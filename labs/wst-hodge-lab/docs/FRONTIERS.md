# FRONTIERS — WST Hodge lab

Frontier ledger for the recursive frontier programme (Hugh, Dec 27, 2026).
A frontier is a hypothesis with a receipt pending, never a result; a
literature-covered case is never labelled a discovery. Entries land the
same run their evidence does, sha-verified on read-back.

## F1 — C2 implies C3 on the sextic character census

Statement (tightened Dec 27, 2026, ledger Part 25): F1 — C2 implies C3 (nonzero-residue form). For sextic characters a = (a_1, ..., a_6) with every a_i a NONZERO residue modulo 6 (a_i in {1,2,3,4,5}), the full-pairing check C2 implies the pair check C3. Status: VERIFIED — elementary proof plus exhaustive confirmation over the 1,751-character census (the (F,F,T)-free, C2-without-C3-free histogram: no character has C2 true and C3 false). The restriction to nonzero residues is part of the statement: the census contains no zero entries, and the claim is not asserted for characters with a zero residue.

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
- Orbit representatives (independent reproduction, ledger Part 25): the 30 unpaired characters form two permutation orbits, representatives (1,1,4,4,4,4) and (2,2,2,2,5,5), merging into one orbit under Galois negation; the zero-sum-triple property is therefore checkable on two representatives.

## F3 — Orbit-sector generalization beyond the sextic

- Pattern / evidence: ledger Part 24 (Dec 27, 2026) — Patrick's sector-decomposition recommendation, ADOPTED: the lab's sextic construction IS a sector decomposition (sectors = Galois orbits; 876 rational projector blocks; per-block Gram det 3q^2 != 0 discharged by orbit_gram_det; blocks sum to rank 1,751). Ledger Part 22: the hypercube-resolvent's FWHT eigenspaces are (Z/2)^6 Walsh sectors graded by Hamming weight — a sector decomposition of the same parity type, adopted as a CANDIDATE-GENERATION lane only (learned conductances are floats until snapped and certified; no resolvent constructs period forms).
- Structure predicted: for a generalized Fermat variety (degree d, dimension n) whose Hodge characters carry a finite group action with rational group-algebra projectors, the admissible character set decomposes into rational orbit sectors; per-sector Gram determinants are nonzero; sector ranks sum to the total admissible rank; and the block-diagonal pairing is injective on the sector span. The single global involution is one sector-pairing inside this decomposition, not a prerequisite.
- Cheapest deciding test: pick the smallest genuinely unresolved generalized-Fermat case from the workstream-(c) screening (literature status established FIRST via wg-faiss + lab docs; a literature-covered case is never labelled a discovery), enumerate its admissible characters exactly (fleet python, prod3/vm1), compute the orbit-sector decomposition, and check: (i) per-sector Gram det != 0 exactly, (ii) sector ranks sum to the census total, (iii) no character is left unsectored. Failure of any of (i)-(iii) refutes F3 for that case and is recorded here with the reason.
- Status: DECIDING TEST RUN (Dec 30, 2026) — the character-level battery PASSES at the smallest genuinely unresolved case (quintic, d = 5: census 400, 100 Galois-orbit sectors of rank 4, sector ranks sum to 400, no unsectored character, per-sector Gram determinants nonzero at unit orbit scale, det sign +1 for all 100 sectors) and at the validation case (quartic, d = 4: census 141, 71 sectors). Full record: docs/VERIFY-20261230-Q14-F3.md (sha 6b26cd6d…). The sextic instance remains VERIFIED (the lab's existing certificate). Still open at cycle level: the 100 d = 5 projector-block scales q_O (Fourier coefficients of the d = 5 linear planes) — the cycle-data factor of check (i). The geometric obligations (Chow-to-Betti, residue identification, rational descent, geometric spanning) remain OPEN at every sector, exactly as in GEOMETRY_FRONTIER.md: a sector decomposition of characters does not by itself produce algebraic cycles.
- Literature status: Fermat-type cases rest on Shioda / Aoki-Shioda and, for the sextic fourfold, JHEP 06 (2024) 046; the sector formulation is the lab's own bookkeeping of that material plus Patrick's adopted recommendation (ledger Part 24). No novelty claimed for any literature-covered case.
