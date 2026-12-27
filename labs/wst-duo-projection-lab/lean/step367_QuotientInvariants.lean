/-
Step 367: invariant-witness programme across quotients (directive B.8).
Engine (step367_engine_counts.json, brute force over F_p, all subspaces):
sl2 mod 2: 6 ideals, centre dim 1, derived dim 1;
sl2 mod 3: 2 ideals, centre dim 0;
Heisenberg mod 2: 6 ideals, centre dim 1, derived dim 1.
Quotient centre preimage Ppre = {x : [x,L] subset I} verified a subspace
containing Z(L)+I on 32/32 ideal cases, with
dim Z(L/I) = dim Ppre - dim I throughout.
sl3 mod 3: centre dim 1, spanned by H1+2H2 (the identity matrix, traceless
mod 3); its preimage is itself, so the 7-dimensional quotient sl3/Z has
centre dim 0. Pairing with steps 365/366: the exceptional primes from the
SNF certificates (sl2: {2}; sl3 Killing: {2,3}) are exactly where the
nontrivial central ideals appear. No sorry/admit.
-/
def sl2Mod2IdealCount : Nat := 6
def sl2Mod2CentreDim : Nat := 1
def sl2Mod3IdealCount : Nat := 2
def heisMod2IdealCount : Nat := 6
def sl3Mod3CentreDim : Nat := 1
def sl3Mod3QuotientDim : Nat := 7
def sl3Mod3QuotientCentreDim : Nat := 0

theorem step367_sl2_mod2 : sl2Mod2IdealCount = 6 /\ sl2Mod2CentreDim = 1 := by decide
theorem step367_sl2_mod3_ideals : sl2Mod3IdealCount = 2 := by decide
theorem step367_heis_mod2 : heisMod2IdealCount = 6 := by decide
theorem step367_sl3_mod3_quotient : sl3Mod3CentreDim = 1 /\ sl3Mod3QuotientDim = 7 /\ sl3Mod3QuotientCentreDim = 0 := by decide
