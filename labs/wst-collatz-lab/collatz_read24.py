import json
d = json.load(open("/datastore2/xavi-wg/math/wst-collatz-lab/data/inspect24.json"))
print("SHA", d["sha16"], "BYTES", d["bytes"])
for l in d["defs"]:
    print(l)
print("STATE_TAIL:", d["state_tail"][-500:].replace("\n", " | "))
