"""Qualify a local immutable checker image with an upstream-owned proof replay.

This is an infrastructure smoke test, never a candidate, handoff, or submission.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re
import socket
import subprocess
import time

from lean_verify import FORMAL_COMMIT
from lease_manager import write_json

CLIENT = "9356e4118f8ba744ef59f28a282f25b087a11be7"
IMAGE_ID = re.compile(r"sha256:[0-9a-f]{64}")
DIGEST = re.compile(r"[0-9a-f]{64}")
PROFILE = "rootless-podman-no-network-drop-all-nnp-uid10001-v1"

# Work from the image's pinned existing proofs, never a private WST proof.
REPLAY = r"""
import hashlib,json,pathlib,re,subprocess,sys
root=pathlib.Path('/work/client')
paths=subprocess.check_output(['git','-C',str(root),'ls-files','-z','--','proofs/']).decode().split('\0')
pool=[]
for rel in paths:
    p=root/rel
    if not re.fullmatch(r'proofs/[A-Za-z0-9][A-Za-z0-9._-]{0,199}\.lean',rel) or p.is_symlink() or not p.is_file():
        continue
    b=p.read_bytes()
    if b and len(b)<16384 and b'OMA.solution' in b:
        pool.append((len(b),rel,p,b))
if not pool:
    raise SystemExit('no eligible upstream fixture')
_,rel,p,b=min(pool,key=lambda x:(x[0],x[1]))
sha=hashlib.sha256(b).hexdigest()
print(json.dumps({'kind':'upstream-fixture','id':p.stem,'path':rel,'sha256':sha}),flush=True)
sys.exit(subprocess.call([sys.executable,'/opt/wst-checker/entrypoint.py','check','--id',p.stem,'--sha256',sha,'--candidate',str(p)]))
"""

def runtime_args(image):
    if not IMAGE_ID.fullmatch(image):
        raise ValueError("exact local Podman image ID required")
    return ["podman", "run", "--rm", "--pull=never", "--network=none",
            "--cap-drop=ALL", "--security-opt=no-new-privileges", "--user=10001:10001",
            "--memory=8g", "--cpus=2", "--pids-limit=512"]

def validate_probe(probe):
    return (probe.get("ready") is True and probe.get("sandbox_rc")==0
            and probe.get("uid")==10001 and probe.get("client_commit")==CLIENT
            and probe.get("source_scope","full")=="full"
            and isinstance(probe.get("lean"),str) and "version 4.33.1" in probe["lean"])

def validate_replay(fixture, receipt):
    ident=fixture.get("id")
    digest=fixture.get("sha256","")
    if not isinstance(ident,str) or not re.fullmatch(r"[A-Za-z0-9][A-Za-z0-9._-]{0,199}",ident) or not isinstance(digest,str) or not DIGEST.fullmatch(digest):
        return False
    path="proofs/"+ident+".lean"
    return (fixture.get("path")==path and receipt.get("checked_file")==path
            and receipt.get("id")==ident and receipt.get("proof_sha256")==digest
            and receipt.get("accepted") is True and receipt.get("rc")==0
            and receipt.get("fresh_verdict") is True and receipt.get("client_commit")==CLIENT
            and receipt.get("formal_conjectures_commit")==FORMAL_COMMIT)

def validate_qualification(q,image,hostname=None):
    return (isinstance(image,str) and IMAGE_ID.fullmatch(image) is not None
            and q.get("schema")=="wst-lts-image-qualification-v1"
            and q.get("qualified") is True and q.get("image_id")==image
            and q.get("host")== (hostname or socket.gethostname())
            and q.get("profile")==PROFILE and q.get("rootless") is True
            and q.get("process_rc")==0
            and validate_probe(q.get("probe",{}))
            and validate_replay(q.get("fixture",{}),q.get("replay",{})))

def qualify(image,dest):
    runtime_args(image)
    rootless=subprocess.check_output(["podman","info","--format","{{.Host.Security.Rootless}}"],text=True,timeout=30).strip()=="true"
    actual=subprocess.check_output(["podman","image","inspect",image,"--format","{{.Id}}"],text=True,timeout=30).strip()
    if not rootless or actual.removeprefix("sha256:")!=image.removeprefix("sha256:"):
        raise ValueError("rootless runtime / immutable image check failed")
    out={"schema":"wst-lts-image-qualification-v1","qualified":False,"image_id":image,
         "host":socket.gethostname(),"rootless":rootless,"profile":PROFILE,
         "checked_at":time.time(),"scope":"existing upstream proof replay only; no credit or submission"}
    write_json(dest,out)
    try:
        p=subprocess.run(runtime_args(image)+["--entrypoint","/usr/bin/python3",image,"-c",REPLAY],
                         capture_output=True,text=True,timeout=1200)
        entries=[]
        for line in p.stdout.splitlines():
            try:
                x=json.loads(line)
                if isinstance(x,dict): entries.append(x)
            except ValueError:
                pass
        out.update(process_rc=p.returncode,
                   fixture=next((x for x in entries if x.get("kind")=="upstream-fixture"),{}),
                   probe=next((x for x in entries if x.get("kind")=="sandbox-probe"),{}),
                   replay=entries[-1] if entries else {},
                   stderr=p.stderr[-4000:],stdout=p.stdout[-2000:])
        out["qualified"]=True
        out["qualified"]=validate_qualification(out,image)
    except (OSError,subprocess.SubprocessError) as e:
        out["error"]=str(e)
    write_json(dest,out)
    return out

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--image-id",required=True)
    p.add_argument("--receipt",required=True,type=Path)
    p.add_argument("--allow-reviewed-client",action="store_true")
    a=p.parse_args()
    if not a.allow_reviewed_client: p.error("explicit reviewed-client permission required")
    out=qualify(a.image_id,a.receipt)
    print(json.dumps(out,indent=2))
    raise SystemExit(0 if out["qualified"] else 1)

if __name__=="__main__":
    main()
