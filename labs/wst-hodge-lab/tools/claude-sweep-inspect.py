import json, sys
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
rank = json.load(open(LAB + "/witnesses/tame-block-rank.json"))
man = json.load(open(LAB + "/witnesses/tame-block-lean-manifest.json"))
out = {}
out["rank_top_type"] = type(rank).__name__
out["man_top_type"] = type(man).__name__
if isinstance(rank, dict):
    out["rank_keys"] = list(rank.keys())[:20]
if isinstance(man, dict):
    out["man_keys"] = list(man.keys())[:20]

def find_blocks(obj):
    # locate the list of block records in either file
    if isinstance(obj, list):
        return obj
    if isinstance(obj, dict):
        for k, v in obj.items():
            if isinstance(v, list) and v and isinstance(v[0], dict):
                return v
    return None

rb = find_blocks(rank)
mb = find_blocks(man)
out["rank_blocks"] = len(rb) if rb else None
out["man_blocks"] = len(mb) if mb else None
if rb:
    out["rank_entry_keys"] = sorted(rb[0].keys())
    from collections import Counter
    out["rank_primes"] = Counter(str(b.get("prime")) for b in rb)
    out["rank_components_p2"] = sorted(b.get("component") for b in rb if b.get("prime") == 2)[:5]
    out["rank_components_p2_max"] = max(b.get("component") for b in rb if b.get("prime") == 2)
    out["rank_components_p3_max"] = max((b.get("component") for b in rb if b.get("prime") == 3), default=None)
    # one full P3 entry, ground matrix included if small
    for b in rb:
        if b.get("prime") == 3:
            out["p3_sample"] = b
            break
    for b in rb:
        if b.get("prime") == 2 and b.get("component") == 12:
            out["p2_012_sample_keys"] = {k: (v if not isinstance(v, list) or len(str(v)) < 200 else "LIST") for k, v in b.items()}
            break
if mb:
    out["man_entry_keys"] = sorted(mb[0].keys())
    for b in mb:
        if b.get("prime") == 3:
            out["man_p3_sample"] = {k: (v if not isinstance(v, list) or len(str(v)) < 300 else "LIST") for k, v in b.items()}
            break
json.dump(out, open(LAB + "/results/claude-sweep-inspect.json", "w"), indent=1, default=str)
print("INSPECT DONE", out.get("rank_blocks"), out.get("man_blocks"))
