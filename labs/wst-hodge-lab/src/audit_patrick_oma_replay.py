"""Replay pinned external Hodge modules and the WST concrete OMA R2 adapter.

External sources are supplied as read-only directories (not vendored).
Uses the existing Lean 4.35.0/Mathlib project and a temporary build directory.
"""
import argparse,hashlib,json,os,subprocess,tempfile
from pathlib import Path

PATRICK_COMMIT="d85ca204ce81d2c4cf3314458c5ad6ee1ef4048d"
PATRICK={
    "HodgeConjecture/HodgeAnnihilatorArithmetic.lean":"ff9d855e08d67af4fc694ee74752636037a90d0b",
    "HodgeConjecture/HodgeAnnihilatorClosure.lean":"a9a3f3d9b9f013d46ca1c6e6afc39a0fde28cbdb",
    "HodgeConjecture/FiniteSearchReduction.lean":"a51e96e4266e5d438e976b9da95a620854a93937",
    "HodgeConjecture/OMAR2Reduction.lean":"0ba7e37174d2508f55afe1a2f055f2d30d7c58c5",
}
OMA={
    "OMAStatements/S_wp_hodge_conjecture.lean":("statements/wp-hodge-conjecture.lean","3a83d9fa72d8630839eee225f00391912cac7dac"),
    "OMAReductions/R_wp_hodge_conjecture_R2.lean":("reductions/wp-hodge-conjecture.R2.lean","7b0280e074290122934c65030e3b17cc2b8d0f0d"),
}
DEPS={"mathlib":"56a005855ea17e0b0958f73ec801ae140b0a1679","plausible":"dfa4f38190d07c37e315953e08b90fe2d95b3c24","LeanSearchClient":"d6b4c7be5be75ec4917c873ac50c756dc1436372","importGraph":"a41f0e9a4dea23188ea9cc1c41ac9f8bbafe0b93","proofwidgets":"df72b022e558978a1c50264cfc4d7fec86fa8e04","aesop":"4a174c490d8707121c4a9290800489f105d85e07","Qq":"dce0ad79c486cb1fb504af04f953c3466b0c6db8","batteries":"66e469188fe07963e5cf666c7d4433f45b8131c5","Cli":"c24fe6078c630e89b489bffe59b3e20ac30d12c8"}
ROOT=Path(__file__).resolve().parent.parent
def blob(raw):return hashlib.sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest()
def capture(args,**kw):return subprocess.check_output(args,text=True,**kw).strip()

def run(patrick,oma,project):
    manifest=json.loads((project/"lake-manifest.json").read_text())
    assert {x["name"]:x["rev"] for x in manifest["packages"]}==DEPS
    for name,rev in DEPS.items():
        assert capture(["git","-C",str(project/".lake/packages"/name),"rev-parse","HEAD"])==rev,name
    lean=capture(["elan","which","lean"],cwd=project)
    version=capture([lean,"--version"])
    assert "version 4.35.0," in version,version
    path=capture(["lake","env","printenv","LEAN_PATH"],cwd=project)
    inputs=[]
    for n,h in PATRICK.items():inputs.append((n,patrick/"lean"/n,h))
    for n,(origin,h) in OMA.items():inputs.append((n,oma/origin,h))
    rows=[]
    with tempfile.TemporaryDirectory() as td:
        root=Path(td);env=dict(os.environ,LEAN_PATH=str(root)+":"+path)
        for n,src,h in inputs:
            raw=src.read_bytes();assert blob(raw)==h,(src,blob(raw),h)
            q=root/n;q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(raw)
            r=subprocess.run([lean,"-o",str(q.with_suffix(".olean")),str(q)],cwd=root,env=env,capture_output=True,text=True,timeout=180)
            rows.append({"module":n,"blob":h,"exit":r.returncode,"stdout":r.stdout.replace(td,"<staging>"),"stderr":r.stderr.replace(td,"<staging>")})
            if r.returncode:raise RuntimeError((n,r.stdout,r.stderr))
            print(n,"PASS",flush=True)
        adapter=ROOT/"lean/drafts/OMAExternalR2Adapter.lean"
        q=root/"OMAExternalR2Adapter.lean";q.write_bytes(adapter.read_bytes())
        r=subprocess.run([lean,"-o",str(q.with_suffix(".olean")),str(q)],cwd=root,env=env,capture_output=True,text=True,timeout=120)
        assert r.returncode==0,(r.stdout,r.stderr)
        rows.append({"module":q.name,"sha256":hashlib.sha256(q.read_bytes()).hexdigest(),"exit":r.returncode,"stdout":r.stdout.replace(td,"<staging>"),"stderr":r.stderr.replace(td,"<staging>")})
        q=root/"Audit.lean";q.write_text("""import HodgeConjecture.HodgeAnnihilatorClosure
import HodgeConjecture.FiniteSearchReduction
import OMAExternalR2Adapter
#print axioms HodgeConjecture.Arithmetic.determinantBezout
#print axioms HodgeConjecture.Arithmetic.closeFromBezout
#print axioms HodgeConjecture.FiniteReduction.FiniteSearchSystem.all_certified
#print axioms HodgeConjecture.FiniteReduction.FiniteSearchSystem.all_certified_at_shioda_cutoff
#print axioms HodgeConjecture.FiniteReduction.shiodaCutoff_small_degrees
#print axioms HodgeConjecture.OMAR2.target_of_R2
#print axioms WST.Hodge.ExternalOMAAdapter.conditional_oma_target
""")
        r=subprocess.run([lean,str(q)],cwd=root,env=env,capture_output=True,text=True,timeout=90)
        assert r.returncode==0,(r.stdout,r.stderr)
        assert "sorryAx" not in r.stdout and "ofReduceBool" not in r.stdout and "native_decide" not in r.stdout,r.stdout
        print(r.stdout,flush=True)
        return {"schema":"wst-hodge-external-oma-r2-replay/v1","patrick_repository":"patrickkelavag1994-spec/hodgeconjecture","patrick_commit":PATRICK_COMMIT,"oma_repository":"lefttosolve2/open-math-agents","lean_version":version,"dependencies":DEPS,"modules":rows,"axiom_audit":r.stdout,
                "scope":"conditional OMA target with H1/H2/H3 as explicit assumptions; upstream target has sorry but adapter axiom audit excludes sorryAx"}

if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--patrick",type=Path,required=True);p.add_argument("--oma",type=Path,required=True)
    p.add_argument("--project",type=Path,required=True);p.add_argument("--json-out",type=Path,required=True)
    a=p.parse_args();data=run(a.patrick.resolve(),a.oma.resolve(),a.project.resolve())
    a.json_out.write_text(json.dumps(data,sort_keys=True,separators=(",",":"))+"\n")
