"""Reconcile recent public Lean qualification receipts; no new compiler claims."""
from pathlib import Path
from hashlib import sha256
from collections import Counter
import json
STANDARD={"Classical.choice","Quot.sound","propext"}
def run(root):
    root=Path(root); w=root/"witnesses"
    receipt_names=["lean-divisor-data-receipt.json","lean-cone-geometry-receipt.json","lean-obligation-suite-receipt.json","lean-packed-list-qualification.json","lean-tame-dft-qualification.json","lean-tame-assembly-qualification.json","lean-tame-census-crt-qualification.json","lean-plane-fiber-correction-qualification.json","lean-tame-weighted-projection-qualification.json"]
    modules={};sources={};total=Counter()
    for name in receipt_names:
        raw=(w/name).read_bytes();x=json.loads(raw);sources[name]=sha256(raw).hexdigest()
        for r in x.get("modules",{x.get("source"):x}).values():
            name=r["source"]
            if name in modules or not r["qualified"] or r["returncode"]!=0:raise ValueError("invalid or duplicate module")
            if sha256((root/"lean"/name).read_bytes()).hexdigest()!=r["source_sha256"]:raise ValueError("source hash mismatch: "+name)
            audit=r["axiom_audit"];a=audit["axioms"]
            if not audit["passed"] or audit["missing"] or audit["unexpected_axioms"] or len(a)!=audit["expected_count"]:
                raise ValueError("incomplete audit")
            counts=Counter()
            for deps in a.values():
                d=set(deps)
                # Axioms can be generated under names containing native_decide.
                if "sorryAx" in d:category="sorryAx"
                elif any("native" in k.lower() for k in d):category="native_decide"
                elif not d:category="axiom_free"
                elif d<=STANDARD:category="standard_only"
                else:category="other_nonstandard"
                counts[category]+=1
            total.update(counts);modules[name]={"source_sha256":r["source_sha256"],"counts":dict(counts)}
    keys=["axiom_free","standard_only","native_decide","sorryAx","other_nonstandard"]
    return {"schema":"wst-hodge-lean-axiom-inventory/v1","module_count":len(modules),
          "declaration_count":sum(total.values()),"categories":{k:total[k] for k in keys},
          "receipt_sha256":sources,"modules":modules,
          "scope":"Recount of public recent-batch receipts and source hashes, not a new compilation. Historical RankData is excluded."}
if __name__=="__main__":
    import sys
    r=run(sys.argv[1]);Path(sys.argv[2]).write_text(json.dumps(r,indent=2,sort_keys=True)+"\n");print(r["module_count"],r["declaration_count"],r["categories"])
