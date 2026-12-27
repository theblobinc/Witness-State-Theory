import csv, json, ast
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
per={}; tot_pairs=0; sh_raw=0; sh_net=0; sumlen=0; unionlen=0; prefix_tot=0; nsl=0
for pid in subset:
    starting, targets, limit=puz[pid]; prog=inc[pid]
    steps=simulate(starting, prog)
    if steps is None: continue
    tset=set(targets); first={}
    for idx,st in enumerate(steps):
        if st[4] in tset and st[4] not in first: first[st[4]]=set(st[5])|{idx}
    for v in targets:
        if v in set(starting): first.setdefault(v,set())
    slices=[s for s in first.values() if s]
    if len(slices)<2: continue
    prefix=set.intersection(*slices) if slices else set()
    net=[s-prefix for s in slices]
    raw=net_sh=tot=0
    for i in range(len(slices)):
        for j in range(i+1,len(slices)):
            tot+=1
            if slices[i]&slices[j]: raw+=1
            if net[i]&net[j]: net_sh+=1
    u=set().union(*slices) if slices else set()
    per[pid]={"n":len(slices),"prefix":len(prefix),"mean_slice":round(sum(len(s) for s in slices)/len(slices),2),
              "mean_net":round(sum(len(s) for s in net)/len(net),2),
              "shared_raw":round(raw/max(tot,1),4),"shared_net":round(net_sh/max(tot,1),4),
              "sum_len":sum(len(s) for s in slices),"union_len":len(u)}
    tot_pairs+=tot; sh_raw+=raw; sh_net+=net_sh; sumlen+=per[pid]["sum_len"]; unionlen+=per[pid]["union_len"]; prefix_tot+=len(prefix); nsl+=len(slices)
agg={"puzzles":len(per),"pairs":tot_pairs,"shared_raw_frac":round(sh_raw/max(tot_pairs,1),4),
     "shared_net_frac":round(sh_net/max(tot_pairs,1),4),
     "mean_prefix_len":round(prefix_tot/max(len(per),1),2),
     "sum_slice_len":sumlen,"union_len":unionlen,
     "sharing_saving_frac_of_sum":round(1-unionlen/max(sumlen,1),4)}
out={"subset":subset,"agg":agg,"per_puzzle":per,
 "note":"Net-of-prefix refinement of run751 pair-sharing (raw 0.9998). shared_net_frac is pair sharing after removing the intersection of ALL slices in the puzzle (trivial common prefix). If shared_net remains high, pair-oracle pricing must still account for non-prefix sharing; the run749 PROMOTE threshold (L_pair ratio >0.7 or prune fires >0) is unchanged and still requires an exact pair-minimum oracle (Gen23 enumeration) before any bound claim."}
with open(LAB+"/results/run752_pairnet_stats.json","w") as fh: json.dump(out,fh)
print("PAIRNET752", json.dumps(agg), flush=True)
print("DONE752_PAIRNET", flush=True)
