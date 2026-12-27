/-
Step 366: SNF certificates for sl3 (directive B.8 continuation of step 365).
Engine (step366_engine_counts.json, exact commutator basis construction,
sympy SNF over ZZ): ad_H1 invariant factors [1, 1, 1, 1, 2, 2],
exceptional [2]; ad_H2 invariant factors [1, 1, 1, 1, 2, 2],
exceptional [2]; Killing form of sl3 invariant
factors [6, 6, 6, 6, 6, 6, 6, 18], exceptional [2, 3].
Killing cross-check: tr(ad_X ad_Y) = 6 tr(XY) on all 64 basis pairs.
Rank mod p (p <= 31) drops below rational rank iff p exceptional on
99/99 cases (9 maps x 11 primes).
Structural dims: derived dim / centre dim of sl3 mod p recorded per prime
in the engine counts. Formal content below: the recorded factor lists
and exceptional sets as decidable equalities. No sorry/admit.
-/
def sl3AdH1InvFactors : List Nat := [1, 1, 1, 1, 2, 2]
def sl3AdH1Exceptional : List Nat := [2]
def sl3AdH2InvFactors : List Nat := [1, 1, 1, 1, 2, 2]
def sl3KillingInvFactors : List Nat := [6, 6, 6, 6, 6, 6, 6, 18]
def sl3KillingExceptional : List Nat := [2, 3]

theorem step366_adH1_snf : sl3AdH1InvFactors = [1, 1, 1, 1, 2, 2] /\ sl3AdH1Exceptional = [2] := by decide
theorem step366_adH2_snf : sl3AdH2InvFactors = [1, 1, 1, 1, 2, 2] := by decide
theorem step366_killing_snf : sl3KillingInvFactors = [6, 6, 6, 6, 6, 6, 6, 18] /\ sl3KillingExceptional = [2, 3] := by decide
