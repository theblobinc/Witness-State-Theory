import os
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
log = open(os.path.join(LAB, "data", "lean_078_compile.log")).read()
raw = log.split("\n")
lines = []
for i, ln in enumerate(raw):
    if "error:" in ln:
        lines.append(ln)
        lines.extend(raw[i+1:i+3])
out = "LOGLEN %d ERRLINES %d\n" % (len(log), len(lines)) + "\n".join(lines[:12])
open("/datastore2/xavi-wg/math/collatz_grep92_out.txt", "w").write(out)
print(out[:1200])
