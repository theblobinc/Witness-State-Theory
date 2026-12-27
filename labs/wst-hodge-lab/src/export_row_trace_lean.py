"""Generate row-local packed replay data and independent Lean checks.

Store each normalized pivot once, not a before/after copy of the full
matrix for every block. Every row independently checks its own pivot
normalization and finishes at the specified identity row. The literal
input matrix and schedule—not just their hashes—are Lean definitions.
Generated modules and receipts stay outside Git. General row-trace
soundness and successful Lean compilation are separate qualifications.
"""
from pathlib import Path
from hashlib import sha256
import json
import numpy as np
from rank_certificate_interpreter import encode,entry,scale,add,packed_digest

def schedule(matrix,p):
    if p not in (2,3):raise ValueError("prime")
    rows=encode(matrix,p);n=len(rows);initial=rows.copy();mask=(1<<n)-1;trace=[]
    for j in range(n):
        v=entry(rows[j],j)
        if not v:raise ValueError("zero pivot")
        pr=scale(rows[j],v,p);trace.append((j,pr))
        rows=[pr if i==j else add(r,scale(pr,(-entry(r,j))%p,p),p,mask)
              for i,r in enumerate(rows)]
    if rows!=[(1<<i,0) for i in range(n)]:raise ValueError("terminal")
    return initial,trace

def row_replay(row,i,trace,p,n,require_identity=True):
    mask=(1<<n)-1
    if p not in (2,3) or not 0<=i<n:raise ValueError("invalid header")
    if any(a<0 or a>mask for a in row) or (row[1] if p==2 else row[0]&row[1]):
        raise ValueError("invalid initial bitplanes")
    for j,pr in trace:
        if not 0<=j<n or any(a<0 or a>mask for a in pr):raise ValueError("invalid pivot")
        v=entry(row,j)
        if i==j:
            if not 0<v<p or scale(row,v,p)!=pr:raise ValueError("pivot row mismatch")
            row=pr
        else:
            row=add(row,scale(pr,(-v)%p,p),p,mask)
    if require_identity and row!=(1<<i,0):raise ValueError("row not identity")
    return row

def rowlit(r):return f"({r[0]}, {r[1]})"

def emit_pilot(matrix,p,out):
    """Exact reproducible source of the eight-pivot real-width pilot."""
    r,t=schedule(matrix,p);n=len(r)
    if n!=1752:raise ValueError("sextic pilot size")
    t=t[:8]
    code='import HodgePackedRowTrace\nopen WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0\nnamespace RowPilot'+str(p)+'\n'
    code+='def pivots : Trace 1752 := [\n'+',\n'.join(f'({j}, {rowlit(pr)})' for j,pr in t)+']\n'
    for i in (0,7,8,1751):
        result=row_replay(r[i],i,t,p,n,require_identity=False)
        code+=f'theorem row{i} : runRow {p} ({i} : Fin 1752) pivots {rowlit(r[i])} = some {rowlit(result)} := by decide\n#print axioms row{i}\n'
    code+='end RowPilot'+str(p)+'\n'
    Path(out).write_text(code)
    return sha256(code.encode()).hexdigest()

def emit(matrix,p,out,chunk=16):
    if chunk<=0:raise ValueError("chunk")
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    initial,trace=schedule(matrix,p);n=len(initial)
    for i,r in enumerate(initial):row_replay(r,i,trace,p,n)
    payload="import HodgePackedRowTrace\nopen WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace\nset_option maxRecDepth 100000\nnamespace RowTraceData\n"
    payload+=f"def trace : Trace {n} := [\n"+",\n".join(f"  ({j}, {rowlit(r)})" for j,r in trace)+"\n]\nend RowTraceData\n"
    d=out/"RowTraceData.lean";d.write_text(payload)
    files=[]
    for start in range(0,n,chunk):
        name=f"RowChunk{start:04}"
        end=min(n,start+chunk)
        s=f"""import RowTraceData
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace {name}
def rows : List (Fin {n} × Row {n}) := [
"""+",\n".join(f"  ({i}, {rowlit(initial[i])})" for i in range(start,end))+f"""
]
theorem checked : rows.all (fun ir => rowCheck {p} RowTraceData.trace ir.1 ir.2) = true := by decide
#print axioms checked
end {name}
"""
        f=out/(name+".lean");f.write_text(s)
        files.append({"file":f.name,"start":start,"count":end-start,"sha256":sha256(f.read_bytes()).hexdigest()})
    names=[Path(f["file"]).stem for f in files]
    parts=[f"{k}.rows" for k in names]
    s="\n".join(f"import {k}" for k in names)+f"""
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace RowTraceAssembly
def rows : List (Fin {n} × Row {n}) :=
  """+" ++\n  ".join(parts)+f"""
theorem checked : rows.all (fun ir => rowCheck {p} RowTraceData.trace ir.1 ir.2) = true := by
  simp [rows, List.all_append, """+", ".join(f"{k}.checked" for k in names)+f"""]
theorem indices : rows.map Prod.fst = List.ofFn (fun i : Fin {n} => i) := by decide
#print axioms checked
#print axioms indices
end RowTraceAssembly
"""
    f=out/"RowTraceAssembly.lean";f.write_text(s)
    endpoint=out/"RowTraceDeterminant.lean"
    endpoint.write_text(f"""import RowTraceAssembly
import HodgePackedRowTraceSoundness
open WST.Hodge.PackedRowTraceSoundness WST.Hodge.PackedAtomSoundness
namespace RowTraceDeterminant
theorem det_ne_zero :
    (Matrix.of (fun i j : Fin {n} => rowValue {p} (familyFromRows RowTraceAssembly.rows i) j)).det ≠ 0 := by
  exact checked_list_det_ne_zero (by decide : {p}=2 ∨ {p}=3)
    RowTraceData.trace RowTraceAssembly.rows RowTraceAssembly.indices RowTraceAssembly.checked
#print axioms det_ne_zero
end RowTraceDeterminant
""")
    result={"schema":"wst-hodge-row-trace-lean/v1","prime":p,"n":n,"rows_replayed":n,"pivot_count":len(trace),
            "initial_sha256":packed_digest(initial,n),"pivot_rows_sha256":packed_digest([r for _,r in trace],n),
            "terminal_sha256":packed_digest([(1<<i,0) for i in range(n)],n),
            "trace_source_sha256":sha256(d.read_bytes()).hexdigest(),"assembly_sha256":sha256(f.read_bytes()).hexdigest(),
            "endpoint_sha256":sha256(endpoint.read_bytes()).hexdigest(),"chunks":files,"generated_bytes":sum(x.stat().st_size for x in out.glob("*.lean")),
            "scope":"All row replays checked in Python. Lean sources generated but not compiled; standalone soundness, complete kernel replay and geometric source binding outstanding."}
    (out/"manifest.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    return result

if __name__=="__main__":
    import argparse
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument("matrix");ap.add_argument("prime",type=int);ap.add_argument("out");ap.add_argument("--chunk",type=int,default=16);a=ap.parse_args()
    r=emit(np.load(a.matrix,allow_pickle=False),a.prime,a.out,a.chunk)
    print({k:v for k,v in r.items() if k!="chunks"})
