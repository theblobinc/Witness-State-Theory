out = open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_022_compile.log").read()
errs = [l for l in out.splitlines() if "error" in l.lower()]
print("NERR", len(errs))
for l in errs[:12]:
    print(l[:220])
