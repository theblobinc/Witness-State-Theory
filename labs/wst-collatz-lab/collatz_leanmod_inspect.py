import pathlib
p = pathlib.Path("/datastore2/xavi-wg/math/wst-collatz-lab/lean-modular/CollatzModular/CoreArith.lean")
lines = p.read_text(encoding="utf-8").splitlines()
print("TOTAL", len(lines))
for i in range(max(0, len(lines)-12), len(lines)):
    print(i+1, repr(lines[i])[:160])
# also: any inner namespace/section lines in the monolith?
mono = pathlib.Path("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read_text(encoding="utf-8").splitlines()
import re
hits = [(i+1, l) for i, l in enumerate(mono) if re.match(r"^(namespace|section|end)\b", l)]
print("TOPLEVEL_NS_SEC_END", len(hits))
for n, l in hits[:20]:
    print(n, l[:100])
