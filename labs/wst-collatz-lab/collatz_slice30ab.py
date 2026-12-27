import json, sys
LAB = "/datastore2/xavi-wg/math/wst-collatz-lab"
d = json.load(open(LAB + "/data/inspect30.json"))
which = sys.argv[1]
if which == "A":
    print("=== STATE_TAIL ===")
    print(d["state_tail"])
    print("=== ROADMAP ===")
    print(d["roadmap"])
elif which == "B":
    print("=== LEAN_DEFS ===")
    print("\n".join(d["lean_defs"]))
    print("=== SRC ===")
    for k in sorted(d):
        if k.startswith("src_"):
            print(k, d[k]["bytes"], "||", " ; ".join(d[k]["sigs"]))
    print("=== CENSUS002 ===")
    print(json.dumps(d["census002_summary"])[:1800])
    print("DU", d["du_math"])
