"""Gen58 pass 2: prep gen58_full2/ from results/candidate_gen58.csv (232,892,
verified run 727) and launch 4 detached shards on prod4."""
import csv, json, os, subprocess, sys
sys.path.insert(0, "gen58_stage/src")
from verifier import verify_program, Invalid
puz = {}
with open("data/puzzles.csv") as f:
    for row in csv.DictReader(f):
        puz[row["id"]] = [json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"])]
basis = {}; total = 0
with open("results/candidate_gen58.csv") as f:
    for row in csv.DictReader(f):
        prog = json.loads(row["program"]); basis[row["id"]] = prog; total += len(prog)
assert set(puz) == set(basis) and total == 232892, (len(puz), len(basis), total)
bad = 0
for pid, prog in basis.items():
    s, t, lim = puz[pid]
    try:
        r = verify_program(s, t, lim, prog)
        if not r["valid"] or r["steps"] != len(prog): bad += 1
    except Invalid: bad += 1
assert bad == 0, bad
os.makedirs("gen58_full2", exist_ok=True)
json.dump(puz, open("gen58_full2/puzzles.json", "w"))
json.dump(basis, open("gen58_full2/basis.json", "w"))
pids = sorted(basis)
launched = []
for k in range(4):
    shard = pids[k*250:(k+1)*250]
    cmd = ("setsid nohup python3 gen58_stage/src/gen58_gate_driver.py --arm gen58 "
           f"--puzzles {','.join(shard)} --workdir gen58_full2 "
           f"--out results/gen58p2_s{k}.json --cap 150 "
           f"> results/gen58p2_s{k}.log 2>&1 < /dev/null &")
    subprocess.run(["bash", "-c", cmd], check=True)
    launched.append({"shard": k, "n": len(shard), "first": shard[0], "last": shard[-1]})
rec = {"basis_total": total, "verify_bad": bad, "launched": launched}
json.dump(rec, open("results/run728_p2_launch_receipt.json", "w"), indent=1)
print("P2_LAUNCH", rec)
