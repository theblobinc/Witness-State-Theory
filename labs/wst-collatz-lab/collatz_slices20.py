import json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(LAB + "/lean/CollatzWitness.lean").read().splitlines()
def sl(a, b):
    return "\n".join("%d:%s" % (i + 1, lines[i]) for i in range(a - 1, min(b, len(lines))))
for name, a, b in [("sla", 158, 185), ("slb", 345, 365), ("slc", 520, 545), ("sld", 930, 1010), ("sle", 1010, 1096)]:
    open(LAB + "/data/%s.txt" % name, "w").write(sl(a, b))
print(json.dumps({"total_lines": len(lines)}))
