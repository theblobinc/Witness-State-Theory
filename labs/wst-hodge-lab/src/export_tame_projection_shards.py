"""Deterministic range-sharded source-binding modules using the qualified DFT.

Only regenerate requested block ordinal ranges. Ground literal equality is
checked before emission. The known nine pilot entries are not regenerated.
Manifest hashes are provenance; every Lean theorem computes the equality.
"""
from pathlib import Path
from itertools import product
import argparse,hashlib,json,subprocess
import numpy as np
from bind_signed_profiles import independent_rows,P6,AI,sha,direct_project_entry_grid
SCHEMA="wst-hodge-tame-input-shards/v1"
def digest(a):return hashlib.sha256(a).hexdigest()
def pilot_positions(prime,block):
    if prime==2 and block==0:return {(0,0)}
    if prime==2 and block==1:return set(product(range(2),repeat=2))
    if prime==3 and block==0:return set(product(range(2),repeat=2))
    return set()
def make_shard(full,c,prime,ordinal,positions,m,serial):
    q=6//prime;ts=np.array(list(product(range(q),repeat=5)),dtype=np.int64)
    wild=np.array(list(product(range(prime),repeat=5)),dtype=np.int64)
    a=c["character"];field=4 if prime==2 else 3
    mod=f"TameInputP{prime}B{ordinal:03}S{serial:04}"
    text=f"""import HodgeTameProjectionPilot
namespace {mod}
open HodgeTameLocalDFT HodgeTameTensorDFT HodgeTameProjectionPilot
set_option maxRecDepth 20000
set_option maxHeartbeats 10000000
"""
    literals=hashlib.sha256();checks=[]
    for i,j in positions:
        row=c["rows"][i];col=c["columns"][j]
        values=full[row,((q*wild[col]+prime*ts)%6)@P6]
        literals.update(np.asarray(values,dtype="<i8").tobytes())
        name=f"r{i}c{j}"
        text+=f"def {name} : List Int := [{', '.join(map(str,values.tolist()))}]\n"
        text+=f"theorem {name}_checked : forwardFive forward{field} (signed{field} {name}) {' '.join(map(str,a))} = f{field} {int(m[i,j])} := by decide\n#print axioms {name}_checked\n"
        checks.append(f"{mod}.{name}_checked")
    text+=f"end {mod}\n"
    return text,{"source":mod+".lean","block":ordinal,"prime":prime,"positions":[list(x) for x in positions],
        "entries":len(positions),"signed_literals":len(positions)*q**5,"literal_sha256":literals.hexdigest(),
        "source_sha256":digest(text.encode()),"audit_names":checks}
def exact_classes(full,c,prime,dedup=True):
    q=6//prime;ts=np.array(list(product(range(q),repeat=5)),dtype=np.int64)
    ws=np.array(list(product(range(prime),repeat=5)),dtype=np.int64)
    ix=((q*ws[c["columns"],None,:]+prime*ts[None,:,:])%6)@P6
    r=full[np.asarray(c["rows"])[:,None,None],ix[None,:,:]]
    groups={}
    for i,j in product(range(len(c["rows"])),repeat=2):
        key=tuple(map(int,r[i,j])) if dedup else (i,j)
        groups.setdefault(key,[]).append((i,j))
    return list(groups.values())

def generate(full,tame,prime,start,stop,size,out,include_pilot=False,dedup=True):
    records=tame["primes"][str(prime)]["components"]
    if not 0<=start<stop<=len(records) or not 1<=size<=256:raise ValueError("range/size")
    out.mkdir(parents=True,exist_ok=False)
    modules=[];pilot_aliases=[];skipped=0;total=0;class_count=0
    for ordinal in range(start,stop):
        c=records[ordinal];m,g=direct_project_entry_grid(full,c,prime)
        if not np.array_equal(g,c["ground_matrix"]):raise ValueError("ground matrix binding")
        total+=m.size
        classes=exact_classes(full,c,prime,dedup)
        class_count+=len(classes)
        pilots=set() if include_pilot else pilot_positions(prime,ordinal)
        keep=[];aliases={}
        for group in classes:
            pilot=sorted(set(group)&pilots)
            rep=pilot[0] if pilot else group[0]
            i,j=rep
            if any(m[a,b]!=m[i,j] for a,b in group):raise ValueError("inconsistent identical inputs")
            if pilot:
                skipped+=len(group)
                pilot_aliases.append({"block":ordinal,"representative":list(rep),
                    "positions":[list(x) for x in group],
                    "theorem":f"HodgeTameProjectionPilot.p{prime}b{ordinal}r{i}c{j}_checked"})
            else:
                keep.append(rep);aliases[rep]=group
        for serial,b in enumerate(range(0,len(keep),size)):
            group=keep[b:b+size]
            text,r=make_shard(full,c,prime,ordinal,group,m,serial)
            r["aliases"]=[{"representative":list(rep),"positions":[list(x) for x in aliases[rep]],
                           "theorem":name} for rep,name in zip(group,r["audit_names"])]
            r["field_entries_covered"]=sum(len(aliases[rep]) for rep in group)
            (out/r["source"]).write_text(text);modules.append(r)
    d={"schema":SCHEMA,"prime":prime,"block_range":[start,stop],"entries_per_shard":size,
       "exact_dedup":dedup,"selected_field_entries":int(total),"exact_classes":class_count,
       "pilot_pattern_entries_skipped":skipped,"pilot_aliases":pilot_aliases,
       "generated_proof_entries":sum(x["entries"] for x in modules),
       "generated_field_entries_covered":sum(x["field_entries_covered"] for x in modules),
       "source_matrix_sha256":tame["source_matrix_sha256"],"modules":modules,
       "scope":"Generated exact DFT source-input proofs; aliases grouped by literal signed-list equality, not hash. Source binding of alias locations and actual geometry remain separate. No compilation inferred."}
    if d["generated_field_entries_covered"]+skipped!=total:raise ValueError("coverage")
    (out/"manifest.json").write_text(json.dumps(d,sort_keys=True,indent=2)+"\n")
    return d
def main():
    p=argparse.ArgumentParser(description=__doc__)
    for k in ("witnesses","js","geo","tame","out"):p.add_argument("--"+k,type=Path,required=True)
    p.add_argument("--prime",type=int,choices=(2,3),required=True)
    p.add_argument("--start",type=int,required=True);p.add_argument("--stop",type=int,required=True)
    p.add_argument("--size",type=int);p.add_argument("--include-pilot",action="store_true");p.add_argument("--no-dedup",action="store_true")
    a=p.parse_args()
    prof=json.loads(subprocess.check_output(["node",str(a.js),str(a.witnesses/"divisor-equation-target.json")]))
    full,plane,_,_=independent_rows(a.witnesses,prof,json.loads(a.geo.read_bytes()))
    tame=json.loads(a.tame.read_bytes())
    if sha(np.column_stack((full[:,AI],plane)))!=tame["raw_matrix_sha256"]:raise ValueError("signed source")
    d=generate(full,tame,a.prime,a.start,a.stop,a.size or (8 if a.prime==2 else 32),a.out,a.include_pilot,not a.no_dedup)
    print({k:v for k,v in d.items() if k!="modules"});print("modules",len(d["modules"]))
if __name__=="__main__":main()
