import os
p = "/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean"
lines = open(p).read().splitlines()
for idx in range(468, min(516, len(lines))):
    print("%d: %s" % (idx + 1, lines[idx][:160]))
print("total_lines", len(lines))
