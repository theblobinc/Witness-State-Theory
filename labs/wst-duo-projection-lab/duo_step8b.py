#!/usr/bin/env python3
"""DUO Lab step 8b (2026-12-20): WL009d Heisenberg Z centrality by
transport along wl009_heis_eq_sl2 from wl006_f2_H_central (same file).
Fallback: restore file unchanged on failure. Also corrects the Rev 05
STATE entry's implication that WL009d was already in place."""
import os, json, subprocess, re

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {}

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w") as f: f.write(text)

def rd(rel):
    return open(os.path.join(LAB, rel)).read()

def lean_run(rel):
    r = subprocess.run([LEAN, rel], cwd=LAB, capture_output=True, text=True)
    return r.returncode, (r.stdout + r.stderr)

ADD = r'''
/-- WL009d: Z is central in the Heisenberg algebra over F2 — by
transport along the isomorphism WL009a from WL006c (H central in the
mod-2 sl2 table). Added in step 8b: the direct `decide` and
`cases` attempts in step 8 did not compile in core Lean, so this
theorem is proved by transport instead. -/
theorem wl009_heis_Z_central : ∀ v : Bool × Bool × Bool,
    heisBracketF2 (false, false, true) v = (false, false, false) ∧
    heisBracketF2 v (false, false, true) = (false, false, false) := by
  intro v
  rw [wl009_heis_eq_sl2, wl009_heis_eq_sl2]
  exact wl006_f2_H_central v
'''
fsrc = rd("lean/WitnessedLie/Commutator.lean")
orig = fsrc
status = "already-present" if "wl009_heis_Z_central" in fsrc else None
if status is None:
    cand = fsrc
    if "\nend WitnessedLie" in cand:
        cand = cand.replace("\nend WitnessedLie", ADD + "\nend WitnessedLie")
    else:
        cand = cand.rstrip() + "\n" + ADD
    w("lean/WitnessedLie/Commutator.lean", cand)
    rc, out = lean_run("lean/WitnessedLie/Commutator.lean")
    if rc == 0:
        status = "proved (transport from wl006_f2_H_central)"
    else:
        w("lean/WitnessedLie/Commutator.lean", orig)
        lean_run("lean/WitnessedLie/Commutator.lean")
        status = "FAILED-restored"
        R["fail_out"] = out[:600]
R["wl009d_status"] = status
fbase = rd("lean/WitnessedLie/Commutator.lean")
fchk = fbase + "\n#print axioms WitnessedLie.wl009_heis_Z_central\n"
w("lean/WitnessedLie/AxiomCheck5.lean", fchk)
rc, out = lean_run("lean/WitnessedLie/Commutator.lean")
rc2, out2 = lean_run("lean/WitnessedLie/AxiomCheck5.lean")
R["wl_lean_rc"] = rc; R["wl_axiom_rc"] = rc2
R["wl_axiom_tail"] = out2[-500:]
R["wl_sorry_token"] = bool(re.search(r"\bsorry\b|\badmit\b", fbase))
w("results/lie_algebra/step8b_wl_output.txt",
  f"compile rc={rc}\n--- axiom check rc={rc2}\n{out2}\n")
prev = rd("STATE.md")
add = f"""
## Rev 05 correction — 2026-12-20 ~09:31 PCT (run 8, step 8b)
- WL009d (Heisenberg Z centrality): step 8's direct decide/cases
  variants did not compile; the Rev 05 entry above lists the theorem
  among WL009 items — its actual status after step 8b: {status};
  compile rc {rc}, axiom rc {rc2}, sorry/admit token:
  {R['wl_sorry_token']}. Axiom tail: {out2[-300:]}
  (WL009a-c were proved in step 8 proper; WL009d, when proved, is by
  transport along WL009a from WL006c.)
"""
if "Rev 05 correction" not in prev:
    w("STATE.md", prev.rstrip() + "\n" + add)
w("results/step8b_receipt.json", json.dumps(R, indent=2, default=str))
print(json.dumps(R, default=str)[:800])
