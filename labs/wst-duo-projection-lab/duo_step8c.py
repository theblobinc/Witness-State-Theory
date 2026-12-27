import subprocess, json
LAB="/datastore2/xavi-wg/math/wst-duo-projection-lab"
LEAN="/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
r=subprocess.run([LEAN,"lean/WitnessedLie/AxiomCheck4.lean"],cwd=LAB,capture_output=True,text=True)
out=r.stdout+r.stderr
lines=[l for l in out.splitlines() if "axiom" in l.lower() or "depend" in l.lower()]
open(LAB+"/results/step8c_axioms.txt","w").write(f"rc={r.returncode}\n"+"\n".join(lines)+"\n")
print(json.dumps({"rc":r.returncode,"axiom_lines":lines}))
