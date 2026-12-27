"""Bounded paired rank/exact qualification for the renamed modulo-2 minor.

The historical modulo-3 sources retain their names. This lane rechecks the
renamed modulo-2 sources; original isolated .olean files are never relabeled.
Outputs are source-bound receipts and actual Lean artifacts, not a geometry proof.
"""
import argparse
import concurrent.futures
import json
import os
from pathlib import Path
import re
import subprocess
import time
import threading

from qualify_row_trace import STANDARD, audits, digest, select_chunks
from qualify_exact_minor_binding import artifact, copy_artifact, read_json

CORE = ("HodgePackedAtom.lean", "HodgePackedRowTrace.lean",
        "HodgePackedInputBinding.lean", "HodgePackedListAssembly.lean",
        "HodgePackedExactRows.lean", "SexticP2RowTraceData.lean")
RANK_ASSEMBLY = "SexticP2RowTraceAssembly.lean"
EXACT_ASSEMBLY = "SexticP2ExactMinorAssembly.lean"

def validate(lab, generated):
    published = lab/"witnesses/prime2-namespace-map.json"
    m = read_json(published)
    if read_json(generated/"namespace-map.json") != m or m["prime"] != 2:
        raise ValueError("unpublished namespace map")
    rank = read_json(lab/"witnesses/packed-row-trace-manifest.json")["2"]
    exact = read_json(lab/"witnesses/exact-minor-binding-manifest.json")["2"]
    if (m["n"] != rank["n"] or m["n"] != exact["n"]
        or m["literal_packed_sha256"] != rank["initial_sha256"]
        or m["literal_exact_sha256"] != exact["exact_minor_sha256"]):
        raise ValueError("namespace map literal mismatch")
    original = {c["file"]: c["sha256"] for c in rank["chunks"]+exact["chunks"]}
    original.update({"RowTraceData.lean":rank["trace_source_sha256"],
                     "RowTraceAssembly.lean":rank["assembly_sha256"],
                     "RowTraceDeterminant.lean":rank["endpoint_sha256"],
                     "ExactMinorAssembly.lean":exact["assembly_sha256"]})
    mapping={}
    for record in m["modules"]:
        old,new=record["original"],record["renamed"]
        if old not in original or new!="SexticP2"+old or new in mapping or record["original_sha256"]!=original[old]:
            raise ValueError("invalid namespace mapping")
        if digest(generated/new)!=record["renamed_sha256"]:
            raise ValueError("namespaced source hash mismatch: "+new)
        mapping[new]=record["renamed_sha256"]
    if set(mapping)!={"SexticP2"+k for k in original}:
        raise ValueError("incomplete namespace map")
    if len(rank["chunks"])!=len(exact["chunks"]):
        raise ValueError("rank/exact chunk count mismatch")
    pairs=[]
    at=0
    for a,b in zip(rank["chunks"],exact["chunks"]):
        if a["start"]!=at or a["count"]<=0 or a["start"]!=b["start"] or a["count"]!=b["count"] or a["sha256"]!=b["rank_chunk_sha256"]:
            raise ValueError("rank/exact chunk mismatch")
        pairs.append({"start":at,"count":a["count"],
                      "rank":"SexticP2"+a["file"],"exact":"SexticP2"+b["file"]})
        at+=a["count"]
    if at!=m["n"]:
        raise ValueError("incomplete paired coverage")
    receipts=read_json(lab/"witnesses/lean-packed-list-qualification.json")["modules"]
    for name in CORE[:-1]:
        r=receipts[name]
        expected=digest(lab/"lean"/name)
        if not r["qualified"] or r["returncode"]!=0 or r["source_sha256"]!=expected:
            raise ValueError("unqualified core source: "+name)
        mapping[name]=expected
    return mapping,pairs

def import_shards(report, selected, mapping, directories, work):
    expected={k for x in selected for k in (x["rank"],x["exact"])}
    records={}
    origins=[]
    core_hashes=None
    for path in map(Path,directories):
        f=path/"receipt.json";r=read_json(f)
        if any(r.get(k)!=report[k] for k in ("schema","prime","map_sha256",
                  "runner_sha256","lean_version","lean_executable_sha256")):
            raise ValueError("namespace shard provenance mismatch")
        mods=r["modules"]
        chosen=[x for x in selected if all(mods.get(x[k],{}).get("qualified") is True for k in ("rank","exact"))]
        if not chosen:
            continue
        hashes={}
        for name in CORE:
            m=mods[name]
            if m["source"]!=name: raise ValueError("module name mismatch")
            source,olean=artifact(path,m,mapping[name],hashes)
            hashes[name]=m["olean_sha256"]
            copy_artifact(source,work/name,mapping[name])
            copy_artifact(olean,(work/name).with_suffix(".olean"),hashes[name])
            records[name]=m
        if core_hashes is not None and hashes!=core_hashes:
            raise ValueError("incompatible core artifacts")
        core_hashes=hashes
        for x in chosen:
            a,b=x["rank"],x["exact"]
            if a in records or b in records:
                raise ValueError("duplicate paired chunk")
            for name,deps in ((a,hashes),(b,{**hashes,a:mods[a]["olean_sha256"]})):
                m=mods[name]
                if m["source"]!=name: raise ValueError("module name mismatch")
                source,olean=artifact(path,m,mapping[name],deps)
                copy_artifact(source,work/name,mapping[name])
                copy_artifact(olean,(work/name).with_suffix(".olean"),m["olean_sha256"])
                records[name]=m
        origins.append({"receipt_sha256":digest(f),"starts":[x["start"] for x in chosen]})
    if set(records)!=expected|set(CORE):
        raise ValueError("missing qualified paired coverage")
    return records,origins

def run(lean,lab,generated,work,start=0,stop=None,jobs=1,timeout=750,shards=()):
    lean=Path(lean).resolve(strict=True)
    lab,generated,work=map(lambda x:Path(x).resolve(),(lab,generated,work))
    if not 1<=jobs<=4 or timeout<=0:raise ValueError("invalid bounds")
    mapping,pairs=validate(lab,generated)
    selected=select_chunks(pairs,start,stop)
    work.mkdir(parents=True,exist_ok=False)
    report={"schema":"wst-hodge-namespaced-minor-qualification/v1","prime":2,
            "map_sha256":digest(generated/"namespace-map.json"),
            "runner_sha256":digest(Path(__file__)),
            "lean_version":subprocess.check_output([str(lean),"--version"],text=True).strip(),
            "lean_executable_sha256":digest(lean),"chunk_range":[start,start+len(selected)],
            "modules":{},"qualified_shard":False,"qualified_full_input":False}
    env=dict(os.environ,LEAN_PATH=str(work))
    def checkpoint():
        f=work/"receipt.tmp";f.write_text(json.dumps(report,indent=2,sort_keys=True)+"\n");f.replace(work/"receipt.json")
    checkpoint()
    def compile_one(name,deps):
        source=(lab/"lean"/name) if name in CORE[:-1] else generated/name
        dst=work/name
        if digest(source)!=mapping[name]:raise ValueError("source changed: "+name)
        copy_artifact(source,dst,mapping[name])
        dep_hashes={x:digest((work/x).with_suffix(".olean")) for x in deps}
        options=["-DmaxHeartbeats=0"] if name==CORE[-1] else []
        t=time.monotonic()
        try:
            r=subprocess.run([str(lean),*options,"-o",str(dst.with_suffix(".olean")),str(dst)],
                             cwd=work,env=env,capture_output=True,text=True,timeout=timeout)
            rc,out=r.returncode,r.stdout+r.stderr
        except subprocess.TimeoutExpired as e:rc,out=124,str(e)
        a=audits(out);count=len(re.findall(r"^\s*#print axioms\s+",dst.read_text(),re.M))
        clean=(rc==0 and dst.with_suffix(".olean").is_file() and len(a)==count
               and all(set(v)<=STANDARD for v in a.values()) and "sorryAx" not in out
               and "declaration uses 'sorry'" not in out)
        return {"source":name,"sha256":mapping[name],"returncode":rc,"qualified":clean,
                "seconds":round(time.monotonic()-t,3),"expected_audits":count,"axioms":a,
                "output":out[-16000:],"olean_sha256":digest(dst.with_suffix(".olean")) if clean else None,
                "dependency_oleans":dep_hashes,"lean_options":options}
    lock=threading.Lock()
    def record(r):
        with lock:
            report["modules"][r["source"]]=r;checkpoint()
        return r["qualified"]
    def pair(x):
        a=compile_one(x["rank"],CORE)
        if record(a):
            record(compile_one(x["exact"],(*CORE,x["rank"])))
    if shards:
        report["modules"],report["imported_shards"]=import_shards(report,selected,mapping,shards,work)
        checkpoint()
    else:
        for i,name in enumerate(CORE):
            if not record(compile_one(name,CORE[:i])):return report
        with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
            futures=[pool.submit(pair,x) for x in selected]
            for f in concurrent.futures.as_completed(futures):
                f.result()
    report["qualified_shard"]=all(report["modules"].get(x[k],{}).get("qualified") is True for x in selected for k in ("rank","exact"))
    checkpoint()
    if not report["qualified_shard"] or len(selected)!=len(pairs):return report
    rank_names=tuple(x["rank"] for x in selected)
    exact_names=tuple(x["exact"] for x in selected)
    if not record(compile_one(RANK_ASSEMBLY,(*CORE,*rank_names))):return report
    report["qualified_full_input"]=record(compile_one(EXACT_ASSEMBLY,(*CORE,*rank_names,RANK_ASSEMBLY,*exact_names)))
    checkpoint()
    return report
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--lean",required=True);p.add_argument("--lab",default=Path(__file__).resolve().parents[1],type=Path)
    p.add_argument("--generated",type=Path,required=True);p.add_argument("--work",type=Path,required=True)
    p.add_argument("--start",type=int,default=0);p.add_argument("--stop",type=int)
    p.add_argument("--jobs",type=int,default=1);p.add_argument("--timeout",type=int,default=750)
    p.add_argument("--import-shard",type=Path,action="append",default=[])
    a=p.parse_args();r=run(a.lean,a.lab,a.generated,a.work,a.start,a.stop,a.jobs,a.timeout,a.import_shard)
    print(json.dumps({"range":r["chunk_range"],"qualified_shard":r["qualified_shard"],
                      "qualified_full_input":r["qualified_full_input"],"receipt":str(a.work/"receipt.json")}))
    raise SystemExit(0 if r["qualified_full_input"] or (r["qualified_shard"] and (a.start!=0 or a.stop is not None)) else 1)
