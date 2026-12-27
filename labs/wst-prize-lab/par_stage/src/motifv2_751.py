import csv, json, sys, os, ast, time, collections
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
print("PUZZLES", len(puz), "INCUMBENT", len(inc), "TOTAL", sum(len(v) for v in inc.values()), flush=True)
def simulate(starting, prog):
    regs=[None]*48; last=[-1]*48
    for i,v in enumerate(starting): regs[i]=v
    steps=[]  # (op,a,b,d,result,depset)
    for idx,ins in enumerate(prog):
        op,a,b,d=ins; va,vb=regs[a],regs[b]
        if va is None or vb is None: return None
        if op=="+": r=va+vb
        elif op=="-": r=va-vb
        elif op=="*": r=va*vb
        else:
            if vb==0 or va%vb: return None
            r=va//vb
        deps=set()
        for s in (a,b):
            if last[s]>=0: deps.add(last[s]); deps|=steps[last[s]][5]
        steps.append((op,a,b,d,r,deps))
        regs[d]=r; last[d]=idx
    return steps
def slice_for(steps, targets, starting_set):
    # first production slice per target value
    out={}
    for idx,st in enumerate(steps):
        v=st[4]
        if v in targets and v not in out:
            out[v]=sorted(st[5]|{idx})
    for v in targets:
        if v in starting_set: out[v]=[]
    return out
# donor index: value -> (slice_len, donor_id, slice_steps[(op,va,vb)], result_value)
t0=time.time()
donor={}
for pid, prog in inc.items():
    starting, targets, limit = puz[pid]
    steps=simulate(starting, prog)
    if steps is None: continue
    sl=slice_for(steps, set(targets), set(starting))
    # value map at each step for slice leaf resolution
    regs=[None]*48
    for i,v in enumerate(starting): regs[i]=v
    vals=[]
    for ins in prog:
        op,a,b,d=ins; vals.append((regs[a],regs[b])); 
        va,vb=regs[a],regs[b]
        r= va+vb if op=="+" else va-vb if op=="-" else va*vb if op=="*" else va//vb
        regs[d]=r
    for v, idxs in sl.items():
        if not idxs or len(idxs)>40: continue
        ssteps=[]
        ok=True
        produced={}
        for i in idxs:
            op,a,b,d=steps[i][0],steps[i][1],steps[i][2],steps[i][3]
            va,vb=vals[i]
            ssteps.append((op,va,vb,steps[i][4]))
        cur=donor.get(v)
        if cur is None or len(idxs)<cur[0]:
            donor[v]=(len(idxs), pid, ssteps)
print("DONOR_VALUES", len(donor), "BUILD_S", round(time.time()-t0,1), flush=True)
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
# gate subset: fixed par subset if discoverable else stratified every-50th
subset=None
for cand in [LAB+"/results/run748_s9bound.json"]:
    if os.path.exists(cand):
        try:
            d=json.load(open(cand))
            ids=list(d.get("puzzles",{}).keys()) if isinstance(d,dict) else []
            if len(ids)>=20: subset=ids[:20]
        except Exception: pass
if not subset:
    ids=sorted(inc); subset=[ids[i] for i in range(0,1000,50)]
print("SUBSET", subset, flush=True)
res={}; tot_inc=0; tot_cand=0; improved=0; retrievals=0; candidates=0
for pid in subset:
    starting, targets, limit = puz[pid]
    prog=inc[pid]; tot_inc+=len(prog)
    steps=simulate(starting, prog)
    own=slice_for(steps, set(targets), set(starting)) if steps else {}
    start_reg={v:i for i,v in enumerate(starting)}
    nstart=len(starting)
    cand=[]
    used_pool=list(range(nstart,48))
    for t in targets:
        own_slice=own.get(t)
        own_len=len(own_slice) if own_slice is not None else 10**9
        best=None
        if t in start_reg: continue
        d=donor.get(t)
        if d and d[1]!=pid:
            retrievals+=1
            if d[0]<own_len: best=d
        if best is None:
            if own_slice:
                for i in own_slice: cand.append(list(prog[i]))
            continue
        # remap donor slice: leaves are values; internal values get pool regs
        _,dpid,ssteps=best
        regmap={}
        pool=list(range(nstart,48))
        def reg_for(val, is_leaf):
            if val in regmap: return regmap[val]
            if is_leaf and val in start_reg:
                regmap[val]=start_reg[val]; return regmap[val]
            if not pool: return None
            r=pool.pop(0); regmap[val]=r; return r
        built=[]; ok=True
        avail=set(starting)
        for (op,va,vb,rv) in ssteps:
            ra=reg_for(va, va in avail and va not in [x[3] for x in ssteps])
            # leaf iff va is a starting value and not produced inside slice
            produced_vals=set(x[3] for x in ssteps)
            ra=reg_for(va, va in set(starting) and va not in produced_vals)
            rb=reg_for(vb, vb in set(starting) and vb not in produced_vals)
            rd=reg_for(rv, False)
            if ra is None or rb is None or rd is None: ok=False; break
            built.append([op,ra,rb,rd])
        if ok and len(built)<own_len:
            cand.extend(built); candidates+=1
        else:
            if own_slice:
                for i in own_slice: cand.append(list(prog[i]))
    ok=verify(starting, targets, limit, cand) if cand else False
    if ok and len(cand)<len(prog):
        tot_cand+=len(cand); improved+=1; res[pid]={"inc":len(prog),"cand":len(cand),"saved":len(prog)-len(cand)}
    else:
        tot_cand+=len(prog); res[pid]={"inc":len(prog),"cand":len(prog),"saved":0,"valid_composed":bool(ok),"composed_len":len(cand)}
    print("PUZ", pid, res[pid], flush=True)
out={"subset":subset,"subset_incumbent":tot_inc,"subset_candidate":tot_cand,"improved_puzzles":improved,
     "retrievals":retrievals,"transplants_used":candidates,"donor_values":len(donor),"per_puzzle":res}
with open(LAB+"/results/run751_motifv2_gate.json","w") as fh: json.dump(out,fh)
print("GATE751", json.dumps({k:out[k] for k in ("subset_incumbent","subset_candidate","improved_puzzles","retrievals","transplants_used","donor_values")}), flush=True)
print("DONE751_MOTIFV2", flush=True)
