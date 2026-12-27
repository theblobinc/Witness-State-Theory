import json, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/inspect30.json"))
which = sys.argv[1]
if which == "state":
    print(d["state_tail"])
elif which == "roadmap1":
    print(d["roadmap"][:2500])
elif which == "roadmap2":
    print(d["roadmap"][2500:5200])
elif which == "defs":
    print("\n".join(d["lean_defs"]))
elif which == "src":
    for k in sorted(d):
        if k.startswith("src_"):
            print(k, d[k]["bytes"], "||", " ; ".join(d[k]["sigs"]))
elif which == "census":
    print(json.dumps(d["census002_summary"])[:3000])
    print("DU", d["du_math"])
