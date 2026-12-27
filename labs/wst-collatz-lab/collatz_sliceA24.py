src = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
for i in range(133, 160):
    print("%d: %s" % (i+1, src[i]))
for i in range(396, 406):
    print("%d: %s" % (i+1, src[i]))
