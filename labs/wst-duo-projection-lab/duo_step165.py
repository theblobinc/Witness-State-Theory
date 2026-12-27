import json, subprocess, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
DEFS = "/-\nStep 164 — Gaussian elimination (true RREF) over exact rationals, v2.\nCore Lean 4.35.0 only; no Mathlib, no sorry/admit, no custom axioms.\nFixes step 163: the index-based elimStep (findPivot/drop/set/foldl over\nList.range) did not reduce under `decide` (kernel stuck on\ncounterexample B, lean_rc 1, file restored). This version recurses\nstructurally on the row list with list operations only (map/foldl/\nzipWith), so concrete instances reduce definitionally.\n-/\n\nnamespace DuoProj\n\n/-- Leading (first nonzero) column index of a row, if any. -/\ndef leadIdx : List Rat → Option Nat\n  | [] => none\n  | x :: xs => if x = 0 then (leadIdx xs).map (· + 1) else some 0\n\n/-- Leading value of a row (0 for a zero row). -/\ndef leadVal (row : List Rat) : Rat :=\n  match leadIdx row with\n  | some c => row.getD c 0\n  | none => 0\n\n/-- Divide a row by its leading value (zero rows unchanged). -/\ndef normalizeRow (row : List Rat) : List Rat :=\n  let v := leadVal row\n  if v = 0 then row else row.map (· / v)\n\n/-- Eliminate the pivot column of `prow` from `row`. -/\ndef elimWith (prow row : List Rat) : List Rat :=\n  match leadIdx prow with\n  | none => row\n  | some c =>\n    let f := row.getD c 0\n    if f = 0 then row else row.zipWith (fun a b => a - f * b) prow\n\n/-- Fuel-bounded RREF by structural recursion on the row list. -/\ndef rrefFuel : Nat → List (List Rat) → List (List Rat)\n  | 0, rows => rows\n  | _ + 1, [] => []\n  | fuel + 1, row :: rows =>\n    match leadIdx row with\n    | none => rrefFuel fuel rows\n    | some _ =>\n      let pr := normalizeRow row\n      let rest := rrefFuel fuel (rows.map (elimWith pr))\n      let pr' := rest.foldl (fun acc prow => elimWith prow acc) pr\n      pr' :: rest\n\n/-- Full RREF (fuel = number of rows + 1, enough for structural recursion). -/\ndef rrefGE (rows : List (List Rat)) : List (List Rat) :=\n  rrefFuel (rows.length + 1) rows\n\n/-- Pivot columns of an RREF matrix: leading index of each row, in order. -/\ndef pivotsOfRREF (rows : List (List Rat)) : List Nat :=\n  rows.filterMap leadIdx\n\n/-- Gaussian-elimination pivot set. -/\ndef rrefPivotsGE (rows : List (List Rat)) : List Nat :=\n  pivotsOfRREF (rrefGE rows)\n\n"
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
tmp = LAB/"results/probe165"; tmp.mkdir(parents=True, exist_ok=True)
variants = {
 "rfl_B": "theorem tB : rrefPivotsGE [[0, 1], [1, 0]] = [0, 1] := by rfl\n",
 "simp_B": "theorem tB : rrefPivotsGE [[0, 1], [1, 0]] = [0, 1] := by simp [rrefPivotsGE, rrefGE, rrefFuel, pivotsOfRREF, leadIdx, leadVal, normalizeRow, elimWith]\n",
 "decide_A": "theorem tA : rrefPivotsGE [[1, 0], [1, 0]] = [0] := by decide\n",
 "decide_single": "theorem tS : rrefPivotsGE [[0, 1]] = [1] := by decide\n",
 "rfl_single": "theorem tS : rrefPivotsGE [[0, 1]] = [1] := by rfl\n",
}
out = {}
for name, thm in variants.items():
    p = tmp/(name+".lean"); p.write_text(DEFS + "\n" + thm + "\nend DuoProj\n")
    r = subprocess.run([LEANBIN, str(p)], capture_output=True, text=True, timeout=300)
    out[name] = {"rc": r.returncode, "err": (r.stderr+r.stdout).strip()[-300:]}
    print(name, r.returncode, flush=True)
(LAB/"results/step165_probe_receipt.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out))
