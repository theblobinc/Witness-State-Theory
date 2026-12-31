import hashlib
import io
import os

PATH = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-lefttosolve-lab/src/prooffinder/commit.py"

with io.open(PATH, encoding="utf-8") as f:
    src = f.read()

old_sha = hashlib.sha256(src.encode("utf-8")).hexdigest()

# 1. New --cascade argument, right after the --commit argument.
anchor1 = '    ap.add_argument("--commit", action="store_true", help="actually land the commit (default is dry-run)")\n'
assert src.count(anchor1) == 1, "anchor1 count %d" % src.count(anchor1)
src = src.replace(anchor1, anchor1 +
    '    ap.add_argument("--cascade", default="", help="path to a cascade verification report JSON (cascade.py); when given, the commit is refused unless the cascade is deployable, and the manifest carries the dependency graph")\n')

# 2. Cascade gating, right after the evidence-bar validation.
anchor2 = "    reasons = validate_evidence(args.evidence_type, evidence)\n"
assert src.count(anchor2) == 1, "anchor2 count %d" % src.count(anchor2)
cascade_block = anchor2 + (
    "    cascade = None\n"
    "    if getattr(args, \"cascade\", \"\"):\n"
    "        with open(args.cascade) as f:\n"
    "            cascade = json.load(f)\n"
    "        if not cascade.get(\"deployable\"):\n"
    "            bad = [n.get(\"node\") for n in cascade.get(\"nodes\", []) if n.get(\"status\") != \"verified\"]\n"
    "            reasons.append(\"cascade verification is not deployable; unverified dependencies: %s\" % (\", \".join(str(b) for b in bad[:5]),))\n"
)
src = src.replace(anchor2, cascade_block)

# 3. The manifest carries the dependency graph when a cascade is supplied.
anchor3 = '        "evidence": evidence,\n'
assert src.count(anchor3) == 1, "anchor3 count %d" % src.count(anchor3)
src = src.replace(anchor3, anchor3 +
    '        "dependency_graph": cascade,\n')

with io.open(PATH, "w", encoding="utf-8") as f:
    f.write(src)

new_sha = hashlib.sha256(src.encode("utf-8")).hexdigest()
print("OLD_SHA", old_sha)
print("NEW_SHA", new_sha)
print("NEW_BYTES", len(src.encode("utf-8")))
