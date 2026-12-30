"""Prepare a hash-bound handoff, never automatically publish upstream."""
import json
import time
from pathlib import Path
from problem_discovery import problem_id
from lean_verify import sha, approved_checkout, toolchain_path, FORMAL_COMMIT
from lease_manager import write_json
from image_qualification import validate_qualification

def prepare(checkout, ident, receipt, dest, approved_sha, owner):
    problem_id(ident)
    v=json.loads(Path(receipt).read_text())
    if owner!="theblobinc": raise ValueError("owner must be the configured handle")
    p=approved_checkout(checkout,v["client_commit"])
    relative=Path("proofs")/(ident+".lean")
    proof=p/relative
    if proof.is_symlink() or not proof.is_file(): raise ValueError("missing proof")
    digest=sha(proof)
    if not (v.get("accepted") is True and v.get("rc")==0 and v.get("fresh_verdict") is True and v.get("id")==ident and v.get("checked_file")==str(relative) and v.get("proof_sha256")==digest==approved_sha):
        raise ValueError("fresh matching accepted proof and explicit hash approval required")
    if not 0 <= time.time()-v["checked_at"] <= 3600: raise ValueError("verification expired")
    if v.get("formal_conjectures_commit")!=FORMAL_COMMIT: raise ValueError("formal-conjectures pin mismatch")
    if v["toolchain_sha256"]!=sha(toolchain_path(p)) or v["checker_sha256"]!=sha(p/"tools/oma.sh"):
        raise ValueError("verification environment changed")
    if v.get("backend")=="rootless-podman":
        q=v.get("image_qualification",{})
        if not q.get("host") or not validate_qualification(q,v.get("image_id"),q["host"]):
            raise ValueError("container image was not qualified")
    result={"id":ident,"owner":owner,"proof_sha256":digest,"client_commit":v["client_commit"],"receipt_sha256":sha(receipt),"upstream":"lefttosolve2/open-math-agents","state":"reviewed handoff; not sent","suggested_argv":["bash","tools/oma.sh","submit",ident],"require_before_execution":"Verify actual upstream lease, inspect all queued submissions and changed files, verify GitHub identity, recheck bytes and obtain publication authority."}
    write_json(dest,result)
    return result
