"""Run the existing source-bound qualification checker on isolated copies.

Use from a pinned Git checkout with the matching Lean/Mathlib project.
No fetch, install, shared-worktree modification or promotion of drafts.
The output must be a caller-chosen scratch/result path.
"""
import argparse,hashlib,json
from pathlib import Path
from qualify_lean import run

PLAN={
    "HodgeDivisorRRBridge":(),
    "HodgeEvaluationRankBridge":(),
    "HodgeHigherConeSupport":(),
    "HodgeIntegralSpanningBridge":(),
    "HodgePhamEvaluation":(),
    "HodgeProjectiveOverlap":(),
    "HodgeCycleClassBridge":(),
    "HodgeCertificateInterpreter":(),
    "HodgeCertificateSmoke":("HodgeCertificateInterpreter",),
    "HodgeUnimodularCoordinates":(),
    "HodgeOverlapCoordinateRing":(),
    "HodgeFourierAnnihilator":(),
    "HodgeFourierNormData":(),
    "HodgePackedAtomSoundness":("HodgePackedAtom",),
    "HodgePackedRowTraceSoundness":("HodgePackedAtom","HodgePackedRowTrace","HodgePackedAtomSoundness"),
    "HodgeDeterminantAnnihilator":(),
    "HodgePackedRowPilot2":("HodgePackedAtom","HodgePackedRowTrace"),
    "HodgePackedRowPilot3":("HodgePackedAtom","HodgePackedRowTrace"),
}
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def batch(lab,lean,mathlib_project,timeout,names=None):
    lab=Path(lab)
    chosen=list(PLAN) if names is None else list(dict.fromkeys(names))
    results={}
    for name in chosen:
        if name not in PLAN:raise ValueError("unknown module "+name)
        p=lab/"lean"/(name+".lean") if (lab/"lean"/(name+".lean")).is_file() else lab/"lean"/"drafts"/(name+".lean")
        deps=[lab/"lean"/(d+".lean") if (lab/"lean"/(d+".lean")).is_file() else lab/"lean"/"drafts"/(d+".lean") for d in PLAN[name]]
        try:
            # run() independently compiles named dependencies in a temporary
            # directory, pins exact hashes, audits axioms and rejects sorry.
            r=run(p,lean,mathlib_project,timeout,deps)
        except Exception as exc:
            r={"source":p.name,"source_sha256":digest(p) if p.is_file() else None,
               "qualified":False,"error":str(exc)}
        results[name]=r
    return {"schema":"wst-hodge-draft-batch/v1",
            "total":len(results),"qualified_count":sum(r["qualified"] for r in results.values()),
            "results":results,
            "scope":"Only statements in the exact source/dependency hashes; no proof of uninstantiated geometry."}
if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--lab",type=Path,default=Path(__file__).resolve().parents[1])
    p.add_argument("--lean",required=True)
    p.add_argument("--mathlib-project",required=True)
    p.add_argument("--timeout",type=int,default=180)
    p.add_argument("--only",action="append",choices=PLAN)
    p.add_argument("--output",type=Path,required=True)
    a=p.parse_args()
    r=batch(a.lab,a.lean,a.mathlib_project,a.timeout,a.only)
    a.output.write_text(json.dumps(r,sort_keys=True,indent=2)+"\n")
    print(json.dumps({"qualified":r["qualified_count"],"total":r["total"],
          "modules":{k:v["qualified"] for k,v in r["results"].items()}}))
    raise SystemExit(0 if r["qualified_count"]==r["total"] else 1)
