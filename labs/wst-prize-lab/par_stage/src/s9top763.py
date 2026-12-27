import csv, json
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
csv.field_size_limit(1 << 24)
inc = {}
with open(LAB + "/results/submission_best.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        inc[row["id"]] = json.loads(row["program"])
puz = {}
with open(LAB + "/data/puzzles.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        puz[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]))
top = sorted(inc, key=lambda p: -len(inc[p]))[:10]
rows = []
for pid in top:
    starting, targets = puz[pid]
    sset = set(starting)
    missing = [t for t in targets if t not in sset]
    # admissible L1: each missing target needs >=1 producing instruction; one instruction yields one value
    L1 = len(missing)
    # L2: targets not reachable in 1 op from starting values need >=2 (their producing instruction's operands must include a non-starting value or the target is 1-step)
    one = set()
    for a in starting:
        for b in starting:
            one.add(a + b); one.add(a * b)
            if a - b > 0: one.add(a - b)
            if b and a % b == 0: one.add(a // b)
    L2 = L1 + sum(1 for t in missing if t not in one)
    rows.append({"pid": pid, "incumbent": len(inc[pid]), "targets": len(targets), "missing": L1,
                 "L1": L1, "L2": L2, "ratio_L2": round(L2 / len(inc[pid]), 4),
                 "prune_fire_whole_set": bool(L2 >= len(inc[pid]))})
out = {"top10": rows, "mean_ratio_L2": round(sum(r["ratio_L2"] for r in rows) / len(rows), 4),
       "prune_fires": sum(1 for r in rows if r["prune_fire_whole_set"])}
with open(LAB + "/results/run763_s9top.json", "w") as fh: json.dump(out, fh, indent=1)
print("S9TOP763", json.dumps(out), flush=True)
print("DONE763_S9", flush=True)
