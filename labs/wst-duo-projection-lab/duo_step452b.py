#!/usr/bin/env python3
import json, pathlib, re, subprocess
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
R = {"step": "452b", "fix": "axioms file = segment + #print axioms lines (step 448l pattern); step 452's axioms file omitted the segment, so constants were unknown (axiom_rc 1)"}
seg = (LAB / "lean" / "RecursiveRefinement.lean").read_text()
theorems = re.findall(r"^theorem (\w+)", seg, re.M)
R["theorems"] = theorems
ax_path = LAB / "lean" / "RecursiveRefinementAxioms.lean"
ax_path.write_text(seg + "\n" + "\n".join(f"#print axioms DuoProj452.{t}" for t in theorems) + "\n")

def run(cmd):
    p = subprocess.run(cmd, cwd=LAB, capture_output=True, text=True, timeout=560)
    return p.returncode, p.stdout + p.stderr

crc, cout = run([LEAN, "lean/RecursiveRefinement.lean"])
R["compile_rc"] = crc
arc, aout = run([LEAN, "lean/RecursiveRefinementAxioms.lean"])
R["axiom_rc"] = arc
R["axiom_out"] = aout.strip()[-900:]
R["axiom_bad"] = [ln[:200] for ln in aout.splitlines() if "sorryAx" in ln or "error" in ln.lower()][:10]
R["ok"] = (crc == 0 and arc == 0 and not R["axiom_bad"])
# amend step452 receipt
recp = LAB / "results" / "step452_receipt.json"
rec = json.loads(recp.read_text())
rec.update({"axiom_rc": arc, "axiom_bad": R["axiom_bad"], "axiom_out": R["axiom_out"],
            "ok": R["ok"], "fix_452b": R["fix"]})
recp.write_text(json.dumps(rec, indent=1))
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
R["disk_mb"] = du.stdout.split()[0] if du.stdout else None
with open(LAB / "STATE.md", "a") as f:
    f.write(f"\n## Step 452 correction (452b) — 2026-12-23 PST\n- Step 452's axiom inspection was INVALID as run (axioms file omitted the segment; unknown-constant errors, axiom_rc 1, ok=false in the original receipt). Fixed at the Lean layer per the step-448l pattern (axioms file = segment + #print axioms lines): compile rc {crc}, axiom rc {arc}, bad {R['axiom_bad'][:3]}; amended results/step452_receipt.json ok={R['ok']}. Rev 180 zip predates this fix; the corrected file ships in the next release. Disk {R['disk_mb']} MB.\n")
(LAB / "results/step452b_receipt.json").write_text(json.dumps(R, indent=1))
print(json.dumps(R)[:2000])
