#!/usr/bin/env python3
"""DUO Projection Lab bootstrap step 1 (2026-12-20): tree + charter docs +
source inventory (paths/sha256) + toolchain/disk receipts. Idempotent."""
import os, hashlib, json, subprocess, glob

LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
MATH = "/datastore2/xavi-wg/math"
DIRS = ["src","lean","tests","experiments","datasets","results","figures",
        "visualizer","manuscript","references","verification","releases"]

def sha(p):
    h = hashlib.sha256()
    with open(p,"rb") as f:
        for chunk in iter(lambda: f.read(1<<20), b""): h.update(chunk)
    return h.hexdigest()

def w(rel, text):
    p = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p,"w") as f: f.write(text)

os.makedirs(LAB, exist_ok=True)
for d in DIRS: os.makedirs(os.path.join(LAB,d), exist_ok=True)

w("LICENSE", """MIT License

Copyright (c) 2026 Us (Hugh Armstrong, tbi, and collaborators in the WST research programme)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE IMPLIED WARRANTIES OF
MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
""")

w("README.md", """# DUO Matrix Dimensional Projections

Time-First Geometry, Typed Dimensional Reduction, Recursive Witness
Preservation and Reconstruction.

A foundational mathematics laboratory of the WST research programme
(prod4: /datastore2/xavi-wg/math/wst-duo-projection-lab/), established
2026-12-20 by Hugh Armstrong's directive. Central question: when a
higher-dimensional system is projected into a lower-dimensional
representation, what information survives, what becomes indistinguishable,
and what additional witnesses are required to reconstruct or reason about
the original system?

Key objects: witnessed projection P_w(X) = (P(X), W(X)); observable fibre
F_y = {x : P(x) = y}; witness-refined fibre F_(y,w) subset F_y; minimum
sufficient witness M(P,X,C); temporal observability stack O_k with
D_unresolved(k) = n - rank(O_k) (Hugh's priority theorem).

All of the lab's own output is MIT-licensed. Third-party inputs keep their
licences and attribution (see references/SOURCE-INVENTORY.md).
""")

w("CHARTER.md", """# Charter — DUO Matrix Dimensional Projections Lab

Established 2026-12-20 (~08:22 PCT) by Hugh Armstrong as a shared foundation
across the WST research programme, alongside wst-rev13, wst-memory-stack,
wst-quantum-information, wst-collatz-lab and wst-prize-lab. The lab runs
continuously until Hugh says stop; finishing a stage opens the next.

## Foundations (directive, Dec 20 2026)
- Time-first semantics: time is the semantically distinguished first
  dimension; states X(t) = (t, x_1..x_n, theta_1..theta_m); reference model
  M = R_time x R^n x (S^1)^m. Conventions D1=(t), D2=(t,x), D3=(t,x,y),
  D4=(t,x,y,z), D5=+theta_1, D6=+theta_2, Dn generalized.
- Time-first is a CONVENTION TO INVESTIGATE, not a theorem: coordinate
  reordering changes no intrinsic geometry; no orthogonality without a
  defined metric. Distinguish intrinsic / ambient / coordinate-count /
  spatial / temporal / effective / observable / latent / compact /
  information / witness dimension throughout. Physical interpretations are
  hypotheses requiring independent justification, kept explicitly separate
  from demonstrated mathematics.
- Anchor chain from WST collapse-fibre work: same germ => same zero type
  => same collapsed value (neither implication reverses). Dimensional
  analogue under investigation: same original state => same witnessed
  projection => same numerical projection.
- Witnessed projection P_w(X) = (P(X), W(X)). A witness may never conceal
  a copy of the full input without its storage/information cost accounted.
- Minimum sufficient witness theory M(P,X,C) is the primary objective,
  with cost models kept SEPARATE (scalar coordinates, discrete labels,
  bits, bytes, instructions, observation count, time, complexity, error).
- DUO typed semantics must be reconciled with EXISTING DUO definitions
  (incl. WST Rev 54 S54.1 five-axis formalization) BEFORE adoption; typed
  operation laws are TESTED, not assumed; counterexamples are first-class.
- No novelty claim before the prior-framework check (observability theory,
  Takens, lumpability, quotient spaces, rate-distortion, compressed
  sensing are established fields).

## Discipline
- prod4 tree is authoritative; never modify sibling project trees.
- Lean 4.35.0 pin; NO sorry, NO admit, NO custom unproved axioms;
  compilation receipts + axiom inspection per revision.
- Every reported result classified as exactly one of: formally proved /
  analytically established / computationally verified within stated bounds
  / empirically observed / conjectured / refuted / unresolved.
- /datastore2/xavi-wg/math kept at or under 50 GB.
""")

w("ROADMAP.md", """# Roadmap — stages 001-014 (directive order)

001 conventions (time-first semantics, dimension taxonomy)
002 conventional reference framework (exact rational oracle)
003 DUO typed semantics (reconciled with existing DUO)
004 fibres + witness refinement
005 exact reconstruction conditions
006 recursive projection + path independence
007 compact/periodic coordinates
008 temporal observability (priority theorem: D_unresolved(k))
009 minimum sufficient witness bounds
010 reversible/lossy compression
011 polygonal visualizer
012 cross-domain benchmarks (tracks A-L, synthetic data first)
013 Lean formalization (targets 001-025, then 026+)
014 white paper + reproducibility package (29-chapter outline)

Bootstrap (directive s.20 A-H): A tree+charter; B source inspection with
hashes; C exact matrix reference; D fibres + witnessed projections;
E Lean 001-003 compiled; F 12 mandatory examples x 18 dimension pairs;
G white paper skeleton + first PDF; H Rev 01 verified with receipts.
""")

w("CHANGELOG.md", """# Changelog

## Rev 01 (in progress, 2026-12-20)
- Bootstrap step 1: tree created, charter documents written, source
  inventory with sha256 hashes, toolchain + disk receipts.
""")

# ---- Source inventory (bootstrap B) ----
inv = ["# Source inventory — checked, attributed inputs (bootstrap B, 2026-12-20)\n",
       "Exact paths, sizes and sha256 of everything inspected/reused. "
       "Third-party and sibling-project files are INPUT ONLY; never modified.\n"]
def record(label, paths):
    inv.append(f"\n## {label}\n")
    if not paths:
        inv.append("- (none found)\n"); return
    for p in sorted(paths):
        try: inv.append(f"- `{p}` size={os.path.getsize(p)} sha256={sha(p)}\n")
        except Exception as e: inv.append(f"- `{p}` ERROR {e}\n")

record("verify_collapse_fibre.py (all copies under math/)",
       glob.glob(MATH+"/**/verify_collapse_fibre.py", recursive=True))
record("wst-memory-stack tree top level",
       [p for p in glob.glob(MATH+"/wst-memory-stack/**/*", recursive=True) if os.path.isfile(p)][:0])
# memory stack: hash duo_* and projection-named modules specifically
ms = MATH+"/wst-memory-stack"
cand = []
if os.path.isdir(ms):
    for root, _, files in os.walk(ms):
        for fn in files:
            if fn.endswith(".py") and (fn.startswith("duo") or "projection" in fn or "semantic" in fn or "evidence" in fn):
                cand.append(os.path.join(root, fn))
record("wst-memory-stack duo_*/projection/semantic/evidence python modules", cand)
inv.append(f"\nwst-memory-stack present: {os.path.isdir(ms)}; total .py files under it: "
           f"{sum(1 for r,_,fs in os.walk(ms) for f in fs if f.endswith('.py')) if os.path.isdir(ms) else 0}\n")
record("Lean toolchain dirs (prod4 /home/tbi/.elan/toolchains)",
       [p for p in glob.glob("/home/tbi/.elan/toolchains/*/bin/lean")])
w("references/SOURCE-INVENTORY.md", "".join(inv))

# ---- receipts ----
du = subprocess.run(["du","-sm",MATH], capture_output=True, text=True).stdout.split()[0]
leanv = ""
for cand_lean in glob.glob("/home/tbi/.elan/toolchains/*/bin/lean"):
    r = subprocess.run([cand_lean,"--version"], capture_output=True, text=True)
    leanv += f"{cand_lean}: {r.stdout.strip()}\n"
receipt = {"step":"bootstrap1","lab":LAB,"dirs":DIRS,
           "math_du_mb": int(du), "lean_versions": leanv,
           "collapse_fibre_copies": glob.glob(MATH+"/**/verify_collapse_fibre.py", recursive=True),
           "memory_stack_modules_hashed": len(cand)}
w("results/bootstrap1_receipt.json", json.dumps(receipt, indent=2))
w("STATE.md", f"""# STATE — DUO Projection Lab

Updated 2026-12-20 (bootstrap run 1, PCT).

- Bootstrap A: COMPLETE — tree + README/CHARTER/ROADMAP/CHANGELOG/LICENSE created on prod4.
- Bootstrap B: IN PROGRESS — source inventory at references/SOURCE-INVENTORY.md
  (collapse-fibre copies: {len(receipt['collapse_fibre_copies'])}; memory-stack modules hashed: {len(cand)}).
  DUO definition reconciliation document still owed.
- Disk: /datastore2/xavi-wg/math = {du} MB (cap 50 GB).
- Lean: {leanv.strip() or 'toolchain not found under /home/tbi/.elan/toolchains'}
- Next: B reconciliation doc; C exact rational reference implementation;
  D fibres/witnessed projections; E Lean 001-003.
- Classification of this step's results: computationally verified within stated bounds (receipts in results/bootstrap1_receipt.json).
""")
print(json.dumps(receipt))
