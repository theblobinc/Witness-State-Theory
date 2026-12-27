import subprocess, json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
out = {}
p = subprocess.run(["grep", "-n", "-E", "^(def|theorem|lemma|namespace|end|structure|inductive) ", LAB + "/lean/CollatzWitness.lean"], capture_output=True, text=True)
out["index"] = p.stdout
src = open(LAB + "/lean/CollatzWitness.lean").read()
out["head"] = src[:3500]
out["bytes"] = len(src)
st = open(LAB + "/STATE.md").read()
out["state_tail"] = st[-2000:]
open(LAB + "/data/inspect20.json", "w").write(json.dumps(out, indent=1))
print(json.dumps({"bytes": out["bytes"], "index_lines": out["index"].count(chr(10))}))
