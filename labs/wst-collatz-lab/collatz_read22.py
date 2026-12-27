import json, sys
LAB="/datastore2/xavi-wg/math/wst-collatz-lab"
d=json.load(open(LAB+"/data/inspect22.json"))
which=sys.argv[1] if len(sys.argv)>1 else "tree"
if which=="tree": print("\n".join(d["tree"]))
elif which=="wit": print("\n".join(d["witness_head"]))
elif which=="real": print("\n".join(d["realiz_head"]))
elif which=="state": print(d["state_tail"])
elif which=="road": print(d["roadmap"])
