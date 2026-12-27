lines = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read().splitlines()
print("total", len(lines))
for i, l in enumerate(lines, 1):
    s = l.strip()
    if s.startswith(("namespace", "end ", "end", "section", "open ")):
        print(i, s[:100])
print("== last 12 lines ==")
for i in range(len(lines)-12, len(lines)):
    print(i+1, lines[i][:110])
