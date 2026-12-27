import re, subprocess, hashlib
from collections import Counter

MONO = "/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean"
data = open(MONO, "rb").read()
lines = data.decode("utf-8", "replace").splitlines()
print("sha256:", hashlib.sha256(data).hexdigest()[:16], "lines:", len(lines))
print("lean_version:", subprocess.run(["lean", "--version"], capture_output=True, text=True).stdout.strip())
decl_re = re.compile(r"^(private\s+|protected\s+)?(theorem|lemma|def|instance|structure|inductive|abbrev|axiom)\s+([A-Za-z0-9_'.]+)")
inv = []
for i, ln in enumerate(lines, 1):
    m = decl_re.match(ln)
    if m:
        inv.append((i, (m.group(1) or "").strip(), m.group(2), m.group(3)))
print("decl_total:", len(inv), dict(Counter(r[2] for r in inv)))
print("private_count:", sum(1 for r in inv if r[1] == "private"))
print("imports:", [l for l in lines if l.startswith("import")][:10])
print("namespaces:", [(i + 1, l) for i, l in enumerate(lines) if l.startswith("namespace") or l.startswith("end ")][:10])
markers = [(i + 1, l[:80]) for i, l in enumerate(lines) if l.startswith("-- ====") or l.startswith("/-!")]
print("section_markers:", len(markers))
for ln, t in markers[:40]:
    print("MARK", ln, t)
print("first_decls:")
for row in inv[:8]:
    print("DECL", row)
print("last_decls:")
for row in inv[-8:]:
    print("DECL", row)
print("RECON2_DONE")
