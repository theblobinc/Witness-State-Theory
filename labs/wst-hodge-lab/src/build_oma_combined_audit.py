#!/usr/bin/env python3
"""Verify the raw inputs and recreate the exact combined-source diagnostic."""
import argparse
import hashlib
import json
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument("input_dir", type=Path)
parser.add_argument("output", type=Path)
parser.add_argument("--manifest", type=Path, default=Path(__file__).resolve().parents[1] / "witnesses" / "oma-dec29-source-manifest.json")
args = parser.parse_args()
manifest = json.loads(args.manifest.read_text())
bodies = []
for item in manifest["ordered_files"]:
    file = args.input_dir / item["file"]
    actual = hashlib.sha256(file.read_bytes()).hexdigest()
    if actual != item["sha256"]:
        raise SystemExit(f"Input hash mismatch: {file}")
    bodies.append("\n".join(l for l in file.read_text().splitlines() if not l.startswith("import ")))
targets = [
    "OMA.S_wp_hodge_conjecture.main",
    "OMA.R_wp_hodge_conjecture_R3.main",
    "OMA.R_wp_hodge_conjecture_R3_H2_R1.main",
    "OMA.R_wp_hodge_conjecture_R3_H2_R1_H3_R2.main",
    "OMA.R_wp_hodge_conjecture_R3_H2_R1_H3_R2_H2_R1.main",
    "OMA.solution",
]
combined = "import Mathlib\n\n" + "\n\n".join(bodies) + "\n\n"
combined += "\n".join("#print axioms " + t for t in targets) + "\n"
args.output.write_text(combined)
print(hashlib.sha256(args.output.read_bytes()).hexdigest(), args.output)
