import csv, json, collections, os
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
csv.field_size_limit(1 << 24)
inc = {}
with open(LAB + "/results/submission_best.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        inc[row["id"]] = [list(x) for x in json.loads(row["program"])]
puz = {}
with open(LAB + "/data/puzzles.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        puz[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]), int(row["value_limit"]))

def simulate(starting, prog):
    regs = [None] * 48
    for i, v in enumerate(starting): regs[i] = v
    states = [list(regs)]
    for ins in prog:
        op, a, b, d = ins
        va, vb = regs[a], regs[b]
        if va is None or vb is None: return None
        if op == "+": r = va + vb
        elif op == "-": r = va - vb
        elif op == "*": r = va * vb
        else:
            if vb == 0 or va % vb: return None
            r = va // vb
        regs = list(regs); regs[d] = r; states.append(list(regs))
    return states

lib = collections.Counter(); examples = {}; total = 0; covered_targets = collections.Counter()
for pid, prog in inc.items():
    starting, targets, limit = puz[pid]
    states = simulate(starting, prog)
    if states is None: continue
    tset = set(targets)
    for i in range(max(0, len(prog) - 2)):
        window = prog[i:i + 3]
        sig = tuple(x[0] for x in window)
        outvals = tuple(states[i + 3][window[k][3]] for k in range(3))
        key = (sig, outvals)
        lib[key] += 1; total += 1
        if key not in examples: examples[key] = (pid, i)
        for v in outvals:
            if v in tset: covered_targets[sig] += 1
out = {"programs": len(inc), "windows3": total, "distinct_valuemap_signatures": len(lib),
       "top": [{"sig": list(k[0]), "outs": list(k[1]), "count": v, "example": examples[k]} for k, v in lib.most_common(30)]}
with open(LAB + "/results/run763_subgraph_valuemap.json", "w") as fh: json.dump(out, fh)
with open(LAB + "/results/run763_subgraph_summary.txt", "w") as fh:
    fh.write(f"valuemap library: programs={len(inc)} windows3={total} distinct={len(lib)}\n")
    for k, v in lib.most_common(10): fh.write(f"{v} {','.join(k[0])} -> {k[1]} ex={examples[k]}\n")
print("INDEX763", json.dumps({"programs": len(inc), "windows3": total, "distinct": len(lib)}), flush=True)
print("DONE763_INDEX", flush=True)
