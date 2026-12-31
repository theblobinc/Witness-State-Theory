#!/usr/bin/env python3
"""Stage the leaf-92 assembly bundle on the recurrence share and run the
mechanical statement checks. Runs on prod4 (tree + share both local)."""
import hashlib, json, os, re, shutil, sys

TREE = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
MIRROR = TREE + "/upstream/open-math-agents"
BASE = "/srv/xavi-recurrence-vm1-prepare/leaf92-assembly-20261231"
ANC = BASE + "/ancestors"
CAND = BASE + "/candidate"
STMT = BASE + "/statement"
for d in (ANC, CAND, STMT):
    os.makedirs(d, exist_ok=True)

FILES = [
    "statements/wp-hodge-conjecture.lean",
    "reductions/wp-hodge-conjecture.R3.lean",
    "reductions/wp-hodge-conjecture.R3.H2.R3.lean",
    "reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.lean",
    "reductions/wp-hodge-conjecture.R3.H2.R3.H1.R1.H1.R1.lean",
]
shas = {}
for rel in FILES:
    src = os.path.join(MIRROR, rel)
    dst = os.path.join(ANC, os.path.basename(rel))
    shutil.copyfile(src, dst)
    shas[rel] = hashlib.sha256(open(dst, "rb").read()).hexdigest()

draft_src = TREE + "/lean/drafts/HodgeLeaf92SubmissionDraft.lean"
draft_dst = CAND + "/HodgeLeaf92SubmissionDraft.lean"
shutil.copyfile(draft_src, draft_dst)
draft_sha = hashlib.sha256(open(draft_dst, "rb").read()).hexdigest()
driver_dst = BASE + "/leaf92_qualify.py"
shutil.copyfile(TREE + "/tools/leaf92_qualify.py", driver_dst)
driver_sha = hashlib.sha256(open(driver_dst, "rb").read()).hexdigest()

# --- extract the H1 statement block from the parent reduction source ---
parent = open(os.path.join(MIRROR, FILES[4]), encoding="utf-8").read()
lines = parent.split("\n")
start = next(i for i, l in enumerate(lines) if l.startswith("/-- Failure of exactness"))
end = next(i for i, l in enumerate(lines) if l.startswith("/-- Algebraic dimension drop"))
block = "\n".join(lines[start:end]).rstrip("\n") + "\n"
open(STMT + "/H1-statement.txt", "w", encoding="utf-8").write(block)
block_sha = hashlib.sha256(block.encode("utf-8")).hexdigest()

# --- mechanical checks ---
ns = re.search(r"(?m)^namespace\s+(OMA\.R_\S+)\s*$", parent).group(1)
defname = re.search(r"(?m)^def\s+(H1)\s*:\s*Prop", parent).group(1)
source_const = ns + "." + defname
sys.path.insert(0, TREE + "/tools")
from leaf92_qualify import strip_comments
draft = open(draft_dst, encoding="utf-8").read()
draft_code = strip_comments(draft)
asc = re.search(r"theorem\s+OMA\.solution\s*:\s*(\S+)", draft_code).group(1)
name_diff = "" if asc == source_const else "MISMATCH: draft %r vs source %r" % (asc, source_const)
checks = {
    "ancestor_shas": shas,
    "draft_sha256": draft_sha,
    "driver_sha256": driver_sha,
    "h1_statement_block_sha256": block_sha,
    "h1_statement_block_bytes": len(block.encode("utf-8")),
    "source_statement_constant": source_const,
    "draft_solution_ascription": asc,
    "statement_name_diff": name_diff if name_diff else "EMPTY (identical)",
    "draft_redefines_H1": bool(re.search(r"(?m)^def\s+H1\b", draft_code)),
    "draft_code_sorry_count": len(re.findall(r"\bsorry\b", draft_code)),
    "draft_code_native_decide_count": draft_code.count("native_decide"),
}
json.dump(checks, open(STMT + "/statement-checks.json", "w"), indent=1)
print(json.dumps(checks, indent=1))
