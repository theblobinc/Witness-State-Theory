import json
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(LAB + "/lean/CollatzWitness.lean").read().splitlines()
def stmt(i0):
    out = [lines[i0]]
    j = i0
    while ":=" not in lines[j] and j < len(lines) - 1:
        j += 1
        out.append(lines[j])
    return " ".join(s.strip() for s in out)
for ln in [33, 599, 641, 652, 675, 739, 757, 885]:
    print("L%d %s" % (ln, stmt(ln - 1)[:400]))
