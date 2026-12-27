#!/usr/bin/env python3
"""DUO Lab step 145b (2026-12-21): WL145 proof-layer fix.
First step-145 run: dim149 proved, checks 5/5, WL145 FAILED-
restored — the unfold/rw wlStackRank proofs left
List.length [0] = 1 unsolved (Foundations.lean:3002/3011).
Fix: wl rank values by decide; wl unresolved via unfold
wlDUnresolved + omega from the rank values (WL136 pattern).
STATE gets a Rev 142 correction entry. No sorry/admit/axioms.
"""
import os, json, subprocess, re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}
def w(rel, text):
    p = os.path.join(LAB, rel); os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, "w").write(text)
def rd(rel): return open(os.path.join(LAB, rel)).read()
def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)
try:
    prev = json.loads(rd("results/step145_receipt.json"))
    R["step145_dim149_status_verified"] = prev.get("dim149_status")
    R["step145_wl145_first_status"] = prev.get("wl145_status")
    R["step145_finite"] = prev.get("finite_checks")
except Exception as e:
    R["step145_receipt_read_error"] = str(e)

WL_ADD = r"""
-- WL145 partial-depth mirror (wlSwapBlocks / wlId3Blocks), fixed.

theorem wl145_swap_pivotStack_one : wlPivotStack wlSwapBlocks 1 = [0] := by decide
theorem wl145_swap_stackRank_one : wlStackRank wlSwapBlocks 1 = 1 := by decide
theorem wl145_swap_unresolved_one_at_one :
    wlDUnresolved 2 (wlStackRank wlSwapBlocks 1) = 1 := by
  unfold wlDUnresolved
  have h := wl145_swap_stackRank_one
  omega
theorem wl145_id3_pivotStack_zero : wlPivotStack wlId3Blocks 0 = [] := by decide
theorem wl145_id3_stackRank_zero : wlStackRank wlId3Blocks 0 = 0 := by decide
theorem wl145_id3_unresolved_one_at_zero :
    wlDUnresolved 1 (wlStackRank wlId3Blocks 0) = 1 := by
  unfold wlDUnresolved
  have h := wl145_id3_stackRank_zero
  omega
"""
lsrc = rd("lean/WitnessedLie/Foundations.lean"); lorig = lsrc
R["wl_defs_present"] = all(s in lsrc for s in
    ("wlPivotStack", "wlStackRank", "wlDUnresolved", "wlSwapBlocks", "wlId3Blocks"))
if R["wl_defs_present"]:
    if "wl145_swap_pivotStack_one" not in lsrc:
        body = lsrc.rstrip()
        if body.endswith("end WitnessedLie"):
            body = body[: -len("end WitnessedLie")].rstrip() + "\n"
        w("lean/WitnessedLie/Foundations.lean", body + WL_ADD + "\nend WitnessedLie\n")
    lbase = rd("lean/WitnessedLie/Foundations.lean")
    lchk = lbase + """
#print axioms WitnessedLie.wl145_swap_pivotStack_one
#print axioms WitnessedLie.wl145_swap_stackRank_one
#print axioms WitnessedLie.wl145_swap_unresolved_one_at_one
#print axioms WitnessedLie.wl145_id3_pivotStack_zero
#print axioms WitnessedLie.wl145_id3_stackRank_zero
#print axioms WitnessedLie.wl145_id3_unresolved_one_at_zero
"""
    w("lean/WitnessedLie/AxiomCheckWL145.lean", lchk)
    lrc, lout = lean_run("lean/WitnessedLie/Foundations.lean")
    lrc2, lout2 = lean_run("lean/WitnessedLie/AxiomCheckWL145.lean")
    if lrc != 0:
        w("lean/WitnessedLie/Foundations.lean", lorig); lean_run("lean/WitnessedLie/Foundations.lean")
        R["wl145_status"] = "FAILED-restored"
    else:
        R["wl145_status"] = "proved"
    R["wl_lean_rc"] = lrc; R["wl_axiom_rc"] = lrc2; R["wl_axiom_out"] = lout2[:1400]
    R["wl_lean_err"] = lout[:1500]
    R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", lbase))
    w("results/lie_algebra/step145b_wl_lean_output.txt", f"compile rc={lrc}\n{lout}\n--- axioms rc={lrc2}\n{lout2}\n")
else:
    R["wl145_status"] = "skipped-wl-defs-absent"
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.split()[0]
R["math_du_mb"] = int(du)
prev = rd("STATE.md")
add = f"""
## Rev 142 correction — 2026-12-21 (step 145b: WL145 fixed)
- Step 145 first run: dim149 PROVED, finite checks 5/5, but
  WL145 FAILED-restored (unfold/rw rank proofs left
  List.length [0] = 1 unsolved, Foundations.lean:3002/3011).
  Fixed at the proof layer: wl ranks by decide, wl unresolved
  via unfold wlDUnresolved + omega (WL136 pattern).
- Lie Lean WL145: status {R['wl145_status']}; compile rc
  {R.get('wl_lean_rc')}, axiom rc {R.get('wl_axiom_rc')}.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
"""
if "step 145b:" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step145b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:900])
