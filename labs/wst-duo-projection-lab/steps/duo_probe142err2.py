p="/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step142_dim_lean_output.txt"
lines=open(p).read().splitlines()
for i in range(80,115):
    if i < len(lines): print(i+1, lines[i][:350], flush=True)
print("ERR2_DONE")
