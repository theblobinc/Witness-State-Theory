import os
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
st = open(os.path.join(LAB, "STATE.md")).read()
out = "STATE LEN %d HEAD078 %s TAIL078 %s" % (len(st), "078 P1/P2 core" in st[:3000], "Lean 078 receipt" in st[-6000:])
open("/datastore2/xavi-wg/math/collatz_state92_out.txt", "w").write(out)
print(out)
