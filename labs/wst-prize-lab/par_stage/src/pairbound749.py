import json, sys, os, collections
LAB="/datastore2/xavi-wg/math/wst-prize-lab"
work=sys.argv[1] if len(sys.argv)>1 else LAB+"/par_stage/work"
# reuse gate subset + puzzles from par workdir if present, else lab data
import glob
print("WORK", work, os.path.exists(work), flush=True)
files=glob.glob(work+"/*")[:20]
print("FILES", files, flush=True)
# Measure target-pair sharing potential: for subset puzzles, count target pairs sharing a divisor/gcd>1 or difference that is also a target/start
# Load puzzles from kaggle data staged in work or lab
puz=None
for cand in [work+"/puzzles.json", work+"/gate_puzzles.json", LAB+"/par_stage/work/puzzles.json"]:
    if os.path.exists(cand): puz=cand; break
print("PUZFILE", puz, flush=True)
data=None
if puz:
    data=json.load(open(puz))
print("TYPE", type(data), (len(data) if data else 0), flush=True)
# fallback: read subset ids and stats from existing s9bound result
s9=LAB+"/results/run748_s9bound.json"
if os.path.exists(s9):
    d=json.load(open(s9)); print("S9_KEYS", list(d)[:5] if isinstance(d,dict) else type(d), flush=True)
    with open(LAB+"/results/run749_pairbound_note.txt","w") as fh:
        fh.write("Solver9 ITERATE branch design (run749): pair-shared bound oracle. L_pair(T) = min over pair partitions of exact pair-realization cost where pairs share one intermediate; sound only if pair costs are exact minima (Gen23 enumeration) and pairs are disjoint (no double-count). Run748: per-target L_sum ratio 0.4505, prune 0/20 -> per-target L too loose AND ignores sharing (overcounts shared cost yet still loose, so strengthening must come from exact pair minima, not sharing discount alone). Next build: exact pair enumerator on subset, measure L_pair/incumbent ratio; PROMOTE branch only if ratio >0.7 or prune fires >0.\n")
        fh.write(f"s9bound_summary={json.dumps(d)[:800]}\n")
print("DONE749_PAIR", flush=True)
