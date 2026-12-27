import json, hashlib, re
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
src = open(LAB + "/lean/CollatzWitness.lean").read()
lines = src.splitlines()
print(json.dumps({"bytes": len(src), "sha16": hashlib.sha256(src.encode()).hexdigest()[:16], "lines": len(lines), "has025": "subthreshold_growth025" in src}))
def stmt(name):
    for i, l in enumerate(lines):
        if re.search(r"(theorem|def|lemma)\s+" + re.escape(name) + r"\b", l):
            out = [l.strip()]; j = i
            while ":=" not in lines[j] and j < len(lines)-1:
                j += 1; out.append(lines[j].strip())
            return " ".join(out)[:600]
    return "MISSING"
for n in ["cumAOf","SsumOf","cumA","Ssum","closed_form","closed_form_int","Ssum_pos","Ssum_traj","cumA_traj","oddIt","cycle_pow_gt022"]:
    print("STMT", n, "::", stmt(n))
