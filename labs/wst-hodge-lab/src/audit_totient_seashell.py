"""Reproduce the collaborator archive compatibility replay; source not vendored."""
import argparse,base64,hashlib,json,os,re,subprocess,tempfile,urllib.request,zipfile
from pathlib import Path
from audit_patrick_oma_replay import DEPS,blob,capture

ROOT=Path(__file__).resolve().parent.parent
ARCHIVE="8891de5333a2778c315fccfc3ae680588bed035eb14a334cb15af4fc3cdf8fcc"
SOURCE="13eb7aefe636aaeee1add40c083b8bc5169b8e02237252c95d310e4ac294bd26"
DEP="a51e96e4266e5d438e976b9da95a620854a93937"
PATCH=ROOT/"src/patches/totient-seashell-lean435.patch"

def run(archive,project,dependency):
 assert hashlib.sha256(archive.read_bytes()).hexdigest()==ARCHIVE
 with zipfile.ZipFile(archive) as z:
  raw=z.read("totient_seashell_lean/lean/HodgeConjecture/TotientSeashell.lean")
 assert hashlib.sha256(raw).hexdigest()==SOURCE
 if dependency: dep=dependency.read_bytes()
 else:
  req=urllib.request.Request(f"https://api.github.com/repos/patrickkelavag1994-spec/hodgeconjecture/git/blobs/{DEP}",headers={"User-Agent":"WST-Hodge-audit"})
  with urllib.request.urlopen(req,timeout=30) as r:dep=base64.b64decode(json.load(r)["content"])
 assert blob(dep)==DEP
 manifest=json.loads((project/"lake-manifest.json").read_text())
 assert {p["name"]:p["rev"] for p in manifest["packages"]}==DEPS
 for name,rev in DEPS.items():
  assert capture(["git","-C",str(project/".lake/packages"/name),"rev-parse","HEAD"])==rev
 lean=capture(["elan","which","lean"],cwd=project)
 version=capture([lean,"--version"]);assert "version 4.35.0," in version
 path=capture(["lake","env","printenv","LEAN_PATH"],cwd=project)
 with tempfile.TemporaryDirectory(prefix="wst-seashell-port-") as td:
  p=Path(td);(p/"HodgeConjecture").mkdir()
  files={"HodgeConjecture/FiniteSearchReduction.lean":dep,"HodgeConjecture/TotientSeashellCompat.lean":raw}
  for n,b in files.items():(p/n).write_bytes(b)
  subprocess.run(["patch","--batch","--fuzz=0","-p0","-i",str(PATCH)],cwd=p,check=True)
  env=dict(os.environ,LEAN_PATH=td+":"+path)
  for n in files:
   r=subprocess.run([lean,"-o",str(Path(n).with_suffix(".olean")),n],cwd=p,env=env,capture_output=True,text=True,timeout=300)
   out=r.stdout+r.stderr
   assert r.returncode==0,(n,out)
  axioms={n:sorted(a.strip() for a in ax.split(",")) for n,ax in re.findall(r"'([^']+)' depends on axioms: \[([^\]]+)\]",out)}
  assert len(axioms)==4 and all(set(a)<={"propext","Classical.choice","Quot.sound"} for a in axioms.values())
  return {"schema":"wst-totient-seashell-compat-v1","archive_sha256":ARCHIVE,"source_sha256":SOURCE,
          "dependency_git_blob":DEP,"patch_sha256":hashlib.sha256(PATCH.read_bytes()).hexdigest(),
          "patched_sources":{n:hashlib.sha256((p/n).read_bytes()).hexdigest() for n in files},
          "patched_exit":0,"axioms":axioms,"lean":version,"mathlib":DEPS["mathlib"],
          "scope":"Finite combinatorics; no Hodge closure."}

if __name__=="__main__":
 p=argparse.ArgumentParser(description=__doc__)
 p.add_argument("--archive",type=Path,required=True)
 p.add_argument("--project",type=Path,required=True)
 p.add_argument("--dependency",type=Path)
 p.add_argument("--json-out",type=Path,required=True)
 a=p.parse_args();a.json_out.write_text(json.dumps(run(a.archive.resolve(),a.project.resolve(),a.dependency),indent=2)+"\n")
