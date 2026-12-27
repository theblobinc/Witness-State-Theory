import os
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
lines=open(os.path.join(LAB,"lean","CollatzWitness.lean")).read().splitlines()
def show(a,b):
    for i in range(a-1,min(b,len(lines))):
        print(i+1, lines[i][:160])
print("== 690-790 =="); show(690,790)
