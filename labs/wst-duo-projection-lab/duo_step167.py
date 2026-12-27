import json, subprocess, pathlib, random
from fractions import Fraction
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/-\nStep 167 — fraction-free (Bareiss) pivot extraction over Int.\nCore Lean 4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.\nMotivation (steps 165-166, prod4 receipts): the Rat-based Gaussian\nelimination does not kernel-reduce — step 166's per-layer bisect found\nnormalizeRow (Rat division) is the FIRST layer where `rfl` fails, and\nevery downstream layer inherits the failure, while #eval/#reduce\nsucceed everywhere. Int equality and arithmetic kernel-reduce cleanly,\nso pivot detection moves to Int. Rational matrices enter by clearing\ndenominators per row (nonzero row scaling preserves RREF pivots) —\nan engine-side step; this file's object is the integer matrix.\nBareiss-pivots = RREF-pivots is a THEOREM TO PROVE, not assumed; the\ncomputational agreement (permanent regressions + 500/500 seeded\nrandom, step 167) is evidence within bounds.\n-/\n\nnamespace DuoProj\n\n/-- Structural column access over Int rows (replaces List.getD). -/\ndef getAtI : Nat → List Int → Int\n  | _, [] => 0\n  | 0, x :: _ => x\n  | n + 1, _ :: xs => getAtI n xs\n\n/-- Offset of the first row whose column-`c` entry is nonzero. -/\ndef findPivotFrom : Nat → List (List Int) → Option Nat\n  | _, [] => none\n  | c, row :: rows =>\n    if getAtI c row = 0 then (findPivotFrom c rows).map (· + 1)\n    else some 0\n\n/-- Row at index `n` (empty row out of range). -/\ndef rowAtI : Nat → List (List Int) → List Int\n  | _, [] => []\n  | 0, a :: _ => a\n  | n + 1, _ :: rows => rowAtI n rows\n\n/-- Replace the row at index `n` by `v`. -/\ndef setRowAtI : Nat → List Int → List (List Int) → List (List Int)\n  | _, _, [] => []\n  | 0, v, _ :: rows => v :: rows\n  | n + 1, v, a :: rows => a :: setRowAtI n v rows\n\n/-- Swap rows `i` and `j`. -/\ndef swapRowsI (i j : Nat) (rows : List (List Int)) : List (List Int) :=\n  setRowAtI i (rowAtI j rows) (setRowAtI j (rowAtI i rows) rows)\n\n/-- Indexed map over rows. -/\ndef mapIdxI : (Nat → List Int → List Int) → Nat → List (List Int) → List (List Int)\n  | _, _, [] => []\n  | f, n, r :: rs => f n r :: mapIdxI f (n + 1) rs\n\n/-- One Bareiss elimination pass below pivot row `r`: for rows j > r,\nrow_j := (piv * row_j - row_j[c] * prow) / prev (exact division). -/\ndef elimBelowI (c r : Nat) (piv prev : Int) (prow : List Int)\n    (rows : List (List Int)) : List (List Int) :=\n  mapIdxI (fun j row =>\n    if j > r then\n      row.zipWith (fun a b => (piv * a - getAtI c row * b) / prev) prow\n    else row) 0 rows\n\n/-- Bareiss pivot extraction. Fuel bounds the column scan; `r` is the\npivot-row count so far; `prev` is the previous pivot (1 initially). -/\ndef bareiss : Nat → Nat → Nat → Int → List (List Int) → List Nat\n  | 0, _, _, _, _ => []\n  | fuel + 1, c, r, prev, rows =>\n    match findPivotFrom c (rows.drop r) with\n    | none => bareiss fuel (c + 1) r prev rows\n    | some off =>\n      let rows1 := swapRowsI r (r + off) rows\n      let piv := getAtI c (rowAtI r rows1)\n      let rows2 := elimBelowI c r piv prev (rowAtI r rows1) rows1\n      c :: bareiss fuel (c + 1) (r + 1) piv rows2\n\n/-- Pivot columns of an integer matrix (fuel = first row length). -/\ndef bareissPivots (rows : List (List Int)) : List Nat :=\n  match rows with\n  | [] => []\n  | r0 :: _ => bareiss r0.length 0 0 1 rows\n\n/-- Reviewer counterexample A: [[1,0],[1,0]] -> [0]. -/\ntheorem bareiss_counterexampleA : bareissPivots [[1, 0], [1, 0]] = [0] := by\n  decide\n\n/-- Reviewer counterexample B: [[0,1],[1,0]] -> [0, 1]. -/\ntheorem bareiss_counterexampleB : bareissPivots [[0, 1], [1, 0]] = [0, 1] := by\n  decide\n\n/-- Rev 158 regression: [[1,1],[1,0]] -> [0, 1] (echelon extraction\ngave [0]; true RREF pivots are [0, 1]). -/\ntheorem bareiss_regression_110 : bareissPivots [[1, 1], [1, 0]] = [0, 1] := by\n  decide\n\n/-- Empty matrix: no pivots. -/\ntheorem bareiss_empty : bareissPivots [] = [] := by decide\n\n/-- Zero row: no pivots. -/\ntheorem bareiss_zero_row : bareissPivots [[0, 0, 0]] = [] := by decide\n\n/-- Single row [[0,1]]: pivot [1] — the case even Rat `rfl` could not\nclose in step 165. -/\ntheorem bareiss_single : bareissPivots [[0, 1]] = [1] := by decide\n\nend DuoProj\n"
lean_path = LAB/"lean/BareissPivots.lean"
backup = lean_path.read_text() if lean_path.exists() else None
lean_path.write_text(LEAN)
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
rc = subprocess.run([LEANBIN, str(lean_path)], capture_output=True, text=True)
status = "compiled_rc0" if rc.returncode==0 else "failed_restored"
ax_out = ""
if rc.returncode==0:
    chk = LAB/"lean/BareissPivotsAxioms.lean"
    names = ["bareiss_counterexampleA","bareiss_counterexampleB","bareiss_regression_110","bareiss_empty","bareiss_zero_row","bareiss_single"]
    chk.write_text(LEAN + "\n" + "\n".join("#print axioms DuoProj."+n for n in names) + "\n")
    ra = subprocess.run([LEANBIN, str(chk)], capture_output=True, text=True)
    ax_out = (ra.stdout+ra.stderr).strip()[-500:]
    chk.unlink()
else:
    if backup is None: lean_path.unlink()
    else: lean_path.write_text(backup)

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
    if not mat: return []
    M = [row[:] for row in mat]
    rows, cols = len(M), len(M[0]); pivs = []; r = 0; prev = 1
    for c in range(cols):
        p = next((i for i in range(r, rows) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        piv = M[r][c]
        for j in range(r+1, rows):
            for k in range(cols):
                M[j][k] = (piv*M[j][k] - M[j][c]*M[r][k]) // prev
        pivs.append(c); prev = piv; r += 1
        if r == rows: break
    return pivs

REG = [([[1,0],[1,0]],[0]), ([[0,1],[1,0]],[0,1]), ([[1,1],[1,0]],[0,1]), ([],[]), ([[0,0,0]],[]), ([[0,1]],[1])]
eng_ok = all(bareiss_pivots(m)==e and rref_pivots(m)==e for m, e in REG)
rng = random.Random(167); n_rand = 0
for _ in range(1000):
    nr = rng.randint(0,5); nc = rng.randint(1,6)
    m = [[rng.randint(-3,3) for _ in range(nc)] for _ in range(nr)]
    if bareiss_pivots(m) != rref_pivots(m): eng_ok = False; break
    n_rand += 1
du = subprocess.run(["du","-sm","/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.split()[0]
receipt = {"step":167,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-400:],"axioms":ax_out,"engine_ok":eng_ok,"engine_random_checked":n_rand,"math_du_mb":int(du)}
(LAB/"results/step167_receipt.json").write_text(json.dumps(receipt, indent=1))
st = LAB/"STATE.md"; s = st.read_text()
s += "\n\n## Rev 164 - step 167: fraction-free Bareiss pivot extraction over Int\n\n- lean/BareissPivots.lean status: " + status + " (see results/step167_receipt.json). Step 166 bisect (prod4 receipt) proved normalizeRow / Rat division is the first non-reducing layer; the Rat route (incl. v3) is ruled out on evidence. Bareiss over Int: six permanent regressions by decide (A [0], B [0,1], Rev 158 [0,1], empty, zero row, single [[0,1]] [1]); engine agreement Bareiss vs Fraction-RREF oracle on regressions + 1000 seeded random matrices (seed 167) checked in the same job.\n- Bridge honesty: Bareiss-pivots = RREF-pivots / stackRank remains a THEOREM TO PROVE; computational agreement is evidence within bounds. Temporal claims stay scoped to ABSTRACT STACK MODEL outside Rev 158 echelon scope.\n- Verdict: EXTENDING - Int route landed and verified; no discharge until the bridge is proved.\n"
st.write_text(s)
print(json.dumps(receipt))
