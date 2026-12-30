import os, sys
# daemonize: parent exits at once so the host_command lane returns;
# the child does the work and writes a done-marker.
if os.fork() > 0:
    print("LAUNCHED")
    sys.exit(0)
os.setsid()
sys.stdout = open("/dev/null", "w")
sys.stderr = open("/tmp/triage-extract3.err", "w")

import re, json, gzip, base64
from collections import Counter

BASE = "/datastore2/xavi-wg/math/Witness-State-Theory"
P = BASE + "/corpus/ext-tools/gln-main/Challenge.lean"
CENSUS = BASE + "/labs/wst-arithmetic-synthesis-lab/recursive-state/gln-census"
OUT = CENSUS + "/challenge-triage-raw.json"
MARK = CENSUS + "/challenge-triage-raw.done"

text = open(P, encoding="utf-8").read()
lines = text.split("\n")
sorry_re = re.compile(r"(?<![A-Za-z0-9_'])sorry(?![A-Za-z0-9_'])")
decl_re = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|noncomputable|unsafe|partial|scoped|local)\s+)*(theorem|lemma|def|structure|class|instance|abbrev|axiom)\b\s*([^\s(:{]+)?")

decls = []
for i, ln in enumerate(lines, 1):
    m = decl_re.match(ln)
    if m:
        decls.append({"start": i, "kind": m.group(1), "name": (m.group(2) or "").strip()})
for j, d in enumerate(decls):
    d["end"] = (decls[j + 1]["start"] - 1) if j + 1 < len(decls) else len(lines)

def header_of(d):
    parts = []
    for ln in lines[d["start"] - 1: min(d["end"], d["start"] + 45)]:
        parts.append(ln.strip())
        if ":=" in ln or re.search(r"\bwhere\b", ln):
            break
    h = re.sub(r"\s+", " ", " ".join(parts))
    if ":=" in h:
        h = h[: h.index(":=") + 2]
    return h[:1000]

import bisect
starts = [d["start"] for d in decls]
sorry_lines = [i for i, ln in enumerate(lines, 1) if sorry_re.search(ln)]
by_decl = {}
for s in sorry_lines:
    j = bisect.bisect_right(starts, s) - 1
    if j >= 0:
        by_decl.setdefault(j, []).append(s)

# census name index via regex over raw JSONL text (no JSON parse):
# each line is one file object: {"path": "...", ..., "decls": [{"name": "...", "kind": "...", ...}, ...]}
name_idx = {}
path_re = re.compile(r'^\{"path": "((?:[^"\\]|\\.)*)"')
declitem_re = re.compile(r'\{"name": "((?:[^"\\]|\\.)*)", "kind": "((?:[^"\\]|\\.)*)"')
for fn in sorted(os.listdir(CENSUS)):
    if not fn.endswith(".jsonl"):
        continue
    with open(os.path.join(CENSUS, fn), encoding="utf-8") as f:
        for line in f:
            pm = path_re.match(line)
            if not pm:
                continue
            path = pm.group(1)
            if path == "Challenge.lean":
                continue
            for nm, kd in declitem_re.findall(line):
                if nm:
                    s = name_idx.setdefault(nm, set())
                    if len(s) < 8:
                        s.add(path + "::" + kd)

records = []
for j, slist in sorted(by_decl.items()):
    d = decls[j]
    name = d["name"]
    exact = sorted(name_idx.get(name, []))[:8] if name else []
    leaf = name.split(".")[-1] if name else ""
    leaf_matches = []
    if leaf and leaf != name and len(leaf) >= 5:
        leaf_matches = sorted(name_idx.get(leaf, []))[:8]
    suffix_matches = []
    if name and "." not in name and len(name) >= 5:
        for nm, paths in name_idx.items():
            if nm.endswith("." + name):
                suffix_matches.extend(sorted(paths)[:2])
        suffix_matches = sorted(set(suffix_matches))[:8]
    sorry_texts = [re.sub(r"\s+", " ", lines[s - 1].strip())[:200] for s in slist]
    records.append({
        "name": name, "kind": d["kind"], "start": d["start"], "end": d["end"],
        "sorry_count": len(slist), "sorry_lines": slist,
        "header": header_of(d), "sorry_texts": sorry_texts,
        "exact_matches": exact, "leaf_matches": leaf_matches, "suffix_matches": suffix_matches,
    })
records.sort(key=lambda r: r["start"])
summary = {
    "file_lines": len(lines), "sorry_lines_total": len(sorry_lines),
    "decls_total": len(decls), "decls_with_sorries": len(records),
    "kinds": dict(Counter(r["kind"] for r in records)),
    "census_names_indexed": len(name_idx),
    "with_exact_match": sum(1 for r in records if r["exact_matches"]),
    "with_any_match": sum(1 for r in records if r["exact_matches"] or r["leaf_matches"] or r["suffix_matches"]),
}
with open(OUT, "w", encoding="utf-8") as f:
    json.dump({"summary": summary, "records": records}, f, ensure_ascii=False)
gz = gzip.compress(open(OUT, "rb").read(), 9)
with open(OUT + ".gz.b64", "w") as f:
    f.write(base64.b64encode(gz).decode())
with open(MARK, "w") as f:
    f.write(json.dumps(summary) + "\nRAW %d B64GZ %d\n" % (os.path.getsize(OUT), os.path.getsize(OUT + ".gz.b64")))
