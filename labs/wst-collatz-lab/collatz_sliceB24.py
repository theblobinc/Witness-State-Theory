src = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
for i in range(460, 500):
    print("%d: %s" % (i+1, src[i]))
