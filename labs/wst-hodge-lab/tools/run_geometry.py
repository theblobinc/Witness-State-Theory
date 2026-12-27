#!/usr/bin/env python3
"""Source-bound formal geometry checker. Uses existing Lean 4.35 and pinned Mathlib cache."""
import hashlib,json,os,sys,pathlib,tempfile,subprocess,fcntl
from fractions import Fraction
from math import lcm
from datetime import datetime,timezone
ROOT=pathlib.Path(__file__).resolve().parents[1]
PROJECT=ROOT.parents[1]/"campaign/wst435/proj435"
LEAN=pathlib.Path.home()/".elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
FILES=("HodgeGeometry","HodgeProjectors","HodgeSchemeBridge")
def sha(data):return hashlib.sha256(data).hexdigest()
def canon(d):return json.dumps(json.loads(json.dumps(d)),sort_keys=True,separators=(",",":")).encode()
def atomic(path,data):
    tmp=path.with_name("."+path.name+"."+str(os.getpid())+".tmp")
    tmp.write_bytes(data);os.replace(tmp,path)
def rankdata():
    summary=json.loads((ROOT/"results/latest.json").read_text())
    lane=next(x for x in summary["lanes"] if x["lane"]=="cycle-intersection")
    p=ROOT/"witnesses"/(lane["claim_id"]+".json")
    w=json.loads(p.read_text());assert sha(canon(w["result"]))==w["result_sha256"]==lane["result_sha256"]
    rows=w["result"]["rational_blocks"]["blocks"];assert len(rows)==876
    out=[]
    seen=set()
    for b in rows:
        orbit=tuple(tuple(a) for a in b["orbit"]); assert len(orbit) in (1,2) and not seen.intersection(orbit);seen.update(orbit)
        gram=[[Fraction(x) for x in row] for row in b["gram"]]
        d=lcm(*(x.denominator for row in gram for x in row))
        assert d>0
        if len(orbit)==1:
            a=int(gram[0][0]*d);bb=c=e=0
            assert gram[0][0]==Fraction(b["determinant"])
        else:
            a,bb,c,e=(int(x*d) for row in gram for x in row)
            assert Fraction(a*e-bb*c,d*d)==Fraction(b["determinant"])
        out.append(f"  ⟨{len(orbit)}, {a}, {bb}, {c}, {e}, {d}⟩")
    assert len(seen)==1751
    code="""import Lean
namespace WST.Hodge.RankData
structure Block where
  dim : Nat
  a : Int
  b : Int
  c : Int
  d : Int
  den : Nat
def Block.valid (b : Block) : Bool :=
  decide (b.den > 0) && (if b.dim == 1 then b.a != 0 else b.dim == 2 && b.a*b.d-b.b*b.c != 0)
def blocks : List Block := [
"""+",\n".join(out)+"""
]
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
theorem blocksNonzero : blocks.all Block.valid = true := by native_decide
set_option maxRecDepth 20000 in
set_option maxHeartbeats 5000000 in
theorem blockRankTotal : (blocks.map Block.dim).foldl (· + ·) 0 = 1751 := by native_decide
set_option maxRecDepth 20000 in
theorem blockCount : blocks.length = 876 := by native_decide
#print axioms blocksNonzero
#print axioms blockRankTotal
#print axioms blockCount
end WST.Hodge.RankData
"""
    return code,p,w["result_sha256"]
def main():
    results=ROOT/"results";results.mkdir(exist_ok=True)
    with (results/"geometry-lean.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        generated,p,w=rankdata()
        src=ROOT/"lean";data=(src/"HodgeRankData.lean")
        if not data.exists() or data.read_text()!=generated:atomic(data,generated.encode())
        names=("HodgeRankData",)+FILES
        paths=[PROJECT/".lake/build/lib/lean"]+sorted(PROJECT.glob(".lake/packages/*/.lake/build/lib/lean"))
        assert any((p/"Mathlib.olean").is_file() for p in paths), "Mathlib cache not found"
        version=subprocess.check_output([str(LEAN),"--version"],text=True,timeout=10).strip()
        manifest={str(x.relative_to(ROOT)):sha(x.read_bytes()) for x in [pathlib.Path(__file__).resolve()]+[src/(n+".lean") for n in names]}
        pin=PROJECT/"lake-manifest.json"
        key=sha(canon({"sources":manifest,"cycle_result_sha256":w,"lean":version,"mathlib_manifest":sha(pin.read_bytes()) if pin.exists() else None}))
        receipt=results/"geometry-lean-latest.json"
        if receipt.exists():
            old=json.loads(receipt.read_text())
            if old.get("key")==key and "--force" not in sys.argv:
                print("GEOMETRY_CACHE_"+old.get("status","unknown").upper()+" "+key);return 0 if old.get("status")=="passed" else 1
        report={"schema":"wst-hodge-geometry-qualification/v1","key":key,"source_hashes":manifest,
                "cycle_witness":p.name,"cycle_result_sha256":w,"lean":version,"mathlib_project":str(PROJECT),"modules":{},
                "classification":"kernel_checked_algebraic_and_conditional_bridge; no full geometric Hodge theorem",
                "full_geometric_formalization":False}
        with tempfile.TemporaryDirectory(prefix="hodge-lean-") as t:
            work=pathlib.Path(t);env=dict(os.environ,LEAN_PATH=os.pathsep.join(map(str,[work]+paths)))
            for n in names:
                # Compile in private build directory; never edit shared Mathlib cache.
                source=work/(n+".lean");source.write_bytes((src/(n+".lean")).read_bytes())
                try:
                    proc=subprocess.run([str(LEAN),"-o",str(work/(n+".olean")),str(source)],cwd=work,env=env,capture_output=True,text=True,timeout=160)
                    output=proc.stdout+proc.stderr
                    passed=proc.returncode==0 and "sorryAx" not in output and "declaration uses 'sorry'" not in output
                    report["modules"][n]={"status":"passed" if passed else "failed","exit_code":proc.returncode,"output":output[-12000:]}
                except subprocess.TimeoutExpired:
                    report["modules"][n]={"status":"timeout"}
                print(n,report["modules"][n]["status"],str(report["modules"][n].get("output",""))[-1800:],flush=True)
                # Continue independent modules; bridge errors remain explicit.
        report["status"]="passed" if len(report["modules"])==len(names) and all(m["status"]=="passed" for m in report["modules"].values()) else "failed"
        report["timestamp"]=datetime.now(timezone.utc).isoformat()
        atomic(receipt,json.dumps(report,indent=2).encode()+b"\n")
        if report["status"]=="passed":
            atomic(results/("geometry-lean-"+key+".json"),receipt.read_bytes())
        print("GEOMETRY_STATUS",report["status"],key,flush=True)
        return 0 if report["status"]=="passed" else 1
if __name__=="__main__":sys.exit(main())
