"""Deterministically namespace both generated rank and signed-input sources.

Historical isolated modules use identical names for the two primes. Choose
one (or both) prime-specific families for a combined Lean import graph.
This produces new sources and a source map; old .oleans are NOT reusable for
a renamed module, and prior qualification receipts are not new receipts.
"""
import argparse
import hashlib
import json
from pathlib import Path
import re

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):
    return json.loads(p.read_text())

def source_names(rank, exact):
    rank_names = ["RowTraceData.lean", *[c["file"] for c in rank["chunks"]],
                  "RowTraceAssembly.lean", "RowTraceDeterminant.lean"]
    exact_names = [*[c["file"] for c in exact["chunks"]], "ExactMinorAssembly.lean"]
    all_names = rank_names + exact_names
    if len(set(all_names)) != len(all_names):
        raise ValueError("duplicate generated module")
    if any(not re.fullmatch(r"(RowTraceData|RowTraceAssembly|RowTraceDeterminant|RowChunk\d{4,}|ExactChunk\d{4,}|ExactMinorAssembly)\.lean", n) for n in all_names):
        raise ValueError("unexpected generated module name")
    return rank_names, exact_names

def transform(source, names):
    # Replace exact Lean identifier tokens only. Decimal literals, signs,
    # bitplanes, selectors and all arithmetic syntax remain unchanged.
    pattern = r"\b(?:" + "|".join(re.escape(k) for k in sorted(names, key=len, reverse=True)) + r")\b"
    return re.sub(pattern, lambda m: names[m.group()], source)

def source_map(rank_dir, exact_dir, rank_pub, exact_pub, prime, output):
    rank_dir, exact_dir, output = map(Path, (rank_dir, exact_dir, output))
    rank = read(rank_dir/"manifest.json")
    exact = read(exact_dir/"manifest.json")
    if rank != rank_pub[str(prime)] or exact != exact_pub[str(prime)]:
        raise ValueError("unpublished input manifest")
    if (rank["prime"] != prime or exact["prime"] != prime
            or rank["n"] != exact["n"] or rank["initial_sha256"] != exact["packed_minor_sha256"]):
        raise ValueError("prime or input mismatch")
    rank_names, exact_names = source_names(rank, exact)
    names = {Path(x).stem: f"SexticP{prime}" + Path(x).stem for x in rank_names+exact_names}
    expected = {c["file"]: c["sha256"] for c in rank["chunks"] + exact["chunks"]}
    expected.update({"RowTraceData.lean":rank["trace_source_sha256"],
                     "RowTraceAssembly.lean":rank["assembly_sha256"],
                     "RowTraceDeterminant.lean":rank["endpoint_sha256"],
                     "ExactMinorAssembly.lean":exact["assembly_sha256"]})
    if set(expected) != set(rank_names + exact_names):
        raise ValueError("manifest coverage mismatch")
    inputs = {x: rank_dir/x for x in rank_names}
    inputs.update({x: exact_dir/x for x in exact_names})
    for name, path in inputs.items():
        if digest(path) != expected[name]:
            raise ValueError("input source hash mismatch: " + name)
    output.mkdir(parents=True, exist_ok=False)
    inverse = {v:k for k,v in names.items()}
    records = []
    for name in rank_names+exact_names:
        old = inputs[name].read_text()
        new = transform(old,names)
        # Every change is reversible and only alters module/namespace tokens.
        if transform(new,inverse) != old:
            raise ValueError("nonreversible namespace rewrite: " + name)
        dest = output/(names[Path(name).stem]+".lean")
        dest.write_text(new)
        records.append({"original":name,"original_sha256":expected[name],
                        "renamed":dest.name,"renamed_sha256":digest(dest)})
    result = {"schema":"wst-hodge-prime-namespace-map/v1","prime":prime,
              "n":rank["n"],"rank_manifest_sha256":digest(rank_dir/"manifest.json"),
              "exact_manifest_sha256":digest(exact_dir/"manifest.json"),
              "literal_packed_sha256":rank["initial_sha256"],
              "literal_exact_sha256":exact["exact_minor_sha256"],
              "modules":records,
              "scope":"Exact reversible source-level name transform; fresh Lean compilation required for renamed artifacts."}
    (output/"namespace-map.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    return result

if __name__=="__main__":
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("rank_dir",type=Path);p.add_argument("exact_dir",type=Path)
    p.add_argument("rank_manifest",type=Path);p.add_argument("exact_manifest",type=Path)
    p.add_argument("prime",type=int,choices=(2,3));p.add_argument("out",type=Path)
    a=p.parse_args()
    result=source_map(a.rank_dir,a.exact_dir,read(a.rank_manifest),read(a.exact_manifest),a.prime,a.out)
    print(json.dumps({"prime":a.prime,"modules":len(result["modules"]),"map_sha256":digest(a.out/"namespace-map.json")}))
