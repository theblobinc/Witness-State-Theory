# SPDX-License-Identifier: MIT
import pilot,csv,json,io,concurrent.futures,multiprocessing
from pathlib import Path
r=Path.cwd();b=r.parent/'wst-prize-lab';d=r/'full-benchmark'
for x in ('results','prize-candidates','benchmarks'):(d/x).mkdir(parents=True,exist_ok=True)
raw=(b/'submissions/submission_best.csv').read_bytes();praw=(b/'data/puzzles.csv').read_bytes()
h=pilot.digest(raw);p={x['id']:x for x in csv.DictReader(io.StringIO(praw.decode()))}; s={x['id']:json.loads(x['program']) for x in csv.DictReader(io.StringIO(raw.decode()))}
assert len(s)==1000 and set(p)==set(s)
rows=[(i,json.loads(p[i]['starting_values']),json.loads(p[i]['targets']),int(p[i]['value_limit']),s[i]) for i in sorted(s)]
meta={'source_sha256':h,'puzzles_sha256':pilot.digest(praw),'verifier_sha256':pilot.digest((b/'src/verifier.py').read_bytes()),'all_instruction_count':sum(map(len,s.values())),'cohort':sorted(s)}
(d/'benchmarks/snapshot.json').write_text(json.dumps(meta,indent=2))
pilot.ROOT=d
with concurrent.futures.ProcessPoolExecutor(max_workers=2,mp_context=multiprocessing.get_context('fork')) as pool:
 jobs=[pool.submit(pilot.run_lane,w,rows,h) for w in (2,3)]
 result=[j.result() for j in jobs]
print(json.dumps(result))
