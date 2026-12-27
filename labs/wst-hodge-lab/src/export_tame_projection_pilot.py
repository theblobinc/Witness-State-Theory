"""Generate finite Lean actual signed-input projection pilots from independent profiles.
The literal arrays are inputs to the kernel computation, not a formal geometric map.
"""
from pathlib import Path
from itertools import product
import hashlib,json,subprocess
import numpy as np
from bind_signed_profiles import independent_rows,P6,direct_project_entry_grid

def run(w,js,geo,tame,out):
    p=json.loads(subprocess.check_output(["node",str(js),str(w/"divisor-equation-target.json")]))
    full,_,_,_=independent_rows(w,p,geo)
    items=[];source="""import HodgeTameTensorDFT
namespace HodgeTameProjectionPilot
open HodgeTameLocalDFT HodgeTameTensorDFT
set_option maxRecDepth 20000
set_option maxHeartbeats 10000000
def index (q a b c d e : Nat) : Nat := (((a*q+b)*q+c)*q+d)*q+e
def signed4 (L : List Int) : Five (Fin 3) (Fin 4) :=
  fun a b c d e => f4 ((L.getD (index 3 a.val b.val c.val d.val e.val) 0 % 2).toNat)
def signed3 (L : List Int) : Five (Fin 2) (Fin 3) :=
  fun a b c d e => f3 ((L.getD (index 2 a.val b.val c.val d.val e.val) 0 % 3).toNat)
"""
    for prime,ordinal,positions in [(2,0,[(0,0)]),(2,1,list(product(range(2),repeat=2))),(3,0,[(0,0),(0,1),(1,0),(1,1)])]:
        c=tame["primes"][str(prime)]["components"][ordinal]
        m,ground=direct_project_entry_grid(full,c,prime)
        q=6//prime;ts=np.array(list(product(range(q),repeat=5)),dtype=np.int64)
        wild=np.array(list(product(range(prime),repeat=5)),dtype=np.int64)
        for i,j in positions:
            row=c["rows"][i];col=c["columns"][j];a=c["character"]
            values=full[row,((q*wild[col]+prime*ts)%6)@P6].tolist()
            name=f"p{prime}b{ordinal}r{i}c{j}"
            field=4 if prime==2 else 3
            source+=f"def {name} : List Int := [{', '.join(map(str,values))}]\n"
            source+=f"theorem {name}_checked : forwardFive forward{field} (signed{field} {name}) {' '.join(map(str,a))} = f{field} {int(m[i,j])} := by decide\n"
            source+=f"#print axioms {name}_checked\n"
            items.append({"name":name,"prime":prime,"block":ordinal,"position":[i,j],"source_row":row,"wild_column":col,"character":a,"signed_input_count":len(values),"literal_sha256":hashlib.sha256(np.asarray(values,dtype="<i8").tobytes()).hexdigest(),"projected_value":int(m[i,j])})
    source+="end HodgeTameProjectionPilot\n"
    out.write_text(source)
    return {"schema":"wst-hodge-tame-projection-pilot/v1","source_sha256":hashlib.sha256(out.read_bytes()).hexdigest(),"entries":items,"signed_input_literals":sum(x["signed_input_count"] for x in items),"scope":"Kernel evaluates literal signed rows through all five coordinate transforms; no geometric period identification or full rank assembly inferred."}
if __name__=="__main__":
    import sys
    w,js,geo,tame,out,manifest=map(Path,sys.argv[1:])
    r=run(w,js,json.loads(geo.read_bytes()),json.loads(tame.read_bytes()),out)
    manifest.write_text(json.dumps(r,sort_keys=True,indent=2)+"\n");print(r["source_sha256"],r["signed_input_literals"],len(r["entries"]))
