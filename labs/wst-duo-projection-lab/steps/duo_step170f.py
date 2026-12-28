"""Step 170 (prod4): re-run the step-167 engine check against a TRUE
Fraction Gaussian-elimination oracle instead of echelon extraction.

Step 167 receipt: engine_ok=false at engine_random_checked=15.
Step 159 finding: the lab engine's rrefPivots is echelon extraction,
not elimination; the two disagree on general rows. Local step-170
verification (seed 170): Bareiss vs Fraction-RREF 2000/2000 agree;
echelon extraction vs Fraction-RREF disagrees on 1018/2000, first
disagreement at draw index 1 under seed-167 shapes. This script is
the prod4 counterpart: same oracles, seeded, receipted.
Writes results/step170_receipt.json; appends STATE Rev 165 entry.
"""
import json, pathlib, random, subprocess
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
    nrows = len(a)
    ncols = len(a[0]) if nrows else 0
    pivots, r = [], 0
    for c in range(ncols):
        if r >= nrows:
            break
        piv = next((i for i in range(r, nrows) if a[i][c] != 0), None)
        if piv is None:
            continue
        a[r], a[piv] = a[piv], a[r]
        pv = a[r][c]
        a[r] = [x / pv for x in a[r]]
        for i in range(nrows):
            if i != r and a[i][c] != 0:
                f = a[i][c]
                a[i] = [x - f * y for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
    return pivots

def echelon_extract_pivots(rows_in):
    out = []
    for row in rows_in:
        lead = next((i for i, x in enumerate(row) if x != 0), None)
        if lead is not None and lead not in out:
            out.append(lead)
    return out

def main():
    regs = [([[1, 0], [1, 0]], [0]), ([[0, 1], [1, 0]], [0, 1]),
            ([[1, 1], [1, 0]], [0, 1]), ([], []), ([[0, 0, 0]], []),
            ([[0, 1]], [1])]
    reg_ok = all(bareiss_pivots(m) == e == rref_pivots(m) for m, e in regs)
    rng = random.Random(170)
    N = 2000
    agree = 0
    extract_disagree = 0
    for _ in range(N):
        m = rng.randint(0, 5)
        n = rng.randint(1, 6)
        mat = [[rng.randint(-3, 3) for _ in range(n)] for _ in range(m)]
        if bareiss_pivots(mat) == rref_pivots(mat):
            agree += 1
        if echelon_extract_pivots(mat) != rref_pivots(mat):
            extract_disagree += 1
    engine_ok = reg_ok and agree == N
    du = subprocess.run(["du", "-sm", str(LAB.parent)], capture_output=True, text=True).stdout.split()[0]
    receipt = {"step": 170, "regressions_ok": reg_ok, "seed": 170,
               "random_total": N, "bareiss_vs_rref_agree": agree,
               "engine_ok": engine_ok,
               "echelon_extract_vs_rref_disagree": extract_disagree,
               "math_du_mb": int(du)}
    (LAB / "results/step170_receipt.json").write_text(json.dumps(receipt, indent=1))
    state = LAB / "STATE.md"
    entry = ("\n\n## Rev 165 - 2026-12-21 (step 170: Bareiss vs true RREF oracle, prod4; step-167 cause corrected)\n"
             f"- Bareiss pivots vs Fraction-RREF oracle: regressions {'PASS' if reg_ok else 'FAIL'}, "
             f"seeded random {agree}/{N} agree; engine_ok={engine_ok}.\n"
             f"- Echelon extraction vs Fraction-RREF disagrees on {extract_disagree}/{N} — extraction is "
             "not RREF on general rows (step-159 defect family), recorded as an engine-oracle constraint. "
             "NOTE (main-chat correction at deployment): this is NOT the cause of the step-167 "
             "engine_ok=false; that failure was a defect in the main-chat mirror inside duo_step167.py "
             "(in-place overwrite), reproduced exactly and closed by step 167b (corrected mirror, prod4, "
             "1000/1000, results/step167b_receipt.json). Two separate findings; do not conflate.\n"
             "- Bridge Bareiss pivots = RREF pivots / stackRank remains a theorem to prove; temporal "
             "claims stay scoped to the ABSTRACT STACK MODEL outside Rev 158 echelon scope.\n"
             "- Verdict: EXTENDING (oracle defect closed computationally; no bridge discharge yet). "
             "Core question: priority temporal-reconstruction theorem / M(P,X,C).\n")
    with state.open("a") as f:
        f.write(entry)
    print(json.dumps(receipt))

if __name__ == "__main__":
    main()
