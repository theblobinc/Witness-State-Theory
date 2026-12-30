"""Run a reviewed exact-brief candidate in a prequalified rootless Podman image."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

from answer_workflow import verified_stage
from challenge_tracks import TRACKS, config, save_exact
from lean_verify import FORMAL_COMMIT, approved_checkout, toolchain_path, sha
from lease_manager import locked, write_json
from problem_discovery import problem_id
from image_qualification import CLIENT, IMAGE_ID, runtime_args, validate_qualification
from submission import prepare

def command(image, candidate, ident, digest):
    return runtime_args(image)+[
            "--mount", f"type=bind,src={candidate},target=/input/candidate.lean,ro",
            image, "check", "--id", ident, "--sha256", digest, "--candidate", "/input/candidate.lean"]

def valid_receipt(result, ident, digest, rc):
    return (rc == 0 and result.get("accepted") is True and result.get("rc") == 0
            and result.get("fresh_verdict") is True and result.get("id") == ident
            and result.get("proof_sha256") == digest and result.get("client_commit") == CLIENT
            and result.get("formal_conjectures_commit") == FORMAL_COMMIT
            and result.get("checked_file") == "proofs/" + ident + ".lean")

def run(base, ident, image, proof_sha, brief_sha, qualification):
    q = json.loads(Path(qualification).read_text())
    if not validate_qualification(q,image):
        raise ValueError("same-host successful pinned image qualification required")
    proof, _, _ = verified_stage(base, ident, proof_sha, brief_sha)
    receipt = base / "checks" / (proof_sha + ".json")
    write_json(receipt, {"id": ident, "accepted": False, "scope": "container check in progress or failed"})
    # No mount of the corpus, original lab, HOME, runtime socket or credentials.
    with tempfile.TemporaryDirectory(prefix="wst-lts-candidate-") as tmp:
        candidate = Path(tmp) / "candidate.lean"
        body = proof.read_bytes()
        if hashlib.sha256(body).hexdigest() != proof_sha:
            raise ValueError("candidate changed after stage validation")
        candidate.write_bytes(body)
        candidate.chmod(0o444)
        p = subprocess.run(command(image, candidate, ident, proof_sha),
                           capture_output=True, text=True, timeout=1200)
    try:
        out = json.loads(p.stdout.strip().splitlines()[-1])
        if not isinstance(out, dict):
            out = {}
    except (IndexError, ValueError):
        out = {}
    accepted = valid_receipt(out, ident, proof_sha, p.returncode)
    if accepted:
        out.update(image_id=image, brief_sha256=brief_sha, backend="rootless-podman", image_qualification=q)
    else:
        out = {"id": ident, "proof_sha256": proof_sha, "brief_sha256": brief_sha,
               "image_id": image, "accepted": False, "rc": p.returncode,
               "stderr": p.stderr[-2000:], "stdout": p.stdout[-2000:]}
    write_json(receipt, out)
    return out

def handoff(base, ident, checkout, proof_sha, brief_sha):
    """Copy only the reviewed proof into a dedicated pinned publication checkout."""
    proof, _, _ = verified_stage(base, ident, proof_sha, brief_sha)
    receipt=base/"checks"/(proof_sha+".json")
    v=json.loads(receipt.read_text())
    if not valid_receipt(v,ident,proof_sha,v.get("rc")) or v.get("brief_sha256")!=brief_sha:
        raise ValueError("exact accepted candidate receipt required")
    q=v.get("image_qualification",{})
    if not validate_qualification(q,v.get("image_id"),q.get("host")):
        raise ValueError("missing image qualification")
    p=approved_checkout(checkout,CLIENT)
    toolchain_path(p)
    dest=p/"proofs"/(ident+".lean")
    if dest.is_symlink() or dest.resolve().parent!=(p/"proofs").resolve():
        raise ValueError("unsafe proof destination")
    with locked(p/".oma/wst-answer-check.lock",blocking=False):
        data=proof.read_bytes()
        if hashlib.sha256(data).hexdigest()!=proof_sha:
            raise ValueError("staged proof changed")
        save_exact(dest,data)
        target=base/"handoffs"/(proof_sha+".json")
        prepare(p,ident,receipt,target,proof_sha,"theblobinc")
        return str(target)

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("track", choices=["collatz", "hodge", "catalogue"])
    p.add_argument("--problem")
    p.add_argument("--image-id", required=True)
    p.add_argument("--qualification",required=True,type=Path)
    p.add_argument("--handoff-checkout",type=Path)
    p.add_argument("--proof-sha", required=True)
    p.add_argument("--brief-sha", required=True)
    p.add_argument("--allow-reviewed-client", action="store_true")
    a = p.parse_args()
    if not a.allow_reviewed_client:
        p.error("explicit reviewed-client permission required")
    ident = problem_id(a.problem or config(a.track)["problem_id"])
    base = TRACKS / a.track / "runtime" / ident
    with locked(base / "track.lock", blocking=False):
        result = run(base, ident, a.image_id, a.proof_sha, a.brief_sha, a.qualification)
        if result["accepted"] and a.handoff_checkout:
            result["handoff"]=handoff(base,ident,a.handoff_checkout,a.proof_sha,a.brief_sha)
    print(json.dumps(result, indent=2))
    raise SystemExit(0 if result["accepted"] else 1)

if __name__ == "__main__":
    main()
