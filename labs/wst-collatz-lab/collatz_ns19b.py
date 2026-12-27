lines = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
out = ["total %d" % len(lines)]
for i, l in enumerate(lines, 1):
    s = l.strip()
    if s.startswith(("namespace", "end", "section", "open ")):
        out.append("%d %s" % (i, s[:100]))
out.append("== last 12 ==")
for i in range(len(lines)-12, len(lines)):
    out.append("%d %s" % (i+1, lines[i][:110]))
open("/datastore2/xavi-wg/math/wst-collatz-lab/data/ns19.txt", "w").write("\n".join(out))
print("wrote", len(out))
