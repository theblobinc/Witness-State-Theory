# Run 754 SGR retry under the SAME invocation id as sgr754 attempt 1
# (12fae363...): attempt 1 failed dispatcher-side with rc 2 "argv exceeds
# bound" before any job ran; this retry carries the shrunken payload
# (minimal decision rows). If the dispatcher answers "Job is absent",
# the id is burned and the run records it instead of minting fresh here.
import subprocess, json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
inv = "12fae363b156bd749addb05fe45e8c20"
script = open(LAB + "/staging754/sgr754b.py").read()
r = subprocess.run(["/usr/bin/python3", RT, "--target", "vm1", "--invocation-id", inv, "--deadline", "900", "--json", "python", "python3", "-c", script], capture_output=True, text=True, timeout=880)
d = {"inv": inv, "rc": r.returncode, "stdout": r.stdout[-3500:], "stderr": r.stderr[-500:]}
open(LAB + "/staging754/result_sgr754b.json", "w").write(json.dumps(d))
print("done", r.returncode)
