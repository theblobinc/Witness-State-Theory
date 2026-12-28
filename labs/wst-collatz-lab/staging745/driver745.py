import subprocess, json, hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out = {}
out["du"] = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=120).stdout.strip()
st = open(LAB + "/STATE.md", "rb").read()
out["state_size"] = len(st); out["state_sha256"] = hashlib.sha256(st).hexdigest()
out["run744_count"] = st.count(b"Run 744"); out["run745_count"] = st.count(b"Run 745")
try:
    r = subprocess.run(["/usr/bin/python3", LAB + "/staging745/tworegime745.py"], capture_output=True, text=True, timeout=300)
    out["tworegime_rc"] = r.returncode; out["tworegime_stdout"] = r.stdout[-3500:]; out["tworegime_stderr"] = r.stderr[-300:]
except Exception as e:
    out["tworegime_error"] = str(e)[:200]
# Same-id recovery re-query of run 743's stuck fleet jobs: attempt 3 of 3 on
# the circuit breaker (original invocation ids ONLY; never resubmitted).
def recover(name, path, inv):
    script = open(path).read()
    r = subprocess.run(["/usr/bin/python3", RT, "--target", "vm1", "--invocation-id", inv, "--deadline", "600", "--json", "python", "python3", "-c", script], capture_output=True, text=True, timeout=640)
    d = {"inv": inv, "rc": r.returncode, "stdout": r.stdout[-3000:], "stderr": r.stderr[-400:]}
    open(LAB + "/staging745/recovery_" + name + ".json", "w").write(json.dumps(d))
    return name, {"inv": inv, "rc": r.returncode}
for name, path, inv in [("prefix41", LAB + "/staging743/prefix41.py", "761291fb82a0b55f75e552a73d20605d"),
                        ("step19", LAB + "/staging743/step19.py", "adde436dc529e15557ffad31e45581de")]:
    try:
        n, res = recover(name, path, inv); out["recovery_" + n] = res
    except Exception as e:
        out["recovery_" + name] = {"error": str(e)[:200]}
open(LAB + "/staging745/staging745_results.json", "w").write(json.dumps(out))
print("done")
