"""Isolated, bounded qualification of the row-local certificate.

No installs, repository mutation, native_decide, remote dispatch or assumption
that a Python witness is a Lean proof. Use a pinned, existing Lean/Mathlib cache.
One process writes receipts; chunk subprocesses have distinct output files.
"""
import argparse, concurrent.futures, hashlib, json, os, re, shutil, subprocess, time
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

CORE = ("HodgePackedAtom.lean","HodgePackedRowTrace.lean","RowTraceData.lean")
PROVENANCE = ("schema","prime","lean_version","input_manifest_sha256",
              "published_manifest_sha256","runner_sha256","lean_executable_sha256")

def select_chunks(chunks,start=0,stop=None,limit=None):
    if limit is not None:
        if start!=0 or stop is not None:raise ValueError("limit cannot be mixed with range")
        stop=min(limit,len(chunks))
    stop=len(chunks) if stop is None else stop
    if not 0<=start<stop<=len(chunks):raise ValueError("invalid chunk range")
    return chunks[start:stop]

def import_shards(shards,report,manifest,lab,generated,work):
    """Reconcile complete, disjoint shard coverage and actual compiled artifacts.

    Imported JSON is not a proof: require the corresponding exact source and
    .olean files, identical dependency artifact hashes, then have Lean compile
    the importing assembly and semantic endpoint. Only authorized fleet
    receipts/artifacts should be supplied; hashes are integrity, not producer
    authentication.
    """
    expected={c["file"]:c["sha256"] for c in manifest["chunks"]}
    expected.update({name:digest(lab/"lean"/name) for name in CORE[:2]})
    expected[CORE[2]]=manifest["trace_source_sha256"]
    records={}; origins={}; core_hashes=None; covered=set(); shard_hashes=[]
    ordered=[c["file"] for c in manifest["chunks"]]
    for d in map(Path,shards):
        receipt=d/"receipt.json";r=json.loads(receipt.read_text())
        if any(r.get(k)!=report.get(k) for k in PROVENANCE):raise ValueError("shard provenance mismatch")
        bounds=r.get("chunk_range")
        if not isinstance(bounds,list) or len(bounds)!=2 or not all(type(x) is int for x in bounds):raise ValueError("missing shard range")
        selected=select_chunks(manifest["chunks"],*bounds)
        names={c["file"] for c in selected}
        if covered & names:raise ValueError("duplicate shard chunk")
        if set(r["modules"])!=set(CORE)|names:raise ValueError("shard module set mismatch")
        hashes={}
        for name in (*CORE,*[c["file"] for c in selected]):
            m=r["modules"][name]
            f=d/name;artifact=f.with_suffix(".olean")
            if m.get("source")!=name or m.get("sha256")!=expected[name] or digest(f)!=expected[name]:raise ValueError("shard source mismatch")
            if not m.get("qualified") or m.get("returncode")!=0 or not m.get("olean_sha256") or digest(artifact)!=m["olean_sha256"]:raise ValueError("unqualified or changed shard artifact")
            declared=re.findall(r"^\s*#print axioms\s+",f.read_text(),re.M)
            a=m.get("axioms",{})
            if len(a)!=len(declared) or len(a)!=m.get("expected_audits") or any(not set(x)<=STANDARD for x in a.values()) or audits(m.get("output",""))!=a:raise ValueError("shard audit mismatch")
            hashes[name]=m["olean_sha256"]
            required={k:hashes[k] for k in CORE[:CORE.index(name)]} if name in CORE else {k:hashes[k] for k in CORE}
            if m.get("dependency_oleans")!=required:raise ValueError("shard dependency artifact mismatch")
            if name not in records:records[name]=m;origins[name]=d
        this_core={k:hashes[k] for k in CORE}
        if core_hashes is not None and this_core!=core_hashes:raise ValueError("shard core artifacts differ")
        core_hashes=this_core;covered.update(names);shard_hashes.append(digest(receipt))
    if covered!=set(ordered):raise ValueError("missing chunk coverage")
    for name,m in records.items():
        src=origins[name]/name; dst=work/name
        shutil.copyfile(src,dst);shutil.copyfile(src.with_suffix(".olean"),dst.with_suffix(".olean"))
        if digest(dst)!=m["sha256"] or digest(dst.with_suffix(".olean"))!=m["olean_sha256"]:raise ValueError("shard changed during copy")
    return records,shard_hashes

def run(lean,lab,generated,prime,work,project=None,jobs=1,timeout=180,limit=None,start=0,stop=None,shards=()):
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
    report={"schema":"wst-hodge-row-qualification/v1","prime":prime,"lean_version":subprocess.check_output([str(lean),"--version"],text=True).strip(),"modules":{},"qualified_full_minor":False,"input_manifest_sha256":digest(generated/"manifest.json"),"published_manifest_sha256":digest(lab/"witnesses"/"packed-row-trace-manifest.json"),"runner_sha256":digest(Path(__file__)),"lean_executable_sha256":digest(lean),"mathlib_manifest_sha256":digest(project/"lake-manifest.json") if project else None}
    receipt=work/"receipt.json"
    def checkpoint():
        t=work/"receipt.tmp";t.write_text(json.dumps(report,sort_keys=True,indent=2)+"\n");t.replace(receipt)
    def compile_source(source,expected=None,dependencies=()):
        source=Path(source);sha=digest(source)
        if expected and sha!=expected:raise ValueError("manifest source mismatch")
        dst=work/source.name;dst.write_bytes(source.read_bytes())
        if digest(dst)!=sha:raise ValueError("source copy mismatch")
        dep_hashes={x:digest((work/x).with_suffix(".olean")) for x in dependencies}
        begin=time.monotonic()
        options=["-DmaxHeartbeats=0"] if source.name=="RowTraceData.lean" else []
        try:
            # The shared full-width literal data can exceed the default elaboration
            # heartbeat budget (observed at p=3). Keep source unchanged and
            # bound the actual subprocess by wall-clock timeout.
            r=subprocess.run([str(lean),*options,"-o",str(dst.with_suffix(".olean")),str(dst)],cwd=work,env=env,capture_output=True,text=True,timeout=timeout)
            rc=r.returncode;out=r.stdout+r.stderr
        except subprocess.TimeoutExpired as e:
            rc=124;out=str(e)
        a=audits(out)
        expected_count=len(re.findall(r"^\s*#print axioms\s+",dst.read_text(),re.M))
        clean=rc==0 and dst.with_suffix(".olean").is_file() and len(a)==expected_count and all(set(x)<=STANDARD for x in a.values()) and "sorryAx" not in out and "declaration uses 'sorry'" not in out
        return {"source":source.name,"sha256":sha,"returncode":rc,"seconds":round(time.monotonic()-begin,3),"qualified":clean,"axioms":a,"expected_audits":expected_count,"output":out[-16000:],"olean_sha256":digest(dst.with_suffix(".olean")) if clean else None,"dependency_oleans":dep_hashes,"lean_options":options}
    def record(result):
        report["modules"][result["source"]]=result;checkpoint();return result["qualified"]
    if shards:
        if start!=0 or stop is not None or limit is not None:raise ValueError("assembly imports cannot be mixed with range")
        report["modules"],report["imported_shard_receipt_sha256"]=import_shards(shards,report,manifest,lab,generated,work)
        checkpoint()
    else:
        chunks=select_chunks(manifest["chunks"],start,stop,limit)
        report["chunk_range"]=[start,start+len(chunks)]
        checkpoint()
        for j,name in enumerate(CORE[:2]):
            if not record(compile_source(lab/"lean"/name,dependencies=CORE[:j])):return report
        if not record(compile_source(generated/CORE[2],manifest["trace_source_sha256"],CORE[:2])):return report
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
            futures=[pool.submit(compile_source,generated/c["file"],c["sha256"],CORE) for c in chunks]
            for f in concurrent.futures.as_completed(futures):record(f.result())
        if not all(report["modules"][x["file"]]["qualified"] for x in chunks):return report
        report["qualified_shard"]=True
        checkpoint()
        if len(chunks)!=len(manifest["chunks"]):return report
    if not record(compile_source(generated/"RowTraceAssembly.lean",manifest["assembly_sha256"],(*CORE,*[c["file"] for c in manifest["chunks"]]))):return report
    semantic=[]
    for name in ("HodgePackedTraceStructure","HodgePackedBitLaws","HodgePackedModularDot"):
        file=name+".lean"
        if not record(compile_source(lab/"lean"/file,dependencies=(*CORE,*semantic))):return report
        semantic.append(file)
    if not project:return report
    for name in ("HodgePackedAtomSoundness","HodgePackedRowTraceSoundness"):
        file=name+".lean"
        source=lab/"lean"/file
        if not source.is_file():source=lab/"lean"/"drafts"/file
        if not record(compile_source(source,dependencies=(*CORE,*semantic))):return report
        semantic.append(file)
    report["qualified_full_minor"]=record(compile_source(generated/"RowTraceDeterminant.lean",manifest["endpoint_sha256"],(*CORE,*semantic,"RowTraceAssembly.lean",*[c["file"] for c in manifest["chunks"]])))
    checkpoint();return report

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--lean",required=True);p.add_argument("--lab",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--generated",type=Path,required=True);p.add_argument("--prime",type=int,choices=(2,3),required=True)
    p.add_argument("--work",type=Path,required=True);p.add_argument("--mathlib-project",type=Path)
    p.add_argument("--jobs",type=int,default=1);p.add_argument("--timeout",type=int,default=180);p.add_argument("--limit",type=int)
    p.add_argument("--start",type=int,default=0);p.add_argument("--stop",type=int);p.add_argument("--import-shard",type=Path,action="append",default=[])
    a=p.parse_args()
    if not 1<=a.jobs<=4 or a.timeout<=0 or (a.limit is not None and a.limit<=0):p.error("invalid bounded execution parameters")
    r=run(a.lean,a.lab,a.generated,a.prime,a.work,a.mathlib_project,a.jobs,a.timeout,a.limit,a.start,a.stop,a.import_shard)
    print(json.dumps({"prime":a.prime,"qualified_full_minor":r["qualified_full_minor"],"qualified_shard":r.get("qualified_shard",False),"qualified_modules":sum(m["qualified"] for m in r["modules"].values()),"receipt":str(a.work/"receipt.json")}))
    raise SystemExit(0 if r["qualified_full_minor"] or (r.get("qualified_shard") and len(r.get("chunk_range",[]))==2 and (a.start!=0 or a.stop is not None or a.limit is not None)) else 1)
