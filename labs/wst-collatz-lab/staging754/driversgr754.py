# Run 754 SGR margin probe, repaired: decision_rows embedded in payload
# (fleet job containers cannot read the lab-tree extract path - sgr749 rc 1).
import subprocess, json, hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
inv = hashlib.sha256(b"collatz754-sgr").hexdigest()[:32]
script = open(LAB + "/staging754/sgr754.py").read()
r = subprocess.run(["/usr/bin/python3", RT, "--target", "vm1", "--invocation-id", inv, "--deadline", "900", "--json", "python", "python3", "-c", script], capture_output=True, text=True, timeout=880)
d = {"inv": inv, "rc": r.returncode, "stdout": r.stdout[-3500:], "stderr": r.stderr[-500:]}
open(LAB + "/staging754/result_sgr754.json", "w").write(json.dumps(d))
print("done", r.returncode)
