import json, re
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
src = open(LAB + "/lean/CollatzWitness.lean").read()
lines = src.splitlines()
out = []
i = 972
while i < len(lines):
    ln = lines[i]
    if ln.startswith(("theorem ", "example", "def ")):
        stmt = [ln]
        j = i
        while ":=" not in lines[j] and j < len(lines) - 1:
            j += 1
            stmt.append(lines[j])
        out.append("L%d %s" % (i + 1, " ".join(s.strip() for s in stmt)))
        i = j + 1
    else:
        i += 1
txt = "\n".join(out)
open(LAB + "/data/stmts20.txt", "w").write(txt[:2700])
open(LAB + "/data/stmts20b.txt", "w").write(txt[2700:5400])
print(json.dumps({"chars": len(txt)}))

open(LAB + "/data/stmts20c.txt", "w").write(txt[5400:8100])
open(LAB + "/data/stmts20d.txt", "w").write(txt[8100:])
