"""Prepare small, literal packed row certificates, no native_decide.

Each block is row-permuted to a nonzero-pivot order; recorded permutation
binds it to the exact projected ground matrix, not to a reordering guess.
"""
from pathlib import Path
import hashlib,json
import numpy as np
from tame_block_rank import ground_rank,digest
from export_row_trace_lean import schedule,row_replay,rowlit

def pivot_order(a,p):
    a=np.array(a,dtype=np.int64,copy=True)
    order=np.arange(len(a))
    for j in range(len(a)):
        nz=np.flatnonzero(a[j:,j])
        if not len(nz):raise ValueError("singular block")
        i=j+int(nz[0]);a[[j,i]]=a[[i,j]];order[[j,i]]=order[[i,j]]
        a[j]=a[j]*pow(int(a[j,j]),-1,p)%p
        a[j+1:]=(a[j+1:]-a[j+1:,j,None]*a[j])%p
    return order.tolist()

def emit(witness,out):
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    report=[]
    for ps,x in witness["primes"].items():
        p=int(ps)
        for i,b in enumerate(x["components"]):
            a=np.asarray(b["ground_matrix"],dtype=np.uint8);n=len(a)
            if digest(a)!=b["ground_matrix_sha256"] or ground_rank(a,p)!=(n,b["ground_determinant"]):
                raise ValueError("ground block provenance")
            order=pivot_order(a,p)
            rows,trace=schedule(a[order],p)
            for j,r in enumerate(rows):row_replay(r,j,trace,p,n)
            name=f"TameP{p}Block{i:03}"
            s=f"""import HodgePackedRowTrace
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace {name}
def trace : Trace {n} := [
"""+",\n".join(f"  ({j}, {rowlit(z)})" for j,z in trace)+f"""
]
def rows : List (Fin {n} × Row {n}) := [
"""+",\n".join(f"  ({j}, {rowlit(z)})" for j,z in enumerate(rows))+f"""
]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin {n} => i) := by decide
theorem checked : rows.all (fun ir => rowCheck {p} trace ir.1 ir.2) = true := by decide
#print axioms indices
#print axioms checked
end {name}
"""
            f=out/(name+".lean");f.write_text(s)
            report.append({"source":f.name,"source_sha256":hashlib.sha256(f.read_bytes()).hexdigest(),
                           "prime":p,"component":i,"dimension":n,"row_permutation":order,
                           "ground_sha256":digest(a),"reordered_sha256":digest(a[order])})
    return {"schema":"wst-hodge-tame-block-lean-manifest/v1","modules":report}
if __name__=="__main__":
    import sys
    witness=json.loads(Path(sys.argv[1]).read_bytes());out=Path(sys.argv[2])
    r=emit(witness,out);(out/"manifest.json").write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print(len(r["modules"]),"small Lean blocks generated")
