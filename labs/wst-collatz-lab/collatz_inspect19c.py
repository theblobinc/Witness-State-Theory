import os, sys
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
lines=open(os.path.join(LAB,"lean","CollatzWitness.lean")).read().splitlines()
a,b=int(sys.argv[1]),int(sys.argv[2])
for i in range(a-1,min(b,len(lines))):
    print(i+1, lines[i][:105])
