import sys
sys.path.insert(0, "src")
from snf_certificates import snf, snf_diagonal, rank_mod_p_from_snf, exceptional_primes, _matmul, _det_int

fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

def rank_mod(A, p):
    M = [[x % p for x in row] for row in A]; m = len(M); n = len(M[0]); r = 0
    for c in range(n):
        piv = None
        for i in range(r, m):
            if M[i][c] % p: piv = i; break
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        inv = pow(M[r][c], -1, p)
        M[r] = [(x * inv) % p for x in M[r]]
        for i in range(m):
            if i != r and M[i][c] % p:
                f = M[i][c]; M[i] = [(a - f * b) % p for a, b in zip(M[i], M[r])]
        r += 1
    return r

# sl2 adjoint maps over Z, basis (E,F,H); columns are images of E,F,H
adH = [[2, 0, 0], [0, -2, 0], [0, 0, 0]]   # adH(E)=2E, adH(F)=-2F, adH(H)=0
adE = [[0, 0, -2], [0, 0, 0], [0, 1, 0]]   # adE(E)=0, adE(F)=H, adE(H)=-2E
adF = [[0, 0, 0], [0, 0, 2], [-1, 0, 0]]   # adF(E)=-H, adF(F)=0, adF(H)=2F
PRIMES = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31]
check("adH SNF diagonal = [2,2,0]", snf_diagonal(adH) == [2, 2, 0])
check("adE SNF diagonal = [1,2,0]", snf_diagonal(adE) == [1, 2, 0])
check("adF SNF diagonal = [1,2,0]", snf_diagonal(adF) == [1, 2, 0])
check("sl2 adjoint exceptional primes exactly {2} (certificate, primes<=31)",
      all(exceptional_primes(A, PRIMES) == [2] for A in (adH, adE, adF)))
for nm, A in (("adH", adH), ("adE", adE), ("adF", adF)):
    D, U, V = snf(A)
    check(nm + " certificate U*A*V = D, det U,V = +-1",
          _matmul(_matmul(U, A), V) == D and abs(_det_int(U)) == 1 and abs(_det_int(V)) == 1)
    check(nm + " SNF rank mod p = direct rank mod p for all scanned p",
          all(rank_mod_p_from_snf(snf_diagonal(A), p) == rank_mod(A, p) for p in PRIMES))
# Killing form of sl2 over Z in basis (E,F,H): K(E,F)=4, K(H,H)=8
K = [[0, 4, 0], [4, 0, 0], [0, 0, 8]]
check("sl2 Killing exceptional primes exactly {2}", exceptional_primes(K, PRIMES) == [2])
check("Killing SNF rank mod p = direct for all scanned p",
      all(rank_mod_p_from_snf(snf_diagonal(K), p) == rank_mod(K, p) for p in PRIMES))
# Heisenberg adjoint: entries 0/1, no exceptional primes
HE = [[0, 0, 0], [0, 0, 0], [1, 0, 0]]
check("Heisenberg ad SNF = [1,0,0], no exceptional primes",
      snf_diagonal(HE) == [1, 0, 0] and exceptional_primes(HE, PRIMES) == [])
# Synthetic control: diag(6,10,15) -> SNF diag(1,30,30), exceptional {2,3,5}
S = [[6, 0, 0], [0, 10, 0], [0, 0, 15]]
check("diag(6,10,15) SNF = [1,30,30], exceptional {2,3,5}",
      snf_diagonal(S) == [1, 30, 30] and exceptional_primes(S, PRIMES) == [2, 3, 5])
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
