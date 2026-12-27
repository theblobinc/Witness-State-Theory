import json, sys
d=json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/grep22.json"))
lo=int(sys.argv[1]); hi=int(sys.argv[2])
for l in d["lines"][lo:hi]: print(l)
