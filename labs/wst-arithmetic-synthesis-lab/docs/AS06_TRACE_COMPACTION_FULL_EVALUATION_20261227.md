# AS-06: full exact trace-compaction evaluation (2026-12-27)

This independently replays the constructive algorithm described in
[AS-06 value-representative trace compaction](AS06_VALUE_REPRESENTATIVE_TRACE_COMPACTION_20261227.md).
It is a measurement on one immutable source snapshot, not a new accepted incumbent,
external submission, or global optimum.

| Quantity | Result |
|---|---:|
| Distinct scored puzzles checked | 1000 |
| Original programs accepted by exact verifier | 1000 |
| Compacted programs accepted by exact verifier | 1000 |
| Original instruction sum | 228310 |
| Compacted instruction sum | 228262 |
| Instructions saved | 48 |
| Improved puzzles | 43 |
| Unchanged puzzles | 957 |
| Worsened or invalid | 0 |

The largest individual reduction is three instructions. The source bytes were
unchanged at readback. Candidate programs were held in memory and not persisted,
promoted, or submitted. The compact canonical candidate digest is over sorted
JSON lines, one array `[id, program]` per line, compact separators and a trailing LF.

| Input/output | SHA-256 |
|---|---|
| Incumbent snapshot | aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa |
| Puzzle data | b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428 |
| Exact verifier source | d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f |
| Canonical candidate JSONL | 00082e5427ddd7012da7f01c967adb89a1c975298fe43c31bd1b26be06e03c51 |

The synthetic benchmark's much larger savings rate does not transfer to the
heavily optimized incumbent. This actual result is small but verified.
Reproduction requires the authorized exact input snapshots; no puzzle data or
candidate programs are included here.

## Reproduction

Save the following as a local script. Provide the incumbent CSV, scored puzzle
CSV, and exact verifier source by command-line argument. It reads and verifies
their pinned bytes and prints aggregate values only; it writes no candidate
file. Run with Python's `-B` flag to avoid bytecode cache output.

```python
# SPDX-License-Identifier: MIT
import csv, json, io, hashlib, sys
from pathlib import Path
from importlib.util import spec_from_file_location, module_from_spec

H = lambda b: hashlib.sha256(b).hexdigest()
source, puzzle, verifier = map(Path, sys.argv[1:4])
raw, data, code = source.read_bytes(), puzzle.read_bytes(), verifier.read_bytes()
assert H(raw) == "aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa"
assert H(data) == "b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428"
assert H(code) == "d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f"
spec = spec_from_file_location("exact_verifier", verifier)
mod = module_from_spec(spec)
spec.loader.exec_module(mod)
V = mod.verify_program
P = {r["id"]: r for r in csv.DictReader(io.StringIO(raw.decode()))}
D = {r["id"]: r for r in csv.DictReader(io.StringIO(data.decode()))}
assert len(P) == 1000 and set(P) == set(D)
old = new = improved = 0
dig = hashlib.sha256()
for i in sorted(P):
    r = D[i]
    S = json.loads(r["starting_values"])
    T = json.loads(r["targets"])
    L = int(r["value_limit"])
    p = json.loads(P[i]["program"])
    assert V(S, T, L, p)["valid"]
    g = S + [None] * (48-len(S))
    a = g.copy()
    q = []
    for o, u, v, d in p:
        x, y = g[u], g[v]
        z = {"+": lambda: x+y, "-": lambda: x-y,
             "*": lambda: x*y, "/": lambda: x//y}[o]()
        g[d] = z
        if z not in a:
            keep = {a.index(w) for w in g if w is not None and w != z}
            e = next(j for j in range(48) if j not in keep)
            q.append([o, a.index(x), a.index(y), e])
            a[e] = z
        assert all(w is None or w in a for w in g)
    assert V(S, T, L, q)["valid"] and len(q) <= len(p)
    old += len(p)
    new += len(q)
    improved += len(q) < len(p)
    dig.update((json.dumps([i, q], separators=(",", ":"))+"\n").encode())
assert H(source.read_bytes()) == H(raw)
assert (old, new, improved) == (228310, 228262, 43)
assert dig.hexdigest() == "00082e5427ddd7012da7f01c967adb89a1c975298fe43c31bd1b26be06e03c51"
print(old, new, improved, dig.hexdigest())
```

Any later assessment or promotion must follow the current owner and collector
protocol with a fresh incumbent snapshot and independent exact replay.
