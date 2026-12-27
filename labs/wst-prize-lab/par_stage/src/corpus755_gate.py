"""Run 755: corpus-mined family arms (openai/math, Hugh Dec 24 consumption
queue) gated on the fixed 20-puzzle subset vs the current prod4 incumbent.
Provenance per arm = openai/math family (theory only, Apache-2.0); every
candidate is checked with the lab exact verifier; strictly-shorter only.
Arms (each a distinct propose/score hook over par_common.greedy_construct):
 fam025 Egyptian/unit fractions: exact-divisor steps are the unit blocks;
   propose quotients t//v and residuals t-v for pool v dividing/near t.
 fam021 Jacobsthal coprime hubs: bonus for values coprime to many targets
   (residue-class covering hubs); propose hub+-small offsets.
 fam164 Hindman sums+products: closure bias - bonus for values that pair
   with a pool value by + or * to hit an uncovered target.
 fam159 dense-set AP patterns: bonus for values in arithmetic progressions
   containing >=3 uncovered targets; propose t+-d for common differences d.
 fam182 difference sets: propose pairwise target differences as
   intermediates; bonus for values equal to / dividing a target difference.
Writes results/run755_corpus_gate.json (+ improved programs) and, if any
arm improved any puzzle, ONE diff-only import workers/import-run612.csv
(or 613 if 612 exists)."""
import json, csv, hashlib, os, sys, math, time, signal
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
sys.path.insert(0, LAB + "/par_stage/src")
sys.path.insert(0, LAB + "/src")
from verifier import verify_program, Invalid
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
pj = LAB + "/par_stage/work/puzzles.json"
if os.path.exists(pj):
    raw = json.load(open(pj))
    if isinstance(raw, dict):
        for k, v in raw.items():
            if isinstance(v, dict) and "targets" in v:
                puzzles[k] = v
if not puzzles:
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

# fixed subset: Solver-9 20 from run748 receipt, else every-50th
pids = None
try:
    d = json.load(open(LAB + "/results/run748_s9bound.json"))
    rows = d.get("per_puzzle") or d.get("rows") or []
    cand = [r.get("pid") or r.get("id") for r in rows]
    cand = [c for c in cand if c in inc]
    if len(cand) >= 20:
        pids = cand[:20]
except Exception as e:
    print("SUBSET_FALLBACK", repr(e)[:100], flush=True)
if not pids:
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

def small_primes(n=50):
    out = []
    x = 2
    while len(out) < n:
        if all(x % p for p in out if p * p <= x):
            out.append(x)
        x += 1
    return out
PRIMES = small_primes()

def arm_fam025(s, t, lim, incp, cap, ctx):
    def propose(pool, unc, node_of, plan):
        out = []
        for v in pool:
            for tt in unc:
                if v and tt % v == 0 and tt // v != tt:
                    out.append(('/', tt, v, tt // v))
                if tt > v:
                    out.append(('-', tt, v, tt - v))
        return out
    def bonus(r, unc):
        b = 0.0
        for tt in unc:
            if r and tt % r == 0:
                b -= 0.25
        return b
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

def arm_fam021(s, t, lim, incp, cap, ctx):
    def coprime_frac(v):
        if v <= 1:
            return 0.0
        return sum(1 for tt in t if math.gcd(v, tt) == 1) / max(1, len(t))
    def bonus(r, unc):
        return -0.6 * coprime_frac(r)
    def propose(pool, unc, node_of, plan):
        out = []
        hubs = sorted(pool, key=lambda v: -coprime_frac(v))[:6]
        for h in hubs:
            for k in (1, 2, 3):
                if h + k <= lim:
                    out.append(('+', h, k, h + k) if k in node_of else ('+', h, h, 2 * h))
                if h > k:
                    out.append(('-', h, k, h - k) if k in node_of else ('-', h, h, 0))
        return [o for o in out if o[3] > 0]
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

def arm_fam164(s, t, lim, incp, cap, ctx):
    def bonus(r, unc):
        pool = ctx.get("pool_snapshot") or []
        hits = 0
        for tt in unc:
            for v in pool:
                if r + v == tt or r * v == tt:
                    hits += 1
                    break
        return -0.35 * hits
    def propose(pool, unc, node_of, plan):
        ctx["pool_snapshot"] = list(pool)
        out = []
        win = sorted(pool)[:24]
        for va in win:
            for vb in win:
                for op, r in apply_ops(va, vb, lim):
                    if op in ('+', '*'):
                        out.append((op, va, vb, r))
        return out
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

def arm_fam159(s, t, lim, incp, cap, ctx):
    diffs = {}
    st = sorted(set(t))
    for i, a in enumerate(st):
        for b in st[i + 1:]:
            diffs[b - a] = diffs.get(b - a, 0) + 1
    common = [d for d, c in sorted(diffs.items(), key=lambda kv: -kv[1])[:5]]
    def bonus(r, unc):
        b = 0.0
        for d in common:
            cnt = sum(1 for tt in unc if (tt - r) % d == 0) if d else 0
            if cnt >= 3:
                b -= 0.2 * cnt
        return b
    def propose(pool, unc, node_of, plan):
        out = []
        for tt in unc:
            for d in common:
                if d in node_of:
                    if tt + d <= lim:
                        out.append(('+', tt, d, tt + d))
                    if tt > d:
                        out.append(('-', tt, d, tt - d))
        return out
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

def arm_fam182(s, t, lim, incp, cap, ctx):
    diffset = set()
    st = sorted(set(t))
    for i, a in enumerate(st):
        for b in st[i + 1:]:
            diffset.add(b - a)
    def bonus(r, unc):
        b = 0.0
        if r in diffset:
            b -= 0.5
        for d in diffset:
            if r and d % r == 0:
                b -= 0.1
                break
        return b
    def propose(pool, unc, node_of, plan):
        out = []
        for d in sorted(diffset):
            if d in node_of:
                for tt in unc:
                    if tt + d <= lim:
                        out.append(('+', tt, d, tt + d))
                    if tt > d:
                        out.append(('-', tt, d, tt - d))
        return out
    return greedy_construct(s, t, lim, propose=propose, score_bonus=bonus)

ARMS = {"fam025": arm_fam025, "fam021": arm_fam021, "fam164": arm_fam164,
        "fam159": arm_fam159, "fam182": arm_fam182}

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

out = {"run": 755, "subset": pids, "arms": results,
       "improved_puzzles": {k: len(v) for k, v in improved_progs.items()},
       "wall_s": round(time.time() - t_all, 1)}
os.makedirs(LAB + "/results", exist_ok=True)
with open(LAB + "/results/run755_corpus_gate.json", "w") as f:
    json.dump({**out, "programs": improved_progs}, f)

imp_rec = {"file": None, "rows": 0, "sha256": None}
if improved_progs:
    name = "import-run612.csv"
    if os.path.exists(LAB + "/workers/" + name):
        name = "import-run613.csv"
    path = LAB + "/workers/" + name
    assert not os.path.exists(path)
    buf = []
    for pid in sorted(improved_progs):
        buf.append({"id": pid, "program": json.dumps(improved_progs[pid])})
    with open(path, "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=["id", "program"])
        w.writeheader(); w.writerows(buf)
    data = open(path, "rb").read()
    imp_rec = {"file": "workers/" + name, "rows": len(buf),
               "sha256": hashlib.sha256(data).hexdigest(),
               "saved_vs_subset_incumbent": sum(len(inc[k]) - len(v) for k, v in improved_progs.items())}
out["import"] = imp_rec
with open(LAB + "/results/run755_corpus_gate.json", "w") as f:
    json.dump({**out, "programs": improved_progs}, f)
print("IMPORT", json.dumps(imp_rec), flush=True)
print("GATE755_DONE", json.dumps({a: (r["basis_total"], r["result_total"], r["improved"]) for a, r in results.items()}), flush=True)
