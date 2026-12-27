import json, sys, time
from pathlib import Path
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE))
from solver9 import Builder, lower_bound_target, solve9
wd=HERE.parent/"work"
puz=json.loads((wd/"puzzles.json").read_text())
basis=json.loads((wd/"basis.json").read_text())
PIDS="scored_0034,scored_0141,scored_0194,scored_0213,scored_0253".split(",")
rows=[]; t0=time.time()
for pid in PIDS:
    s,t,lim=puz[pid]
    bd=Builder(s,t,lim,time.time()+30)
    rem=[x for x in t if x not in bd.S]
    # rank by bound, take first 6 as 3 disjoint pairs
    scored=[]
    for x in rem:
        try: L,plan=lower_bound_target(bd,x)
        except Exception: L,plan=-1,None
        scored.append((L,x))
    scored.sort()
    picks=[x for _,x in scored[:6]]
    for i in range(0,len(picks)-1,2):
        a,b=picks[i],picks[i+1]
        La,_=lower_bound_target(bd,a); Lb,_=lower_bound_target(bd,b)
        dl=time.time()+25
        hist=solve9(s,[a,b],lim,dl)
        pair_cost=len(hist) if hist is not None else None
        rows.append({"puzzle":pid,"pair":[a,b],"L_a":La,"L_b":Lb,"L_sum":La+Lb,
                     "pair_solve_cost":pair_cost,
                     "sharing_gain":(La+Lb-pair_cost) if pair_cost is not None else None})
    if time.time()-t0>240: break
agg={"pairs_tried":len(rows),"pairs_solved":sum(1 for r in rows if r["pair_solve_cost"] is not None),
     "mean_L_sum":round(sum(r["L_sum"] for r in rows)/max(1,len(rows)),3),
     "mean_pair_cost":round(sum(r["pair_solve_cost"] for r in rows if r["pair_solve_cost"] is not None)/max(1,sum(1 for r in rows if r["pair_solve_cost"] is not None)),3),
     "wall_s":round(time.time()-t0,1)}
out={"agg":agg,"rows":rows,"note":"Solver9 pair-oracle probe: exact-ish pair construction cost via solve9 restricted to 2 targets (itself bound-guided, NOT a proven pair minimum unless solve completes with certificate) vs sum of per-target admissible bounds. Purpose: measure whether pair pricing can beat per-target L ratio 0.4505 toward the run749 PROMOTE threshold (>0.7). No bound claim."}
Path("/datastore2/xavi-wg/math/wst-prize-lab/results/run753_pairoracle.json").write_text(json.dumps(out,indent=1))
print("PAIRORACLE753", json.dumps(agg), flush=True)
print("DONE753_PAIRORACLE", flush=True)
