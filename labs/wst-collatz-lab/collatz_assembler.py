import os, subprocess, sys, hashlib, json, shutil
MATH = "/datastore2/xavi-wg/math"
LAB = MATH + "/wst-collatz-lab"
PARTS = {
    "collatz_part_README.md": "README.md",
    "collatz_part_ROADMAP.md": "ROADMAP.md",
    "collatz_part_STATE.md": "STATE.md",
    "collatz_part_witness.py": "src/collatz_witness.py",
    "collatz_part_realizability.py": "src/realizability.py",
    "collatz_part_smoke.py": "tests/smoke.py",
}
for part, rel in PARTS.items():
    src = os.path.join(MATH, part)
    dst = os.path.join(LAB, rel)
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    shutil.copyfile(src, dst)
    print("PLACED", rel, os.path.getsize(dst))
open(os.path.join(LAB, "src/__init__.py"), "w").close()
r = subprocess.run([sys.executable, LAB + "/tests/smoke.py"], capture_output=True, text=True)
print(r.stdout); print(r.stderr[-800:])
du = subprocess.run(["du", "-sm", MATH], capture_output=True, text=True).stdout.strip()
print("DU_MATH_MB", du); print("SMOKE_RC", r.returncode)
h = {rel: hashlib.sha256(open(os.path.join(LAB, rel), "rb").read()).hexdigest()[:16]
     for rel in list(PARTS.values()) + ["src/__init__.py"]}
print("HASHES", json.dumps(h))
with open(LAB + "/STATE.md", "a") as f:
    f.write("\n## Bootstrap receipt (orchestrator)\n")
    f.write(f"- smoke_rc: {r.returncode}\n- du_math: {du}\n- hashes: {json.dumps(h)}\n")
    f.write("- bootstrap: COMPLETE\n" if r.returncode == 0 else "- bootstrap: SMOKE FAILED\n")
for part in PARTS:
    os.unlink(os.path.join(MATH, part))
print("ORCH_DONE")
