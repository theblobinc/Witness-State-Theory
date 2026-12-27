log = open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_027_compile.log").read()
lines = log.splitlines()
print("LOGLINES", len(lines))
for i, l in enumerate(lines):
    if "error" in l:
        print("ERRLINE", i)
        for j in range(max(0, i - 2), min(len(lines), i + 6)):
            print(j, lines[j][:400])
        break
