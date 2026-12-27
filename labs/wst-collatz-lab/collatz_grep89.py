import re, json
src = open("/datastore2/xavi-wg/math/wst-collatz-lab/lean/CollatzWitness.lean").read()
hits = []
for i, line in enumerate(src.splitlines(), 1):
    for m in re.finditer(r"\b(sorry|admit)\b", line):
        hits.append((i, m.group(1), line.strip()[:110]))
print(json.dumps({"word_boundary_sorry_admit_hits": len(hits), "hits": hits[:20],
  "substring_admit_count": src.count("admit"), "substring_sorry_count": src.count("sorry")}))
