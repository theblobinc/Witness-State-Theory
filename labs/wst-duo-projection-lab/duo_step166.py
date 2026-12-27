import json, subprocess, pathlib
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"

V2 = r"""
namespace DuoProj
def leadIdx : List Rat -> Option Nat
  | [] => none
  | x :: xs => if x = 0 then (leadIdx xs).map (. + 1) else some 0
def leadVal (row : List Rat) : Rat :=
  match leadIdx row with
  | some c => row.getD c 0
  | none => 0
def normalizeRow (row : List Rat) : List Rat :=
  let v := leadVal row
  if v = 0 then row else row.map (. / v)
def elimWith (prow row : List Rat) : List Rat :=
  match leadIdx prow with
  | none => row
  | some c =>
    let f := row.getD c 0
    if f = 0 then row else row.zipWith (fun a b => a - f * b) prow
def rrefFuel : Nat -> List (List Rat) -> List (List Rat)
  | 0, rows => rows
  | _ + 1, [] => []
  | fuel + 1, row :: rows =>
    match leadIdx row with
    | none => rrefFuel fuel rows
    | some _ =>
      let pr := normalizeRow row
      let rest := rrefFuel fuel (rows.map (elimWith pr))
      let pr' := rest.foldl (fun acc prow => elimWith prow acc) pr
      pr' :: rest
def rrefGE (rows : List (List Rat)) : List (List Rat) :=
  rrefFuel (rows.length + 1) rows
def pivotsOfRREF (rows : List (List Rat)) : List Nat :=
  rows.filterMap leadIdx
def rrefPivotsGE (rows : List (List Rat)) : List Nat :=
  pivotsOfRREF (rrefGE rows)
end DuoProj
"""

# Layer probes: for each expression, try #eval (compiled evaluation),
# #reduce (kernel reduction to a printed term), and `example ... := by rfl`.
PROBES = {
  "leadIdx_01": ("DuoProj.leadIdx [0, 1]", "some 1"),
  "leadVal_01": ("DuoProj.leadVal [0, 1]", "1"),
  "normalizeRow_01": ("DuoProj.normalizeRow [0, 1]", "[0, 1]"),
  "elimWith": ("DuoProj.elimWith [0, 1] [1, 5]", "[1, 0]"),
  "rrefFuel_single": ("DuoProj.rrefFuel 3 [[0, 1]]", "[[0, 1]]"),
  "rrefGE_single": ("DuoProj.rrefGE [[0, 1]]", "[[0, 1]]"),
  "pivotsOfRREF_01": ("DuoProj.pivotsOfRREF [[0, 1]]", "[1]"),
  "rrefPivotsGE_single": ("DuoProj.rrefPivotsGE [[0, 1]]", "[1]"),
}
tmp = LAB / "results/probe166"; tmp.mkdir(parents=True, exist_ok=True)
out = {}
for name, (expr, expected) in PROBES.items():
    entry = {}
    for mode, body in (
        ("eval", f"#eval {expr}\n"),
        ("reduce", f"#reduce {expr}\n"),
        ("rfl", f"example : {expr} = {expected} := by rfl\n"),
    ):
        p = tmp / f"{name}_{mode}.lean"
        p.write_text(V2 + "\n" + body)
        r = subprocess.run([LEANBIN, str(p)], capture_output=True, text=True, timeout=300)
        entry[mode] = {"rc": r.returncode,
                       "out": (r.stdout + r.stderr).strip()[-200:]}
        print(name, mode, r.returncode, flush=True)
    out[name] = entry
(LAB / "results/step166_probe_receipt.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out)[:1500])
