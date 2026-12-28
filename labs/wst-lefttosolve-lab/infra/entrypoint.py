"""Credential-free single-check container entrypoint; never submits."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

sys.path.insert(0, "/opt/wst-adapter")
from lean_verify import approved_checkout, toolchain_path, check
from problem_discovery import problem_id

CLIENT = "9356e4118f8ba744ef59f28a282f25b087a11be7"
CHECKOUT = Path("/work/client")
BWRAP = ["bwrap", "--unshare-all", "--die-with-parent", "--ro-bind", "/", "/",
         "--dev", "/dev", "--proc", "/proc", "--tmpfs", "/tmp", "true"]

def source_scope():
    p=Path("/opt/wst-checker/source-scope.json")
    return json.loads(p.read_text()) if p.is_file() else {"kind":"full"}

def probe():
    approved_checkout(CHECKOUT, CLIENT)
    toolchain_path(CHECKOUT)
    version = subprocess.check_output(["lean", "--version"], cwd=CHECKOUT / ".oma/formal-conjectures", text=True).strip()
    if "version 4.33.1" not in version:
        raise ValueError("unexpected Lean version: " + version)
    if os.getuid() == 0:
        raise ValueError("refuse root checker")
    result = subprocess.run(BWRAP, capture_output=True, text=True, timeout=30)
    return {"kind": "sandbox-probe", "lean": version, "uid": os.getuid(),
            "client_commit": CLIENT, "source_scope": source_scope()["kind"], "sandbox_rc": result.returncode,
            "sandbox_stderr": result.stderr[-2000:], "ready": result.returncode == 0}

def main():
    p = argparse.ArgumentParser()
    p.add_argument("mode", choices=["probe", "check"])
    p.add_argument("--id")
    p.add_argument("--sha256")
    p.add_argument("--candidate", type=Path)
    a = p.parse_args()
    status = probe()
    print(json.dumps(status), flush=True)
    if not status["ready"]:
        return 2
    if a.mode == "probe":
        return 0
    ident = problem_id(a.id)
    scope=source_scope()
    if scope["kind"]!="full" and (scope["kind"]!="pinned-target-smoke" or scope.get("fixture")!="proofs/"+ident+".lean" or scope.get("proof_sha256")!=a.sha256):
        raise ValueError("diagnostic image only permits its pinned fixture")
    if not a.candidate or not a.candidate.is_file():
        raise ValueError("missing candidate")
    data = a.candidate.read_bytes()
    if hashlib.sha256(data).hexdigest() != a.sha256:
        raise ValueError("candidate hash mismatch")
    proofdir = CHECKOUT / "proofs"
    proofdir.mkdir(exist_ok=True)
    proof = proofdir / (ident + ".lean")
    if proof.is_symlink() or (proof.exists() and proof.read_bytes() != data):
        raise ValueError("candidate collides with pinned source")
    if not proof.exists():
        proof.write_bytes(data)
    with tempfile.TemporaryDirectory() as d:
        result = check(CHECKOUT, CLIENT, ident, Path(d) / "receipt.json", True)
        print(json.dumps(result), flush=True)
        return 0 if result["accepted"] else 1

if __name__ == "__main__":
    try:
        sys.exit(main())
    except (ValueError, OSError, subprocess.SubprocessError) as e:
        print(json.dumps({"accepted": False, "error": str(e)}), flush=True)
        sys.exit(2)
