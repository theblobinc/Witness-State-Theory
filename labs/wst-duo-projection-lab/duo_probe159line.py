LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"
lines = open(LAB + "/lean/AxiomCheck159.lean").read().splitlines()
print("TOTAL", len(lines))
for i in range(12915, 12945):
    if 0 <= i < len(lines):
        print(i + 1, ":", lines[i][:160])
print("PROBE159LINE_DONE")
