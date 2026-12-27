"""Generate a Lean-core endpoint without altering the original row manifest.

The generated proof imports the exact existing RowTraceAssembly and
HodgePackedListKernel. Source hashing is an input-integrity check; only
Lean compilation of the endpoint discharges the ordered-list theorem.
"""
import argparse
import hashlib
import json
from pathlib import Path


def digest(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def emit(generated, published, prime, output):
    generated, published, output = map(Path, (generated, published, output))
    if prime not in (2, 3):
        raise ValueError("prime")
    actual = json.loads((generated / "manifest.json").read_text())
    expected = json.loads(published.read_text())[str(prime)]
    if actual != expected or actual["prime"] != prime:
        raise ValueError("published manifest mismatch")
    n = actual["n"]
    if type(n) is not int or n <= 0:
        raise ValueError("invalid width")
    checks = {
        "RowTraceData.lean": actual["trace_source_sha256"],
        "RowTraceAssembly.lean": actual["assembly_sha256"],
    }
    start = 0
    for chunk in actual["chunks"]:
        count = chunk["count"]
        name = f"RowChunk{start:04}.lean"
        if chunk["start"] != start or chunk["file"] != name or type(count) is not int or count <= 0:
            raise ValueError("invalid chunk coverage")
        checks[name] = chunk["sha256"]
        start += count
    if start != n:
        raise ValueError("incomplete chunk coverage")
    for name, want in checks.items():
        if digest(generated / name) != want:
            raise ValueError(f"source mismatch: {name}")
    code = f"""import RowTraceAssembly
import HodgePackedListKernel
open WST.Hodge.PackedAtom WST.Hodge.PackedRowTrace
open WST.Hodge.PackedListAssembly WST.Hodge.PackedTraceModularSound
open WST.Hodge.PackedListKernel
namespace RowTraceNaturalKernel
theorem zero_kernel :
    ∀ x, Solves {prime} (familyFromRows RowTraceAssembly.rows) x ↔
      ∀ i : Fin {n}, x i.val % {prime} = 0 :=
  checked_list_zero_kernel (by decide : {prime}=2 ∨ {prime}=3)
    RowTraceData.trace RowTraceAssembly.rows RowTraceAssembly.indices RowTraceAssembly.checked
#print axioms zero_kernel
end RowTraceNaturalKernel
"""
    if output.name != "RowTraceNaturalKernel.lean":
        raise ValueError("unexpected endpoint filename")
    output.parent.mkdir(parents=True, exist_ok=True)
    # Never replace the published assembly or trace sources.
    output.write_text(code)
    return {"prime": prime, "n": n, "checked_source_files": len(checks),
            "manifest_sha256": digest(generated / "manifest.json"),
            "endpoint_sha256": digest(output),
            "scope": "generated only; requires successful Lean compilation and axiom audit"}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--generated", type=Path, required=True)
    parser.add_argument("--published", type=Path, required=True)
    parser.add_argument("--prime", type=int, choices=(2, 3), required=True)
    parser.add_argument("--output", type=Path, required=True)
    a = parser.parse_args()
    print(json.dumps(emit(a.generated, a.published, a.prime, a.output), sort_keys=True))
