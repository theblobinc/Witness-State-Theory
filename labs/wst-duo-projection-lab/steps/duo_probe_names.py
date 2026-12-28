import re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
src = open(LAB + "/lean/ProjectionFibres.lean").read()
names = re.findall(r"theorem (stackRank\w*|dUnresolved\w*|pivotStack\w*)", src)
print("DIM", names)
defs = re.findall(r"def (stackRank|dUnresolved|pivotStack) [^\n]*", src)
print("DEFS", defs)
lsrc = open(LAB + "/lean/WitnessedLie/Foundations.lean").read()
lnames = re.findall(r"theorem (wl\w*[Ss]tackRank\w*|wlDUnresolved\w*)", lsrc)
print("WL", lnames[-40:])
ldefs = re.findall(r"def (wlStackRank|wlDUnresolved) [^\n]*", lsrc)
print("WLDEFS", ldefs)
