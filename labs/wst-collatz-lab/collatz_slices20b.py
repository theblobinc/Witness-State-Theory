import json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(LAB + "/lean/CollatzWitness.lean").read().splitlines()
def sl(a, b):
    return "\n".join("%d:%s" % (i + 1, lines[i]) for i in range(a - 1, min(b, len(lines))))
for name, a, b in [("sld1", 973, 1022), ("sld2", 1022, 1072), ("sld3", 1072, 1122), ("sld4", 1122, 1174), ("sle1", 739, 775)]:
    open(LAB + "/data/%s.txt" % name, "w").write(sl(a, b))
print(json.dumps({"ok": True}))
