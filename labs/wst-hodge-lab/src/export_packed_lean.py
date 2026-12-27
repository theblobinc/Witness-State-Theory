"""Export scratch-only Lean kernel replay blocks for full modular minors.

Every generated block includes literal input and output bitplanes, the exact
deterministic runBlock equation, and #print axioms. No native_decide. Split
the run to keep expensive source and checks outside Git. Acceptance requires
all blocks, exact cross-block equality, source binding to reconstructed input,
and the Lean interpreter soundness theorem (still draft).
"""
from pathlib import Path
from hashlib import sha256
import json
import numpy as np
from rank_certificate_interpreter import encode,entry,scale,add,packed_digest

def literal(rows,n):
    return "#[\n"+",\n".join(f"  ({a}, {b})" for a,b in rows)+"\n]"

def export(matrix,p,out,block=32):
    if p not in (2,3) or block<=0:raise ValueError("prime/block")
    out=Path(out);out.mkdir(parents=True,exist_ok=True)
    rows=encode(matrix,p);n=len(rows);mask=(1<<n)-1;original=packed_digest(rows,n);files=[]
    for start in range(0,n,block):
        before=rows.copy()
        for j in range(start,min(start+block,n)):
            v=entry(rows[j],j)
            if not v:raise ValueError("zero pivot")
            pr=scale(rows[j],v,p)
            rows=[pr if i==j else add(r,scale(pr,(-entry(r,j))%p,p),p,mask) for i,r in enumerate(rows)]
        count=min(block,n-start);name=f"Block{start:04}"
        text=f"""import HodgePackedReplay
open WST.Hodge.PackedReplay
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace {name}
def before : Rows {n} := {literal(before,n)}
def after : Rows {n} := {literal(rows,n)}
theorem checked : runBlock {p} {start} {count} before = some after := by decide
#print axioms checked
end {name}
"""
        path=out/(name+".lean");path.write_text(text)
        files.append({"file":path.name,"source_sha256":sha256(path.read_bytes()).hexdigest(),"start":start,"count":count,
                      "input_sha256":packed_digest(before,n),"output_sha256":packed_digest(rows,n)})
    if rows!=[(1<<i,0) for i in range(n)]:raise ValueError("not identity")
    # A separate assembly source forces equality of adjacent literal states
    # in Lean (rfl), not by trusting the manifest hashes. Build in a separate
    # directory for each prime to avoid module-name collisions.
    namespaces=[Path(f["file"]).stem for f in files]
    lines=[*(f"import {m}" for m in namespaces),
        "open WST.Hodge.PackedReplay","set_option maxRecDepth 100000",
        "set_option maxHeartbeats 0","namespace FullMinor"]
    first=namespaces[0]
    lines += [f"theorem initial : initialOK {p} {first}.before = true := by decide"]
    for i,(m,f) in enumerate(zip(namespaces,files)):
        end=f["start"]+f["count"]
        if i==0:
            lines += [f"theorem chain{i} : runBlock {p} 0 {end} {first}.before = some {m}.after := {m}.checked"]
        else:
            prev=namespaces[i-1];k=f["start"];l=f["count"]
            lines += [f"theorem join{i} : {prev}.after = {m}.before := rfl",
                f"theorem chain{i} : runBlock {p} 0 {end} {first}.before = some {m}.after := by",
                f"  change runBlock {p} 0 ({k}+{l}) {first}.before = _",
                f"  rw [runBlock_append, chain{i-1}, join{i}]",
                f"  exact {m}.checked"]
    last=namespaces[-1]
    lines += [f"theorem terminal : {last}.after = identity {n} := by decide",
              f"theorem full_replay : replay {p} {first}.before = true := by",
              f"  simp [replay, initial, chain{len(files)-1}, terminal]",
              "#print axioms initial","#print axioms terminal","#print axioms full_replay","end FullMinor"]
    assembly=out/"FullMinor.lean";assembly.write_text("\n".join(lines)+"\n")
    receipt={"schema":"wst-hodge-packed-lean-blocks/v1","prime":p,"n":n,"block_size":block,
            "initial_sha256":original,"terminal_sha256":packed_digest(rows,n),"files":files,
            "assembly_sha256":sha256(assembly.read_bytes()).hexdigest(),
            "scope":"Generated source only, not compiled. Exact block hashes bind adjacent literal matrices; kernel compositional soundness remains to be qualified."}
    (out/"manifest.json").write_text(json.dumps(receipt,indent=2,sort_keys=True)+"\n")
    return receipt
if __name__=="__main__":
    import argparse
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument("matrix");ap.add_argument("prime",type=int)
    ap.add_argument("out");ap.add_argument("--block",type=int,default=32);a=ap.parse_args()
    r=export(np.load(a.matrix,allow_pickle=False),a.prime,a.out,a.block);print(len(r["files"]),r["initial_sha256"],r["terminal_sha256"])
