lines = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/Work027.lean").read().splitlines()
for i in range(1968, 1986):
    print("%d: %s" % (i + 1, lines[i][:170]))
