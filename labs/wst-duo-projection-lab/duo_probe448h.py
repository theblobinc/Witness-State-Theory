
import subprocess
LEAN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
F = "/datastore2/xavi-wg/math/wst-duo-projection-lab/lean/step448h_BareissBridge.lean"
p = subprocess.run([LEAN, F], capture_output=True, text=True, timeout=280)
lines = p.stdout.splitlines()
out = []
keep = 0
for ln in lines:
    if any((":" + str(n) + ":") in ln for n in (1122, 1124, 1126, 1131)) and "error" in ln:
        keep = 14
    elif ln.startswith("/") and ": error" in ln:
        keep = 0
    if keep > 0:
        out.append(ln)
        keep -= 1
print("\n".join(out)[:5600])
