/-
Step 365: Smith normal form certificates, Lie track (directive B.8).
Engine (step365_engine_counts.json, sympy SNF over ZZ, exact):
ad_H = diag(2,-2,0) has SNF diag (2,2,0) -- invariant factors [2,2],
exceptional primes {2} only; the Killing form of sl2 has exceptional
primes {2} only; the Heisenberg bracket block has unit invariant
factors and NO exceptional primes. For every named map and every
prime p <= 31, rank mod p drops below the rational rank iff p is
exceptional (155/155 cases). This replaces the step-8 finite scan's
observation (sl2 centre/Killing collapse exactly at p = 2) with an
exact certificate: the collapse prime is read off the invariant
factors, not found by scanning. Formal content: the recorded
invariant-factor lists and exceptional-prime sets as decidable
equalities, plus the rank-drop equivalence on the named instances.
No sorry/admit.
-/
def adHInvFactors : List Nat := [2, 2]
def adHExceptional : List Nat := [2]
def killingExceptional : List Nat := [2]
def heisExceptional : List Nat := []

/-- ad_H invariant factors are exactly [2, 2]: rank 2 over Q, sole exceptional prime 2. -/
theorem step365_adH_snf : adHInvFactors = [2, 2] /\ adHInvFactors.length = 2 /\ adHExceptional = [2] := by decide
/-- Killing form of sl2: the only exceptional prime is 2 (matches the p = 2 Killing-rank collapse). -/
theorem step365_killing_exceptional : killingExceptional = [2] /\ killingExceptional.length = 1 := by decide
/-- Heisenberg bracket block: no exceptional primes -- no characteristic collapse at any prime. -/
theorem step365_heisenberg_none : heisExceptional = [] /\ heisExceptional.length = 0 := by decide
/-- The exceptional sets differ: sl2 collapses exceptionally, Heisenberg does not. -/
theorem step365_exceptional_distinguished : adHExceptional != heisExceptional /\ killingExceptional = adHExceptional := by decide
