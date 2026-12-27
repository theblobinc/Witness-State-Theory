"""Run748 Solver 9 bound instrumentation: measure L(T,S) tightness and
whole-set prune behaviour on the fixed gate subset. No programs promoted;
measurement only (the run-746 caveat branch)."""
import json, sys, time
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from solver9 import Builder, lower_bound_target

wd = Path(sys.argv[1]) if len(sys.argv) > 1 else HERE.parent / "work"
puz = json.loads((wd / "puzzles.json").read_text())
basis = json.loads((wd / "basis.json").read_text())
PIDS = "scored_0034,scored_0141,scored_0194,scored_0213,scored_0253,scored_0314,scored_0402,scored_0408,scored_0409,scored_0585,scored_0599,scored_0602,scored_0610,scored_0681,scored_0687,scored_0699,scored_0704,scored_0720,scored_0725,scored_0858".split(",")
out = {"puzzles": {}, "agg": {}}
t0 = time.time()
for pid in PIDS:
    s, t, lim = puz[pid]
    inc = len(basis[pid])
    bd = Builder(s, t, lim, time.time() + 60)
    rem = [x for x in t if x not in bd.S]
    Ls, plans = [], 0
    for x in rem:
        try:
            L, plan = lower_bound_target(bd, x)
        except Exception:
            L, plan = -1, None
        Ls.append(L)
        if plan is not None and plan[1]:
            plans += 1
    lsum = sum(x for x in Ls if x >= 0)
    out["puzzles"][pid] = {"incumbent": inc, "remaining": len(rem),
                           "L_sum": lsum, "L_mean": round(lsum / max(1, len(rem)), 3),
                           "exact_le3_plans": plans,
                           "whole_set_prune_at_start": bool(len(rem) >= inc),
                           "bound_ratio_Lsum_over_incumbent": round(lsum / inc, 4)}
agg = out["agg"]
agg["n"] = len(PIDS)
agg["mean_bound_ratio"] = round(sum(v["bound_ratio_Lsum_over_incumbent"] for v in out["puzzles"].values()) / len(PIDS), 4)
agg["prune_fires_at_start"] = sum(v["whole_set_prune_at_start"] for v in out["puzzles"].values())
agg["wall_s"] = round(time.time() - t0, 2)
print(json.dumps(out))
Path(sys.argv[2]).write_text(json.dumps(out, indent=1))
print("S9BOUND_DONE ratio", agg["mean_bound_ratio"], "prunes", agg["prune_fires_at_start"])
