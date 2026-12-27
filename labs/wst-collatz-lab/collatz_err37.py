import json
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
log=open(LAB+"/data/lean_041_compile.log").read()
print("LOG_LEN", len(log))
print(log[:3500])
