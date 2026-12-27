import csv, json, ast, time, os, hashlib, sys, collections
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
csv.field_size_limit(1 << 24)

def parse_list(s):
    try: return json.loads(s)
    except Exception: return ast.literal_eval(s)

puz = {}
with open(LAB + "/data/puzzles.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        puz[row["id"]] = (parse_list(row["starting_values"]), parse_list(row["targets"]), int(row["value_limit"]))
inc = {}
with open(LAB + "/results/submission_best.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        inc[row["id"]] = [list(x) for x in json.loads(row["program"])]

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

def verify(starting, targets, limit, prog):
    if len(prog) > 4096: return False
    regs = [None] * 48
    for i, v in enumerate(starting): regs[i] = v
    tset = set(targets); covered = set(v for v in regs if v is not None and v in tset)
    for ins in prog:
        op, a, b, d = ins
        if not (0 <= a < 48 and 0 <= b < 48 and 0 <= d < 48): return False
        va, vb = regs[a], regs[b]
        if va is None or vb is None: return False
        if op == "+": r = va + vb
        elif op == "-": r = va - vb
        elif op == "*": r = va * vb
        elif op == "/":
            if vb == 0 or va % vb: return False
            r = va // vb
        else: return False
        if r <= 0 or r > limit: return False
        regs[d] = r
        if r in tset: covered.add(r)
    return covered >= tset

def ops_for(va, vb, target, limit):
    out = []
    if va + vb == target: out.append("+")
    if va - vb == target and target > 0: out.append("-")
    if va * vb == target: out.append("*")
    if vb and va % vb == 0 and va // vb == target: out.append("/")
    return out

def apply_op(op, va, vb, limit):
    if op == "+": r = va + vb
    elif op == "-": r = va - vb
    elif op == "*": r = va * vb
    else:
        if vb == 0 or va % vb: return None
        r = va // vb
    return r if 0 < r <= limit else None

MAXV = 500  # verify attempts per puzzle per arm

def arm_cseval(starting, targets, limit, prog):
    best = [list(x) for x in prog]; tries = 0
    changed = True
    while changed and tries < MAXV:
        changed = False
        states = simulate(starting, best)
        if states is None: break
        for i, ins in enumerate(best):
            if tries >= MAXV: break
            d = ins[3]; v = states[i + 1][d]
            if v is None: continue
            pre = states[i]
            alt = None
            for r in range(48):
                if r != d and pre[r] == v: alt = r; break
            if alt is None: continue
            cand = []
            for j, x in enumerate(best):
                if j == i: continue
                y = list(x)
                if j > i:
                    # stop rewriting once d is rewritten as a destination
                    pass
                cand.append(y)
            # rewrite sources == d after i until d redefined
            out = []
            redef = False
            for j, x in enumerate(cand):
                y = list(x)
                orig_idx = j if j < i else j + 1
                if orig_idx > i and not redef:
                    if y[1] == d: y[1] = alt
                    if y[2] == d: y[2] = alt
                    if y[3] == d: redef = True
                out.append(y)
            tries += 1
            if len(out) < len(best) and verify(starting, targets, limit, out):
                best = out; changed = True; break
    return best

def arm_alg(starting, targets, limit, prog):
    best = [list(x) for x in prog]; tries = 0
    changed = True
    while changed and tries < MAXV:
        changed = False
        states = simulate(starting, best)
        if states is None: break
        L = len(best)
        done = False
        for i in range(L):
            if done or tries >= MAXV: break
            di = best[i][3]
            for j in range(i + 1, min(L, i + 8)):
                dj = best[j][3]; vj = states[j + 1][dj]
                if vj is None: continue
                pre = states[i]
                alt = None
                for r in range(48):
                    if pre[r] == vj and r != di and r != dj: alt = r; break
                if alt is None: continue
                # no instruction strictly between may read di or dj (except j reading di), and di must not be read after j
                okpair = True
                for k in range(i + 1, j):
                    if best[k][1] in (di, dj) or best[k][2] in (di, dj): okpair = False; break
                    if best[k][3] == dj: okpair = False; break
                if not okpair: continue
                cand = []
                for k, x in enumerate(best):
                    if k in (i, j): continue
                    y = list(x)
                    if k > j:
                        if y[1] == dj: y[1] = alt
                        if y[2] == dj: y[2] = alt
                    cand.append(y)
                tries += 1
                if len(cand) < len(best) and verify(starting, targets, limit, cand):
                    best = cand; changed = True; done = True; break
    return best

def arm_w42(starting, targets, limit, prog, sigfreq):
    best = [list(x) for x in prog]; tries = 0
    changed = True
    while changed and tries < MAXV:
        changed = False
        states = simulate(starting, best)
        if states is None: break
        L = len(best); found = None
        for i in range(L - 2):
            if found or tries >= MAXV: break
            pre = states[i]
            dst_last = best[i + 2][3]; target_val = states[i + 3][dst_last]
            if target_val is None: continue
            live = sum(1 for x in pre if x is not None)
            if live >= 47: continue  # v3: register pressure hard constraint pre-verify
            cand_regs = [r for r in range(48) if pre[r] is not None]
            # candidate intermediates: 1 op from pre-state, ranked by signature frequency
            inters = []
            for a in cand_regs:
                for b in cand_regs:
                    for op in "+-*/":
                        w = apply_op(op, pre[a], pre[b], limit)
                        if w is None or w == target_val: continue
                        inters.append((sigfreq.get((op,), 0), op, a, b, w))
            inters.sort(key=lambda z: -z[0])
            for _, op1, a1, b1, w in inters[:60]:
                if found or tries >= MAXV: break
                for a2 in cand_regs:
                    if found: break
                    for op2 in ops_for(w, pre[a2], target_val, limit):
                        repl = [[op1, a1, b1, 46 if dst_last != 46 else 45], [op2, 46 if dst_last != 46 else 45, a2, dst_last]]
                        cand = best[:i] + repl + best[i + 3:]
                        tries += 1
                        if verify(starting, targets, limit, cand):
                            found = cand; break
                    for op2 in ops_for(pre[a2], w, target_val, limit):
                        if found: break
                        repl = [[op1, a1, b1, 46 if dst_last != 46 else 45], [op2, a2, 46 if dst_last != 46 else 45, dst_last]]
                        cand = best[:i] + repl + best[i + 3:]
                        tries += 1
                        if verify(starting, targets, limit, cand):
                            found = cand; break
        if found: best = found; changed = True
    return best

def arm_regc(starting, targets, limit, prog):
    # liveness first-fit compaction remap
    n = len(prog)
    last_use = {}
    for idx, (op, a, b, d) in enumerate(prog):
        last_use[a] = idx; last_use[b] = idx
    # interval per register: first write (or -1 for starting) .. last use
    first = {}
    for r in range(len(starting)): first[r] = -1
    for idx, (op, a, b, d) in enumerate(prog):
        if d not in first: first[d] = idx
    regs_used = sorted(first.keys(), key=lambda r: first[r])
    mapping = {}; busy = []  # (free_at, newreg)
    nxt = 0
    for r in regs_used:
        freed = [nr for (fa, nr) in busy if fa < first[r]]
        busy = [(fa, nr) for (fa, nr) in busy if fa >= first[r]]
        if freed: nr = min(freed)
        else: nr = nxt; nxt += 1
        if nr >= 48: return [list(x) for x in prog]
        mapping[r] = nr; busy.append((last_use.get(r, first[r]), nr))
    remapped = [[op, mapping.get(a, a), mapping.get(b, b), mapping.get(d, d)] for (op, a, b, d) in prog]
    if not verify(starting, targets, limit, remapped):
        remapped = [list(x) for x in prog]
    # then 2->1 window pass on remapped
    best = remapped; tries = 0; changed = True
    while changed and tries < MAXV:
        changed = False
        states = simulate(starting, best)
        if states is None: break
        L = len(best); found = None
        for i in range(L - 1):
            if found or tries >= MAXV: break
            pre = states[i]; dst_last = best[i + 1][3]; tv = states[i + 2][dst_last]
            if tv is None: continue
            cand_regs = [r for r in range(48) if pre[r] is not None]
            for a in cand_regs:
                if found: break
                for b in cand_regs:
                    for op in ops_for(pre[a], pre[b], tv, limit):
                        cand = best[:i] + [[op, a, b, dst_last]] + best[i + 2:]
                        tries += 1
                        if verify(starting, targets, limit, cand):
                            found = cand; break
                    if found: break
        if found: best = found; changed = True
    return best if len(best) < len(prog) else [list(x) for x in prog]

# subgraph signature frequencies (witness-feature ranking source)
sigfreq = collections.Counter()
for pid, prog in inc.items():
    for ins in prog: sigfreq[(ins[0],)] += 1

ids = sorted(inc); subset = [ids[i] for i in range(0, 1000, 50)]
ARMS = [("cseval", arm_cseval), ("alg", arm_alg), ("w42", None), ("regc", arm_regc)]
t0 = time.time(); per = {}; best_rows = {}
arm_stats = {}
for pid in subset:
    if time.time() - t0 > 2400: per[pid] = {"skipped": "budget"}; continue
    starting, targets, limit = puz[pid]; prog = inc[pid]
    entry = {"inc": len(prog)}; cur = [list(x) for x in prog]
    for name, fn in ARMS:
        ta = time.time()
        try:
            cand = arm_w42(starting, targets, limit, cur, sigfreq) if name == "w42" else fn(starting, targets, limit, cur)
        except Exception as e:
            entry[name] = {"error": repr(e)[:100]}; continue
        saved = len(cur) - len(cand) if len(cand) < len(cur) and verify(starting, targets, limit, cand) else 0
        if saved: cur = cand
        entry[name] = {"saved": saved, "s": round(time.time() - ta, 1)}
        st = arm_stats.setdefault(name, {"saved": 0, "improved": 0}); st["saved"] += saved; st["improved"] += 1 if saved else 0
    entry["final"] = len(cur)
    if len(cur) < len(prog): best_rows[pid] = cur
    per[pid] = entry
    print("PUZ", pid, entry, flush=True)
tot_inc = sum(per[p]["inc"] for p in per if "inc" in per)
tot_final = sum(per[p].get("final", per[p]["inc"]) for p in per if "inc" in per)
out = {"subset": subset, "subset_incumbent": tot_inc, "subset_final": tot_final,
       "saved_on_subset": tot_inc - tot_final, "improved_puzzles": len(best_rows),
       "arm_stats": arm_stats, "wall_s": round(time.time() - t0, 1), "per_puzzle": per}
with open(LAB + "/results/run763_arms.json", "w") as fh: json.dump(out, fh)
if best_rows:
    with open(LAB + "/results/run763_arms_rows.json", "w") as fh: json.dump(best_rows, fh)
    target = LAB + "/workers/import-run612.csv"; n = 612
    while os.path.exists(target): n += 1; target = LAB + f"/workers/import-run{n}.csv"
    with open(target, "w", newline="") as f:
        w = csv.writer(f); w.writerow(["id", "program"])
        for pid in sorted(best_rows): w.writerow([pid, json.dumps(best_rows[pid], separators=(",", ":"))])
    out["import_file"] = f"workers/import-run{n}.csv"
    out["import_rows"] = len(best_rows)
    out["import_sha256"] = hashlib.sha256(open(target, "rb").read()).hexdigest()
    with open(LAB + "/results/run763_arms.json", "w") as fh: json.dump(out, fh)
print("ARMS763", json.dumps({k: out[k] for k in ("subset_incumbent", "subset_final", "saved_on_subset", "improved_puzzles", "arm_stats", "wall_s")}), flush=True)
print("DONE763_ARMS", flush=True)
