log=open("/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_055_compile.log").read()
errs=[l for l in log.splitlines() if "error" in l]
print("NERR", len(errs))
for e in errs[:12]: print(e[:400])
# print context around first error line number
import re
for e in errs[:6]:
    m=re.search(r":(\d+):", e)
    if m:
        ln=int(m.group(1)); lines=open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/Work055.lean").read().splitlines()
        print("CTX", ln, " || ".join(x.strip()[:90] for x in lines[max(0,ln-3):ln+2]))
