import json
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
rank = json.load(open(LAB + "/witnesses/tame-block-rank.json"))
man = json.load(open(LAB + "/witnesses/tame-block-lean-manifest.json"))
out = {}
out["rank_schema"] = rank.get("schema")
out["rank_scope"] = rank.get("scope")
out["source_matrix_shape"] = rank.get("source_matrix_shape")
out["primitive_rank"] = rank.get("primitive_rank")
out["full_rank_with_h2"] = rank.get("full_rank_with_h2")
pr = rank.get("primes")
out["primes_type"] = type(pr).__name__
if isinstance(pr, dict):
    out["primes_keys"] = list(pr.keys())
    for pk, pv in pr.items():
        info = {"type": type(pv).__name__}
        if isinstance(pv, dict):
            info["keys"] = list(pv.keys())[:25]
            for k, v in pv.items():
                if isinstance(v, list) and v and isinstance(v[0], dict):
                    info["list_" + k] = {"n": len(v), "entry_keys": sorted(v[0].keys())}
                elif isinstance(v, list):
                    info["list_" + k] = {"n": len(v), "elem_type": type(v[0]).__name__ if v else None}
        out.setdefault("prime_detail", {})[str(pk)] = info
elif isinstance(pr, list):
    out["primes_len"] = len(pr)
    if pr and isinstance(pr[0], dict):
        out["primes_entry_keys"] = sorted(pr[0].keys())
mods = man["modules"]
out["man_count"] = len(mods)
out["man_order"] = [[m["prime"], m["component"], m["dimension"]] for m in mods]
json.dump(out, open(LAB + "/results/claude-sweep-inspect2.json", "w"), indent=1, default=str)
print("INSPECT2 DONE")
