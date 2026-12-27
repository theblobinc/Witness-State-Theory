src = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
for a, b in [(96, 160), (390, 500)]:
    for i in range(a-1, min(b, len(src))):
        print("%d: %s" % (i+1, src[i]))
