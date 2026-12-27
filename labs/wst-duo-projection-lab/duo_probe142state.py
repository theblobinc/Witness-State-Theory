p="/datastore2/xavi-wg/math/wst-duo-projection-lab/STATE.md"
t=open(p).read()
print("HAS_CORRECTION", "step 142 correction" in t)
print("HAS_REV139", "Rev 139" in t)
print(t[t.rfind("## Rev 139 correction"):][:700] if "## Rev 139 correction" in t else t[-500:])
print("STATEPROBE_DONE")
