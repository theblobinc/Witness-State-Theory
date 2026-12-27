p=open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
for i in range(330,483):
    print(i+1, p[i])
