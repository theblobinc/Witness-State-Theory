"""Run 765: Gen20-v2 + Gen21-v2 gates (design differences recorded run 764
in solver-lineage.md BEFORE gating; no silent retry).
 Gen20-v2: zero-residual exact-divisibility cluster hubs ONLY - a hub h is
   proposed only where every cluster member target is exactly divisible
   by h (residual 0); propose hub construction + quotients t//h.
 Gen21-v2: joint signed mixed-radix with radix B restricted to bases
   dividing >=3 targets of the puzzle (divisor-anchored bases only);
   propose B, B^2, digit multiples d*B^j and signed offsets.
Fixed every-50th 20-subset (same as runs 763/764), 40 s/puzzle/arm hard
cap, lab exact verifier, strictly-shorter only. Writes
results/run765_genv2_gate.json and, if any arm improved any puzzle, ONE
diff-only import (auto-numbered from import-run614.csv)."""
import json, csv, hashlib, os, sys, time, signal
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/par_stage/src")
sys.path.insert(0, LAB + "/src")
from verifier import verify_program
from par_common import greedy_construct, apply_ops

def load_csv(path):
    d = {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            d[row["id"]] = json.loads(row["program"])
    return d

inc = load_csv(LAB + "/results/submission_best.csv")
print("INCUMBENT", len(inc), "total", sum(len(p) for p in inc.values()), flush=True)

puzzles = {}
import glob
for cand in glob.glob(LAB + "/**/puzzles.csv", recursive=True):
    with open(cand, newline="") as f:
        for row in csv.DictReader(f):
            puzzles[row["id"]] = {"starting_values": json.loads(row["starting_values"]),
                                   "targets": json.loads(row["targets"]),
                                   "value_limit": int(row["value_limit"])}
    if puzzles:
        break
print("PUZZLES", len(puzzles), flush=True)
pids = sorted(inc)[::50][:20]
print("SUBSET", pids, flush=True)

def ok(s, t, lim, prog):
    if prog is None:
        return False
    try:
        r = verify_program(s, t, lim, prog)
        return bool(r["valid"]) and r["steps"] == len(prog)
    except Exception:
        return False

def cluster_hubs(targets):
    """values h>=2 dividing >=3 targets exactly (zero residual)."""
    from collections import Counter
    cnt = Counter()
    tset = sorted(set(targets))
    cand = set()
    for t in tset:
        d = 2
        while d * d <= t:
            if t % d == 0:
                cand.add(d); cand.add(t // d)
            d += 1 if d == 2 else 2
        cand.add(t)
    for h in cand:
        if h >= 2:
            c = sum(1 for t in tset if t % h == 0)
            if c >= 3:
                cnt[h] = c
    return cnt

def arm_gen20v2(s, t, lim, incp, cap, ctx):
    hubs = cluster_hubs(t)
    if not hubs:
        return None
    hubset = set(hubs)
    quotients = set()
    for tt in set(t):
        for h in hubset:
            if tt % h == 0:
                quotients.add(tt // h)
    def bonus(r, unc):
        b = 0.0
        if r in hubset:
            b -= 0.15 * hubs[r]
        if r in quotients:
            b -= 0.4
        return b
    def propose(pool, unc, node_of, plan):
        out = []
        poolset = [v for v in pool]
        for h in hubset:
            if h in node_of:
                for tt in unc:
                    if tt % h == 0 and (tt // h) in node_of:
                        out.append(("*", h, tt // h, tt))
        # propose one-op constructions of missing hubs / quotients
        want = [v for v in (hubset | quotients) if v not in node_of]
        for v in want[:40]:
            done = False
            for a in poolset:
                for b in poolset:
                    for op, r in apply_ops(a, b, lim):
                        if r == v:
                            out.append((op, a, b, v)); done = True; break
                    if done: break
                if done: break
        return out
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

def arm_gen21v2(s, t, lim, incp, cap, ctx):
    bases = cluster_hubs(t)  # same divisor-anchor rule: B divides >=3 targets
    if not bases:
        return None
    B = max(bases, key=lambda h: (bases[h], -h))
    powers = []
    p = B
    while p <= lim and len(powers) < 4:
        powers.append(p)
        if p > lim // B: break
        p *= B
    digit_vals = set()
    for pw in powers:
        for d in range(1, 10):
            if pw * d <= lim: digit_vals.add(pw * d)
    def bonus(r, unc):
        b = 0.0
        if r == B: b -= 0.6
        if r in powers: b -= 0.4
        if r in digit_vals: b -= 0.25
        return b
    def propose(pool, unc, node_of, plan):
        out = []
        poolset = list(pool)
        want = [v for v in (digit_vals | {B}) if v not in node_of]
        for v in want[:40]:
            done = False
            for a in poolset:
                for b in poolset:
                    for op, r in apply_ops(a, b, lim):
                        if r == v:
                            out.append((op, a, b, v)); done = True; break
                    if done: break
                if done: break
        # signed completion: target = digit_val +- pool value
        for tt in unc:
            for dv in digit_vals:
                if dv in node_of:
                    if tt > dv and (tt - dv) in node_of:
                        out.append(("+", dv, tt - dv, tt))
                    if dv > tt and (dv - tt) in node_of:
                        out.append(("-", dv, dv - tt, tt))
        return out
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

ARMS = {"gen20v2": arm_gen20v2, "gen21v2": arm_gen21v2}

def _alarm(sig, frm):
    raise TimeoutError("per-puzzle hard cap")

results = {}
improved_progs = {}
t_all = time.time()
for arm, fn in ARMS.items():
    tot_b = tot_r = imp = 0
    per = {}
    for pid in pids:
        pz = puzzles[pid]
        s = pz["starting_values"]; tg = pz["targets"]; lim = int(pz["value_limit"])
        base = len(inc[pid]); res = base; status = "ok"; prog = None
        old = signal.signal(signal.SIGALRM, _alarm)
        signal.setitimer(signal.ITIMER_REAL, 40)
        t0 = time.time()
        try:
            prog = fn(s, tg, lim, inc[pid], 30, {})
        except Exception as e:
            status = "arm_error:" + repr(e)[:80]
        finally:
            signal.setitimer(signal.ITIMER_REAL, 0)
            signal.signal(signal.SIGALRM, old)
        if prog is not None and len(prog) < base and ok(s, tg, lim, prog):
            res = len(prog); imp += 1
            if pid not in improved_progs or len(prog) < len(improved_progs[pid]):
                improved_progs[pid] = prog
        per[pid] = {"basis_len": base, "result_len": res, "status": status,
                    "seconds": round(time.time() - t0, 2)}
        tot_b += base; tot_r += res
    verdict = "PROMOTE" if imp else "KILL"
    results[arm] = {"basis_total": tot_b, "result_total": tot_r, "improved": imp,
                    "verdict": verdict, "per_puzzle": per}
    print("ARM_DONE", arm, tot_b, tot_r, imp, verdict, flush=True)

out = {"run": 765, "subset": pids, "arms": results,
       "improved_puzzles": {k: len(v) for k, v in improved_progs.items()},
       "wall_s": round(time.time() - t_all, 1)}
os.makedirs(LAB + "/results", exist_ok=True)
with open(LAB + "/results/run765_genv2_gate.json", "w") as f:
    json.dump({**out, "programs": improved_progs}, f)

imp_rec = {"file": None, "rows": 0, "sha256": None}
if improved_progs:
    n = 614
    while os.path.exists(LAB + f"/workers/import-run{n}.csv"):
        n += 1
    name = f"import-run{n}.csv"
    path = LAB + "/workers/" + name
    with open(path, "w", newline="") as f:
        w = csv.writer(f); w.writerow(["id", "program"])
        for pid in sorted(improved_progs):
            w.writerow([pid, json.dumps(improved_progs[pid], separators=(",", ":"))])
    imp_rec = {"file": "workers/" + name, "rows": len(improved_progs),
               "sha256": hashlib.sha256(open(path, "rb").read()).hexdigest()}
    out["import"] = imp_rec
    with open(LAB + "/results/run765_genv2_gate.json", "w") as f:
        json.dump({**out, "programs": improved_progs}, f)
print("GENV2_DONE", json.dumps({"arms": {k: (v["basis_total"], v["result_total"], v["improved"], v["verdict"]) for k, v in results.items()}, "import": imp_rec}), flush=True)
