import json
d=json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/grep22.json"))
for l in d["lines"]: print(l)
