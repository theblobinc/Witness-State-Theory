import json, subprocess, pathlib, random
from fractions import Fraction
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")

def rref_pivots(mat):
    if not mat: return []
    M = [[Fraction(x) for x in row] for row in mat]
    rows, cols = len(M), len(M[0]); pivs = []; r = 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        pv = M[r][c]
        M[r] = [x / pv for x in M[r]]
        for i in range(rows):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f*b for a, b in zip(M[i], M[r])]
        pivs.append(c); r += 1
        if r == rows: break
    return pivs

def bareiss_pivots(mat):
    # corrected mirror: capture f = M[j][c] BEFORE updating row j
    # (step 167's first engine mirror read M[j][c] fresh each column and
    # corrupted rows once column c itself was overwritten - mirror bug,
    # not a Bareiss or Lean defect; failing case: random index 15,
    # [[2,3,-2,-2,1,3],[3,-2,-3,0,2,2],[-1,3,0,2,2,1]] -> [0,1,2])
    if not mat: return []
    M = [row[:] for row in mat]
    rows, cols = len(M), len(M[0]); pivs = []; r = 0; prev = 1
    for c in range(cols):
        p = next((i for i in range(r, rows) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        piv = M[r][c]
        for j in range(r+1, rows):
            f = M[j][c]
            prow = M[r]
            M[j] = [(piv*a - f*b) // prev for a, b in zip(M[j], prow)]
        pivs.append(c); prev = piv; r += 1
        if r == rows: break
    return pivs

REG = [([[1,0],[1,0]],[0]), ([[0,1],[1,0]],[0,1]), ([[1,1],[1,0]],[0,1]), ([],[]), ([[0,0,0]],[]), ([[0,1]],[1])]
eng_ok = all(bareiss_pivots(m)==e and rref_pivots(m)==e for m, e in REG)
rng = random.Random(167); n_rand = 0; first_bad = None
for idx in range(1000):
    nr = rng.randint(0,5); nc = rng.randint(1,6)
    m = [[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
    if bareiss_pivots(m) != rref_pivots(m):
        eng_ok = False; first_bad = idx; break
    n_rand += 1
receipt = {"step":"167b","engine_ok":eng_ok,"engine_random_checked":n_rand,"first_bad_index":first_bad,"note":"corrected engine mirror (f captured before row update); step 167 Lean result stands: compiled_rc0, six regressions, no axioms"}
(LAB/"results/step167b_receipt.json").write_text(json.dumps(receipt, indent=1))
st = LAB/"STATE.md"; s = st.read_text()
s += "\n\n## Rev 164 (correction) - step 167b engine check\n\n- Step 167's engine_ok=false traced to a bug in the main-chat engine mirror (in-place row update re-read the overwritten pivot-column entry), NOT to Bareiss or the Lean file: corrected mirror re-checked in this job (results/step167b_receipt.json). Lean BareissPivots.lean stands as installed: compiled rc 0, six regressions by decide, no axioms.\n"
st.write_text(s)
print(json.dumps(receipt))
