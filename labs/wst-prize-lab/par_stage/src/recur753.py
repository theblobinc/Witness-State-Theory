import csv, json, ast
from collections import defaultdict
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
def produced(starting, prog):
    regs=[None]*48
    for i,v in enumerate(starting): regs[i]=v
    vals=[]; sigs=[]
    for ins in prog:
        op,a,b,d=ins; va,vb=regs[a],regs[b]
        if va is None or vb is None: return None,None
        r= va+vb if op=="+" else va-vb if op=="-" else va*vb if op=="*" else (va//vb if vb and va%vb==0 else None)
        if r is None: return None,None
        vals.append(r); sigs.append((op,va,vb)); regs[d]=r
    return vals,sigs
PIDS="scored_0034,scored_0141,scored_0194,scored_0213,scored_0253,scored_0314,scored_0402,scored_0408,scored_0409,scored_0585,scored_0599,scored_0602,scored_0610,scored_0681,scored_0687,scored_0699,scored_0704,scored_0720,scored_0725,scored_0858".split(",")
# global intermediate-value recurrence: value -> set of puzzles producing it as a NON-starting, NON-final-target intermediate
val_puzzles=defaultdict(set); sig_puzzles=defaultdict(set)
per_vals={}
for pid in sorted(inc):
    starting,targets,limit=puz[pid]
    vals,sigs=produced(starting,inc[pid])
    if vals is None: continue
    tset=set(targets); sset=set(starting)
    inter=[v for v in vals if v not in tset and v not in sset]
    per_vals[pid]=set(inter)
    for v in set(inter): val_puzzles[v].add(pid)
    for s in set(sigs): sig_puzzles[s].add(pid)
recurrent={v:len(ps) for v,ps in val_puzzles.items() if len(ps)>=2}
# subset measurement
sub_inter=0; sub_recur=0; per={}
for pid in PIDS:
    inter=per_vals.get(pid,set())
    rec=sum(1 for v in inter if len(val_puzzles[v])>=2)
    per[pid]={"intermediates":len(inter),"recurrent_in_other_puzzle":rec,"frac":round(rec/max(1,len(inter)),4)}
    sub_inter+=len(inter); sub_recur+=rec
agg={"distinct_intermediate_values":len(val_puzzles),"recurrent_values_ge2_puzzles":len(recurrent),
 "max_puzzle_count_for_a_value":max((len(ps) for ps in val_puzzles.values()),default=0),
 "distinct_op_signatures":len(sig_puzzles),"recurrent_signatures_ge2":sum(1 for ps in sig_puzzles.values() if len(ps)>=2),
 "subset_intermediates":sub_inter,"subset_recurrent":sub_recur,
 "subset_recurrent_frac":round(sub_recur/max(1,sub_inter),4)}
out={"subset":PIDS,"agg":agg,"per_puzzle":per,
 "note":"Motif-v3 precondition (run752 design): intermediate-value recurrence >0 on the fixed Solver9 20-subset. Recurrence counts a subset puzzle's intermediate (non-target, non-starting) produced values that also appear as intermediates in at least one OTHER puzzle's winning program."}
with open(LAB+"/results/run753_recur_stats.json","w") as fh: json.dump(out,fh)
print("RECUR753", json.dumps(agg), flush=True)
print("DONE753_RECUR", flush=True)
