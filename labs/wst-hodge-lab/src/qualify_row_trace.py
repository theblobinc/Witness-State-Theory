"""Isolated, bounded qualification of the row-local certificate.

No installs, repository mutation, native_decide, remote dispatch or assumption
that a Python witness is a Lean proof. Use a pinned, existing Lean/Mathlib cache.
One process writes receipts; chunk subprocesses have distinct output files.
"""
import argparse, concurrent.futures, hashlib, json, os, re, subprocess, time
from pathlib import Path

STANDARD={"propext","Quot.sound","Classical.choice"}
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def audits(text):
    out={}
    for name,raw in re.findall(r"'([^']+)' depends on axioms: \[([^\]]*)\]",text):
        out[name]=sorted(x.strip() for x in raw.split(",") if x.strip())
    for name in re.findall(r"'([^']+)' does not depend on any axioms",text):
        out[name]=[]
    return out

def run(lean,lab,generated,prime,work,project=None,jobs=1,timeout=180,limit=None):
    lean=Path(lean).resolve(strict=True); lab=Path(lab).resolve()
    generated=Path(generated).resolve(); work=Path(work).resolve()
    if work.exists():raise ValueError("use a new isolated output directory")
    work.mkdir(parents=True)
    libs=[]
    if project:
        project=Path(project).resolve(strict=True)
        libs=[project/".lake/build/lib/lean",*sorted(project.glob(".lake/packages/*/.lake/build/lib/lean"))]
        if not (libs[0]/"Mathlib.olean").is_file():raise ValueError("existing built Mathlib required")
    env={**os.environ,"LEAN_PATH":os.pathsep.join(map(str,[work,*libs]))}
    manifest=json.loads((generated/"manifest.json").read_text())
    if manifest["prime"]!=prime:raise ValueError("prime mismatch")
    published=json.loads((lab/"witnesses"/"packed-row-trace-manifest.json").read_text())
    if manifest!=published[str(prime)]:raise ValueError("generated manifest differs from published minor")
    for path,sha in published["generator_sources"].items():
        if digest(lab/path)!=sha:raise ValueError("source mismatch: "+path)
    report={"schema":"wst-hodge-row-qualification/v1","prime":prime,"lean_version":subprocess.check_output([str(lean),"--version"],text=True).strip(),"modules":{},"qualified_full_minor":False,"input_manifest_sha256":digest(generated/"manifest.json"),"published_manifest_sha256":digest(lab/"witnesses"/"packed-row-trace-manifest.json"),"runner_sha256":digest(Path(__file__)),"mathlib_manifest_sha256":digest(project/"lake-manifest.json") if project else None}
    receipt=work/"receipt.json"
    def checkpoint():
        t=work/"receipt.tmp";t.write_text(json.dumps(report,sort_keys=True,indent=2)+"\n");t.replace(receipt)
    def compile_source(source,expected=None):
        source=Path(source);sha=digest(source)
        if expected and sha!=expected:raise ValueError("manifest source mismatch")
        dst=work/source.name;dst.write_bytes(source.read_bytes())
        if digest(dst)!=sha:raise ValueError("source copy mismatch")
        begin=time.monotonic()
        try:
            r=subprocess.run([str(lean),"-o",str(dst.with_suffix(".olean")),str(dst)],cwd=work,env=env,capture_output=True,text=True,timeout=timeout)
            rc=r.returncode;out=r.stdout+r.stderr
        except subprocess.TimeoutExpired as e:
            rc=124;out=str(e)
        a=audits(out)
        expected_count=len(re.findall(r"^\s*#print axioms\s+",dst.read_text(),re.M))
        clean=rc==0 and len(a)==expected_count and all(set(x)<=STANDARD for x in a.values()) and "sorryAx" not in out and "declaration uses 'sorry'" not in out
        return {"source":source.name,"sha256":sha,"returncode":rc,"seconds":round(time.monotonic()-begin,3),"qualified":clean,"axioms":a,"expected_audits":expected_count,"output":out[-16000:]}
    def record(result):
        report["modules"][result["source"]]=result;checkpoint();return result["qualified"]
    core=[lab/"lean"/"HodgePackedAtom.lean",lab/"lean"/"HodgePackedRowTrace.lean"]
    for p in core:
        if not record(compile_source(p)):return report
    if not record(compile_source(generated/"RowTraceData.lean",manifest["trace_source_sha256"])):return report
    chunks=manifest["chunks"] if limit is None else manifest["chunks"][:limit]
    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        futures=[pool.submit(compile_source,generated/c["file"],c["sha256"]) for c in chunks]
        for f in concurrent.futures.as_completed(futures):record(f.result())
    if len(chunks)!=len(manifest["chunks"]) or not all(report["modules"][x["file"]]["qualified"] for x in chunks):return report
    if not record(compile_source(generated/"RowTraceAssembly.lean",manifest["assembly_sha256"])):return report
    if not project:return report
    for name in ("HodgePackedAtomSoundness","HodgePackedRowTraceSoundness"):
        if not record(compile_source(lab/"lean"/"drafts"/(name+".lean"))):return report
    report["qualified_full_minor"]=record(compile_source(generated/"RowTraceDeterminant.lean",manifest["endpoint_sha256"]))
    checkpoint();return report

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--lean",required=True);p.add_argument("--lab",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--generated",type=Path,required=True);p.add_argument("--prime",type=int,choices=(2,3),required=True)
    p.add_argument("--work",type=Path,required=True);p.add_argument("--mathlib-project",type=Path)
    p.add_argument("--jobs",type=int,default=1);p.add_argument("--timeout",type=int,default=180);p.add_argument("--limit",type=int)
    a=p.parse_args()
    if not 1<=a.jobs<=4 or a.timeout<=0 or (a.limit is not None and a.limit<=0):p.error("invalid bounded execution parameters")
    r=run(a.lean,a.lab,a.generated,a.prime,a.work,a.mathlib_project,a.jobs,a.timeout,a.limit)
    print(json.dumps({"prime":a.prime,"qualified_full_minor":r["qualified_full_minor"],"qualified_modules":sum(m["qualified"] for m in r["modules"].values()),"receipt":str(a.work/"receipt.json")}))
    raise SystemExit(0 if r["qualified_full_minor"] else 1)
