import os, sys
if os.fork() > 0:
    print("LAUNCHED")
    sys.exit(0)
os.setsid()
sys.stdout = open("/dev/null", "w")
sys.stderr = open("/tmp/triage-extract4.err", "w")

import re, json, gzip, base64

BASE = "/datastore2/xavi-wg/math/Witness-State-Theory"
CENSUS = BASE + "/labs/wst-arithmetic-synthesis-lab/recursive-state/gln-census"
RAW = CENSUS + "/challenge-triage-raw.json"
OUT = CENSUS + "/challenge-triage-matches.json"

raw = json.load(open(RAW, encoding="utf-8"))
targets = {}
for r in raw["records"]:
    if r["name"]:
        targets.setdefault(r["name"], []).append(r)

def toks(s):
    return set(re.findall(r"[A-Za-z0-9_']+", s))

path_re = re.compile(r'^\{"path": "((?:[^"\\]|\\.)*)"')
declitem_re = re.compile(r'\{"name": "((?:[^"\\]|\\.)*)", "kind": "((?:[^"\\]|\\.)*)", "stmt": "((?:[^"\\]|\\.)*)"')
found = {name: [] for name in targets}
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
            for nm, kd, stmt in declitem_re.findall(line):
                if nm in targets and len(found[nm]) < 12:
                    try:
                        stmt_u = json.loads('"' + stmt + '"')
                    except Exception:
                        stmt_u = stmt
                    found[nm].append({"path": path, "kind": kd, "stmt": stmt_u[:220]})

out = {}
for name, recs in targets.items():
    h = recs[0]["header"]
    ht = toks(h)
    scored = []
    for m in found[name]:
        st = toks(m["stmt"])
        inter = len(ht & st)
        union = len(ht | st) or 1
        scored.append({**m, "jaccard": round(inter / union, 3), "overlap": inter})
    scored.sort(key=lambda m: -m["jaccard"])
    out[name] = scored

with open(OUT, "w", encoding="utf-8") as f:
    json.dump(out, f, ensure_ascii=False)
gz = gzip.compress(open(OUT, "rb").read(), 9)
with open(OUT + ".gz.b64", "w") as f:
    f.write(base64.b64encode(gz).decode())
with open(CENSUS + "/challenge-triage-matches.done", "w") as f:
    f.write("names %d with_matches %d RAW %d B64GZ %d\n" % (
        len(out), sum(1 for v in out.values() if v), os.path.getsize(OUT), os.path.getsize(OUT + ".gz.b64")))
