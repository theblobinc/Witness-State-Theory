import csv, json, ast, time, itertools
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
def run_prog(starting, prog):
    regs=[None]*48
    for i,v in enumerate(starting): regs[i]=v
    states=[list(regs)]
    for ins in prog:
        op,a,b,d=ins; va,vb=regs[a],regs[b]
        if va is None or vb is None: return None,None
        if op=="+": r=va+vb
        elif op=="-": r=va-vb
        elif op=="*": r=va*vb
        else:
            if vb==0 or va%vb: return None,None
            r=va//vb
        regs=list(regs); regs[d]=r; states.append(list(regs))
    return regs, states
def verify(starting, targets, limit, prog):
    regs=[None]*48
    for i,v in enumerate(starting): regs[i]=v
    tset=set(targets); covered=set(v for v in regs if v is not None and v in tset)
    for ins in prog:
        op,a,b,d=ins
        if not (0<=a<48 and 0<=b<48 and 0<=d<48): return False
        va,vb=regs[a],regs[b]
        if va is None or vb is None: return False
        if op=="+": r=va+vb
        elif op=="-": r=va-vb
        elif op=="*": r=va*vb
        else:
            if vb==0 or va%vb: return False
            r=va//vb
        if r<=0 or r>limit: return False
        regs[d]=r
        if r in tset: covered.add(r)
    return covered>=tset
def ops_for(va,vb,target):
    out=[]
    if va+vb==target: out.append("+")
    if va-vb==target: out.append("-")
    if va*vb==target: out.append("*")
    if vb and va%vb==0 and va//vb==target: out.append("/")
    return out
ids=sorted(inc); subset=[ids[i] for i in range(0,1000,50)]
t0=time.time(); per={}; tot_inc=0; tot_cand=0; improved=0; rows={}
for pid in subset:
    if time.time()-t0>1500: per[pid]={"skipped":"budget"}; continue
    starting, targets, limit=puz[pid]; prog=[list(x) for x in inc[pid]]
    tot_inc+=len(prog)
    best=prog
    # greedy repeated window replacement, full-program exact verify per accepted candidate
    improved_here=0
    for _pass in range(6):
        regs_end, states = run_prog(starting, best)
        if states is None: break
        found=None
        L=len(best)
        for i in range(L):
            if found: break
            for wlen in (3,2):
                j=i+wlen
                if j>L: continue
                # registers written inside window
                dst_last=best[j-1][3]; target_val=states[j][dst_last]
                if target_val is None: continue
                # live-after check handled by exact verify of whole candidate; try all single ops from state at i
                pre=states[i]
                cand_regs=[r for r in range(48) if pre[r] is not None]
                for a in cand_regs:
                    if found: break
                    for b in cand_regs:
                        for op in ops_for(pre[a],pre[b],target_val):
                            if op=="-" and pre[a]-pre[b]<=0: continue
                            if op=="*" and pre[a]*pre[b]>limit: continue
                            if op=="+" and pre[a]+pre[b]>limit: continue
                            repl=[[op,a,b,dst_last]]
                            cand=best[:i]+repl+best[j:]
                            if len(cand)>=len(best): continue
                            if verify(starting, targets, limit, cand):
                                found=cand; break
                        if found: break
                if found: break
        if found:
            best=found; improved_here+=1
        else:
            break
    tot_cand+=len(best)
    if len(best)<len(prog):
        improved+=1; rows[pid]=best
    per[pid]={"inc":len(prog),"cand":len(best),"saved":len(prog)-len(best)}
    print("PUZ",pid,per[pid],flush=True)
out={"subset":subset,"subset_incumbent":tot_inc,"subset_candidate":tot_cand,"improved_puzzles":improved,
     "saved_on_subset":tot_inc-tot_cand,"wall_s":round(time.time()-t0,1),"per_puzzle":per}
with open(LAB+"/results/run752_window_gate.json","w") as fh: json.dump(out,fh)
if rows:
    with open(LAB+"/results/run752_window_rows.json","w") as fh: json.dump(rows,fh)
print("WINDOW752", json.dumps({k:out[k] for k in ("subset_incumbent","subset_candidate","improved_puzzles","saved_on_subset","wall_s")}), flush=True)
print("DONE752_WINDOW", flush=True)
