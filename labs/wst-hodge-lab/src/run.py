"""Bounded, deterministic, source-bound witness generation; no deployment authority."""
from pathlib import Path
import argparse, datetime, hashlib, json, os, subprocess, sys
from characters import census
from geometry import plane,projector
ROOT=Path(__file__).resolve().parents[1]
def canonical(obj): return json.dumps(json.loads(json.dumps(obj)),sort_keys=True,separators=(",",":")).encode()
def digest(data): return hashlib.sha256(data).hexdigest()
def source_digest():
    return digest(canonical({str(p.relative_to(ROOT)):digest(p.read_bytes()) for p in sorted((ROOT/"src").glob("*.py"))}))
def atomic(path,data):
    path.parent.mkdir(parents=True,exist_ok=True)
    tmp=path.with_name(path.name+"."+str(os.getpid())+".tmp")
    tmp.write_bytes(data); os.replace(tmp,path)
def task(lane):
    if lane=="sextic-census": return census(6)
    if lane=="linear-plane": return plane()
    if lane=="rational-projector": return {"examples":[projector(a) for a in [(1,5,1,5,1,5),(3,3,3,3,3,3),(1,1,4,4,4,4)]]}
    if lane=="analytic-qcr":
        return json.loads(subprocess.check_output([sys.executable,str(ROOT/"src/qcr_certificate_verifier.py")],timeout=30))
    if lane=="cycle-intersection":
        from cycle_certificates import project_support
        return project_support()
    if lane=="fermat-frontier":
        from frontier import sweep
        return sweep()
    raise ValueError(lane)
LANES=("sextic-census","linear-plane","rational-projector","analytic-qcr","cycle-intersection","fermat-frontier")
def run(lane, force=False):
    source=source_digest()
    key=digest(canonical({"lab":"wst-hodge-lab","lane":lane,"source_sha256":source}))
    path=ROOT/"witnesses"/(key+".json")
    if path.exists() and not force:
        prior=json.loads(path.read_text())
        if prior["claim_id"]!=key or prior["source_sha256"]!=source or prior["result_sha256"]!=digest(canonical(prior["result"])) or prior["status"]!="passed":
            raise RuntimeError("cached witness validation failed")
        return prior
    payload=task(lane); replay=task(lane)
    if canonical(payload)!=canonical(replay): raise RuntimeError("independent process-local replay mismatch")
    key=digest(canonical({"lab":"wst-hodge-lab","lane":lane,"source_sha256":source}))
    obj={"schema":"wst-hodge-evidence/v1","lab":"wst-hodge-lab","lane":lane,"evidence_kind":"finite_exact_replay",
        "claim_id":key,"source_sha256":source,"result_sha256":digest(canonical(payload)),"status":"passed",
        "kernel_verified":False,"geometric_bridge_verified":False,"production_authority":False,
        "replay":"fresh deterministic recomputation; not independent formal proof","verified_at":datetime.datetime.now(datetime.timezone.utc).isoformat(),"result":payload}
    path=ROOT/"witnesses"/(key+".json")
    if path.exists():
        prior=json.loads(path.read_text())
        if prior["result_sha256"]!=obj["result_sha256"]:raise RuntimeError("existing witness conflict")
        return prior
    atomic(path,json.dumps(obj,indent=2,sort_keys=True).encode()+b"\n")
    return obj
def main():
    p=argparse.ArgumentParser();p.add_argument("--lane",choices=LANES);p.add_argument("--force",action="store_true");a=p.parse_args()
    results=[run(lane,a.force) for lane in ([a.lane] if a.lane else LANES)]
    summary={"lab":"wst-hodge-lab","lanes":[{"lane":x["lane"],"claim_id":x["claim_id"],"result_sha256":x["result_sha256"],"status":x["status"]} for x in results],"kernel_verified":False,"geometric_bridge_verified":False}
    atomic(ROOT/"results"/"latest.json",json.dumps(summary,indent=2).encode()+b"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
