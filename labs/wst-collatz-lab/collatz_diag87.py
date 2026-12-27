s = open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_087_compile.log").read()
lines = s.split("\n")
idx = [i for i, ln in enumerate(lines) if "error" in ln.lower()]
print("LOG LINES", len(lines), "ERR IDX", idx[:10])
for i in idx[:6]:
    for j in range(max(0, i-2), min(len(lines), i+6)):
        print(j, lines[j][:300])
