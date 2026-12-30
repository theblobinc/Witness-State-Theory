"""Explicitly run the pinned, reviewed upstream checker in a dedicated checkout.

Do not run untrusted Lean or upstream scripts in a privileged environment.
The checker may communicate with the upstream service: opt-in is required.
"""
import hashlib
import json
import os
import re
import subprocess
import time
from pathlib import Path
from problem_discovery import problem_id
from lease_manager import write_json

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def approved_checkout(checkout, commit):
    p=Path(checkout).resolve()
    if not re.fullmatch(r"[0-9a-f]{40}",commit):
        raise ValueError("need full reviewed client commit")
    def git(*args):
        return subprocess.check_output(["git","-C",str(p),*args],text=True).strip()
    if git("rev-parse","HEAD")!=commit:
        raise ValueError("checkout not at reviewed commit")
    if git("status","--porcelain","--untracked-files=all","--","tools"):
        raise ValueError("checker tools modified")
    tool=p/"tools/oma.sh"
    if not tool.is_file() or tool.is_symlink(): raise ValueError("missing regular checker")
    return p

FORMAL_COMMIT="9097e2f90e66d2f6244209cb1c07f7120d17ec53"
EXPECTED_TOOLCHAIN="leanprover/lean4:v4.33.1"

def toolchain_path(p):
    fc=p/".oma/formal-conjectures"
    path=fc/"lean-toolchain"
    if not path.is_file() or path.is_symlink():
        raise ValueError("missing dedicated formal-conjectures checkout")
    def git(*args):
        return subprocess.check_output(["git","-C",str(fc),*args],text=True).strip()
    if git("rev-parse","HEAD")!=FORMAL_COMMIT or git("status","--porcelain","--untracked-files=no"):
        raise ValueError("formal-conjectures revision or tracked files differ from pin")
    if path.read_text().strip()!=EXPECTED_TOOLCHAIN:
        raise ValueError("Lean toolchain does not match reviewed upstream pin")
    return path

def check(checkout, commit, ident, dest, allow_client=False):
    if not allow_client: raise ValueError("explicit reviewed-client permission required")
    problem_id(ident)
    p=approved_checkout(checkout,commit)
    relative=Path("proofs")/(ident+".lean")
    proof=p/relative
    if not proof.is_file() or proof.is_symlink() or proof.resolve().parent!=(p/"proofs").resolve():
        raise ValueError("missing regular proof")
    pin=toolchain_path(p)
    before=sha(proof)
    write_json(dest,{"id":ident,"accepted":False,"scope":"check in progress or failed"})
    verdict=p/".oma/verdict.json"
    old=verdict.stat().st_mtime_ns if verdict.exists() else 0
    start=time.time_ns()
    # Drop inherited OMA overrides, GitHub tokens, and arbitrary shell startup variables.
    env={k:os.environ[k] for k in ("HOME","USER","LOGNAME","LANG","LC_ALL") if k in os.environ}
    env["PATH"]=str(Path.home()/".elan/bin")+":/usr/local/bin:/usr/bin:/bin"
    env["OMA_SANDBOX"]="on"
    run=subprocess.run(["/bin/bash","tools/oma.sh","check",ident],cwd=p,env=env,capture_output=True,text=True,timeout=900)
    fresh=verdict.is_file() and verdict.stat().st_mtime_ns>old and verdict.stat().st_mtime_ns>=start-1_000_000_000
    v=json.loads(verdict.read_text()) if fresh else {}
    target=v.get("file")
    exact= isinstance(target,str) and (p/target).resolve()==proof.resolve()
    accepted=run.returncode==0 and fresh and v.get("verdict")=="accepted" and exact and sha(proof)==before
    result={"id":ident,"client_commit":commit,"proof_sha256":before,"formal_conjectures_commit":FORMAL_COMMIT,"toolchain_sha256":sha(pin),"checker_sha256":sha(p/"tools/oma.sh"),"accepted":accepted,"rc":run.returncode,"fresh_verdict":fresh,"checked_file":str(relative),"stdout":run.stdout[-12000:],"stderr":run.stderr[-12000:],"checked_at":time.time(),"scope":"upstream checker; not upstream merge"}
    write_json(dest,result)
    return result
