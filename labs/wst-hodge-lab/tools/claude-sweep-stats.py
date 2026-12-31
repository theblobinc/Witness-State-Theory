import json
from collections import Counter
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
r = json.load(open(LAB + "/results/claude-tame-recon-sweep-20261230.json"))
done_before = {(2, c) for c in range(0, 12)} | {(2, 120), (3, 0), (3, 1)}
new = [b for b in r["blocks"] if (b["prime"], b["component"]) not in done_before]
p2 = [b for b in new if b["prime"] == 2]
p3 = [b for b in new if b["prime"] == 3]
out = {
  "new_p2": len(p2), "new_p3": len(p3),
  "p2_f4_rank_counts": Counter(str(b["f4_rank"]) for b in p2),
  "p2_det_f4_counts": Counter(b["det_f4"] for b in p2),
  "p2_ground_det_counts": Counter(str(b["computed_ground_det"]) for b in p2),
  "p3_ground_det_counts": Counter(str(b["computed_ground_det"]) for b in p3),
  "p3_rank_eq_dim_all": all(b["computed_ground_rank"] == b["ground_dimension"] for b in p3),
  "chunk_sha_prod3": r["node_chunk_sha256"]["prod3"],
  "chunk_sha_vm1": r["node_chunk_sha256"]["vm1"],
  "chunk_files_identical": r["node_chunk_sha256"]["prod3"] == r["node_chunk_sha256"]["vm1"],
}
json.dump(out, open(LAB + "/results/claude-sweep-stats.json", "w"), indent=1, default=str)
print("STATS DONE")
