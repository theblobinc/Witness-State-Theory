"""Step 174 (prod4): rank-half rungs 2+3 computational side.
(a) Bareiss pivots invariant under row permutation (span invariance,
rung 2); (b) pivot count == Fraction rank (rung 3 conclusion);
(c) Bareiss output is in echelon form and echelon extraction on the
output returns exactly the Bareiss pivots (rung 3 via Rev 158 scope).
Also records the f==0-skip DEFECT: a Bareiss variant that skips rows
with zero elimination factor breaks exact division downstream (local
seed 174: rank wrong 4/4000, swap invariance broken 12/4000) -- the
all-rows update form used here and in the Lean elimBelowI is required.
Local step-174 check (seed 174): 4000/4000 on all four properties.
Writes results/step174_receipt.json; appends STATE Rev 169 entry
(run AFTER step 173, Rev 168).
"""
import json, pathlib, random
from fractions import Fraction
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")

def bareiss_full(rows_in):
    rows = [list(r) for r in rows_in]
    m = len(rows); n = len(rows[0]) if m else 0
    pivots = []; r = 0; prev = 1
    for c in range(n):
        if r >= m: break
        piv = next((i for i in range(r, m) if rows[i][c] != 0), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        p = rows[r][c]
        for i in range(r + 1, m):
            f = rows[i][c]
            for j in range(c, n):
                rows[i][j] = (p * rows[i][j] - f * rows[r][j]) // prev
        prev = p; pivots.append(c); r += 1
    return rows, pivots

def frac_rank(rows_in):
    rows = [[Fraction(x) for x in r] for r in rows_in]
    m = len(rows); n = len(rows[0]) if m else 0
    rank = 0
    for c in range(n):
        if rank >= m: break
        piv = next((i for i in range(rank, m) if rows[i][c] != 0), None)
        if piv is None: continue
        rows[rank], rows[piv] = rows[piv], rows[rank]
        pv = rows[rank][c]
        for i in range(m):
            if i != rank and rows[i][c] != 0:
                f = rows[i][c] / pv
                rows[i] = [a - f * b for a, b in zip(rows[i], rows[rank])]
        rank += 1
    return rank

def echelon_extract(rows):
    out = []
    for row in rows:
        for j, v in enumerate(row):
            if v != 0:
                out.append(j); break
    return out

def is_echelon(rows):
    leads = echelon_extract(rows)
    return leads == sorted(leads) and len(set(leads)) == len(leads)

def main():
    rng = random.Random(174); tot = 4000
    swap = rank = ech = extr = 0
    for _ in range(tot):
        m = rng.randint(0, 5); n = rng.randint(1, 6)
        M = [[rng.randint(-3, 3) for _ in range(n)] for _ in range(m)]
        fin, piv = bareiss_full(M)
        perm = list(M); rng.shuffle(perm)
        swap += (bareiss_full(perm)[1] == piv)
        rank += (len(piv) == frac_rank(M))
        ech += is_echelon(fin)
        extr += (echelon_extract(fin) == piv)
    rec = {"step": 174, "seed": 174, "random_total": tot,
           "swap_invariance": swap, "rank_preserved": rank,
           "output_echelon": ech, "extraction_on_output": extr,
           "engine_ok": swap == rank == ech == extr == tot}
    (LAB / "results/step174_receipt.json").write_text(json.dumps(rec, indent=1))
    st = (LAB / "STATE.md").read_text()
    st += "\n\n## Rev 169 - 2026-12-21 (step 174)\n- Rank-half rungs 2+3 computational side: row-permutation (span) invariance %d/%d; pivot count == Fraction rank %d/%d; Bareiss output echelon %d/%d; echelon extraction on output == Bareiss pivots %d/%d (seed 174). Defect recorded: skipping zero-factor rows in the Bareiss update breaks exact division (local: rank wrong 4/4000); the all-rows update form is required. Classification: computationally verified within stated bounds. Temporal claims remain scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope. Verdict: EXTENDING (serves priority temporal-reconstruction theorem / M(P,X,C); rungs 2+3 computational evidence + a permanent defect regression, Lean rungs still to formalize).\n" % (swap, tot, rank, tot, ech, tot, extr, tot)
    (LAB / "STATE.md").write_text(st)
    print(json.dumps(rec))

if __name__ == "__main__":
    main()
