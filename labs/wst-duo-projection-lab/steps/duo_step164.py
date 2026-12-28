import json, subprocess, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/-\nStep 164 — Gaussian elimination (true RREF) over exact rationals, v2.\nCore Lean 4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.\nFixes step 163: the index-based elimStep (findPivot/drop/set/foldl over\nList.range) did not reduce under `decide` (kernel stuck on\ncounterexample B, lean_rc 1, file restored). This version recurses\nstructurally on the row list with list operations only (map/foldl/\nzipWith), so concrete instances reduce definitionally.\n-/\n\nnamespace DuoProj\n\n/-- Leading (first nonzero) column index of a row, if any. -/\ndef leadIdx : List Rat → Option Nat\n  | [] => none\n  | x :: xs => if x = 0 then (leadIdx xs).map (· + 1) else some 0\n\n/-- Leading value of a row (0 for a zero row). -/\ndef leadVal (row : List Rat) : Rat :=\n  match leadIdx row with\n  | some c => row.getD c 0\n  | none => 0\n\n/-- Divide a row by its leading value (zero rows unchanged). -/\ndef normalizeRow (row : List Rat) : List Rat :=\n  let v := leadVal row\n  if v = 0 then row else row.map (· / v)\n\n/-- Eliminate the pivot column of `prow` from `row`. -/\ndef elimWith (prow row : List Rat) : List Rat :=\n  match leadIdx prow with\n  | none => row\n  | some c =>\n    let f := row.getD c 0\n    if f = 0 then row else row.zipWith (fun a b => a - f * b) prow\n\n/-- Fuel-bounded RREF by structural recursion on the row list. -/\ndef rrefFuel : Nat → List (List Rat) → List (List Rat)\n  | 0, rows => rows\n  | _ + 1, [] => []\n  | fuel + 1, row :: rows =>\n    match leadIdx row with\n    | none => rrefFuel fuel rows\n    | some _ =>\n      let pr := normalizeRow row\n      let rest := rrefFuel fuel (rows.map (elimWith pr))\n      let pr' := rest.foldl (fun acc prow => elimWith prow acc) pr\n      pr' :: rest\n\n/-- Full RREF (fuel = number of rows + 1, enough for structural recursion). -/\ndef rrefGE (rows : List (List Rat)) : List (List Rat) :=\n  rrefFuel (rows.length + 1) rows\n\n/-- Pivot columns of an RREF matrix: leading index of each row, in order. -/\ndef pivotsOfRREF (rows : List (List Rat)) : List Nat :=\n  rows.filterMap leadIdx\n\n/-- Gaussian-elimination pivot set. -/\ndef rrefPivotsGE (rows : List (List Rat)) : List Nat :=\n  pivotsOfRREF (rrefGE rows)\n\n/-- Permanent regression (Rev 158): echelon extraction gave [0];\ntrue RREF pivots are [0, 1]. -/\ntheorem rref_regression_110 : rrefPivotsGE [[1, 1], [1, 0]] = [0, 1] := by\n  decide\n\n/-- Reviewer counterexample A stack (A = I₂, P = [1 0]):\nrows [[1,0],[1,0]] have rank 1, pivots [0]. -/\ntheorem rref_counterexampleA : rrefPivotsGE [[1, 0], [1, 0]] = [0] := by\n  decide\n\n/-- Reviewer counterexample B stack (A = swap, P = [0 1]):\nrows [[0,1],[1,0]] reduce to the identity, pivots [0, 1]. -/\ntheorem rref_counterexampleB : rrefPivotsGE [[0, 1], [1, 0]] = [0, 1] := by\n  decide\n\n/-- Empty stack: no pivots. -/\ntheorem rref_empty : rrefPivotsGE [] = [] := by decide\n\n/-- Zero row: no pivots. -/\ntheorem rref_zero_row : rrefPivotsGE [[0, 0, 0]] = [] := by decide\n\nend DuoProj\n"
lean_path = LAB/"lean/GaussianElimination.lean"
backup = lean_path.read_text() if lean_path.exists() else None
lean_path.write_text(LEAN)
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
rc = subprocess.run([LEANBIN, str(lean_path)], capture_output=True, text=True)
status = "compiled_rc0" if rc.returncode==0 else "failed_restored"
ax_out = ""
if rc.returncode==0:
    chk = LAB/"lean/GaussianEliminationAxioms.lean"
    names = ["rref_regression_110","rref_counterexampleA","rref_counterexampleB","rref_empty","rref_zero_row"]
    chk.write_text(LEAN + "\n" + "\n".join("#print axioms DuoProj."+n for n in names) + "\n")
    ra = subprocess.run([LEANBIN, str(chk)], capture_output=True, text=True)
    ax_out = (ra.stdout+ra.stderr).strip()[-800:]
    chk.unlink()
else:
    if backup is None: lean_path.unlink()
    else: lean_path.write_text(backup)
du = subprocess.run(["du","-sm","/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.split()[0]
receipt = {"step":164,"lean_status":status,"lean_rc":rc.returncode,"lean_err":(rc.stderr+rc.stdout).strip()[-600:],"axioms":ax_out,"math_du_mb":int(du)}
(LAB/"results/step164_receipt.json").write_text(json.dumps(receipt, indent=1))
st = LAB/"STATE.md"; s = st.read_text()
s += "\n\n## Rev 163 - step 164: Gaussian elimination Lean v2 (structural recursion)\n\n- lean/GaussianElimination.lean v2 status: " + status + " (see results/step164_receipt.json). Step 163 index-based elimStep failed decide reduction on counterexample B (lean_rc 1, restored); v2 recurses structurally on the row list (map/foldl/zipWith only). Theorems: rref_regression_110, rref_counterexampleA, rref_counterexampleB, rref_empty, rref_zero_row, all by decide.\n- Bridge theorem (elimination pivot count = stackRank) NOT yet proved; ABSTRACT STACK MODEL scoping stays outside Rev 158 echelon scope.\n- Verdict: EXTENDING - the RREF formalization gap (priority temporal-reconstruction theorem / M(P,X,C)) narrowed to the bridge theorem; no discharge claimed until the bridge is proved.\n"
st.write_text(s)
print(json.dumps(receipt))
