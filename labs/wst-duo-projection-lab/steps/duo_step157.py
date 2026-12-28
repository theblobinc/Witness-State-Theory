import json, subprocess, sys, hashlib, os, re
LAB = "/datastore2/xavi-wg/math/wst-duo-projection-lab"

PATTERNS = ["S54.1", "11.6.164", "five-axis", "five axis", "FiveAxis", "five_axis"]
NAME_HINTS = ["rev54", "verify_duo_labels"]

def sha256_file(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def scan(root, max_files=200000):
    hits = []
    n = 0
    for dirpath, dirnames, filenames in os.walk(root):
        dirnames[:] = [d for d in dirnames if d not in (".git", "__pycache__", "node_modules")]
        for fn in filenames:
            n += 1
            if n > max_files:
                return hits, n, True
            p = os.path.join(dirpath, fn)
            name_hit = any(h in p for h in NAME_HINTS)
            lines = []
            if name_hit or fn.endswith((".py", ".md", ".tex", ".txt", ".json")):
                try:
                    with open(p, "r", errors="ignore") as f:
                        for i, line in enumerate(f, 1):
                            if any(pat in line for pat in PATTERNS):
                                lines.append((i, line.rstrip()[:300]))
                                if len(lines) >= 40:
                                    break
                except OSError:
                    pass
            if name_hit or lines:
                try:
                    hits.append({"path": p, "size": os.path.getsize(p),
                                 "sha256": sha256_file(p), "name_hint": name_hit,
                                 "matching_lines": lines})
                except OSError:
                    pass
    return hits, n, False

receipt = {"step": 157, "directive_item": "B.10 S54.1 five-axis source resolution"}
all_hits = []
scanned = {}
for root in ["/datastore2/xavi-wg/math"]:
    h, n, truncated = scan(root)
    all_hits += h
    scanned[root] = {"files_seen": n, "truncated": truncated, "hits": len(h)}
# The lab's own tree self-references are not the source; separate them.
external = [h for h in all_hits if not h["path"].startswith(LAB)]
lab_self = [h for h in all_hits if h["path"].startswith(LAB)]
named = [h for h in external if "verify_duo_labels_rev54" in h["path"]]
rev54 = [h for h in external if "rev54" in h["path"]]
receipt.update({"scanned": scanned, "external_hits": len(external),
                "lab_self_hits": len(lab_self), "named_file_hits": len(named),
                "rev54_path_hits": len(rev54)})
found = bool(named or rev54)

doc = ["# S54.1 five-axis source resolution (directive B.10, step 157)",
       "", "Search scope: " + json.dumps(scanned), "",
       "Outcome: " + ("FOUND - external source located (see hits below); "
                      "adoption remains a checked, attributed input leaf."
                      if found else
                      "NOT FOUND in the searched tree - the only S54.1 "
                      "mentions are the lab's own self-references. "
                      "Classification adoption stays PROVISIONAL; the item "
                      "is re-scoped as external to /datastore2/xavi-wg/math "
                      "and stays open, recorded here rather than dropped."),
       "", "## External hits"]
for h in external[:60]:
    doc.append("- `" + h["path"] + "` size " + str(h["size"]) +
               " sha256 " + h["sha256"])
    for i, line in h["matching_lines"][:10]:
        doc.append("  - L" + str(i) + ": " + line)
doc += ["", "## Lab self-references (not the source): " + str(len(lab_self))]
os.makedirs(LAB + "/references", exist_ok=True)
open(LAB + "/references/S54-RESOLUTION.md", "w").write("\n".join(doc) + "\n")
receipt["resolution_doc_sha256"] = hashlib.sha256(("\n".join(doc) + "\n").encode()).hexdigest()
receipt["found"] = found

def run_suite(testfile, timeout=1500):
    r = subprocess.run([sys.executable, testfile], cwd=LAB, capture_output=True, text=True, timeout=timeout)
    lines = [l for l in r.stdout.splitlines() if l.startswith(("PASS ", "FAIL "))]
    return {"rc": r.returncode, "pass": sum(1 for l in lines if l.startswith("PASS")),
            "fail": sum(1 for l in lines if l.startswith("FAIL"))}

suites = {}
for name in ["test_reference", "test_dimension_repair", "test_cardinality_semantics",
             "test_rref_rank_bridge", "test_supplementary_construction",
             "test_task_relative", "test_refinement", "test_time_varying",
             "test_snf_certificates", "test_cos_witness"]:
    p = LAB + "/tests/" + name + ".py"
    suites[name] = run_suite("tests/" + name + ".py") if os.path.exists(p) else {"rc": None, "pass": 0, "fail": 0}
receipt["suites"] = suites
receipt["suites_ok"] = all(v["rc"] == 0 for v in suites.values() if v["rc"] is not None)
du = subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True)
receipt["math_du_mb"] = int(du.stdout.split()[0])
sp = LAB + "/STATE.md"; st = open(sp).read()
outcome = ("FOUND: " + str(len(named)) + " named-file hits, " + str(len(rev54)) + " rev54-path hits among " + str(len(external)) + " external hits"
           if found else
           "NOT FOUND in /datastore2/xavi-wg/math (" + str(len(external)) + " external hits; " + str(len(lab_self)) + " lab self-references only) - adoption stays provisional, item re-scoped external-to-tree, still open")
entry = ("\n## Rev 154 - step 157: directive B.10 S54.1 five-axis source resolution\n"
 "- Search executed on prod4 over /datastore2/xavi-wg/math for verify_duo_labels_rev54.py, rev54 paths, and text mentions of S54.1 / 11.6.164 / five-axis. Outcome: " + outcome + ". Full provenance (paths, sizes, sha256, matching lines) in references/S54-RESOLUTION.md (sha256 " + receipt["resolution_doc_sha256"][:16] + "...).\n"
 "- Suites re-run: " + ", ".join(k + " " + str(v["pass"]) + "/" + str(v["fail"]) + " rc " + str(v["rc"]) for k, v in suites.items()) + ".\n"
 "- Verdict: EXTENDING - provenance groundwork serving the DUO typed-semantics core question; an honest NOT-FOUND with recorded scope is a result, not a discharge, and a FOUND would still require the adoption reconciliation as a separate step. Classification: computationally verified within stated bounds (search scope as recorded). Disk: /datastore2/xavi-wg/math = " + str(receipt["math_du_mb"]) + " MB (cap 50 GB). Next: directive B.11 consolidated reproducible release.\n")
if "## Rev 154" not in st: st += entry
open(sp, "w").write(st)
receipt["state_rev154"] = "## Rev 154" in open(sp).read()
json.dump(receipt, open(LAB + "/results/step157_receipt.json", "w"), indent=1)
print(json.dumps({k: receipt[k] for k in ("found", "external_hits", "suites_ok", "state_rev154", "math_du_mb")}))
print("STEP157_DONE")
