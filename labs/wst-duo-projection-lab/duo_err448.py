import subprocess, pathlib, re
LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
r = subprocess.run([LEAN, str(LAB / "lean" / "step448b_BareissBridge.lean")],
                   capture_output=True, text=True, timeout=560)
out = r.stdout + r.stderr
lines = out.splitlines()
targets = {478,520,523,538,542,552,555,584,594,620,649,660,665,669,674,676,677,
           841,904,905,916,921,979,989,990,1021,1047,1053}
blocks = []
cur = []
for ln in lines:
    if "error" in ln and re.search(r"\.lean:\d+:\d+:", ln):
        if cur: blocks.append(cur)
        cur = [ln]
    elif cur is not None and len(cur) < 14:
        cur.append(ln)
if cur: blocks.append(cur)
sel = []
for b in blocks:
    m = re.search(r"\.lean:(\d+):", b[0])
    if m and int(m.group(1)) in targets:
        sel.append("\n".join(b[:14]))
txt = ("rc=%d nblocks=%d\n" % (r.returncode, len(blocks))) + "\n@@@\n".join(sel)
(LAB / "results" / "step448b_errdetail.txt").write_text(txt)
print("wrote", len(txt))
