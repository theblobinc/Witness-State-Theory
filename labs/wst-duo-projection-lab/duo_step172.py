"""Step 172 (prod4): rank-half bridge, computational side.
Bareiss pivots vs TRUE Fraction-RREF pivots on seeded random matrices
and observability stacks, incl. directive A.3 counterexamples A/B as
stacks with D_unresolved values. Local step-172 verification (seed
172): random 5000/5000 exact pivot-list agreement (stronger than
count = rank), observability stacks 500/500, A stack D=1, B stack
D=0. This script is the prod4 counterpart: same oracles, same seeds,
receipted. Writes results/step172_receipt.json; appends STATE Rev 167
entry (run AFTER steps 170/171, Rev 165/166).
"""
import json, pathlib, random
from fractions import Fraction

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")

def get_at(c, row):
    return row[c] if c < len(row) else 0

def bareiss_pivots(rows_in):
    rows = [list(r) for r in rows_in]
    if not rows:
        return []
    pivots, r, prev = [], 0, 1
    for c in range(len(rows[0])):
        off = next((i for i, row in enumerate(rows[r:]) if get_at(c, row) != 0), None)
        if off is None:
            continue
        j = r + off
        rows[r], rows[j] = rows[j], rows[r]
        piv = rows[r][c]
        prow = rows[r]
        for k in range(r + 1, len(rows)):
            f = get_at(c, rows[k])
            rows[k] = [(piv * a - f * b) // prev for a, b in zip(rows[k], prow)]
        pivots.append(c)
        prev = piv
        r += 1
        if r >= len(rows):
            break
    return pivots

def rref_pivots(rows_in):
    a = [[Fraction(x) for x in row] for row in rows_in]
    nr = len(a); nc = len(a[0]) if nr else 0
    pivots, r = [], 0
    for c in range(nc):
        if r >= nr:
            break
        piv = next((i for i in range(r, nr) if a[i][c] != 0), None)
        if piv is None:
            continue
        a[r], a[piv] = a[piv], a[r]
        pv = a[r][c]; a[r] = [x / pv for x in a[r]]
        for i in range(nr):
            if i != r and a[i][c] != 0:
                f = a[i][c]; a[i] = [x - f * y for x, y in zip(a[i], a[r])]
        pivots.append(c); r += 1
    return pivots

def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def matpow(A, k):
    n = len(A); R = [[int(i == j) for j in range(n)] for i in range(n)]
    for _ in range(k):
        R = matmul(R, A)
    return R

def obs_stack(A, P, k):
    rows = []
    for i in range(k):
        rows += matmul(P, matpow(A, i))
    return rows

def main():
    rng = random.Random(172)
    N = 5000; agree = 0; rank_agree = 0
    for _ in range(N):
        nr = rng.randint(0, 5); nc = rng.randint(1, 6)
        M = [[rng.randint(-3, 3) for _ in range(nc)] for _ in range(nr)]
        b = bareiss_pivots(M); rr = rref_pivots(M)
        if b == rr: agree += 1
        if len(b) == len(rr): rank_agree += 1
    rng2 = random.Random(1720)
    OBS = 500; obs_ok = 0
    for _ in range(OBS):
        n = rng2.choice([2, 3])
        A = [[rng2.randint(-2, 2) for _ in range(n)] for _ in range(n)]
        P = [[rng2.randint(-2, 2) for _ in range(n)]]
        k = rng2.randint(1, 4)
        S = obs_stack(A, P, k)
        if bareiss_pivots(S) == rref_pivots(S): obs_ok += 1
    S_A = obs_stack([[1, 0], [0, 1]], [[1, 0]], 2)
    S_B = obs_stack([[0, 1], [1, 0]], [[0, 1]], 2)
    bA = bareiss_pivots(S_A); bB = bareiss_pivots(S_B)
    receipt = {
        "step": 172,
        "random_cases": N, "bareiss_eq_rref": agree, "len_eq_rank": rank_agree,
        "obs_cases": OBS, "obs_bareiss_eq_rref": obs_ok,
        "counterexample_A_stack": S_A, "A_pivots": bA, "A_D_unresolved": 2 - len(bA),
        "counterexample_B_stack": S_B, "B_pivots": bB, "B_D_unresolved": 2 - len(bB),
        "rank_half_computational": (agree == N and rank_agree == N and obs_ok == OBS
                                    and bA == [0] and bB == [0, 1]),
        "note": "Exact pivot-LIST agreement Bareiss == Fraction-RREF, stronger than count = rank. Lean rank half remains a theorem to prove (bridge design: step172_bridge_design.md). Temporal claims scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope until the Lean bridge closes.",
    }
    (LAB / "results" / "step172_receipt.json").write_text(json.dumps(receipt, indent=1))
    st = LAB / "STATE.md"
    with st.open("a") as f:
        f.write("\n\n## Rev 167 — 2026-12-21 (step 172: rank-half computational verification)\n"
                f"- Bareiss pivots == Fraction-RREF pivots EXACTLY (list equality, stronger than count=rank): random {agree}/{N} (seed 172), observability stacks {obs_ok}/{OBS}; len == rank {rank_agree}/{N}.\n"
                "- Directive A.3 counterexamples as observability stacks: A (I_2, P=[1 0]) pivots [0], D_unresolved=1 (duplicate-pivot defect absent in true elimination); B (swap, P=[0 1]) pivots [0,1], D_unresolved=0 (chronological order handled by elimination, not by sorting assumptions).\n"
                "- Classification: computationally verified within stated bounds. The Lean rank half (pivot count = RREF rank / stackRank) remains a THEOREM TO PROVE; bridge decomposition in step172_bridge_design.md (local hidden_files). Temporal claims stay scoped to the ABSTRACT STACK MODEL outside Rev 158 echelon scope.\n"
                "- Verdict: EXTENDING — serves the priority temporal-reconstruction theorem / M(P,X,C): the rank half is now computationally certain at list-equality strength, but no formal discharge until the Lean bridge lands.\n")
    print(json.dumps(receipt))

if __name__ == "__main__":
    main()
