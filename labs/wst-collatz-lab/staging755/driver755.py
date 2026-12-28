# Run 755: prefix-46 + step-24, fresh ids sha256("collatz755-prefix46")/sha256("collatz755-step24")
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
    open(LAB + "/staging755/result_" + name + ".json", "w").write(json.dumps(d))
    return name, d
jobs = [("prefix46", LAB + "/staging755/prefix46.py", hashlib.sha256(b"collatz755-prefix46").hexdigest()[:32]),
        ("step24", LAB + "/staging755/step24.py", hashlib.sha256(b"collatz755-step24").hexdigest()[:32])]
with ThreadPoolExecutor(max_workers=2) as ex:
    futs = [ex.submit(dispatch, n, p, i) for n, p, i in jobs]
    for f in futs:
        n, res = f.result(); out[n] = {"inv": res["inv"], "rc": res["rc"]}
open(LAB + "/staging755/staging755_results.json", "w").write(json.dumps(out))
print("done")
