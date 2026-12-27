"""Prod4-side: launch a persistent, checkpointed solver5 worker over the
next 200 longest incumbent puzzles, ranks 200-400 (shard pw2), detached, against the synced
authoritative incumbent. optimize_chunk.py checkpoints atomically
(done.txt resume + per-improvement writes), so the worker is restartable.
Prints a one-line receipt."""
import json, os, subprocess
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
inc = json.load(open(os.path.join(LAB, "results", "incumbent.json")))
hardest = sorted(inc["per_puzzle"], key=lambda k: -inc["per_puzzle"][k])[200:400]
shard = os.path.join(LAB, "results", "pw2.txt")
open(shard, "w").write("\n".join(hardest) + "\n")
out = os.path.join(LAB, "results", "chunk-pw2")
os.makedirs(out, exist_ok=True)
log = open(os.path.join(LAB, "results", "chunk-pw2.log"), "ab")
env = dict(os.environ, CONFIGS="s5", SEED_OFF="800000")
cmd = ["python3", os.path.join(LAB, "src", "optimize_chunk.py"),
       os.path.join(LAB, "data"), os.path.join(LAB, "results", "submission_best.csv"),
       out, shard, "12", "30"]
p = subprocess.Popen(["timeout", "3500"] + cmd, cwd=os.path.join(LAB, "src"),
                     stdout=log, stderr=subprocess.STDOUT, env=env,
                     start_new_session=True)
print("PW2_LAUNCHED pid", p.pid, "puzzles", len(hardest))
