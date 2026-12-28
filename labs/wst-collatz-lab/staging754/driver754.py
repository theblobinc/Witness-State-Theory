# Run 754: frontier extension after main-chat recovery of runs 749-752
# (residual 75, thresholds A_4>=7 ... A_22>=35 verified in STATE by main chat).
# Fresh ids: sha256("collatz754-prefix45") / sha256("collatz754-step23").
# staging753/driver753.py is NOT run: its phase-2 ids (4d0ee841../fad4fe02..)
# were superseded - main chat executed prefix44/step22 under the
# sha256("collatz751-*") ids in driver752b/752c.
import subprocess, json, hashlib
from concurrent.futures import ThreadPoolExecutor
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out = {}
out["du"] = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=120).stdout.strip()
def dispatch(name, path, inv):
    script = open(path).read()
    r = subprocess.run(["/usr/bin/python3", RT, "--target", "vm1", "--invocation-id", inv, "--deadline", "900", "--json", "python", "python3", "-c", script], capture_output=True, text=True, timeout=880)
    d = {"inv": inv, "rc": r.returncode, "stdout": r.stdout[-3500:], "stderr": r.stderr[-500:]}
    open(LAB + "/staging754/result_" + name + ".json", "w").write(json.dumps(d))
    return name, d
jobs = [("prefix45", LAB + "/staging754/prefix45.py", hashlib.sha256(b"collatz754-prefix45").hexdigest()[:32]),
        ("step23", LAB + "/staging754/step23.py", hashlib.sha256(b"collatz754-step23").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=2) as ex:
    futs = [ex.submit(dispatch, n, p, i) for n, p, i in jobs]
    for f in futs:
        n, res = f.result(); out[n] = {"inv": res["inv"], "rc": res["rc"]}
open(LAB + "/staging754/staging754_results.json", "w").write(json.dumps(out))
print("done")
