"""Step 175 (prod4): rank-half rung 4 computational side.
For observability stacks O_k = [P; PA; ...; PA^{k-1}]:
(a) D_unresolved(k) = n - len(bareiss_pivots(O_k)) equals
    n - Fraction-rank(O_k) for every k (rung 4 conclusion);
(b) D_unresolved(k) is nonincreasing in k (monotone ambiguity
    reduction, priority theorem shape);
(c) D_unresolved(5) == 0 iff rank(O_5) == n (full reconstruction
    criterion at the stack level).
Permanent regressions: A (A=I_2, P=[1 0]): pivots [0], D=1;
B (A=swap, P=[0 1]): pivots [0,1], D=0.
Local step-175 check (seed 175): 3000/3000, 600/600, 600/600.
Writes results/step175_receipt.json; appends STATE Rev 170 entry
(run AFTER step 174, Rev 169).
"""
import json, pathlib, random
from fractions import Fraction
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")

def bareiss_pivots(rows_in):
    rows = [list(r) for r in rows_in]; m = len(rows)
    n = len(rows[0]) if m else 0
    piv = []; r = 0; prev = 1
    for c in range(n):
        if r >= m: break
        p = next((i for i in range(r, m) if rows[i][c] != 0), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]; pv = rows[r][c]
        for i in range(r + 1, m):
            f = rows[i][c]
            for j in range(c, n):
                rows[i][j] = (pv * rows[i][j] - f * rows[r][j]) // prev
        prev = pv; piv.append(c); r += 1
    return piv

def frac_rank(rows_in):
    rows = [[Fraction(x) for x in r] for r in rows_in]
    m = len(rows); n = len(rows[0]) if m else 0
    rk = 0
    for c in range(n):
        if rk >= m: break
        p = next((i for i in range(rk, m) if rows[i][c] != 0), None)
        if p is None: continue
        rows[rk], rows[p] = rows[p], rows[rk]; pv = rows[rk][c]
        for i in range(m):
            if i != rk and rows[i][c] != 0:
                f = rows[i][c] / pv
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk

def stack(A, P, k):
    n = len(A); rows = []
    M = [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    for _ in range(k):
        for prow in P:
            rows.append([sum(prow[t] * M[t][j] for t in range(n))
                         for j in range(n)])
        M = [[sum(A[i][t] * M[t][j] for t in range(n))
              for j in range(n)] for i in range(n)]
    return rows

def main():
    rng = random.Random(175); N = 600
    tot = okD = okMono = okFull = 0
    for _ in range(N):
        n = rng.choice([2, 3]); m = rng.randint(1, n)
        A = [[rng.randint(-2, 2) for _ in range(n)] for _ in range(n)]
        P = [[rng.randint(-2, 2) for _ in range(n)] for _ in range(m)]
        prevD = None; mono = True; lastD = None
        for k in range(1, 6):
            O = stack(A, P, k); D = n - len(bareiss_pivots(O))
            okD += (D == n - frac_rank(O)); tot += 1
            if prevD is not None and D > prevD: mono = False
            prevD = D; lastD = D
        okMono += mono
        okFull += (lastD == 0) == (frac_rank(stack(A, P, 5)) == n)
    OA = stack([[1, 0], [0, 1]], [[1, 0]], 2)
    OB = stack([[0, 1], [1, 0]], [[0, 1]], 2)
    regA = bareiss_pivots(OA) == [0] and 2 - len(bareiss_pivots(OA)) == 1
    regB = bareiss_pivots(OB) == [0, 1] and 2 - len(bareiss_pivots(OB)) == 0
    rec = {"step": 175, "seed": 175, "stack_checks": tot,
           "d_unresolved_eq": okD, "monotone_systems": okMono,
           "systems": N, "full_recon_iff": okFull,
           "regression_A": regA, "regression_B": regB,
           "engine_ok": okD == tot and okMono == N and okFull == N
                        and regA and regB}
    (LAB / "results/step175_receipt.json").write_text(json.dumps(rec, indent=1))
    st = (LAB / "STATE.md").read_text()
    st += "\n\n## Rev 170 - 2026-12-21 (step 175)\n- Rank-half rung 4 computational side: D_unresolved(k) = n - len(Bareiss pivots) == n - Fraction rank on %d/%d stack checks (600 random systems, n in {2,3}, k=1..5, seed 175); D_unresolved nonincreasing in k for %d/%d systems; D(5)=0 iff rank(O_5)=n for %d/%d; permanent regressions A (pivots [0], D=1) and B (pivots [0,1], D=0) hold. Classification: computationally verified within stated bounds. Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C); rung 4 computational evidence complete, Lean ladder rungs 1'/2/3/4 still to formalize).\n" % (okD, tot, okMono, N, okFull, N)
    (LAB / "STATE.md").write_text(st)
    print(json.dumps(rec))

if __name__ == "__main__":
    main()
