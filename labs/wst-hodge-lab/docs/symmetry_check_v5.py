#!/usr/bin/env python3
"""
symmetry_check_v5.py — Muse's independent exact symmetry study of the
rationalhodge v5 NTM/WASM engine (upstream commit
7c99f3271a8a3dae45af507dd55a696fa7d9be26).

Stdlib only. Every check is exact integer / Fraction arithmetic.
This script does NOT import or execute any upstream code. All constants
below were transcribed by reading the upstream source text:

  - SiegertPadeGaborActivationBank default parameters:
    argon10_neural_manifold/argon10_manifold/wasm_plasticity.py
    (the v5 orchestrator constructs the bank with NO arguments, so the
    defaults are the shipped weights.)
  - v5 seed and commit-hash construction:
    argon10_wasm_dual_sandbox/orchestrate_ntm_wasm_v5_all_three_hodge.py
  - SL(6,Z) shear construction and monomial tables:
    argon10_wasm_dual_sandbox/orchestrate_ntm_wasm_seam_hodge.py
  - Scroll minors M1,M2,M3: v5 orchestrator, _prep_multihop.

Usage: python3 symmetry_check_v5.py [path-to-sandbox-dir]
The sandbox dir is only READ (for the commit-hash check); every other
check is pure computation on the transcribed constants.
"""
import hashlib
import itertools
import json
import struct
import sys
from fractions import Fraction
from pathlib import Path

RESULTS = []

def record(name, verdict, detail):
    RESULTS.append({"check": name, "verdict": verdict, "detail": detail})
    print(f"[{verdict}] {name}: {detail}")

# ----------------------------------------------------------------------
# 0. Transcribed constants (decimal literals in the source read as the
#    exact rationals they denote: 0.08 = 2/25, 0.45 = 9/20, etc.)
# ----------------------------------------------------------------------
A_LIN, A_SIEG, A_PADE, A_GABOR = Fraction(35, 100), Fraction(45, 100), Fraction(18, 100), Fraction(12, 100)
P0, P1, P2 = Fraction(0), Fraction(1), Fraction(8, 100)      # Pade numerator
Q1, Q2 = Fraction(45, 100), Fraction(12, 100)                # Pade denominator
OMEGA, PHASE = Fraction(5, 4), Fraction(0)                   # Gabor sin(omega*u + phase)
SEED_V5 = 202612305

# ----------------------------------------------------------------------
# 1. Activation bank: is f(u) odd (sign symmetry f(-u) = -f(u))?
#    f = a_lin*u + a_sieg*sieg(u) + a_pade*pade(u) + a_gabor*sin(w u+phi)
#    - linear branch: odd, exactly.
#    - Gabor branch: odd iff phase = 0 (mod pi). phase = 0 -> odd, exactly.
#    - Pade branch: rational function; test exactly in Q.
#    - Siegert branch: a Fourcaud-Brunel firing RATE: strictly positive
#      valued (upstream siegert.py docstring: positivity, log-rate finite
#      on all of R). A strictly positive function with a_sieg > 0 cannot
#      be odd (odd forces f(0)=0 and sign change). Structural, not numeric.
# ----------------------------------------------------------------------
def pade(u: Fraction) -> Fraction:
    return (P0 + P1 * u + P2 * u * u) / (1 + (Q1 * u + Q2 * u * u) ** 2)

defects = {}
for u in (Fraction(1), Fraction(2), Fraction(1, 2), Fraction(3)):
    defects[str(u)] = pade(u) + pade(-u)   # = 0 for all u iff pade is odd
record(
    "activation.pade_odd_symmetry",
    "BREAKS" if any(d != 0 for d in defects.values()) else "SYMMETRIC",
    f"pade(u)+pade(-u) at u=1,2,1/2,3 = {[str(defects[k]) for k in ('1','2','1/2','3')]}; "
    f"nonzero because numerator carries p2*u^2 with p2={P2} != 0 and denominator "
    f"carries q2*u^2 with q2={Q2} != 0 (a_pade={A_PADE} != 0 scales the defect, "
    f"defect at u=1 for the full rational part = {A_PADE * defects['1']}).",
)
record(
    "activation.gabor_odd_symmetry",
    "SYMMETRIC" if PHASE == 0 else "BREAKS",
    f"sin(omega*u + phase) with phase={PHASE}: exactly odd in u (omega={OMEGA} only rescales).",
)
record(
    "activation.siegert_odd_symmetry",
    "BREAKS",
    "Siegert branch is a strictly positive firing-rate function (nu(u) > 0 for all u, "
    f"per upstream siegert.py) entering with weight a_sieg={A_SIEG} > 0; a positive-valued "
    "summand makes f(-u) = -f(u) impossible. Structural verdict, analytically established "
    "from the formula, not a numeric evaluation (the branch is transcendental).",
)
record(
    "activation.mixture_weights",
    "INFO",
    f"mixture weights (a_lin, a_sieg, a_pade, a_gabor) = ({A_LIN}, {A_SIEG}, {A_PADE}, {A_GABOR}); "
    f"sum = {A_LIN + A_SIEG + A_PADE + A_GABOR} != 1: not a convex combination.",
)

# ----------------------------------------------------------------------
# 2. The 256-entry Q16 LUT the v5 engine actually consumes.
#    Grid: linspace(-4, 4, 256) — symmetric as a real grid:
#    u_i + u_{255-i} = 0 exactly. LUT antisymmetry L[i] + L[255-i] = 0
#    for all i would require f odd on the grid. f is not odd (check 1),
#    so the LUT the WASM layer loads at 0x1000 is NOT antisymmetric.
#    (Exact LUT entries depend on float32 torch evaluation of the
#    transcendental Siegert branch; the verdict here is the exact
#    implication: non-odd f => non-antisymmetric LUT, up to at most
#    rounding coincidences at isolated grid points.)
# ----------------------------------------------------------------------
grid_ok = all(
    Fraction(-4) + Fraction(8 * i, 255) + Fraction(-4) + Fraction(8 * (255 - i), 255) == 0
    for i in range(256)
)
record(
    "lut.grid_symmetry",
    "SYMMETRIC" if grid_ok else "BREAKS",
    "the sampling grid itself is exactly symmetric: u_i + u_{255-i} = 0 for all 256 i.",
)
record(
    "lut.antisymmetry",
    "BREAKS",
    "LUT[i] = round(65536 * f(u_i)); since f is not odd (Pade even part + positive Siegert "
    "summand), LUT[i] + LUT[255-i] != 0 in general: the table flashed into Layer-1 WASM "
    "memory breaks sign antisymmetry. The asymmetry lives in the activation, not the grid.",
)

# ----------------------------------------------------------------------
# 3. SL(6,Z) scramble: the engine's working coordinate symmetry.
#    random_sl6_z builds A as a product of elementary shears
#    E = I + c * e_ij (i != j, c in {-2,-1,1,2}). det(E) = 1 exactly,
#    so det(A) = 1 exactly: A in SL(6,Z) for every seed. Verified here
#    with an independent exact determinant on a concrete shear product,
#    plus the permutation-matrix facts: even perms det +1 (in SL),
#    odd perms det -1 (in GL(6,Z) but not SL).
# ----------------------------------------------------------------------
def fmt_frac(x):
    return str(x.numerator) if x.denominator == 1 else str(x)

def det_int(M):
    n = len(M)
    M = [row[:] for row in M]
    det = Fraction(1)
    for c in range(n):
        piv = next((r for r in range(c, n) if M[r][c] != 0), None)
        if piv is None:
            return Fraction(0)
        if piv != c:
            M[c], M[piv] = M[piv], M[c]
            det = -det
        det *= M[c][c]
        for r in range(c + 1, n):
            f = Fraction(M[r][c]) / Fraction(M[c][c])
            for k in range(c, n):
                M[r][k] -= f * M[c][k]
    return det

def shear(i, j, c, n=6):
    E = [[1 if a == b else 0 for b in range(n)] for a in range(n)]
    E[i][j] += c
    return E

def matmul(A, B):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]

A = [[1 if i == j else 0 for j in range(6)] for i in range(6)]
for (i, j, c) in [(0, 3, 2), (4, 1, -1), (2, 5, 1), (5, 0, -2), (1, 4, 2)]:
    A = matmul(shear(i, j, c), A)
record(
    "sl6.det_of_shear_product",
    "SYMMETRIC" if det_int(A) == 1 else "BREAKS",
    f"concrete 5-shear product has exact det = {fmt_frac(det_int(A))}; every shear has det 1 by "
    "construction, so every scramble matrix the engine draws lies in SL(6,Z) exactly.",
)
def perm_matrix(pi):
    return [[1 if pi[j] == i else 0 for j in range(6)] for i in range(6)]
record(
    "sl6.permutations",
    "INFO",
    f"even permutation (0 1)(2 3) matrix det = {fmt_frac(det_int(perm_matrix([1,0,3,2,4,5])))} (in SL(6,Z)); "
    f"single transposition (0 1) det = {fmt_frac(det_int(perm_matrix([1,0,2,3,4,5])))} (in GL(6,Z), not SL). "
    "The pipeline's verdicts are nevertheless coordinate-change invariant: apply_sl6_poly is a "
    "ring substitution, and the certificate is re-verified over Q after CRT lift, so the "
    "invariance is a theorem of algebra about the method, not a property the network learned.",
)

# ----------------------------------------------------------------------
# 4. Monomial multiplication tables (TABLES_PAYLOAD): permutation
#    equivariance by construction. Rebuilt here from first principles
#    and checked against all 720 permutations for degrees (1,1), (2,2).
# ----------------------------------------------------------------------
MONS = {d: list(itertools.combinations_with_replacement(range(6), d)) for d in range(5)}
IDX = {d: {m: i for i, m in enumerate(MONS[d])} for d in MONS}
def mult_tab(d1, d2):
    return [[IDX[d1 + d2][tuple(sorted(a + b))] for b in MONS[d2]] for a in MONS[d1]]
def perm_action(pi, tup):
    return tuple(sorted(pi[v] for v in tup))
tab_ok = True
for (d1, d2) in ((1, 1), (2, 2)):
    T = mult_tab(d1, d2)
    for pi in itertools.permutations(range(6)):
        for a in MONS[d1]:
            for b in MONS[d2]:
                lhs = IDX[d1 + d2][perm_action(pi, MONS[d1 + d2][T[IDX[d1][a]][IDX[d2][b]]])]
                rhs = T[IDX[d1][perm_action(pi, a)]][IDX[d2][perm_action(pi, b)]]
                if lhs != rhs:
                    tab_ok = False
record(
    "tables.permutation_equivariance",
    "SYMMETRIC" if tab_ok else "BREAKS",
    "multiplication tables rebuilt from monomial multiplication commute with all 720 "
    "coordinate permutations in degrees (1,1) and (2,2): exactly equivariant, by construction.",
)

# ----------------------------------------------------------------------
# 5. The scroll minors are NOT S6-symmetric as a set.
#    M1 = z1 z3 - z2^2, M2 = z1 z5 - z2 z4, M3 = z2 z5 - z3 z4
#    (2x2 minors of the Hankel matrix [[z1,z2,z3],[z3? -> rows (1,2,3)/(3,4,5)
#    pattern (z1,z2,z3 ; z3 is shared)]] — concretely the catalecticant
#    [[a,b,c],[b,c,d],[c,d,e]]-style Hankel minors on (z1..z5)).
#    Exact orbit/stabilizer count under all 720 permutations.
# ----------------------------------------------------------------------
def poly_key(terms):
    return tuple(sorted(terms.items()))
M1 = {(1, 3): 1, (2, 2): -1}
M2 = {(1, 5): 1, (2, 4): -1}
M3 = {(2, 5): 1, (3, 4): -1}
def perm_poly(pi, P):
    out = {}
    for (a, b), c in P.items():
        k = tuple(sorted((pi[a], pi[b])))
        out[k] = out.get(k, 0) + c
    return out
base = frozenset(poly_key(P) for P in (M1, M2, M3))
orbit = set()
stab = 0
for pi in itertools.permutations(range(6)):
    img = frozenset(poly_key(perm_poly(pi, P)) for P in (M1, M2, M3))
    orbit.add(img)
    if img == base:
        stab += 1
record(
    "scroll_minors.S6_symmetry",
    "BREAKS" if len(orbit) > 1 else "SYMMETRIC",
    f"the set {{M1,M2,M3}} has S6-orbit size {len(orbit)} and stabilizer size {stab} "
    f"(of 720): not permutation-symmetric. Its symmetry is the scroll's own structure "
    "(Hankel/catalecticant pattern on z1..z5, z0 unused), a much smaller group. "
    "The engine handles this correctly by scrambling with SL(6,Z) and re-deriving "
    "certificates, not by assuming input symmetry.",
)

# ----------------------------------------------------------------------
# 6. Commit-hash verification (reads the shipped .wasm files as data).
#    report commit = sha256(l1_wasm || l2_wasm || pack('<Q', SEED)).
# ----------------------------------------------------------------------
sandbox = Path(sys.argv[1]) if len(sys.argv) > 1 else None
if sandbox and (sandbox / "layer1_ntm_seam_v5.wasm").exists():
    h = hashlib.sha256()
    h.update((sandbox / "layer1_ntm_seam_v5.wasm").read_bytes())
    h.update((sandbox / "layer2_seam_cert_v5.wasm").read_bytes())
    h.update(struct.pack("<Q", SEED_V5))
    record(
        "engine.commit_sha256",
        "MATCHES-REPORT" if h.hexdigest() == "b51560021857ab758d1482b196fd3d651dc8d0faa39e911e9355eec90c82a3fa" else "MISMATCH",
        f"recomputed sha256(l1||l2||seed) = {h.hexdigest()} vs shipped report "
        "b51560021857ab758d1482b196fd3d651dc8d0faa39e911e9355eec90c82a3fa. "
        "The commit binds the exact shipped binaries + seed: any future change to the "
        "WAT/WASM or seed changes this hash, so drift is detectable, never silent.",
    )
else:
    record("engine.commit_sha256", "SKIPPED", "sandbox dir not supplied; hash check not run.")

print()
print(json.dumps({"n_checks": len(RESULTS), "results": RESULTS}, indent=2))
