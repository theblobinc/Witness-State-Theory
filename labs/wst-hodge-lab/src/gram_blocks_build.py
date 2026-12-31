"""Build the translate-basis Gram inputs from the landed certificate.

Rebuilds the selected-cycle row matrix R (F_109) exactly as
src/translate_basis.py defines it, writes R.bin / perm.bin / groups.txt /
meta.txt for the node-side determinant jobs, enumerates the Galois
(partner-involution) blocks of the character pairing matrix, and records
their per-block determinants.  Stdlib only; exact arithmetic.
"""
import sys, os, json, hashlib
from pathlib import Path

HERE = Path(__file__).parent
sys.path.insert(0, str(HERE))
import translate_basis as tb
import cycle_certificates as cc

P = tb.P
cert = json.loads((HERE / "translate-basis-certificate.json").read_text())
summary = tb.verify(cert)  # control replay of the certificate's own receipts

TARGET = list(tb.TARGET)
idx = {a: i for i, a in enumerate(TARGET)}
N = len(TARGET)
assert N == 1751

rows = []
group_sizes = []
for g in cert["groups"]:
    poly = cc.residue(g["family"])
    s = tb.support(poly, tuple(g["permutation"]))
    group_sizes.append(len(g["translate_indices"]))
    for t in g["translate_indices"]:
        gg = tb.translate(t)
        row = {}
        for a, val in s.items():
            e = sum(x * y for x, y in zip(a, gg)) % 6
            row[idx[a]] = val * tb.POW[e] % P
        rows.append(row)
assert len(rows) == N

buf = bytearray(N * N)
for i, row in enumerate(rows):
    base = i * N
    for c, val in row.items():
        buf[base + c] = val
(HERE / "R.bin").write_bytes(bytes(buf))
r_sha = hashlib.sha256(bytes(buf)).hexdigest()

perm = [idx[tuple(6 - x for x in a)] for a in TARGET]
(HERE / "perm.bin").write_bytes(b"".join(p.to_bytes(2, "little") for p in perm))
(HERE / "groups.txt").write_text("\n".join(str(x) for x in group_sizes) + "\n")

v = (-pow(6, -7, P)) % P  # pairing value -6^-7 mod 109 = 59
seen = set()
blocks = []
for a in TARGET:
    if a in seen:
        continue
    b = tuple(6 - x for x in a)
    if b == a:
        blocks.append({"representative": list(a), "size": 1, "det_mod_p": v})
        seen.add(a)
    else:
        blocks.append({"representative": list(min(a, b)), "size": 2,
                       "det_mod_p": (-v * v) % P})
        seen.add(a)
        seen.add(b)
prod = 1
for bl in blocks:
    prod = prod * bl["det_mod_p"] % P

(HERE / "meta.txt").write_text(f"n={N}\nprime={P}\nv={v}\n")
out = {"verify_summary": summary, "R_sha256": r_sha,
       "galois_block_count": len(blocks),
       "galois_singletons": sum(1 for b in blocks if b["size"] == 1),
       "galois_pairs": sum(1 for b in blocks if b["size"] == 2),
       "galois_det_product": prod, "pairing_value_mod_p": v,
       "group_sizes": group_sizes, "galois_blocks": blocks}
(HERE / "build_out.json").write_text(json.dumps(out, sort_keys=True))
print(json.dumps({"R_sha256": r_sha, "galois_blocks": len(blocks),
                  "galois_det_product": prod, "v": v, "verify": summary},
                 sort_keys=True))
