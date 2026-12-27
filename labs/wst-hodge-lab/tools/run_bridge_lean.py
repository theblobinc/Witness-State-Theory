#!/usr/bin/env python3
"""Qualify bridge candidates on an already authorized Lean/Mathlib worker.

Does not install anything, alter the shared cache, or update the existing
geometry receipt. Run only on the assigned Lean execution lane.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile
from datetime import datetime, timezone

ROOT=Path(__file__).resolve().parents[1]
MODULES=("HodgeMonicTower","HodgeRationalFourier","HodgeFrontierMultiplicity")

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument("--lean",required=True,type=Path)
    a.add_argument("--mathlib-project",required=True,type=Path)
    a.add_argument("--receipt",required=True,type=Path)
    a.add_argument("--timeout",type=int,default=180)
    args=a.parse_args()
    lean=args.lean.resolve(strict=True)
    project=args.mathlib_project.resolve(strict=True)
    libs=[project/".lake/build/lib/lean",*sorted(project.glob(".lake/packages/*/.lake/build/lib/lean"))]
    if not any((p/"Mathlib.olean").is_file() for p in libs):
        raise SystemExit("existing Mathlib cache required")
    sources={n:ROOT/"lean"/(n+".lean") for n in MODULES}
    manifest={n:sha(p) for n,p in sources.items()}
    version=subprocess.check_output([str(lean),"--version"],text=True,timeout=15).strip()
    report={"schema":"wst-hodge-bridge-qualification/v1","lean":version,
            "mathlib_manifest_sha256":sha(project/"lake-manifest.json"),
            "source_sha256":manifest,"runner_sha256":sha(Path(__file__)),
            "modules":{},"full_geometric_formalization":False}
    expected={"HodgeMonicTower":6,"HodgeRationalFourier":3,"HodgeFrontierMultiplicity":6}
    with tempfile.TemporaryDirectory(prefix="hodge-bridge-lean-") as temp:
        work=Path(temp)
        env={**os.environ,"LEAN_PATH":os.pathsep.join(map(str,[work,*libs]))}
        for name,source in sources.items():
            copy=work/source.name
            copy.write_bytes(source.read_bytes())
            if sha(copy)!=manifest[name]:
                raise RuntimeError("source changed before compilation")
            try:
                p=subprocess.run([str(lean),"-o",str(work/(name+".olean")),str(copy)],
                    cwd=work,env=env,capture_output=True,text=True,timeout=args.timeout)
                output=p.stdout+p.stderr
                audits=[line for line in output.splitlines() if "depends on axioms" in line or "does not depend on any axioms" in line]
                # Reject missing audits, sorry and nonstandard axiom dependencies.
                permitted={"propext","Classical.choice","Quot.sound"}
                import re
                axiom_sets=[re.search(r"\[([^\]]*)\]",line) for line in audits if "depends on axioms" in line]
                clean=all(m and set(x.strip() for x in m.group(1).split(",") if x.strip())<=permitted for m in axiom_sets)
                passed=p.returncode==0 and len(audits)==expected[name] and clean and "sorryAx" not in output and "declaration uses 'sorry'" not in output
                report["modules"][name]={"status":"passed" if passed else "failed","exit_code":p.returncode,"axiom_audits":audits,"output":output[-16000:]}
            except subprocess.TimeoutExpired:
                report["modules"][name]={"status":"timeout"}
    if any(sha(p)!=manifest[n] for n,p in sources.items()):
        raise RuntimeError("source changed during qualification")
    report["status"]="passed" if all(x["status"]=="passed" for x in report["modules"].values()) else "failed"
    report["timestamp"]=datetime.now(timezone.utc).isoformat()
    dest=args.receipt.resolve()
    if dest.exists():
        raise SystemExit("choose a new receipt filename; existing receipts are immutable")
    with dest.open("x") as f:
        json.dump(report,f,indent=2)
        f.write("\n")
    print(report["status"],dest)
    return int(report["status"]!="passed")

if __name__=="__main__":
    raise SystemExit(main())
