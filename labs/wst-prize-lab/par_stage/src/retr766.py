import csv, json, ast, time, sys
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
    regs=[None]*48; last=[-1]*48; steps=[]
    for i,v in enumerate(starting): regs[i]=v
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
            if last[s]>=0: deps.add(last[s]); deps|=steps[last[s]][4]
        steps.append((op,va,vb,r,deps)); regs[d]=r; last[d]=idx
    return steps
# donor index: value -> shortest dependency slice [(op,va,vb,result),...] over ALL produced values (targets + intermediates)
t0=time.time(); donor={}
for pid,prog in inc.items():
    starting,targets,limit=puz[pid]
    steps=simulate(starting,prog)
    if steps is None: continue
    seen=set()
    for idx,st in enumerate(steps):
        v=st[3]
        if v in seen: continue
        seen.add(v)
        sl=[(steps[i][0],steps[i][1],steps[i][2],steps[i][3]) for i in sorted(st[4]|{idx})]
        if v not in donor or len(sl)<len(donor[v]): donor[v]=sl
print("DONOR_VALUES",len(donor),"build_s",round(time.time()-t0,1), flush=True)
def verify(starting,targets,limit,prog):
    regs=[None]*48
    for i,v in enumerate(starting): regs[i]=v
    covered=set(v for v in starting if v in set(targets)); tset=set(targets)
    for ins in prog:
        op,a,b,d=ins
        if not(0<=a<48 and 0<=b<48 and 0<=d<48): return False
        va,vb=regs[a],regs[b]
        if va is None or vb is None: return False
        if op=="+": r=va+vb
        elif op=="-": r=va-vb
        elif op=="*": r=va*vb
        elif op=="/":
            if vb==0 or va%vb: return False
            r=va//vb
        else: return False
        if r<=0 or r>limit: return False
        regs[d]=r
        if r in tset: covered.add(r)
    return covered>=tset
PIDS="scored_0034,scored_0141,scored_0194,scored_0213,scored_0253,scored_0314,scored_0402,scored_0408,scored_0409,scored_0585,scored_0599,scored_0602,scored_0610,scored_0681,scored_0687,scored_0699,scored_0704,scored_0720,scored_0725,scored_0858".split(",")
def compose(pid, deadline):
    starting,targets,limit=puz[pid]
    avail={v:i for i,v in enumerate(starting)}  # value -> register (starting occupy 0..k-1)
    plan=[]  # (op,va,vb,result)
    planned=set(avail)
    def build(v, depth):
        if v in planned: return True
        if depth>6 or time.time()>deadline: return False
        sl=donor.get(v)
        if sl is None or len(sl)>60: return False
        produced=set(x[3] for x in sl)
        leaves=[]
        for (op,va,vb,r) in sl:
            for x in (va,vb):
                if x not in produced and x not in planned and x not in leaves: leaves.append(x)
        for x in leaves:
            if not build(x, depth+1): return False
        for (op,va,vb,r) in sl:
            if r in planned: continue
            plan.append((op,va,vb,r)); planned.add(r)
        return True
    # RETR-V3 (Hugh arm 3, run 766): register pressure as a HARD constraint DURING composition:
    # targets are attempted in ascending donor-slice cost order, and a slice is refused
    # at build time when the live planned-value count would exceed 44 (never composed
    # then post-checked, unlike motif-v3 run 754).
    def slice_cost(t):
        sl=donor.get(t)
        return len(sl) if sl else 10**9
    for t in sorted(targets, key=slice_cost):
        if t in planned: continue
        if len(planned) > 44: return None
        snap_plan=list(plan); snap_planned=set(planned)
        if not build(t,0) or len(planned) > 44:
            plan[:]=snap_plan; planned.clear(); planned.update(snap_planned)
            return None
    # joint register allocation with liveness freeing
    future=[]
    need=[set() for _ in range(len(plan)+1)]
    acc=set()
    for i in range(len(plan)-1,-1,-1):
        need[i]=set(acc); acc.add(plan[i][1]); acc.add(plan[i][2])
    reg_of={v:i for i,v in enumerate(starting)}
    used={i for i in range(len(starting))}
    tset=set(targets)
    prog=[]
    for i,(op,va,vb,r) in enumerate(plan):
        if va not in reg_of or vb not in reg_of: return None
        ra,rb=reg_of[va],reg_of[vb]
        # choose destination: reuse a register whose value is dead after this step, else next free
        dst=None
        for j in sorted(used):
            if j<len(starting): continue
            val=[v for v,rr in reg_of.items() if rr==j]
            if val and val[0] not in need[i] and val[0] not in tset: dst=j; break
        if dst is None:
            cand=[j for j in range(48) if j not in used]
            if not cand: return None
            dst=cand[0]; used.add(dst)
        prog.append([op,ra,rb,dst])
        for v in [v for v,rr in reg_of.items() if rr==dst]: del reg_of[v]
        reg_of[r]=dst
    return prog
res={}; tot_inc=0; tot_cand=0; improved=0; built=0
for pid in PIDS:
    starting,targets,limit=puz[pid]
    il=len(inc[pid]); tot_inc+=il
    t1=time.time()
    try: prog=compose(pid, t1+30)
    except Exception as e: prog=None; print("COMPOSE_ERR",pid,repr(e)[:120], flush=True)
    ok=False; cl=None
    if prog is not None:
        cl=len(prog); ok=verify(starting,targets,limit,prog)
    if ok:
        built+=1; tot_cand+=cl
        if cl<il: improved+=1
    else:
        tot_cand+=il; cl=None
    res[pid]={"incumbent":il,"candidate":cl,"verified":ok,"wall_s":round(time.time()-t1,2)}
    print("V3",pid,il,cl,ok, flush=True)
out={"subset":PIDS,"incumbent_total":tot_inc,"candidate_total":tot_cand,"improved":improved,"built_verified":built,
 "donor_values":len(donor),"per_puzzle":res,
 "note":"Retrieval-composition v3 gate (run 766; design diff vs KILLed motif-v3 recorded in solver-lineage run 766 entry BEFORE gating: register pressure hard constraint during composition + ascending slice-cost target order + arm-2 verified construction index as retrieval layer): donor slices keyed on ALL produced values (intermediates included), shared-DAG composition (each value built once), joint register allocation with liveness freeing, exact verify, strictly-shorter only. Fixed Solver-9 20-subset, 30 s/puzzle cap."}
with open(LAB+"/results/run766_retrv3_gate.json","w") as fh: json.dump(out,fh)
print("RETRV3_GATE",json.dumps({k:out[k] for k in ("incumbent_total","candidate_total","improved","built_verified")}), flush=True)
print("DONE766_RETRV3", flush=True)
