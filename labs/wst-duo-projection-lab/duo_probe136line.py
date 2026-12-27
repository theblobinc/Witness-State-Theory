LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
lines = open(LAB + "/lean/AxiomCheck140.lean").read().splitlines()
for i in range(12424, 12442):
    print(i + 1, repr(lines[i][:170]))
out = open(LAB + "/results/step136_dim_lean_output.txt").read().splitlines()
for i, l in enumerate(out):
    if "could not prove" in l:
        for j in range(i, min(i + 14, len(out))):
            print("OUT", j, out[j][:200])
        break
