import json, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/inspect30.json"))
which = sys.argv[1]
if which == "state":
    print(d["state_tail"][-1400:])
elif which == "roadmapA":
    print(d["roadmap"][:1400])
elif which == "roadmapB":
    print(d["roadmap"][1400:])
elif which == "defs":
    txt = "\n".join(d["lean_defs"])
    rz = d.get("src_realizability.py", {})
    txt += "\n== REALIZABILITY %d ==\n" % rz.get("bytes", -1) + " ; ".join(rz.get("sigs", []))
    print(txt[:1400])
elif which == "census":
    c = d["census002_summary"]
    print("KEYS", sorted(c.keys()))
    for k, v in c.items():
        s = json.dumps(v)
        if any(t in k.lower() for t in ("desc", "last", "max", "prefix", "ge")) or len(s) < 120:
            print(k, "=", s[:300])
    print("DU", d["du_math"])
