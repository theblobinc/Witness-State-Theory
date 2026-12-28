import subprocess, json, hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
RT = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/runtimes/k3s_dispatch.py"
out = {}
out["du"] = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True, timeout=120).stdout.strip()
st = open(LAB + "/STATE.md", "rb").read()
out["state_size"] = len(st); out["state_sha256"] = hashlib.sha256(st).hexdigest()
out["run745_count"] = st.count(b"Run 745"); out["run746_count"] = st.count(b"Run 746")
try:
    r = subprocess.run(["/usr/bin/python3", LAB + "/staging746/sgr746.py"], capture_output=True, text=True, timeout=300)
    out["sgr_rc"] = r.returncode; out["sgr_stdout"] = r.stdout[-3500:]; out["sgr_stderr"] = r.stderr[-300:]
except Exception as e:
    out["sgr_error"] = str(e)[:200]
# Fresh trivial fleet health probe (NEW operation, fresh id; does NOT resubmit
# the blocked-reconciliation prefix41/step19 ids). Success here is the evidence
# that the pod-query fault has cleared.
inv = hashlib.sha256(b"collatz746|fleet-health-probe-v1").hexdigest()[:32]
out["probe_inv"] = inv
script = "print('collatz746 fleet health probe ok')"
try:
    r = subprocess.run(["/usr/bin/python3", RT, "--target", "vm1", "--invocation-id", inv, "--deadline", "600", "--json", "python", "python3", "-c", script], capture_output=True, text=True, timeout=640)
    out["probe_rc"] = r.returncode; out["probe_stdout"] = r.stdout[-2500:]; out["probe_stderr"] = r.stderr[-400:]
except Exception as e:
    out["probe_error"] = str(e)[:200]
open(LAB + "/staging746/staging746_results.json", "w").write(json.dumps(out))
print("done")
