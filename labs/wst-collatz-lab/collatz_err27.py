import re
log = open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_027_compile.log").read()
errs = [l for l in log.splitlines() if "error" in l]
print("NERR", len(errs))
for l in errs[:14]:
    print(l[:250])
