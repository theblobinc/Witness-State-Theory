"""Launch solver5 chunk-s5c on prod4 detached (setsid), print receipt."""
import os, subprocess, sys
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
out = os.path.join(LAB, "results/chunk-s5c-prod4")
os.makedirs(out, exist_ok=True)
log = open(os.path.join(LAB, "results/chunk-s5c-prod4.log"), "ab")
env = dict(os.environ, CONFIGS="s5")
cmd = ["python3", os.path.join(LAB, "src/optimize_chunk.py"),
       os.path.join(LAB, "data"), os.path.join(LAB, "results/opt3/submission_new.csv"),
       out, os.path.join(LAB, "results/s5c.txt"), "12", "30"]
p = subprocess.Popen(["timeout", "3500"] + cmd, cwd=os.path.join(LAB, "src"),
                     stdout=log, stderr=subprocess.STDOUT, env=env,
                     start_new_session=True)
print("LAUNCHED pid", p.pid, "out", out)
