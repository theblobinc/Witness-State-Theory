import sys
sys.path.insert(0, "src")
from fractions import Fraction
from lie_algebra.conventional import (Z, Q, Fp, sl2, heisenberg, counterexample1,
    counterexample2, reduce_mod, centre, derived_basis, duo_mod_decompose,
    duo_mod_reconstruct)
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

# Integer sl2 relations
A = sl2(Z); E, F, H = A.basis(0), A.basis(1), A.basis(2)
check("sl2/Z [H,E]=2E", A.bracket(H, E) == A.smul(2, E))
check("sl2/Z [H,F]=-2F", A.bracket(H, F) == A.smul(-2, F))
check("sl2/Z [E,F]=H", A.bracket(E, F) == H)
check("sl2/Z alternation+skew on 0/1 elems",
      A.is_alternating_on(A.all_elems_small()) and A.is_skew_on(A.all_elems_small()))
check("sl2/Z Jacobi on basis triples",
      all(A.jacobi(a, b, c) == A.zero() for a in (E, F, H) for b in (E, F, H) for c in (E, F, H)))
check("sl2/Z J(H,E,F) terms 0,2H,-2H",
      A.jacobi_terms(H, E, F) == (A.zero(), A.smul(2, H), A.smul(-2, H)))
Aq = sl2(Q)
check("sl2/Q Jacobi on basis triples",
      all(Aq.jacobi(a, b, c) == Aq.zero() for a in Aq.basis_elems() for b in Aq.basis_elems() for c in Aq.basis_elems()))

# Characteristic collapse p=2
A2 = reduce_mod(sl2(Z), 2)
E2, F2, H2 = A2.basis(0), A2.basis(1), A2.basis(2)
check("sl2/F2 [H,E]=0,[H,F]=0,[E,F]=H",
      A2.bracket(H2, E2) == A2.zero() and A2.bracket(H2, F2) == A2.zero() and A2.bracket(E2, F2) == H2)
check("sl2/F2 H central (centre dim 1, spanned by H)", centre(A2) == [H2])
check("sl2/F2 derived = span(H)", derived_basis(A2) == [H2] or set(derived_basis(A2)) == {H2})
Hb = heisenberg(Fp(2))
check("Heisenberg/F2 centre = span(Z)", centre(Hb) == [Hb.basis(2)])
# Isomorphism sl2/F2 -> Heisenberg/F2: E->X, F->Y, H->Z preserves all basis brackets
phi = {0: Hb.basis(0), 1: Hb.basis(1), 2: Hb.basis(2)}
def phi_apply(alg2, v):
    out = Hb.zero()
    for i, c in enumerate(v):
        if c: out = Hb.add(out, phi[i])
    return out
ok = True
for i in range(3):
    for j in range(3):
        lhs = phi_apply(A2, A2.bracket(A2.basis(i), A2.basis(j)))
        rhs = Hb.bracket(phi[i], phi[j])
        ok = ok and (lhs == rhs)
check("sl2/F2 isomorphic to Heisenberg/F2 (basis-bracket preserving)", ok)
check("sl2/F2 Jacobi exhaustive on all 8 elems",
      all(A2.jacobi(a, b, c) == A2.zero() for a in A2.all_elems_small() for b in A2.all_elems_small() for c in A2.all_elems_small()))
for p in (3, 5, 7):
    Ap = reduce_mod(sl2(Z), p)
    check(f"sl2/F{p} Jacobi on basis + centre trivial",
          all(Ap.jacobi(a, b, c) == Ap.zero() for a in Ap.basis_elems() for b in Ap.basis_elems() for c in Ap.basis_elems())
          and centre(Ap) == [])

# Counterexample 1: refutes skew=>alternation only; Jacobi fails independently
C1 = counterexample1(); one = C1.basis(0)
check("cex1 bilinear skew holds", C1.is_skew_on(C1.all_elems_small()))
check("cex1 alternation FAILS at x=1", not C1.is_alternating_on(C1.all_elems_small()))
check("cex1 Jacobi FAILS (cyclic sum = xyz = 1)", C1.jacobi(one, one, one) == one)
# Counterexample 2: bilinear + skew + Jacobi hold; alternation fails
C2 = counterexample2(); e, z = C2.basis(0), C2.basis(1)
check("cex2 skew holds", C2.is_skew_on(C2.all_elems_small()))
check("cex2 Jacobi HOLDS exhaustively",
      all(C2.jacobi(a, b, c) == C2.zero() for a in C2.all_elems_small() for b in C2.all_elems_small() for c in C2.all_elems_small()))
check("cex2 alternation FAILS ([e,e]=z)", C2.bracket(e, e) == z and not C2.is_alternating_on(C2.all_elems_small()))

# Modified Jacobi: J_modified(H,E,F) = 4H over Z; invisible mod 2
M = sl2(Z, modified=True)
check("modified J(H,E,F) = 4H over Z", M.jacobi(H, E, F) == M.smul(4, H))
check("modified source violates Jacobi over Z", M.jacobi(H, E, F) != M.zero())
M2 = reduce_mod(M, 2); S2 = reduce_mod(sl2(Z), 2)
same = all(M2.bracket(M2.basis(i), M2.basis(j)) == S2.bracket(S2.basis(i), S2.basis(j))
           for i in range(3) for j in range(3))
check("modified and standard tables coincide mod 2", same)
check("modified mod-2 reduction satisfies reduced Jacobi",
      all(M2.jacobi(a, b, c) == M2.zero() for a in M2.all_elems_small() for b in M2.all_elems_small() for c in M2.all_elems_small()))

# DUO Mod p+1 decomposition + reconstruction
ok = all(duo_mod_reconstruct(*duo_mod_decompose(N, p)[:2], p) == N
         and duo_mod_decompose(N, p)[2] == N % p
         for p in (2, 3, 5, 7, 11) for N in range(1, 500))
check("DUO Mod p+1 decompose/reconstruct roundtrip + pi_p(N)=N mod p", ok)

print("FAILURES:", fails)
sys.exit(1 if fails else 0)
