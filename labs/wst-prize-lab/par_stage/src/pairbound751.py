import csv, json, os, ast, collections
LAB="/datastore2/xavi-wg/math/wst-prize-lab"
csv.field_size_limit(1<<24)
def parse_list(s):
    try: return json.loads(s)
    except Exception: return ast.literal_eval(s)
puz={}
with open(LAB+"/data/puzzles.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        puz[row["id"]]=(parse_list(row["starting_values"]), parse_list(row["targets"]), int(row["value_limit"]))
inc={}
with open(LAB+"/results/submission_best.csv", newline="") as fh:
    for row in csv.DictReader(fh):
        inc[row["id"]]=json.loads(row["program"])
def simulate(starting, prog):
    regs=[None]*48; last=[-1]*48
    for i,v in enumerate(starting): regs[i]=v
    steps=[]
    for idx,ins in enumerate(prog):
        op,a,b,d=ins; va,vb=regs[a],regs[b]
        if va is None or vb is None: return None
        r= va+vb if op=="+" else va-vb if op=="-" else va*vb if op=="*" else (va//vb if vb and va%vb==0 else None)
        if r is None: return None
        deps=set()
        for s in (a,b):
            if last[s]>=0: deps.add(last[s]); deps|=steps[last[s]][5]
        steps.append((op,a,b,d,r,deps)); regs[d]=r; last[d]=idx
    return steps
ids=sorted(inc); subset=[ids[i] for i in range(0,1000,50)]
agg={"puzzles":0,"mean_slice":0.0,"pair_shared_frac":0.0,"pairs_sampled":0,"pairs_sharing":0}
per={}
sl_all=[]; fracs=[]
for pid in subset:
    starting, targets, limit=puz[pid]; prog=inc[pid]
    steps=simulate(starting, prog)
    if steps is None: continue
    first={}
    for idx,st in enumerate(steps):
        if st[4] in set(targets) and st[4] not in first: first[st[4]]=sorted(st[5]|{idx})
    for v in targets:
        if v in set(starting): first.setdefault(v,[])
    slices=[set(v) for v in first.values() if v]
    if len(slices)<2: continue
    sl_all += [len(s) for s in slices]
    sh=0; tot=0
    for i in range(len(slices)):
        for j in range(i+1, len(slices)):
            tot+=1
            if slices[i] & slices[j]: sh+=1
    fracs.append(sh/max(tot,1)); agg["pairs_sampled"]+=tot; agg["pairs_sharing"]+=sh
    per[pid]={"n_slices":len(slices),"mean_slice":round(sum(len(s) for s in slices)/len(slices),2),"pair_shared_frac":round(sh/max(tot,1),3)}
agg["puzzles"]=len(per); agg["mean_slice"]=round(sum(sl_all)/max(len(sl_all),1),2)
agg["pair_shared_frac"]=round(agg["pairs_sharing"]/max(agg["pairs_sampled"],1),4)
out={"subset":subset,"agg":agg,"per_puzzle":per,
 "note":"Pair-sharing measured on incumbent dependency slices (run751). Run748 per-target L_sum ratio was 0.4505 with 0/20 prune. If pairs widely share slice steps, an exact pair oracle must price shared steps once; the sharing fraction here decides whether that branch can plausibly lift the ratio above the 0.7 PROMOTE threshold set in run749."}
with open(LAB+"/results/run751_pairbound_stats.json","w") as fh: json.dump(out,fh)
print("PAIR751", json.dumps(agg), flush=True)
print("DONE751_PAIR", flush=True)
