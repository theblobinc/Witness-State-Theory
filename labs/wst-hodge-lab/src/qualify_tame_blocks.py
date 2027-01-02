"""Bounded qualification of regenerated tame blocks on a pinned Lean toolchain.
No source hash or receipt substitutes for actual kernel evaluation.
"""
import argparse,hashlib,json,os,re,subprocess,time
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor

STANDARD={"propext","Quot.sound","Classical.choice"}
CORE=("HodgePackedAtom.lean","HodgePackedRowTrace.lean")
OLEAN_ERR=re.compile(r"error: failed to read file '([^']+\.olean(?:\.server|\.private)?)'")
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def audits(out):
    return {m[1]:(m[3].split(", ") if m[3] else [])
            for m in re.finditer(r"'([^']+)' (depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",out)}
def _win_olean_aslr_err(rc,out):
    if os.name!="nt" or rc==0:return False
    errs=[ln for ln in out.splitlines() if ": error:" in ln]
    if len(errs)!=1:return False
    m=OLEAN_ERR.search(errs[0])
    return bool(m and Path(m.group(1)).is_file() and Path(m.group(1)).stat().st_size>0)
def run(lean,lab,generated,work,prime,start=0,stop=None,jobs=1,timeout=120):
    lean,lab,generated,work=map(lambda x:Path(x).resolve(),(lean,lab,generated,work))
    if not 1<=jobs<=4 or timeout<=0:raise ValueError("bounds")
    published_path=lab/"witnesses/tame-block-lean-manifest.json"
    published=json.loads(published_path.read_bytes())
    gen_manifest=generated/"manifest.json"
    if gen_manifest.is_file():
        if published!=json.loads(gen_manifest.read_bytes()):raise ValueError("manifest mismatch")
        manifest_sha=sha(gen_manifest)
    else:
        manifest_sha=sha(published_path)
    records=[r for r in published["modules"] if r["prime"]==prime]
    stop=len(records) if stop is None else stop
    if not 0<=start<stop<=len(records):raise ValueError("range")
    work.mkdir(parents=True,exist_ok=False)
    old=json.loads((lab/"witnesses/lean-packed-list-qualification.json").read_bytes())["modules"]
    report={"schema":"wst-hodge-tame-block-qualification/v1","prime":prime,"range":[start,stop],
      "manifest_sha256":manifest_sha,"lean_sha256":sha(lean),
      "lean_version":subprocess.check_output([str(lean),"--version"],text=True,encoding="utf-8",errors="replace").strip(),
      "modules":{},"qualified_shard":False}
    env=dict(os.environ,LEAN_PATH=str(work))
    def checkpoint():
        f=work/"receipt.tmp";f.write_text(json.dumps(report,sort_keys=True,indent=2)+"\n",encoding="utf-8",newline="\n");f.replace(work/"receipt.json")
    def compile_one(name,source,expected,deps):
        if sha(source)!=expected:raise ValueError("source mismatch "+name)
        f=work/name;f.write_bytes(source.read_bytes());o=f.with_suffix(".olean");t=time.monotonic()
        rc,out=1,""
        for _ in range(6):
            try:
                p=subprocess.run([str(lean),"-o",str(o),str(f)],cwd=work,env=env,capture_output=True,text=True,encoding="utf-8",errors="replace",timeout=timeout)
                rc,out=p.returncode,p.stdout+p.stderr
            except subprocess.TimeoutExpired:
                rc,out=124,"timeout";break
            if rc==0 or not _win_olean_aslr_err(rc,out):break
        a=audits(out);need=len(re.findall(r"^\s*#print axioms\s+",f.read_text(encoding="utf-8"),re.M))
        ok=(rc==0 and o.is_file() and len(a)==need and all(set(x)<=STANDARD for x in a.values())
            and "sorryAx" not in out and "declaration uses 'sorry'" not in out
            and "Lean.ofReduceBool" not in out)
        return {"source":name,"source_sha256":expected,"returncode":rc,"qualified":ok,
                "seconds":round(time.monotonic()-t,3),"olean_sha256":sha(o) if ok else None,
                "dependency_oleans":deps,"axioms":a,"output":out}
    checkpoint()
    deps={}
    for n in CORE:
        a=old[n]
        if not a["qualified"] or a["returncode"]!=0:raise ValueError("unqualified dependency")
        r=compile_one(n,lab/"lean"/n,a["source_sha256"],dict(deps));report["modules"][n]=r;checkpoint()
        if not r["qualified"]:return report
        deps[n]=r["olean_sha256"]
    def block(x):return compile_one(x["source"],generated/x["source"],x["source_sha256"],deps)
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        for r in pool.map(block,records[start:stop]):
            report["modules"][r["source"]]=r;checkpoint()
    report["qualified_shard"]=all(report["modules"][x["source"]]["qualified"] for x in records[start:stop]);checkpoint()
    return report
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    for k in ("lean","lab","generated","work"):p.add_argument("--"+k,required=True)
    p.add_argument("--prime",type=int,choices=(2,3),required=True)
    p.add_argument("--start",type=int,default=0);p.add_argument("--stop",type=int);p.add_argument("--jobs",type=int,default=1);p.add_argument("--timeout",type=int,default=120)
    a=p.parse_args();r=run(a.lean,a.lab,a.generated,a.work,a.prime,a.start,a.stop,a.jobs,a.timeout)
    print(json.dumps({"qualified_shard":r["qualified_shard"],"range":r["range"],"receipt":str(Path(a.work)/"receipt.json")}))
    raise SystemExit(0 if r["qualified_shard"] else 1)
