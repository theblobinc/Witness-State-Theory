"""Run a reviewed exact-brief candidate in a prequalified rootless Podman image."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

from answer_workflow import verified_stage
from challenge_tracks import TRACKS, config
from lean_verify import FORMAL_COMMIT
from lease_manager import locked, write_json
from problem_discovery import problem_id

CLIENT = "9356e4118f8ba744ef59f28a282f25b087a11be7"
IMAGE_ID = re.compile(r"sha256:[0-9a-f]{64}")

def command(image, candidate, ident, digest):
    if not IMAGE_ID.fullmatch(image):
        raise ValueError("exact local Podman image ID required")
    return ["podman", "run", "--rm", "--pull=never", "--network=none",
            "--cap-drop=ALL", "--security-opt=no-new-privileges", "--user=10001:10001",
            "--memory=8g", "--cpus=2", "--pids-limit=512",
            "--mount", f"type=bind,src={candidate},target=/input/candidate.lean,ro",
            image, "check", "--id", ident, "--sha256", digest, "--candidate", "/input/candidate.lean"]

def valid_receipt(result, ident, digest, rc):
    return (rc == 0 and result.get("accepted") is True and result.get("rc") == 0
            and result.get("fresh_verdict") is True and result.get("id") == ident
            and result.get("proof_sha256") == digest and result.get("client_commit") == CLIENT
            and result.get("formal_conjectures_commit") == FORMAL_COMMIT
            and result.get("checked_file") == "proofs/" + ident + ".lean")

def run(base, ident, image, proof_sha, brief_sha):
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
        out.update(image_id=image, brief_sha256=brief_sha, backend="rootless-podman")
    else:
        out = {"id": ident, "proof_sha256": proof_sha, "brief_sha256": brief_sha,
               "image_id": image, "accepted": False, "rc": p.returncode,
               "stderr": p.stderr[-2000:], "stdout": p.stdout[-2000:]}
    write_json(receipt, out)
    return out

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("track", choices=["collatz", "hodge", "catalogue"])
    p.add_argument("--problem")
    p.add_argument("--image-id", required=True)
    p.add_argument("--proof-sha", required=True)
    p.add_argument("--brief-sha", required=True)
    p.add_argument("--allow-reviewed-client", action="store_true")
    a = p.parse_args()
    if not a.allow_reviewed_client:
        p.error("explicit reviewed-client permission required")
    ident = problem_id(a.problem or config(a.track)["problem_id"])
    base = TRACKS / a.track / "runtime" / ident
    with locked(base / "track.lock", blocking=False):
        result = run(base, ident, a.image_id, a.proof_sha, a.brief_sha)
    print(json.dumps(result, indent=2))
    raise SystemExit(0 if result["accepted"] else 1)

if __name__ == "__main__":
    main()
