import re
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(LAB + "/lean/CollatzWitness.lean").read().splitlines()
def stmt(name):
    for i, l in enumerate(lines):
        if re.search(r"(theorem|def|lemma)\s+" + re.escape(name) + r"\b", l):
            out = [l.strip()]; j = i
            while ":=" not in lines[j] and j < len(lines)-1:
                j += 1; out.append(lines[j].strip())
            return " ".join(out)[:420]
    return "MISSING"
for n in ["cumA_traj","Ssum_traj","Ssum_pos","cumAOf_ge","prefix_dvd"]:
    print("STMT", n, "::", stmt(n))
