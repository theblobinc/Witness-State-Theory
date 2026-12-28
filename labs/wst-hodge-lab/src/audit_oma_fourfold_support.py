"""Replay exact OMA H2 and prove the middle-fourfold specialization.

No third-party source is stored in WST. Fetches content-addressed GitHub blobs
(or reads their verified bytes from --sources), builds in a temporary directory,
and records both success and failure. A failed H2 replay never becomes a proof.
"""
import argparse
import base64
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import urllib.request

from audit_patrick_oma_replay import DEPS, blob, capture

ROOT = Path(__file__).resolve().parent.parent
REPO = "lefttosolve2/open-math-agents"
SOURCES = {
    "OMAStatements/S_wp_hodge_conjecture.lean": "3a83d9fa72d8630839eee225f00391912cac7dac",
    "OMAReductions/R_wp_hodge_conjecture_R2.lean": "7b0280e074290122934c65030e3b17cc2b8d0f0d",
    "OMAProofs/P_wp_hodge_conjecture_R2_H2.lean": "9831cb8d80bdf16b753c43f948796d0502a3d813",
}
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
AXIOM_RE = re.compile(r"'([^']+)' depends on axioms: \[([^\]]*)\]")
FOURFOLD = ROOT / "lean/drafts/OMAFourfoldSupport.lean"

def get_source(name, sha, sources):
    if sources:
        raw = (sources / name).read_bytes()
    else:
        request = urllib.request.Request(
            f"https://api.github.com/repos/{REPO}/git/blobs/{sha}",
            headers={"User-Agent": "WST-Hodge-audit"},
        )
        with urllib.request.urlopen(request, timeout=30) as response:
            raw = base64.b64decode(json.load(response)["content"])
    if blob(raw) != sha:
        raise ValueError(f"unexpected blob for {name}: {blob(raw)}")
    return raw

def audit(project, sources):
    manifest = json.loads((project / "lake-manifest.json").read_text())
    if {x["name"]: x["rev"] for x in manifest["packages"]} != DEPS:
        raise ValueError("dependency manifest mismatch")
    for name, rev in DEPS.items():
        if capture(["git", "-C", str(project / ".lake/packages" / name),
                    "rev-parse", "HEAD"]) != rev:
            raise ValueError(f"dependency checkout mismatch: {name}")
    lean = capture(["elan", "which", "lean"], cwd=project)
    version = capture([lean, "--version"])
    if "version 4.35.0," not in version:
        raise ValueError(version)
    lean_path = capture(["lake", "env", "printenv", "LEAN_PATH"], cwd=project)

    with tempfile.TemporaryDirectory(prefix="wst-oma-fourfold-") as td:
        stage = Path(td)
        env = dict(os.environ, LEAN_PATH=str(stage) + ":" + lean_path)
        for name, sha in SOURCES.items():
            p = stage / name
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(get_source(name, sha, sources))
        (stage / FOURFOLD.name).write_bytes(FOURFOLD.read_bytes())

        def compile_module(name):
            result = subprocess.run(
                [lean, "-o", str(Path(name).with_suffix(".olean")), name],
                cwd=stage, env=env, capture_output=True, text=True, timeout=300)
            output = result.stdout + result.stderr
            axioms = {theorem: sorted(a.strip() for a in ax.split(",") if a.strip())
                      for theorem, ax in AXIOM_RE.findall(output)}
            return {"module": name, "exit": result.returncode,
                    "sha256": hashlib.sha256((stage / name).read_bytes()).hexdigest(),
                    "errors": [line for line in output.splitlines() if re.search(r":\d+:\d+: error(?:\([^)]*\))?:", line)],
                    "axioms": axioms}

        rows = []
        for name in list(SOURCES)[:2] + [FOURFOLD.name]:
            row = compile_module(name)
            rows.append(row)
            if row["exit"]:
                raise RuntimeError(row)
        checks = rows[-1]["axioms"]
        expected = {"WST.Hodge.FourfoldSupport.middle_iff_steps",
                    "WST.Hodge.FourfoldSupport.middle_of_H1_H3"}
        if set(checks) != expected or any(set(a) - ALLOWED for a in checks.values()):
            raise RuntimeError(f"fourfold axiom audit failed: {checks}")
        h2 = compile_module(list(SOURCES)[2])
        rows.append(h2)
        if h2["exit"] == 0:
            ax = stage / "AuditH2.lean"
            ax.write_text("import OMAProofs.P_wp_hodge_conjecture_R2_H2\n#print axioms OMA.solution\n")
            row = compile_module(ax.name)
            rows.append(row)
            h2_ok = (row["exit"] == 0 and set(row["axioms"]) == {"OMA.solution"}
                     and not set(row["axioms"]["OMA.solution"]) - ALLOWED)
        else:
            h2_ok = False
        return {"schema": "wst-oma-fourfold-support-replay-v1",
                "lean": version, "dependencies": DEPS, "source_repo": REPO,
                "source_blobs": SOURCES, "modules": rows,
                "fourfold_support_verified": True, "H2_kernel_verified": h2_ok,
                "scope": "Conditional OMA support equivalence; no geometric seed or general Hodge closure."}

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--project", type=Path, required=True)
    parser.add_argument("--sources", type=Path)
    parser.add_argument("--json-out", type=Path, required=True)
    args = parser.parse_args()
    receipt = audit(args.project.resolve(), args.sources.resolve() if args.sources else None)
    args.json_out.write_text(json.dumps(receipt, indent=2) + "\n")
    print("fourfold support verified:", receipt["fourfold_support_verified"])
    print("H2 verified:", receipt["H2_kernel_verified"])

if __name__ == "__main__":
    main()
