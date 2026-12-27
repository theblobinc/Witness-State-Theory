import os
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(os.path.join(LAB, "lean", "Work078.lean")).read().split("\n")
out = []
for a, b in [(7886, 7912)]:
    out.append("=== lines %d-%d" % (a, b))
    for i in range(a - 1, min(b, len(lines))):
        out.append("%d: %s" % (i + 1, lines[i]))
txt = "\n".join(out)
open("/datastore2/xavi-wg/math/collatz_slice92_out.txt", "w").write(txt)
print(txt[:1200])
