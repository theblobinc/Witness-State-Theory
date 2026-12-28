import subprocess, json, hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out = {}
out["du"] = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=120).stdout.strip()
st = open(LAB + "/STATE.md", "rb").read()
out["state_size"] = len(st); out["state_sha256"] = hashlib.sha256(st).hexdigest()
out["run743_count"] = st.count(b"Run 743"); out["run744_count"] = st.count(b"Run 744")
try:
    r = subprocess.run(["/usr/bin/python3", LAB + "/staging744/residue744.py"], capture_output=True, text=True, timeout=300)
    out["residue_rc"] = r.returncode; out["residue_stdout"] = r.stdout[-3500:]; out["residue_stderr"] = r.stderr[-300:]
except Exception as e:
    out["residue_error"] = str(e)[:200]
# Same-id recovery re-query of run 743's stuck fleet jobs (original invocation
# ids ONLY; the dispatcher dedupes by invocation id / job name). This is
# attempt 2 on the circuit breaker for these two operations.
def recover(name, path, inv):
    script = open(path).read()
    r = subprocess.run(["/usr/bin/python3", RT, "--target", "vm1", "--invocation-id", inv, "--deadline", "600", "--json", "python", "python3", "-c", script], capture_output=True, text=True, timeout=640)
    d = {"inv": inv, "rc": r.returncode, "stdout": r.stdout[-3000:], "stderr": r.stderr[-400:]}
    open(LAB + "/staging744/recovery_" + name + ".json", "w").write(json.dumps(d))
    return name, {"inv": inv, "rc": r.returncode}
for name, path, inv in [("prefix41", LAB + "/staging743/prefix41.py", "761291fb82a0b55f75e552a73d20605d"),
                        ("step19", LAB + "/staging743/step19.py", "adde436dc529e15557ffad31e45581de")]:
    try:
        n, res = recover(name, path, inv); out["recovery_" + n] = res
    except Exception as e:
        out["recovery_" + name] = {"error": str(e)[:200]}
open(LAB + "/staging744/staging744_results.json", "w").write(json.dumps(out))
print("done")
