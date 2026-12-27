import sys
sys.path.insert(0, "src")
from lie_algebra.conventional import Z, Fp, sl2, reduce_mod
from lie_algebra.witnessed_bracket import witnessed_bracket, reduce_witnessed
from lie_algebra.jacobi_verifier import (jacobi_witnessed,
    residual_in_kernel_modp, projected_residual_vanishes)
fails = []
def check(name, cond):
    print(("PASS " if cond else "FAIL ") + name)
    if not cond: fails.append(name)

A = sl2(Z); E, F, H = A.basis(0), A.basis(1), A.basis(2)
M = sl2(Z, modified=True)

# Modified Jacobi experiment (P4): residual 4H over Z, terms recorded
jw = jacobi_witnessed(M, H, E, F)
check("modified residual = 4H over Z", jw["residual"] == M.smul(4, H) and not jw["is_zero"])
check("modified terms sum to residual",
      M.add(M.add(jw["terms"][0], jw["terms"][1]), jw["terms"][2]) == jw["residual"])
js = jacobi_witnessed(A, H, E, F)
check("standard residual = 0 with terms 0,2H,-2H and JacobiCancellation class",
      js["is_zero"] and js["terms"] == (A.zero(), A.smul(2, H), A.smul(-2, H))
      and "JacobiCancellation" in js["classifications"])

# Projection-kernel criterion: projected residual vanishes iff source
# residual in ker (componentwise divisible by p) — standard + modified,
# plus negative control (residual E is not in ker mod 2).
for alg, nm in ((A, "standard"), (M, "modified")):
    res = jacobi_witnessed(alg, H, E, F)["residual"]
    check(f"kernel criterion mod 2 ({nm}): vanishes iff in kernel",
          projected_residual_vanishes(alg, 2, H, E, F) == residual_in_kernel_modp(res, 2))
check("negative control: residual (1,0,0) not in ker mod 2, criterion says so",
      not residual_in_kernel_modp((1, 0, 0), 2) and residual_in_kernel_modp((4, 0, 0), 2))

# Witnessed bracket classifications
wb = witnessed_bracket(A, E, E)
check("[E,E] over Z: AlternatingSelfBracket + CommutingPair",
      wb["is_zero"] and "AlternatingSelfBracket" in wb["classifications"]
      and "CommutingPair" in wb["classifications"])
wb2 = reduce_witnessed(A, 2, H, E)
check("[H,E] mod 2: CharacteristicAnnihilation (source 2E nonzero)",
      wb2["is_zero"] and "CharacteristicAnnihilation" in wb2["classifications"])
wb3 = reduce_witnessed(A, 2, E, F)
check("[E,F] mod 2 = H nonzero: no vanishing classification",
      not wb3["is_zero"] and wb3["classifications"] == [])
wb4 = reduce_witnessed(A, 3, H, E)
check("[H,E] mod 3 = 2E nonzero: no annihilation claimed",
      not wb4["is_zero"] and "CharacteristicAnnihilation" not in wb4["classifications"])
print("FAILURES:", fails)
sys.exit(1 if fails else 0)
