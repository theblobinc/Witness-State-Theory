import json, hashlib, os, subprocess, glob, shutil

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
MATH = "/datastore2/xavi-wg/math"
SRC = os.path.join(MATH, "collatz_lean_src.lean")

def sh(cmd, timeout=900, cwd=None):
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=timeout, cwd=cwd)
    return p.returncode, (p.stdout + p.stderr)

summary = {"stage": "lean_011", "date": "2026-12-20"}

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

lakefiles = []
for pat in [MATH + "/*/lakefile*", MATH + "/*/*/lakefile*", MATH + "/*/*/lake-manifest.json"]:
    lakefiles += glob.glob(pat)
summary["lakefile_candidates"] = sorted(set(lakefiles))[:10]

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

if lean_bin:
    rc, out = sh("%s CollatzWitness.lean" % lean_bin, timeout=900, cwd=lean_dir)
    summary["compile_rc"] = rc
    summary["compile_output_tail"] = out[-1800:]
    open(os.path.join(LAB, "data", "lean_011_compile.log"), "w").write(out)
else:
    summary["compile_rc"] = None
    summary["compile_output_tail"] = "no lean binary found"

du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
summary["du_math"] = du
open(os.path.join(LAB, "data", "lean_011_summary.json"), "w").write(json.dumps(summary, indent=1))

tail_clean = summary["compile_output_tail"][-400:].replace("\n", " | ")
state_add = (
    "\n\n## Lean 011 receipt (2026-12-20, run 10, Stage 4)\n"
    "- lean_bin: %s ; version: %s\n"
    "- lean/CollatzWitness.lean sha256_16=%s bytes=%d compile_rc=%s\n"
    "- compile output tail: %s\n"
    "- extends lean_010 (all contents retained). New in 011 (core-only,\n"
    "  no sorry): cumA (cumulative witness A_k) and Ssum (closed-form\n"
    "  S_k; step-last recursion Ssum(k+1) = 3*Ssum k + 2^(cumA k));\n"
    "  oddIt_comm/oddIt_succ; two_pow_add; closed_form\n"
    "  (2^(A_k) * oddIt k n = 3^k * n + S_k for ALL k and n -- T_spec\n"
    "  composed over a full trajectory, the charter closed form);\n"
    "  Ssum_pos; nodesc_of_le (2^(A_k) <= 3^k and k>=1 gives\n"
    "  n < oddIt k n, via L1); descent_of (via L2_desc);\n"
    "  cycle_excluded_closed; rfl checks cumA 5 7 = 11,\n"
    "  Ssum 5 7 = 347, cumA 2 27 = 3, Ssum 2 27 = 5, and the\n"
    "  closed form at (k=5, n=7) by rfl.\n"
    "- iteration note: first 011 job 20261220T101338Z-068bbddecd\n"
    "  failed rc 1 before compiling -- the driver file itself had a\n"
    "  SyntaxError (mangled newline escapes in STATE text); driver\n"
    "  rewritten and re-run under fresh invocation ids, same Lean\n"
    "  source (sha 207ff0e0e89aca84).\n"
    "- summary data/lean_011_summary.json; du_math: %s (limit 50 GB)\n"
    "- Stage 4 formalization: file 011 %s. Open: L2 over Int,\n"
    "  realizability/congruence form of witness prefixes in Lean.\n"
    "  Stage 3 uniform bound remains open in parallel. Not a proof\n"
    "  of Collatz.\n"
    % (lean_bin, summary["lean_version"][:120], h, len(src),
       summary.get("compile_rc"), tail_clean, du,
       "COMPILED rc 0" if summary.get("compile_rc") == 0 else "NOT COMPILED (see output)")
)
with open(os.path.join(LAB, "STATE.md"), "a") as f:
    f.write(state_add)
print(json.dumps({"compile_rc": summary.get("compile_rc"), "sha": h,
                  "version": summary["lean_version"][:120], "du": du,
                  "tail": summary["compile_output_tail"][-600:]}))
