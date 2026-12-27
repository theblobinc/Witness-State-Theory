import json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
src=open(LAB+"/lean/CollatzWitness.lean").read()
lines=src.splitlines()
print("TOTAL_LINES",len(lines),"BYTES",len(src))
# print lines containing def/theorem/structure for first 250 lines and all 02x names
for i,l in enumerate(lines[:260]):
    print(i+1,l)
