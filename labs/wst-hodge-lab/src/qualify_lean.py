"""Compile lab Lean sources in an isolated scratch directory, pin source hashes
and audit printed axioms. No repo checkout, dependency install, or corpus writes.
A successful receipt qualifies only the statements actually in the source.
"""
from pathlib import Path
import argparse
import hashlib
import json
import os
import re
import subprocess
import tempfile
import time

STANDARD_AXIOMS = frozenset(("propext", "Classical.choice", "Quot.sound"))
AXIOM_LINE = re.compile(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])$", re.M)

def audit_axioms(source, stdout):
    expected = re.findall(r"^#print axioms\s+(\S+)\s*$", source, re.M)
    found = {}
    for name, names in AXIOM_LINE.findall(stdout):
        found[name] = sorted(x.strip() for x in names.split(",") if x.strip())
    missing = [n for n in expected if not any(k==n or k.endswith("."+n) for k in found)]
    unexpected = sorted({a for axioms in found.values() for a in axioms if a not in STANDARD_AXIOMS})
    # Reject a vacuous receipt for sources not explicitly printing axioms.
    return {"expected_count":len(expected), "printed_count":len(found), "axioms":found,
            "missing":missing,"unexpected_axioms":unexpected,
            "passed":bool(expected) and not missing and not unexpected}

def run(source,lean,mathlib_project=None,timeout=120,dependencies=()):
    source=Path(source); data=source.read_bytes(); text=data.decode()
    lean=os.path.abspath(os.path.expanduser(str(lean)))
    env=os.environ.copy()
    # Do not accidentally import unrelated ambient Lean modules.
    env.pop("LEAN_PATH",None)
    if mathlib_project:
        base=Path(mathlib_project).resolve()
        paths=sorted(p for p in (base/".lake/packages").glob("*/.lake/build/lib/lean") if p.is_dir())
        if (base/".lake/build/lib/lean").is_dir():paths.append(base/".lake/build/lib/lean")
        env["LEAN_PATH"]=os.pathsep.join(str(p) for p in paths)
    version=subprocess.check_output([lean,"--version"],text=True,timeout=20).strip()
    dep_receipts=[]
    with tempfile.TemporaryDirectory(prefix="wst-hodge-lean-") as tmp:
        env["LEAN_PATH"]=os.pathsep.join([tmp]+([env["LEAN_PATH"]] if env.get("LEAN_PATH") else []))
        seen={source.name}
        for dep in dependencies:
            dep=Path(dep)
            if dep.name in seen:raise ValueError("duplicate module basename")
            seen.add(dep.name); b=dep.read_bytes(); q=Path(tmp)/dep.name; q.write_bytes(b)
            t=time.monotonic()
            try:
                d=subprocess.run([lean,"-o",str(q.with_suffix(".olean")),str(q)],cwd=tmp,capture_output=True,text=True,timeout=timeout,env=env)
                rc,out,err=d.returncode,d.stdout,d.stderr
            except subprocess.TimeoutExpired as d:
                rc,out,err=124,str(d.stdout),"dependency timeout"
            a=audit_axioms(b.decode(),out); ok=rc==0 and a["passed"] and "sorry" not in (out+err).lower()
            dep_receipts.append({"source":dep.name,"source_sha256":hashlib.sha256(b).hexdigest(),"returncode":rc,
                                 "seconds":round(time.monotonic()-t,3),"stdout":out,"stderr":err,"axiom_audit":a,"qualified":ok})
            if not ok:
                return {"schema":"wst-hodge-lean-qualification/v1","source":source.name,
                        "source_sha256":hashlib.sha256(data).hexdigest(),"lean_version":version,
                        "returncode":rc or 1,"seconds":0,"stdout":"","stderr":"dependency qualification failed",
                        "dependencies":dep_receipts,"qualified":False}
        p=Path(tmp)/source.name;p.write_bytes(data)
        t=time.monotonic()
        try:
            r=subprocess.run([lean,str(p)],cwd=tmp,capture_output=True,text=True,timeout=timeout,env=env)
            rc,out,err=r.returncode,r.stdout,r.stderr
        except subprocess.TimeoutExpired as r:
            def decode(x):return x.decode(errors="replace") if isinstance(x,bytes) else x or ""
            rc,out,err=124,decode(r.stdout),decode(r.stderr)+"\nLean timeout"
    proof_audit=audit_axioms(text,out)
    return {"schema":"wst-hodge-lean-qualification/v1","source":source.name,"source_sha256":hashlib.sha256(data).hexdigest(),
            "lean_version":version,"returncode":rc,"seconds":round(time.monotonic()-t,3),"stdout":out,"stderr":err,
            "axiom_audit":proof_audit,"dependencies":dep_receipts,"qualified":rc==0 and proof_audit["passed"] and "sorry" not in out.lower() and "sorry" not in err.lower(),
            "scope":"only source statements, not unformalized geometric comparison or Hodge theorem"}

if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source",type=Path);parser.add_argument("--lean",required=True)
    parser.add_argument("--mathlib-project");parser.add_argument("--dependency",action="append",type=Path,default=[]);parser.add_argument("--timeout",type=int,default=120)
    parser.add_argument("--output",type=Path,required=True);args=parser.parse_args()
    result=run(args.source,args.lean,args.mathlib_project,args.timeout,args.dependency)
    args.output.write_text(json.dumps(result,sort_keys=True,indent=2)+"\n")
    print(json.dumps({k:result[k] for k in ("source","returncode","seconds","qualified")}))
    raise SystemExit(0 if result["qualified"] else 1)
