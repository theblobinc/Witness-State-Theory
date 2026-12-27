import sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
lines = open(LAB + "/lean/CollatzWitness.lean").read().splitlines()
which = sys.argv[1]
if which == "defs1":
    for i in range(158, 200):
        print("%d: %s" % (i + 1, lines[i][:150]))
elif which == "defs2":
    for i in range(1184, 1230):
        print("%d: %s" % (i + 1, lines[i][:150]))
