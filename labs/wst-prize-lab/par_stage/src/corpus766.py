"""Run 766 corpus-scan second wave gates (Hugh arm 9). Provenance: run 764
par_followup.py scan of openai/math (793 families; theory only, Apache-2.0):
prize hits diophantine 11 / factorization 10 / multiplicative 6 / AP 5.
Four NEW hooks over par_common.greedy_construct, distinct from run 755's
KILLed five (025/021/164/159/182 biases):
 dio766: bonus for intermediates equal to a target difference or a perfect
   square/cube (Diophantine structure intermediates).
 fact766: bonus for values sharing a prime factor with >=3 uncovered targets.
 mult766: bonus for values whose gcd with an uncovered target is >1 and
   which divide some target exactly (multiplicative chain).
 ap766: bonus for values completing an arithmetic progression with two
   values already in the pool.
Fixed every-50th 20-subset, 25 s/puzzle/arm, exact verifier, strictly
shorter only. Writes results/run766_corpus_gate.json + diff-only import."""
import json, csv, hashlib, os, sys, time, signal, math
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/par_stage/src"); sys.path.insert(0, LAB + "/src")
from verifier import verify_program
from par_common import greedy_construct, apply_ops

def load_csv(path):
    d = {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f): d[row["id"]] = json.loads(row["program"])
    return d
inc = load_csv(LAB + "/results/submission_best.csv")
print("INCUMBENT", len(inc), sum(len(p) for p in inc.values()), flush=True)
puzzles = {}
import glob
for cand in glob.glob(LAB + "/**/puzzles.csv", recursive=True):
    with open(cand, newline="") as f:
        for row in csv.DictReader(f):
            puzzles[row["id"]] = {"starting_values": json.loads(row["starting_values"]), "targets": json.loads(row["targets"]), "value_limit": int(row["value_limit"])}
    if puzzles: break
pids = sorted(inc)[::50][:20]
print("SUBSET", pids, flush=True)

def ok(s, t, lim, prog):
    if prog is None: return False
    try:
        r = verify_program(s, t, lim, prog); return bool(r["valid"]) and r["steps"] == len(prog)
    except Exception: return False

def is_square(n):
    if n < 0: return False
    r = int(math.isqrt(n)); return r * r == n
def is_cube(n):
    if n <= 0: return False
    r = round(n ** (1/3))
    return any((r + d) ** 3 == n for d in (-1, 0, 1))

def mk_arm(kind, s, t, lim):
    tset = set(t)
    diffs = set()
    for a in tset:
        for b in tset:
            if a > b: diffs.add(a - b)
    def primes(n):
        out = set(); d = 2
        while d * d <= n and d < 10000:
            if n % d == 0: out.add(d)
                # fallthrough
            while n % d == 0: n //= d
            d += 1 if d == 2 else 2
        if n > 1: out.add(n)
        return out
    pf = {tt: primes(tt) for tt in tset}
    def bonus(r, unc):
        if kind == "dio766":
            return -0.5 if (r in diffs or is_square(r) or is_cube(r)) else 0.0
        if kind == "fact766":
            if r < 2: return 0.0
            rp = primes(r)
            c = sum(1 for tt in unc if pf.get(tt, set()) & rp)
            return -0.15 * c if c >= 3 else 0.0
        if kind == "mult766":
            if r < 2: return 0.0
            c = sum(1 for tt in unc if tt % r == 0)
            g = sum(1 for tt in unc if math.gcd(r, tt) > 1)
            return -0.3 if c >= 1 else (-0.1 if g >= 3 else 0.0)
        if kind == "ap766":
            return 0.0
        return 0.0
    def propose(pool, unc, node_of, plan):
        out = []
        if kind == "ap766":
            pl = list(pool)
            for i, a in enumerate(pl):
                for b in pl[i:]:
                    for v in (2 * b - a, 2 * a - b, (a + b) // 2 if (a + b) % 2 == 0 else None):
                        if v and v > 0 and v not in node_of:
                            for x in pl:
                                for y in pl:
                                    for op, r in apply_ops(x, y, lim):
                                        if r == v: out.append((op, x, y, v))
        return out
    return bonus, propose

ARMS = ["dio766", "fact766", "mult766", "ap766"]
def _alarm(sig, frm): raise TimeoutError("cap")
results = {}; improved_progs = {}; t_all = time.time()
for arm in ARMS:
    tot_b = tot_r = imp = 0; per = {}
    for pid in pids:
        pz = puzzles[pid]; s = pz["starting_values"]; tg = pz["targets"]; lim = pz["value_limit"]
        base = len(inc[pid]); res = base; prog = None
        bonus, propose = mk_arm(arm, s, tg, lim)
        old = signal.signal(signal.SIGALRM, _alarm); signal.setitimer(signal.ITIMER_REAL, 25); t0 = time.time()
        try: prog = greedy_construct(s, tg, lim, propose=propose, score_bonus=bonus)
        except Exception: prog = None
        finally: signal.setitimer(signal.ITIMER_REAL, 0); signal.signal(signal.SIGALRM, old)
        if prog is not None and len(prog) < base and ok(s, tg, lim, prog):
            res = len(prog); imp += 1
            if pid not in improved_progs or len(prog) < len(improved_progs[pid]): improved_progs[pid] = prog
        per[pid] = {"basis_len": base, "result_len": res, "seconds": round(time.time() - t0, 2)}
        tot_b += base; tot_r += res
    results[arm] = {"basis_total": tot_b, "result_total": tot_r, "improved": imp, "verdict": "PROMOTE" if imp else "KILL", "per_puzzle": per}
    print("ARM_DONE", arm, tot_b, tot_r, imp, flush=True)
out = {"run": 766, "subset": pids, "arms": results, "improved_puzzles": {k: len(v) for k, v in improved_progs.items()}, "wall_s": round(time.time() - t_all, 1)}
imp_rec = {"file": None, "rows": 0, "sha256": None}
if improved_progs:
    n = 614
    while os.path.exists(LAB + f"/workers/import-run{n}.csv"): n += 1
    name = f"import-run{n}.csv"; path = LAB + "/workers/" + name
    with open(path, "w", newline="") as f:
        w = csv.writer(f); w.writerow(["id", "program"])
        for pid in sorted(improved_progs): w.writerow([pid, json.dumps(improved_progs[pid], separators=(",", ":"))])
    imp_rec = {"file": "workers/" + name, "rows": len(improved_progs), "sha256": hashlib.sha256(open(path, "rb").read()).hexdigest()}
out["import"] = imp_rec
with open(LAB + "/results/run766_corpus_gate.json", "w") as f: json.dump({**out, "programs": improved_progs}, f)
print("CORPUS766_DONE", json.dumps({"arms": {k: (v["basis_total"], v["result_total"], v["improved"]) for k, v in results.items()}, "import": imp_rec}), flush=True)
