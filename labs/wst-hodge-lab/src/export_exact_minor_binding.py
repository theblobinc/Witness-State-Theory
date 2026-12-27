"""Generate signed integer input bindings without changing rank trace sources.

Input is the exact integral evaluation matrix in the Pham basis, not the
modular matrix. Exact signed entries use offset + binary bitplanes. SHA-256
is source provenance, not a geometric identification or a Lean proof.
"""
from pathlib import Path
from hashlib import sha256
import argparse
import json
import numpy as np

def digest_bytes(data):
    return sha256(data).hexdigest()

def matrix_sha(a):
    return digest_bytes(np.asarray(a, dtype="<i8").tobytes())

def mask(bits):
    return int.from_bytes(np.packbits(bits, bitorder="little").tobytes(), "little")

def encode_exact(row, offset, width):
    values = [int(v) - offset for v in row]
    if any(v < 0 or v >= 1 << width for v in values):
        raise ValueError("offset/width cannot represent exact row")
    return [mask([bool(v & (1 << k)) for v in values]) for k in range(width)]

def decode_exact(planes, offset, n):
    return [offset + sum(((b >> j) & 1) << k for k, b in enumerate(planes)) for j in range(n)]

def packed(row, p):
    a = np.asarray(row) % p
    return mask(a == 1), mask(a == 2) if p == 3 else 0

def packed_sha(rows, n):
    return digest_bytes(b"".join(x.to_bytes((n+7)//8, "little") for r in rows for x in r))

def emit(full, basis, manifest, p, out):
    if p not in (2, 3) or full.ndim != 2 or full.dtype.kind != "i" or full.dtype.itemsize > 8:
        raise ValueError("expected signed integral matrix and prime 2 or 3")
    if list(full.shape) != basis["full_matrix_shape"] or matrix_sha(full) != basis["full_matrix_sha256"]:
        raise ValueError("integral evaluation matrix differs from published basis")
    sel = basis["rank_replay"][f"explicit_mod{p}"]
    ix, jx = sel["rows"], sel["columns"]
    n = len(ix)
    if n != len(jx) or n != sel["rank"] or n != manifest["n"] or len(set(ix)) != n or len(set(jx)) != n:
        raise ValueError("invalid minor selectors")
    if any(not 0 <= i < full.shape[0] for i in ix) or any(not 0 <= j < full.shape[1] for j in jx):
        raise ValueError("selector out of bounds")
    m = full[np.ix_(ix, jx)]
    rows = [packed(r, p) for r in m]
    if manifest["prime"] != p or packed_sha(rows, n) != manifest["initial_sha256"]:
        raise ValueError("packed input differs from published rank trace")
    offset = int(m.min())
    width = max(1, (int(m.max()) - offset).bit_length())
    planes = [encode_exact(r, offset, width) for r in m]
    if any(decode_exact(b, offset, n) != list(map(int, r)) for b, r in zip(planes, m)):
        raise ValueError("exact decode mismatch")
    out = Path(out)
    out.mkdir(parents=True, exist_ok=False)
    files, names = [], []
    at = 0
    for c in manifest["chunks"]:
        start, count = c["start"], c["count"]
        old = Path(c["file"]).stem
        if start != at or count <= 0 or start + count > n or old != f"RowChunk{start:04}":
            raise ValueError("invalid rank chunk coverage")
        at += count
        name = f"ExactChunk{start:04}"
        names.append(name)
        payload = f"""import HodgePackedExactRows
import {old}
open WST.Hodge.PackedExactRows
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace {name}
def rows : List (BoundRow {n}) := [
"""
        payload += ",\n".join(f"  ({i}, (({rows[i][0]}, {rows[i][1]}), [{', '.join(map(str, planes[i]))}]))" for i in range(start, start+count))
        payload += f"""
]
theorem packed_eq : packedRows rows = {old}.rows := by decide
theorem checked : rows.all (boundRowCheck {p} ({offset})) = true := by decide
#print axioms packed_eq
#print axioms checked
end {name}
"""
        f = out / (name + ".lean")
        f.write_text(payload)
        files.append({"file": f.name, "start": start, "count": count, "sha256": digest_bytes(f.read_bytes()), "rank_chunk_sha256": c["sha256"]})
    if at != n:
        raise ValueError("incomplete rank chunk coverage")
    assembly = "\n".join(f"import {k}" for k in names)
    assembly += f"""
import RowTraceAssembly
open WST.Hodge.PackedExactRows WST.Hodge.PackedListAssembly WST.Hodge.PackedAtom
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace ExactMinorAssembly
def rows : List (BoundRow {n}) :=
  """ + " ++\n  ".join(f"{k}.rows" for k in names) + f"""
theorem packed_eq : packedRows rows = RowTraceAssembly.rows := by
  simp [rows, RowTraceAssembly.rows, packedRows_append, """ + ", ".join(f"{k}.packed_eq" for k in names) + f"""]
theorem checked : rows.all (boundRowCheck {p} ({offset})) = true := by
  simp [rows, List.all_append, """ + ", ".join(f"{k}.checked" for k in names) + f"""]
theorem entries (i j : Fin {n}) :
    exactMatrix ({offset}) rows i j % ({p} : Int) =
      (coeff (familyFromRows RowTraceAssembly.rows i) j.val : Int) := by
  have hi : (packedRows rows).map Prod.fst = List.ofFn (fun i : Fin {n} => i) := by
    rw [packed_eq]
    exact RowTraceAssembly.indices
  have h := checked_entries ({offset}) rows hi checked i j
  rwa [packed_eq] at h
#print axioms packed_eq
#print axioms checked
#print axioms entries
end ExactMinorAssembly
"""
    f = out / "ExactMinorAssembly.lean"
    f.write_text(assembly)
    result = {"schema":"wst-hodge-exact-minor-binding/v1", "prime":p, "n":n,
              "source_matrix_sha256":matrix_sha(full), "exact_minor_sha256":matrix_sha(m),
              "packed_minor_sha256":manifest["initial_sha256"], "offset":offset,"width":width,
              "entries":n*n,"entry_min":int(m.min()),"entry_max":int(m.max()),
              "chunks":files,"assembly_sha256":digest_bytes(f.read_bytes()),
              "generated_bytes":sum(x.stat().st_size for x in out.glob("*.lean")),
              "scope":"Exact signed matrix entries reconstructed in Python; generated Lean checks require qualification. Actual Betti cycle evaluations remain a geometric premise."}
    (out/"manifest.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n")
    return result


def regenerate_full(witnesses, destination):
    """Reconstruct signed evaluations from cycle descriptors, never from
    modular minors. Reuse the published, unmodified comparison machinery."""
    from pham_integral_basis import primitive_basis, restrict
    from explicit_spanning_replay import run as span
    w=Path(witnesses)
    basis=json.loads((w/"pham-integral-basis.json").read_text())
    free,piv,expr,certificate=primitive_basis()
    if certificate["expression_sha256"] != basis["expression_sha256"]:
        raise ValueError("primitive relation basis mismatch")
    matrices=[]
    def observe(base, full):
        a=restrict(full,free,piv,expr)
        if matrix_sha(a) != basis["full_matrix_sha256"]:
            raise ValueError("regenerated matrix mismatch")
        matrices.append(a)
    original=span(w,matrix_observer=observe)
    if original != json.loads((w/"explicit-spanning-replay.json").read_text()) or len(matrices)!=1:
        raise ValueError("regenerated cycle certificate mismatch")
    with Path(destination).open("xb") as f:
        np.save(f,matrices[0],allow_pickle=False)


if __name__ == "__main__":
    a=argparse.ArgumentParser(description=__doc__)
    a.add_argument("--regenerate-witnesses", help="reconstruct exact matrix at the new matrix path before export")
    a.add_argument("matrix");a.add_argument("basis");a.add_argument("manifest");a.add_argument("prime",type=int);a.add_argument("out")
    x=a.parse_args()
    if x.regenerate_witnesses: regenerate_full(x.regenerate_witnesses,x.matrix)
    r=emit(np.load(x.matrix,allow_pickle=False),json.loads(Path(x.basis).read_text()),json.loads(Path(x.manifest).read_text())[str(x.prime)],x.prime,x.out)
    print({k:v for k,v in r.items() if k!="chunks"})
