"""Replay the exact upstream OMA H2 blob with the documented Mathlib port.

The upstream Apache-2.0 source is fetched by Git blob, not vendored.
The compatibility diff changes proof/API implementations, not H2's statement.
"""
import argparse, base64, hashlib, json, os, re, subprocess, tempfile, urllib.request
from pathlib import Path
from audit_patrick_oma_replay import DEPS, blob, capture

ROOT=Path(__file__).resolve().parent.parent
PATCH=ROOT/"src/patches/oma-h2-lean435.patch"
ADAPTER=ROOT/"lean/drafts/OMAExternalH2Adapter.lean"
SOURCES={
 "OMAStatements/S_wp_hodge_conjecture.lean":("lefttosolve2/open-math-agents","3a83d9fa72d8630839eee225f00391912cac7dac"),
 "OMAReductions/R_wp_hodge_conjecture_R2.lean":("lefttosolve2/open-math-agents","7b0280e074290122934c65030e3b17cc2b8d0f0d"),
 "HodgeConjecture/OMAR2Reduction.lean":("patrickkelavag1994-spec/hodgeconjecture","0ba7e37174d2508f55afe1a2f055f2d30d7c58c5"),
 "OMAProofs/P_wp_hodge_conjecture_R2_H2.lean":("lefttosolve2/open-math-agents","9831cb8d80bdf16b753c43f948796d0502a3d813")}
ALLOWED={"propext","Classical.choice","Quot.sound"}

def get(name,repo,sha,sources):
 if sources: raw=(sources/name).read_bytes()
 else:
  req=urllib.request.Request(f"https://api.github.com/repos/{repo}/git/blobs/{sha}",headers={"User-Agent":"WST-Hodge-audit"})
  with urllib.request.urlopen(req,timeout=30) as r: raw=base64.b64decode(json.load(r)["content"])
 if blob(raw)!=sha:raise ValueError("Git blob mismatch: "+name)
 return raw

def run(project,sources):
 manifest=json.loads((project/"lake-manifest.json").read_text())
 assert {p["name"]:p["rev"] for p in manifest["packages"]}==DEPS
 for name,rev in DEPS.items():
  assert capture(["git","-C",str(project/".lake/packages"/name),"rev-parse","HEAD"])==rev
 lean=capture(["elan","which","lean"],cwd=project)
 version=capture([lean,"--version"]);assert "version 4.35.0," in version
 path=capture(["lake","env","printenv","LEAN_PATH"],cwd=project)
 with tempfile.TemporaryDirectory(prefix="wst-h2-port-") as td:
  p=Path(td);env=dict(os.environ,LEAN_PATH=td+":"+path)
  for name,(repo,sha) in SOURCES.items():
   f=p/name;f.parent.mkdir(exist_ok=True,parents=True);f.write_bytes(get(name,repo,sha,sources))
  h2=p/"H2Compat.lean"
  h2.write_bytes((p/list(SOURCES)[-1]).read_bytes())
  subprocess.run(["patch","--batch","--fuzz=0","-p0","-i",str(PATCH)],cwd=p,check=True)
  mods=list(SOURCES)[:3]
  for name in ("OMAExternalR2Adapter.lean","OMAExternalH2Adapter.lean"):
   (p/name).write_bytes((ROOT/"lean/drafts"/name).read_bytes())
  mods+=["OMAExternalR2Adapter.lean","H2Compat.lean","OMAExternalH2Adapter.lean"]
  rows=[]
  for name in mods:
   r=subprocess.run([lean,"-o",str(Path(name).with_suffix(".olean")),name],cwd=p,env=env,capture_output=True,text=True,timeout=600)
   out=r.stdout+r.stderr
   assert r.returncode==0,(name,out)
   rows.append({"module":name,"sha256":hashlib.sha256((p/name).read_bytes()).hexdigest(),"exit":r.returncode})
  axioms={n:sorted(a.strip() for a in ax.split(",")) for n,ax in re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]",out)}
  assert set(axioms)=={"OMA.solution","WST.Hodge.ExternalOMAAdapter.conditional_H1_H3"}
  assert all(set(a)<=ALLOWED for a in axioms.values()),axioms
  return {"schema":"wst-oma-h2-compat-replay-v1","lean":version,"dependencies":DEPS,
          "source_blobs":SOURCES,"patch_sha256":hashlib.sha256(PATCH.read_bytes()).hexdigest(),
          "modules":rows,"axioms":axioms,"H2_kernel_verified":True,
          "scope":"Patched H2 only; general OMA target conditional on H1 and H3."}

if __name__=="__main__":
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument("--project",type=Path,required=True)
 p.add_argument("--sources",type=Path)
 p.add_argument("--json-out",type=Path,required=True)
 a=p.parse_args()
 a.json_out.write_text(json.dumps(run(a.project.resolve(),a.sources.resolve() if a.sources else None),indent=2)+"\n")
