"""Explicit single-proof publication gate.
Never scheduled; requires exact separately approved proof and a qualified checker receipt.
"""
import argparse,json,os,shutil,subprocess,time
from pathlib import Path
from problem_discovery import problem_id
from lean_verify import approved_checkout, sha
from submission import prepare
from lease_manager import locked,write_json

def publication_preflight(checkout,ident,receipt,approved_sha,owner,confirm_external=False):
    if not confirm_external:raise ValueError("explicit external publication authorization required")
    problem_id(ident)
    if owner!="theblobinc":raise ValueError("wrong owner")
    v=json.loads(Path(receipt).read_text());p=approved_checkout(checkout,v["client_commit"])
    proof=p/"proofs"/(ident+".lean")
    if proof.is_symlink() or not proof.resolve().is_relative_to(p) or sha(proof)!=approved_sha:
        raise ValueError("wrong approved proof")
    gh=shutil.which("gh")
    if not gh:raise ValueError("GitHub CLI missing; identity cannot be verified")
    env={k:v for k,v in os.environ.items() if not k.startswith("OMA_")}
    who=subprocess.run([gh,"api","user","--jq",".login"],capture_output=True,text=True,env=env,timeout=30)
    if who.returncode or who.stdout.strip().lower()!=owner.lower():
        raise ValueError("authenticated GitHub identity does not match owner")
    state=p/".oma"
    if state.is_symlink():raise ValueError("unsafe client state")
    batch=state/"batch"
    if batch.exists() and any(batch.iterdir()):raise ValueError("existing client batch: inspect separately; never flush it")
    lease=state/"leases"/ident
    if not lease.is_file() or lease.is_symlink() or not lease.read_bytes().strip():
        raise ValueError("no recorded upstream lease; acquire/reconcile separately")
    # Only this proof may be a change, with no rename, staging of other data,
    # or unchanged published upstream proof. Do not inspect or disclose lease bytes.
    raw=subprocess.check_output(["git","-C",str(p),"status","--porcelain=v1","-z","--untracked-files=all"])
    rows=[x for x in raw.decode().split("\0") if x]
    expected="proofs/"+ident+".lean"
    if len(rows)!=1 or rows[0][3:]!=expected or rows[0][:2] not in ("??"," M","M ","MM","A "):
        raise ValueError("dedicated checkout must contain only the intended proof change")
    return p,env

def publish(checkout,ident,receipt,approved_sha,owner,dest,confirm_external=False):
    if not confirm_external:raise ValueError("explicit external publication authorization required")
    dest=Path(dest)
    with locked(dest.with_suffix(".lock"),blocking=False):
        if dest.exists():raise ValueError("prior publication attempt exists; reconcile manually, do not retry")
        p,env=publication_preflight(checkout,ident,receipt,approved_sha,owner,confirm_external)
        with locked(p/".oma/wst-answer-check.lock",blocking=False):
            # Re-run all receipt/age/hash/toolchain gates under the single-client lock.
            handoff=dest.with_name(dest.stem+".handoff.json")
            prepare(p,ident,receipt,handoff,approved_sha,owner)
            p,env=publication_preflight(p,ident,receipt,approved_sha,owner,confirm_external)
            env["OMA_SUBMIT"]="pr";env["OMA_SANDBOX"]="on"
            result={"id":ident,"owner":owner,"proof_sha256":approved_sha,"state":"attempt started; outcome unknown","time":time.time()}
            write_json(dest,result)
            try:
                r=subprocess.run(["/bin/bash","tools/oma.sh","submit",ident],cwd=p,env=env,capture_output=True,text=True,timeout=300)
                result.update({"rc":r.returncode,"state":"client returned; reconcile upstream PR/receipt, not accepted automatically","stdout":r.stdout[-4000:],"stderr":r.stderr[-2000:]})
            except (OSError,subprocess.TimeoutExpired):
                result["state"]="outcome unknown; reconcile upstream before retry"
            write_json(dest,result)
            return {"id":ident,"state":result["state"],"rc":result.get("rc"),"receipt":str(dest)}
def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("id");p.add_argument("--checkout",required=True,type=Path);p.add_argument("--receipt",required=True,type=Path)
    p.add_argument("--approved-proof-sha",required=True);p.add_argument("--owner",required=True);p.add_argument("--attempt",required=True,type=Path)
    p.add_argument("--confirm-external-publication",action="store_true")
    a=p.parse_args();print(json.dumps(publish(a.checkout,a.id,a.receipt,a.approved_proof_sha,a.owner,a.attempt,a.confirm_external_publication),indent=2))
if __name__=="__main__":main()
