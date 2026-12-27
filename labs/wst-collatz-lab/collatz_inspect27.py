import json, hashlib, re
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
src = open(LAB + "/lean/CollatzWitness.lean").read()
lines = src.splitlines()
print(json.dumps({"bytes": len(src), "sha16": hashlib.sha256(src.encode()).hexdigest()[:16], "lines": len(lines)}))
names = []
for i, l in enumerate(lines):
    s = l.strip()
    m = re.match(r"(theorem|def|lemma)\s+([A-Za-z0-9_']+)", s)
    if m: names.append(m.group(2))
print("NAMES", ",".join(names))
def stmt(name):
    for i, l in enumerate(lines):
        if re.search(r"(theorem|def|lemma)\s+" + re.escape(name) + r"\b", l):
            out = [l.strip()]; j = i
            while ":=" not in lines[j] and j < len(lines)-1:
                j += 1; out.append(lines[j].strip())
            return " ".join(out)[:500]
    return "MISSING"
for n in ["cumAOf","SsumOf","cumA","closed_form","cycle_form022","cycle_above022","cycle_pow_gt022","cumAOf_ones","prefix_exists","oddIt","aOf"]:
    print("STMT", n, "::", stmt(n))
