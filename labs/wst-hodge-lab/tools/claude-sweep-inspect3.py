import json, hashlib
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
rank = json.load(open(LAB + "/witnesses/tame-block-rank.json"))
man = { (m["prime"], m["component"]): m for m in json.load(open(LAB + "/witnesses/tame-block-lean-manifest.json"))["modules"] }
out = {}

def canon_hashes(mat):
    res = {}
    for name, s in [
        ("json_compact", json.dumps(mat, separators=(",", ":"))),
        ("json_default", json.dumps(mat)),
        ("rows_concat", "".join("".join(str(x) for x in row) for row in mat)),
        ("rows_lines", "\n".join("".join(str(x) for x in row) for row in mat)),
    ]:
        res[name] = hashlib.sha256(s.encode()).hexdigest()
    return res

def sample(prime, comp, dump_matrix=False):
    c = rank["primes"][str(prime)]["components"][comp]
    m = man[(prime, comp)]
    d = {
        "rows": c["rows"], "columns": c["columns"],
        "ground_dimension": c["ground_dimension"],
        "ground_determinant": c["ground_determinant"],
        "rank": c["rank"], "character": c["character"], "orbit": c.get("orbit"),
        "ground_matrix_sha256": c["ground_matrix_sha256"],
        "minor_sha256": c.get("minor_sha256"),
        "man_dimension": m["dimension"], "man_ground_sha256": m["ground_sha256"],
        "man_reordered_sha256": m["reordered_sha256"],
        "man_perm_len": len(m["row_permutation"]),
        "mat_rows": len(c["ground_matrix"]),
        "mat_row0_len": len(c["ground_matrix"][0]) if c["ground_matrix"] else 0,
        "hash_variants": canon_hashes(c["ground_matrix"]),
    }
    if dump_matrix:
        d["matrix"] = c["ground_matrix"]
    else:
        d["matrix_first4x8"] = [row[:8] for row in c["ground_matrix"][:4]]
    return d

out["p2_012"] = sample(2, 12, dump_matrix=True)
out["p3_002"] = sample(3, 2, dump_matrix=True)
out["p3_031"] = sample(3, 31, dump_matrix=False)
out["p2_000"] = sample(2, 0, dump_matrix=True)
out["p3_000"] = sample(3, 0, dump_matrix=False)
json.dump(out, open(LAB + "/results/claude-sweep-inspect3.json", "w"), indent=1, default=str)
print("INSPECT3 DONE")
