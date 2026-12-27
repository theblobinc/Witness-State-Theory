import json, hashlib, os, subprocess, glob, shutil, datetime

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")

def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)

summary = {"stage": "lean_008", "date": "2026-12-20"}

# toolchain discovery
toolchains = []
for pat in [MATH + "/*/lean-toolchain", MATH + "/*/*/lean-toolchain", MATH + "/*/*/*/lean-toolchain"]:
    toolchains += glob.glob(pat)
toolchains = sorted(set(toolchains))[:10]
tc_contents = {}
for t in toolchains:
    try:
        tc_contents[t] = open(t).read().strip()
    except Exception as e:
        tc_contents[t] = "ERR " + str(e)
summary["lean_toolchain_files"] = tc_contents

elan = os.path.expanduser("~/.elan/bin")
cands = [os.path.join(elan, "lean"), "/usr/local/bin/lean", "/usr/bin/lean", shutil.which("lean") or ""]
lean_bin = next((c for c in cands if c and os.path.exists(c)), "")
summary["lean_bin"] = lean_bin
summary["lean_version"] = "deferred until toolchain file copied"
summary["lean_version_rc"] = None

# lakefiles near main project (pins evidence)
lakefiles = []
for pat in [MATH + "/*/lakefile*", MATH + "/*/*/lakefile*", MATH + "/*/*/lake-manifest.json"]:
    lakefiles += glob.glob(pat)
summary["lakefile_candidates"] = sorted(set(lakefiles))[:10]

# install lab lean tree
lean_dir = os.path.join(LAB, "lean")
os.makedirs(lean_dir, exist_ok=True)
src = open(SRC).read()
dst = os.path.join(lean_dir, "CollatzWitness.lean")
open(dst, "w").write(src)
h = hashlib.sha256(src.encode()).hexdigest()[:16]
summary["lean_file_sha256_16"] = h
summary["lean_file_bytes"] = len(src)
if toolchains:
    open(os.path.join(lean_dir, "lean-toolchain"), "w").write(tc_contents[toolchains[0]] + "\n")
    summary["toolchain_copied_from"] = toolchains[0]

rcv, outv = sh((lean_bin + " --version") if lean_bin else "lean --version", timeout=60, cwd=lean_dir)
summary["lean_version"] = outv.strip()[:200]
summary["lean_version_rc"] = rcv

# compile (core only)
if lean_bin:
    rc, out = sh("%s CollatzWitness.lean" % lean_bin, timeout=900, cwd=lean_dir)
    summary["compile_rc"] = rc
    summary["compile_output_tail"] = out[-1800:]
    open(os.path.join(LAB, "data", "lean_008_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found on PATH or ~/.elan/bin"

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_008_summary.json"), "w").write(json.dumps(summary, indent=1))

state_add = (
    "\n\n## Lean 008 receipt (2026-12-20, run 6, Stage 4)\n"
    "- toolchain files found: %s\n"
    "- lean_bin: %s ; version: %s\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s\n"
    "- compile output tail: %s\n"
    "- extends lean_007 (all its contents retained). New in 008:\n"
    "  L2_desc + L2_nodesc (Stage 3 L2 threshold, subtraction-free Nat\n"
    "  form: descent at k iff S + 3^k*n0 < 2^A*n0), cycle_balance +\n"
    "  cycle_above_threshold (genuine return forces exact balance and\n"
    "  3^k*n0 < 2^A*n0), engine-computation examples (C 7 = 22,\n"
    "  C 27 = 82, it 16 7 = 1, it 5 27 = 31, all by rfl), and the\n"
    "  C_pos if_pos/if_neg deprecation cleanup (split + omega).\n"
    "- summary data/lean_008_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 008 %s. Open: full engine-\n"
    "  correctness (Lean C/it vs Python engine on all inputs, needs the\n"
    "  accelerated-map bridge), L2 over Int. Stage 3 uniform bound\n"
    "  remains open in parallel. Not a proof of Collatz.\n"
    % (json.dumps(tc_contents)[:300], lean_bin, summary["lean_version"][:120],
       h, len(src), summary.get("compile_rc"),
       summary["compile_output_tail"][-400:].replace("\n", " | "), du,
       "COMPILED rc 0" if summary.get("compile_rc") == 0 else "NOT COMPILED (see output)")
)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write(state_add)
print(json.dumps({"compile_rc": summary.get("compile_rc"), "sha": h,
                  "version": summary["lean_version"][:120], "du": du,
                  "tail": summary["compile_output_tail"][-600:]}))
