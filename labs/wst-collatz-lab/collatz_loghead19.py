lines = open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_019_compile.log").read().splitlines()
print("total lines", len(lines))
for l in lines[:28]:
    print(l[:130])
