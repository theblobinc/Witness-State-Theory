"""Prod4-side: filter chunk-s5c-prod4 improvements against LOCAL incumbent
lengths (results/local_lengths.json). Writes results/s5c_beating.json with
only strictly-beating programs and prints a one-line receipt."""
import json, os
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
lengths = json.load(open(os.path.join(LAB, "results/local_lengths.json")))
imp = json.load(open(os.path.join(LAB, "results/chunk-s5c-prod4/improved_programs.json")))
beating = {pid: p for pid, p in imp.items() if pid in lengths and len(p) < lengths[pid]}
saved = sum(lengths[pid] - len(p) for pid, p in beating.items())
with open(os.path.join(LAB, "results/s5c_beating.json"), "w") as f:
    json.dump(beating, f)
done = open(os.path.join(LAB, "results/chunk-s5c-prod4/done.txt")).read().split()
print(f"S5C_FILTER candidates={len(imp)} beating={len(beating)} saved={saved} chunk_done={len(done)}/120")
with open(os.path.join(LAB, "results/s5c_filter_receipt.txt"), "w") as f:
    f.write(f"candidates={len(imp)} beating={len(beating)} saved={saved} chunk_done={len(done)}/120\n")
