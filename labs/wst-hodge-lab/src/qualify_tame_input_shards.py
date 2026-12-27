"""Readback-oriented qualification of a deterministic source-input shard set.

Use a new work directory and disjoint shard range. Compile from literal
sources against separately qualified dependency artifacts. Each terminal
receipt is atomic; timeout is not success.
"""
import argparse,hashlib,json,os,re,shutil,subprocess,time
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
STANDARD={"propext","Quot.sound","Classical.choice"}
DEPENDENCIES=("HodgeTameLocalDFT.olean","HodgeTameTensorDFT.olean","HodgeTameProjectionPilot.olean")
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def run(lean,generated,qualified,dep_dir,work,start,stop,jobs,timeout):
    d=json.loads((generated/"manifest.json").read_bytes())
    mods=d["modules"]
    if not 0<=start<stop<=len(mods) or not 1<=jobs<=4 or timeout<=0:raise ValueError("bounds")
    receipts=json.loads(qualified.read_bytes())["modules"]
    work.mkdir(parents=True,exist_ok=False)
    deps={}
    for n in DEPENDENCIES:
        rec=receipts[n.replace(".olean",".lean")]
        if not rec["qualified"] or rec["returncode"]!=0 or rec["lean_sha256"]!=sha(lean):raise ValueError("dependency/toolchain")
        f=dep_dir/n
        if sha(f)!=rec["olean_sha256"]:raise ValueError("dependency hash")
        shutil.copyfile(f,work/n);deps[n]=sha(f)
    report={"schema":"wst-hodge-tame-input-shard-qualification/v1","manifest_sha256":sha(generated/"manifest.json"),
        "prime":d["prime"],"block_range":d["block_range"],"module_range":[start,stop],"lean_sha256":sha(lean),
        "dependency_oleans":deps,"modules":{},"qualified_shard":False}
    def checkpoint():
        x=work/"receipt.tmp";x.write_text(json.dumps(report,sort_keys=True,indent=2)+"\n");x.replace(work/"receipt.json")
    checkpoint()
    def one(r):
        f=generated/r["source"]
        if sha(f)!=r["source_sha256"]:raise ValueError("source hash")
        a=work/f.name;shutil.copyfile(f,a);o=a.with_suffix(".olean");t=time.monotonic()
        try:
            x=subprocess.run([str(lean),"-o",str(o),str(a)],cwd=work,env=dict(os.environ,LEAN_PATH=str(work)),capture_output=True,text=True,timeout=timeout)
            rc,out=x.returncode,x.stdout+x.stderr
        except subprocess.TimeoutExpired:rc,out=124,"timeout"
        audit={m[1]:(m[3].split(", ") if m[3] else []) for m in re.finditer(r"'([^']+)' (depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",out)}
        ok=rc==0 and o.is_file() and set(audit)==set(r["audit_names"]) and all(set(x)<=STANDARD for x in audit.values()) and "sorryAx" not in out and "declaration uses 'sorry'" not in out
        return {"source":a.name,"source_sha256":sha(a),"returncode":rc,"qualified":ok,"seconds":round(time.monotonic()-t,3),
             "entries":r["entries"],"field_entries_covered":r["field_entries_covered"],"signed_literals":r["signed_literals"],"olean_sha256":sha(o) if ok else None,"axioms":audit,"output":out}
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        for r in pool.map(one,mods[start:stop]):
            report["modules"][r["source"]]=r;checkpoint()
    report["qualified_shard"]=all(r["qualified"] for r in report["modules"].values()) and len(report["modules"])==stop-start
    checkpoint();return report
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    for k in ("lean","generated","qualified","dep-dir","work"):p.add_argument("--"+k,type=Path,required=True)
    p.add_argument("--start",type=int,required=True);p.add_argument("--stop",type=int,required=True)
    p.add_argument("--jobs",type=int,default=1);p.add_argument("--timeout",type=int,default=120)
    a=p.parse_args();r=run(a.lean.resolve(),a.generated.resolve(),a.qualified.resolve(),a.dep_dir.resolve(),a.work.resolve(),a.start,a.stop,a.jobs,a.timeout)
    print(json.dumps({"qualified_shard":r["qualified_shard"],"module_range":r["module_range"],"entries":sum(v["entries"] for v in r["modules"].values() if v["qualified"]),"receipt":str(a.work/"receipt.json")}))
    raise SystemExit(0 if r["qualified_shard"] else 1)
