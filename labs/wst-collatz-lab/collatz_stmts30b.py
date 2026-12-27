import sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(LAB + "/lean/CollatzWitness.lean").read().splitlines()
for i in range(1187, 1200):
    print("%d: %s" % (i + 1, lines[i][:160]))
# also T_spec statement
for i, l in enumerate(lines):
    if "T_spec" in l and ("theorem" in l or "lemma" in l):
        for j in range(i, min(i+4, len(lines))):
            print("%d: %s" % (j + 1, lines[j][:160]))
        break
