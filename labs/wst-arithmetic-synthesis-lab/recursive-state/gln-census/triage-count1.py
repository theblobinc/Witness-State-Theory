import re, json
P = "/datastore2/xavi-wg/math/Witness-State-Theory/corpus/ext-tools/gln-main/Challenge.lean"
lines = open(P, encoding="utf-8").read().split("\n")
sorry_re = re.compile(r"(?<![A-Za-z0-9_'])sorry(?![A-Za-z0-9_'])")
decl_re = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|unsafe|partial|scoped|local)\s+)*(theorem|lemma|def|structure|class|instance|abbrev|axiom)\b\s*([A-Za-z0-9_'.]+)?")
decls = []
for i, ln in enumerate(lines, 1):
    m = decl_re.match(ln)
    if m:
        decls.append((i, m.group(1), m.group(2) or ""))
sorries = [i for i, ln in enumerate(lines, 1) if sorry_re.search(ln)]
print("total lines", len(lines), "sorry lines", len(sorries), "decls total", len(decls))
import bisect
starts = [d[0] for d in decls]
from collections import Counter
c = Counter()
owner = {}
for s in sorries:
    j = bisect.bisect_right(starts, s) - 1
    if j >= 0:
        key = (decls[j][1], decls[j][2], decls[j][0])
    else:
        key = ("NONE", "", 0)
    c[key] += 1
    owner[s] = key
out = open("/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-arithmetic-synthesis-lab/recursive-state/gln-census/triage-count1.out.txt", "w")
out.write(f"total lines {len(lines)} sorry lines {len(sorries)} decls total {len(decls)}\n")
out.write(f"decls with sorries: {len(c)}\n")
for (kind, name, start), n in sorted(c.items(), key=lambda kv: kv[0][2]):
    out.write(f"{start}\t{kind}\t{name}\t{n}\n")
out.close()
print("WROTE", len(c))
