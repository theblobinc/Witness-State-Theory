"""Parallel-workstream follow-up (runs on prod4, staged like par_gate).
Modes:
  collect  — read results/par_gate_*_summary.json, print one tiny digest
  scan     — scan /datastore2/xavi-wg/math/openai-math CONTENTS.md +
             family tree, write par_stage/openai-math-relevance-scan.md
             and a tiny digest results/par_scan.json
  gpu      — (run on prod3) CPU vs GPU batch-verification benchmark,
             write /tmp/par_gpu.json
"""
import json
import os
import sys

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"


def collect():
    import glob
    out = {}
    for p in sorted(glob.glob(LAB + "/results/par_gate_*_summary.json")):
        arm = os.path.basename(p)[9:-13]
        try:
            d = json.load(open(p))
            out[arm] = [d["basis"], d["result"], d["improved"], d["wall_s"]]
        except Exception as e:
            out[arm] = "ERR " + repr(e)[:40]
    running = 0
    try:
        import subprocess
        running = int(subprocess.check_output(
            "pgrep -fc par_gate.py || true", shell=True, text=True).strip() or 0)
    except Exception:
        pass
    out["_running"] = running
    s = json.dumps(out)
    print(s[:930])
    open(LAB + "/results/par_collect.json", "w").write(s[:930])


def scan():
    root = "/datastore2/xavi-wg/math/openai-math"
    cats = ""
    cp = os.path.join(root, "CONTENTS.md")
    if os.path.exists(cp):
        cats = open(cp, errors="ignore").read()
    fams = []
    for base, dirs, files in os.walk(root):
        depth = base[len(root):].count(os.sep)
        if depth <= 2 and any(f.endswith((".md", ".tex")) for f in files):
            fams.append(base[len(root) + 1:])
        if len(fams) > 900:
            break
    kw = {
        "prize": ["addition chain", "multiplicative", "number theory",
                  "arithmetic progression", "integer partition",
                  "diophantine", "factorization", "combinatorial number"],
        "collatz": ["collatz", "syracuse", "3x+1", "dynamical", "2-adic",
                    "p-adic", "ergodic", "stopping time"],
        "projection": ["lie algebra", "representation", "killing",
                       "derivation", "cohomology", "module"],
        "wst": ["topology", "category", "logic", "set theory",
                "model theory", "proof theory"],
    }
    low = cats.lower()
    hits = {}
    for k, words in kw.items():
        hits[k] = {w: low.count(w) for w in words if w in low}
    fam_hits = {}
    for k, words in kw.items():
        fam_hits[k] = [f for f in fams
                       if any(w.split()[0] in f.lower() for w in words)][:14]
    note = ["# openai/math relevance scan (attributed external leaf)",
            "Source: https://github.com/openai/math (Apache-2.0), cloned",
            "to /datastore2/xavi-wg/math/openai-math on 2026-12-24.",
            "Hugh's rule: use all of it as working theory; our verifiers",
            "filter by use; theory only, never their code or Lean;",
            "provenance (family) recorded per borrowed idea.", "",
            "## CONTENTS.md keyword hits", json.dumps(hits, indent=1), "",
            "## Candidate family dirs", json.dumps(fam_hits, indent=1), "",
            "## Family count sampled", str(len(fams))]
    os.makedirs(LAB + "/par_stage", exist_ok=True)
    open(LAB + "/par_stage/openai-math-relevance-scan.md", "w").write(
        "\n".join(note))
    digest = {"hits": hits, "nfam": len(fams),
              "fam_sample": {k: v[:4] for k, v in fam_hits.items()}}
    s = json.dumps(digest)
    open(LAB + "/results/par_scan.json", "w").write(s[:930])
    print(s[:930])


def gpu():
    import subprocess
    import time
    out = {}
    try:
        out["smi"] = subprocess.check_output(
            "nvidia-smi --query-gpu=name,memory.total --format=csv,noheader",
            shell=True, text=True, timeout=15)[:120].strip()
    except Exception as e:
        out["smi"] = "ERR " + repr(e)[:80]
    # CPU batch arithmetic benchmark (same op mix as verifier inner loop)
    import random
    rng = random.Random(7)
    vals = [(rng.randrange(2, 10**6), rng.randrange(2, 10**4))
            for _ in range(200000)]
    t0 = time.time()
    acc = 0
    for a, b in vals:
        acc += a * b + a - b
    out["cpu_200k_muladd_s"] = round(time.time() - t0, 3)
    try:
        import torch
        out["torch"] = torch.__version__ + " cuda=" + str(torch.cuda.is_available())
        if torch.cuda.is_available():
            x = torch.tensor([v[0] for v in vals], dtype=torch.int64, device="cuda")
            y = torch.tensor([v[1] for v in vals], dtype=torch.int64, device="cuda")
            torch.cuda.synchronize()
            t0 = time.time()
            for _ in range(20):
                z = x * y + x - y
            torch.cuda.synchronize()
            out["gpu_4M_muladd_s"] = round(time.time() - t0, 3)
    except Exception as e:
        out["torch"] = "ERR " + repr(e)[:100]
    try:
        import urllib.request
        with urllib.request.urlopen("http://localhost:11434/api/tags",
                                    timeout=8) as resp:
            tags = json.loads(resp.read())
        out["ollama_models"] = [m["name"] for m in tags.get("models", [])][:6]
    except Exception as e:
        out["ollama"] = "ERR " + repr(e)[:80]
    s = json.dumps(out)
    open("/tmp/par_gpu.json", "w").write(s[:930])
    print(s[:930])


if __name__ == "__main__":
    {"collect": collect, "scan": scan, "gpu": gpu}[sys.argv[1]]()
