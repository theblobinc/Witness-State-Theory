import json, hashlib, os, subprocess, glob, shutil, datetime

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")

def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)

summary = {"stage": "lean_009", "date": "2026-12-20"}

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
    open(os.path.join(LAB, "data", "lean_009_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found on PATH or ~/.elan/bin"

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_009_summary.json"), "w").write(json.dumps(summary, indent=1))

state_add = (
    "\n\n## Lean 009 receipt (2026-12-20, run 8, Stage 4)\n"
    "- toolchain files found: %s\n"
    "- lean_bin: %s ; version: %s\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s\n"
    "- compile output tail: %s\n"
    "- extends lean_008 (all its contents retained). New in 009:\n"
    "  accelerated odd-only bridge: strip/count2 (fuelled v2), T, aOf,\n"
    "  oddIt definitions computing the SAME odd-only map and witnesses\n"
    "  as the Python engine; rfl examples T 7=11, T 11=17, T 17=13,\n"
    "  T 13=5, T 5=1, oddIt 5 7=1, aOf values (1,1,2,3,4) matching\n"
    "  the n=7 smoke witness sequence, it 10 27=214, it 19 27=91;\n"
    "  C_even + C_odd; cycle_excluded_below (L1 applied to a return:\n"
    "  no cycle at/below threshold); allOnes_realizer_dvd (finite\n"
    "  all-ones realizer divisibility). General T-correctness for all\n"
    "  odd n (strip fuel sufficiency) remains open.\n"
    "- summary data/lean_009_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 009 %s. Open: general\n"
    "  strip/T correctness for all odd n, L2 over Int. Stage 3\n"
    "  uniform bound remains open in parallel. Not a proof of Collatz.\n"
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
