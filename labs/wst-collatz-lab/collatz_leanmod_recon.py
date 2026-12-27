import os, subprocess, hashlib

LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
LEAN = LAB + "/lean"
MONO = LEAN + "/CollatzWitness.lean"
STAGE = LAB + "/staging-leanmod"
os.makedirs(STAGE, exist_ok=True)

def sh(cmd):
    r = subprocess.run(cmd, shell=True, capture_output=True, text=True, timeout=120)
    return (r.stdout + r.stderr).strip()

print("== DISK ==")
print("du_math_bytes:", sh("du -sb /datastore2/xavi-wg/math | cut -f1"))
print("df:", sh("df -h /datastore2 | tail -1"))
print("du_lab:", sh("du -sh " + LAB + " | cut -f1"))
print("du_lean_dir:", sh("du -sh " + LEAN + " | cut -f1"))
print("== LEAN DIR ==")
print(sh("ls -la " + LEAN + " | head -40"))
print("== MONOLITH ==")
data = open(MONO, "rb").read()
print("sha256:", hashlib.sha256(data).hexdigest())
print("bytes:", len(data), "lines:", data.decode("utf-8", "replace").count("\n") + 1)
print("== TOOLCHAIN ==")
print("which:", sh("which lean lake elan; ls ~/.elan/toolchains 2>/dev/null"))
print("lean_version:", sh("lean --version 2>&1"))
print("lake_version:", sh("lake --version 2>&1 | head -2"))
print("toolchain_file:", sh("cat " + LEAN + "/lean-toolchain 2>/dev/null; cat " + LAB + "/lean-toolchain 2>/dev/null; ls " + LEAN + "/../ | head -30"))
print("== BUILD SCRIPTS (grep) ==")
print(sh("grep -rl 'CollatzWitness' " + LAB + " --include='*.sh' --include='*.py' --include='*.md' 2>/dev/null | head -10"))
print("== IN-FLIGHT PIDS (observe only) ==")
for pid in (515610, 1155230, 3385019):
    print(pid, sh("ps -p %d -o pid,etime,comm= 2>/dev/null | tail -1" % pid) or "NOT PRESENT")
print("== MONOLITH HEAD (first 30 lines) ==")
lines = data.decode("utf-8", "replace").splitlines()
for ln in lines[:30]:
    print(ln)
print("== DECL INVENTORY ==")
import re
decl_re = re.compile(r"^(private\s+|protected\s+)?(theorem|lemma|def|instance|structure|inductive|abbrev|axiom)\s+([A-Za-z0-9_'.]+)")
inv = []
for i, ln in enumerate(lines, 1):
    m = decl_re.match(ln)
    if m:
        inv.append((i, (m.group(1) or "").strip(), m.group(2), m.group(3)))
with open(STAGE + "/inventory.txt", "w") as f:
    for row in inv:
        f.write("%d\t%s\t%s\t%s\n" % row)
from collections import Counter
print("decl_total:", len(inv), Counter(r[2] for r in inv))
print("private_count:", sum(1 for r in inv if r[1] == "private"))
print("namespace_lines:", [ (i+1, l) for i, l in enumerate(lines) if l.startswith("namespace") or l.startswith("end ")][:20])
print("import_lines:", [l for l in lines if l.startswith("import")][:10])
print("section_markers:", sum(1 for l in lines if l.startswith("-- ====") or l.startswith("/-!") or l.startswith("/--")) )
print("RECON_DONE")
