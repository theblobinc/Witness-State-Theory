#!/usr/bin/env python3
"""Source-bound formal geometry checker. Uses existing Lean 4.35 and pinned Mathlib cache."""
import hashlib,json,os,re,sys,pathlib,tempfile,subprocess
try:
    import fcntl
except ImportError:
    fcntl=None
from fractions import Fraction
from math import lcm
from datetime import datetime,timezone
ROOT=pathlib.Path(__file__).resolve().parents[1]
PROJECT=ROOT.parents[1]/"campaign/wst435/proj435"
def _default_lean_bin():
    base=pathlib.Path.home()/".elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
    if not base.is_file() and base.with_suffix(".exe").is_file():
        return base.with_suffix(".exe")
    return base
LEAN=_default_lean_bin()
FILES=("HodgeGeometry","HodgeProjectors","HodgeSchemeBridge")
STANDARD_AXIOMS=frozenset({"propext","Classical.choice","Quot.sound"})
_BLOCK_LIT_RE=re.compile(r"^⟨(\d+),\s*(-?\d+),\s*(-?\d+),\s*(-?\d+),\s*(-?\d+),\s*(\d+)⟩$")
_DEPENDS_AXIOMS_RE=re.compile(r"^'[^']+' depends on axioms: \[([^\]]*)\]$")
def sha(data):return hashlib.sha256(data).hexdigest()
def canon(d):return json.dumps(json.loads(json.dumps(d)),sort_keys=True,separators=(",",":")).encode()
def atomic(path,data):
    tmp=path.with_name("."+path.name+"."+str(os.getpid())+".tmp")
    tmp.write_bytes(data);os.replace(tmp,path)
def format_rankdata_lean(entries,chunk_size=64):
    if type(chunk_size) is not int or chunk_size<=0:
        raise ValueError("chunk_size must be a positive int")
    clean=[]
    for item in entries:
        if not isinstance(item,tuple) or len(item)!=2:
            raise ValueError("each block entry must be a (dim, literal) 2-tuple")
        dim,lit=item
        if type(dim) is not int or dim<0 or not isinstance(lit,str):
            raise ValueError("invalid block entry")
        m=_BLOCK_LIT_RE.match(lit.strip())
        if m is None or int(m.group(1))!=dim:
            raise ValueError("invalid or mismatched Block literal")
        canon_lit=f"⟨{dim}, {int(m.group(2))}, {int(m.group(3))}, {int(m.group(4))}, {int(m.group(5))}, {int(m.group(6))}⟩"
        clean.append((dim,canon_lit))
    total_count=len(clean)
    total_rank=sum(d for d,_ in clean)
    lines=[
        "namespace WST.Hodge.RankData",
        "structure Block where",
        "  dim : Nat",
        "  a : Int",
        "  b : Int",
        "  c : Int",
        "  d : Int",
        "  den : Nat",
        "-- Note: `decide (... ≠ 0)` on `Int` resolves directly through `Int.decEq` (`[]` axioms),",
        "-- avoiding Lean 4.35.0's `BEq Int` (`Int.instLinearOrderPackage`) `[propext, Classical.choice, Quot.sound]`.",
        "def Block.valid (b : Block) : Bool :=",
        "  decide (b.den > 0) && (if b.dim == 1 then decide (b.a ≠ 0) else b.dim == 2 && decide (b.a*b.d-b.b*b.c ≠ 0))",
    ]
    if total_count==0:
        lines.append("def blocks : List Block := []")
        lines.append("theorem blocksNonzero : blocks.all Block.valid = true := rfl")
        lines.append("theorem blockRankTotal : (blocks.map Block.dim).foldl (· + ·) 0 = 0 := rfl")
        lines.append("theorem blockCount : blocks.length = 0 := rfl")
    elif total_count<=chunk_size:
        lines.append("def blocks : List Block := [")
        lines.append(",\n".join("  "+lit for _,lit in clean))
        lines.append("]")
        lines.append("theorem blocksNonzero : blocks.all Block.valid = true := rfl")
        lines.append(f"theorem blockRankTotal : (blocks.map Block.dim).foldl (· + ·) 0 = {total_rank} := rfl")
        lines.append(f"theorem blockCount : blocks.length = {total_count} := rfl")
    else:
        lines.append("""private theorem all_append_true (xs ys : List Block)
    (hx : xs.all Block.valid = true) (hy : ys.all Block.valid = true) :
    (xs ++ ys).all Block.valid = true := by
  induction xs with
  | nil => exact hy
  | cons b bs ih =>
    cases h : Block.valid b with
    | false =>
      have hf : (b :: bs).all Block.valid = false := by
        show (Block.valid b && bs.all Block.valid) = false
        rw [h]; rfl
      exact Bool.noConfusion (hx.symm.trans hf)
    | true =>
      have hbs : bs.all Block.valid = true := by
        have hcons : (Block.valid b && bs.all Block.valid) = true := hx
        rw [h] at hcons
        exact hcons
      show (Block.valid b && (bs ++ ys).all Block.valid) = true
      rw [h, ih hbs]
      rfl

private theorem foldl_map_append (xs ys : List Block) (acc acc' total : Nat)
    (hx : (xs.map Block.dim).foldl (· + ·) acc = acc')
    (hy : (ys.map Block.dim).foldl (· + ·) acc' = total) :
    ((xs ++ ys).map Block.dim).foldl (· + ·) acc = total := by
  induction xs generalizing acc with
  | nil =>
    cases hx
    exact hy
  | cons b bs ih =>
    exact ih (acc + b.dim) hx

private theorem length_append_eq (xs ys : List Block) (m n total : Nat)
    (hx : xs.length = m) (hy : ys.length = n) (hsum : n + m = total) :
    (xs ++ ys).length = total := by
  cases hx
  cases hy
  cases hsum
  induction xs with
  | nil => rfl
  | cons _ _ ih => exact congrArg Nat.succ ih""")
        chunks=[clean[i:i+chunk_size] for i in range(0,total_count,chunk_size)]
        width=max(2,len(str(len(chunks)-1)))
        nodes=[]
        acc=0
        for idx,ch in enumerate(chunks):
            cname=f"chunk{idx:0{width}d}"
            ch_rank=sum(d for d,_ in ch)
            ch_cnt=len(ch)
            acc_end=acc+ch_rank
            lines.append(f"private def {cname} : List Block := [")
            lines.append(",\n".join("  "+lit for _,lit in ch))
            lines.append("]")
            lines.append(f"private theorem {cname}_valid : {cname}.all Block.valid = true := rfl")
            lines.append(f"private theorem {cname}_rank : ({cname}.map Block.dim).foldl (· + ·) {acc} = {acc_end} := rfl")
            lines.append(f"private theorem {cname}_len : {cname}.length = {ch_cnt} := rfl")
            nodes.append({
                "name":cname,
                "acc_start":acc,
                "acc_end":acc_end,
                "count":ch_cnt,
                "valid":f"{cname}_valid",
                "rank":f"{cname}_rank",
                "length":f"{cname}_len",
            })
            acc=acc_end
        lvl=0
        while len(nodes)>2:
            nxt=[]
            i=0
            pair_idx=0
            while i<len(nodes):
                if i+1<len(nodes):
                    L,R=nodes[i],nodes[i+1]
                    tname=f"tree_{lvl}_{pair_idx}"
                    cnt=L["count"]+R["count"]
                    lines.append(f"private def {tname} : List Block := {L['name']} ++ {R['name']}")
                    lines.append(f"private theorem {tname}_valid : {tname}.all Block.valid = true := all_append_true {L['name']} {R['name']} {L['valid']} {R['valid']}")
                    lines.append(f"private theorem {tname}_rank : ({tname}.map Block.dim).foldl (· + ·) {L['acc_start']} = {R['acc_end']} := foldl_map_append {L['name']} {R['name']} {L['acc_start']} {L['acc_end']} {R['acc_end']} {L['rank']} {R['rank']}")
                    lines.append(f"private theorem {tname}_len : {tname}.length = {cnt} := length_append_eq {L['name']} {R['name']} {L['count']} {R['count']} {cnt} {L['length']} {R['length']} rfl")
                    nxt.append({
                        "name":tname,
                        "acc_start":L["acc_start"],
                        "acc_end":R["acc_end"],
                        "count":cnt,
                        "valid":f"{tname}_valid",
                        "rank":f"{tname}_rank",
                        "length":f"{tname}_len",
                    })
                    i+=2
                    pair_idx+=1
                else:
                    nxt.append(nodes[i])
                    i+=1
            nodes=nxt
            lvl+=1
        L,R=nodes[0],nodes[1]
        lines.append(f"def blocks : List Block := {L['name']} ++ {R['name']}")
        lines.append(f"theorem blocksNonzero : blocks.all Block.valid = true :=\n  all_append_true {L['name']} {R['name']} {L['valid']} {R['valid']}")
        lines.append(f"theorem blockRankTotal : (blocks.map Block.dim).foldl (· + ·) 0 = {total_rank} :=\n  foldl_map_append {L['name']} {R['name']} {L['acc_start']} {L['acc_end']} {R['acc_end']} {L['rank']} {R['rank']}")
        lines.append(f"theorem blockCount : blocks.length = {total_count} :=\n  length_append_eq {L['name']} {R['name']} {L['count']} {R['count']} {total_count} {L['length']} {R['length']} rfl")
    lines.append("#print axioms blocksNonzero")
    lines.append("#print axioms blockRankTotal")
    lines.append("#print axioms blockCount")
    lines.append("end WST.Hodge.RankData\n")
    return "\n".join(lines)
def extract_rankdata_entries(w):
    rows=w["result"]["rational_blocks"]["blocks"];assert len(rows)==876
    entries=[]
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
        entries.append((len(orbit),f"⟨{len(orbit)}, {a}, {bb}, {c}, {e}, {d}⟩"))
    assert len(seen)==1751
    return entries
def rankdata():
    summary=json.loads((ROOT/"results/latest.json").read_text(encoding="utf-8"))
    lane=next(x for x in summary["lanes"] if x["lane"]=="cycle-intersection")
    p=ROOT/"witnesses"/(lane["claim_id"]+".json")
    w=json.loads(p.read_text(encoding="utf-8"));assert sha(canon(w["result"]))==w["result_sha256"]==lane["result_sha256"]
    code=format_rankdata_lean(extract_rankdata_entries(w))
    return code,p,w["result_sha256"]
def _printed_axioms_clean(output,allowed_axioms):
    for raw in output.splitlines():
        m=_DEPENDS_AXIOMS_RE.match(raw.strip())
        if m is not None:
            deps={tok.strip() for tok in m.group(1).split(",") if tok.strip()}
            if not deps<=allowed_axioms:
                return False
    return True
def main():
    results=ROOT/"results";results.mkdir(exist_ok=True)
    with (results/"geometry-lean.lock").open("a",encoding="utf-8") as lock:
        if fcntl is not None:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        generated,p,w=rankdata()
        src=ROOT/"lean";data=(src/"HodgeRankData.lean")
        if not data.exists() or data.read_text(encoding="utf-8")!=generated:atomic(data,generated.encode("utf-8"))
        names=("HodgeRankData",)+FILES
        paths=[PROJECT/".lake/build/lib/lean"]+sorted(PROJECT.glob(".lake/packages/*/.lake/build/lib/lean"))
        assert any((p/"Mathlib.olean").is_file() for p in paths), "Mathlib cache not found"
        version=subprocess.check_output([str(LEAN),"--version"],text=True,encoding="utf-8",errors="replace",timeout=10).strip()
        tool_file=ROOT/"tools/run_geometry.py"
        if not tool_file.is_file():
            tool_file=pathlib.Path(__file__).resolve()
        manifest={"tools/run_geometry.py":sha(tool_file.read_bytes())}
        for n in names:
            lf=src/(n+".lean")
            manifest[lf.relative_to(ROOT).as_posix()]=sha(lf.read_bytes())
        pin=PROJECT/"lake-manifest.json"
        key=sha(canon({"sources":manifest,"cycle_result_sha256":w,"lean":version,"mathlib_manifest":sha(pin.read_bytes()) if pin.exists() else None}))
        receipt=results/"geometry-lean-latest.json"
        if receipt.exists():
            old=json.loads(receipt.read_text(encoding="utf-8"))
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
                    proc=subprocess.run([str(LEAN),"-o",str(work/(n+".olean")),str(source)],cwd=work,env=env,capture_output=True,text=True,encoding="utf-8",errors="replace",timeout=160)
                    output=proc.stdout+proc.stderr
                    no_bad="sorryAx" not in output and "declaration uses 'sorry'" not in output and "ofReduceBool" not in output and "native_decide" not in output
                    if n=="HodgeRankData":
                        audits=[l.strip() for l in output.splitlines() if l.strip().startswith("'WST.Hodge.RankData.")]
                        expected_audits=[f"'WST.Hodge.RankData.{thm}' does not depend on any axioms" for thm in ("blocksNonzero","blockRankTotal","blockCount")]
                        passed=proc.returncode==0 and no_bad and audits==expected_audits and _printed_axioms_clean(output,frozenset())
                    else:
                        passed=proc.returncode==0 and no_bad and _printed_axioms_clean(output,STANDARD_AXIOMS)
                    report["modules"][n]={"status":"passed" if passed else "failed","exit_code":proc.returncode,"output":output[-12000:]}
                except subprocess.TimeoutExpired:
                    report["modules"][n]={"status":"timeout"}
                print(n,report["modules"][n]["status"],str(report["modules"][n].get("output",""))[-1800:],flush=True)
                # Continue independent modules; bridge errors remain explicit.
        report["status"]="passed" if len(report["modules"])==len(names) and all(m["status"]=="passed" for m in report["modules"].values()) else "failed"
        report["timestamp"]=datetime.now(timezone.utc).isoformat()
        atomic(receipt,json.dumps(report,indent=2).encode("utf-8")+b"\n")
        if report["status"]=="passed":
            atomic(results/("geometry-lean-"+key+".json"),receipt.read_bytes())
        print("GEOMETRY_STATUS",report["status"],key,flush=True)
        return 0 if report["status"]=="passed" else 1
if __name__=="__main__":sys.exit(main())
