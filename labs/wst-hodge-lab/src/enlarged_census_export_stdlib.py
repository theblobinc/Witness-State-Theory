"""OBS-DESC-G2 export, stdlib-only twin implementation (no numpy).

Produces the identical census-schema export JSON as
enlarged_census_export.py, using only the Python standard library:
the cone class is rebuilt from the certificate's surface period vector,
the 45 orbit words are replayed with an exact re-implementation of
orbit_closure.Action, Fourier coefficients on the census characters are
computed by a separable exact DFT over Z[zeta6], and the descent finite
checks (negation closure, sum preservation, fixed+pairs orbit counts)
are run identically. Cross-implementation byte equality of the two
export files is the validation receipt.
"""
import hashlib
import json
import struct
import sys
from itertools import product

OUT_PATH = sys.argv[1]
CERT_PATH = sys.argv[2]

Z6 = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]
DMUL = [1, -1, 0, 0, 0, 0]  # cone_completion D vector


def mul(x, y):
    a, b = x
    c, d = y
    return (a * c - b * d, a * d + b * c + b * d)


def sha_row(row):
    return hashlib.sha256(struct.pack("<%dq" % len(row), *row)).hexdigest()


def digits(n, base, width):
    out = []
    for _ in range(width):
        out.append(n % base)
        n //= base
    return tuple(reversed(out))


AFF = list(product(range(5), repeat=5))          # 3125 affine labels
AFF_INDEX = {b: i for i, b in enumerate(AFF)}
G_LABELS = list(product(range(6), repeat=5))     # 7776 extended labels
POW6 = [6 ** i for i in range(4, -1, -1)]


def ext_index(b):
    return sum(x * p for x, p in zip(b, POW6))


# --- orbit_closure.Action, replicated exactly ---
GENS = [("shift", i) for i in range(5)] + [("swap", i) for i in range(5)]
GEN_IDX = []
for typ, i in GENS:
    idxs = []
    for b in AFF:
        if typ == "shift":
            h = list(b)
            h[i] = (h[i] + 1) % 6
        else:
            h = list(b) + [0]
            h[i], h[i + 1] = h[i + 1], h[i]
            h = [(x - h[5]) % 6 for x in h[:5]]
        idxs.append(ext_index(h))
    GEN_IDX.append((idxs, -1 if typ == "swap" else 1))


def extend(row):
    """Reconstruct the (6,)^5 tensor from its affine (0..4)^5 slice:
    along every axis the six slices sum to zero."""
    from functools import lru_cache

    @lru_cache(maxsize=None)
    def val(b):
        for i in range(5):
            if b[i] == 5:
                bb = list(b)
                tot = 0
                for k in range(5):
                    bb[i] = k
                    tot += val(tuple(bb))
                return -tot
        return row[AFF_INDEX[b]]

    return [val(b) for b in G_LABELS]


def apply_gen(ext, gen):
    idxs, sign = GEN_IDX[gen]
    if sign == 1:
        return [ext[j] for j in idxs]
    return [-ext[j] for j in idxs]


def cone_tensor(v):
    """cone_completion.cone: c[b] = v[idx(b)] * D[(b3-b4) % 6]."""
    c = [0] * 7776
    for n, b in enumerate(G_LABELS):
        src = ((b[0] + 1) % 6) * 36 + ((b[1] + 1) % 6) * 6 + ((b[2] + 1) % 6)
        c[n] = v[src] * DMUL[(b[3] - b[4]) % 6]
    return c


def surface_support(v):
    """cone_completion.support(v, 2): characters with nonzero Fourier coeff."""
    out = []
    for b in product(range(6), repeat=3):
        a = b + ((-sum(b)) % 6,)
        acc = (0, 0)
        for n, g in enumerate(product(range(6), repeat=3)):
            k = (-(g[0] * a[0] + g[1] * a[1] + g[2] * a[2])) % 6
            acc = (acc[0] + v[n] * Z6[k][0], acc[1] + v[n] * Z6[k][1])
        if acc != (0, 0):
            out.append(a)
    return out


def dft_all(E):
    """Separable exact DFT: returns dict ext_index -> (x, y) coefficient
    for every label; coefficient at label a is sum_b E[b] zeta6^{-(b.a)}."""
    cur = [(x, 0) for x in E]
    for axis in range(5):
        stride = POW6[axis]
        nxt = [None] * 7776
        for base in range(7776):
            if (base // stride) % 6 != 0:
                continue
            line = [cur[base + t * stride] for t in range(6)]
            for k in range(6):
                acc = (0, 0)
                for t in range(6):
                    r = Z6[(-t * k) % 6]
                    p = mul(line[t], r)
                    acc = (acc[0] + p[0], acc[1] + p[1])
                nxt[base + k * stride] = acc
        cur = nxt
    return cur


def rank_mod3(rows):
    piv = {}
    for row in rows:
        r = [x % 3 for x in row]
        for col in sorted(piv):
            if r[col]:
                f = r[col]
                prow = piv[col]
                r = [(x - f * y) % 3 for x, y in zip(r, prow)]
        lead = next((i for i, x in enumerate(r) if x), None)
        if lead is None:
            continue
        inv = 1 if r[lead] == 1 else 2  # 2^{-1} = 2 mod 3
        piv[lead] = [(x * inv) % 3 for x in r]
    return len(piv)


def main():
    cert = json.loads(open(CERT_PATH).read())
    words = cert["independent_orbit_words"]
    assert len(words) == 45
    letters = sorted({j for w in words for j in w})
    v = cert["surface_periods"]
    assert len(v) == 216

    ssup = sorted(surface_support(v))
    assert [list(a) for a in ssup] == [list(a) for a in cert["surface_support"]], "surface support"

    c = cone_tensor(v)
    z = [0] * 3125
    for r, b in enumerate(AFF):
        z[r] = c[ext_index(b)]
    assert sha_row(z) == cert["cone_period_sha256"], "cone period sha"
    assert extend(z) == c, "extend control"

    chars = [a for a in product(range(1, 6), repeat=6) if sum(a) == 18]
    assert len(chars) == 1751
    idx = {a: i for i, a in enumerate(chars)}
    neg_idx = [idx[tuple(6 - x for x in a)] for a in chars]
    char_ext = [ext_index(a[:5]) for a in chars]

    directions = []
    coeff_rows = []
    aff_rows = []
    for i, w in enumerate(words):
        row = list(z)
        for j in w:
            row = apply_gen(extend(row), j)
        aff_rows.append(row)
        F = dft_all(extend(row))
        coeff = [F[char_ext[j]] for j in range(len(chars))]
        coeff_rows.append(coeff)
        sup = [j for j in range(len(chars)) if coeff[j] != (0, 0)]
        directions.append({
            "index": i,
            "orbit_word": [int(j) for j in w],
            "aff5_row_sha256": sha_row(row),
            "support_size": len(sup),
            "support": [list(chars[j]) for j in sup],
            "coefficients": [[coeff[j][0], coeff[j][1]] for j in sup],
        })

    rank45 = rank_mod3(aff_rows)
    assert rank45 == 45, rank45

    sum_ok = all(sum(a) == 18 for d in directions for a in d["support"])
    neg_sum_ok = all(sum(6 - x for x in a) == 18 for d in directions for a in d["support"])

    union = sorted({tuple(a) for d in directions for a in d["support"]})
    uset = set(union)
    neg_of = {a: tuple(6 - x for x in a) for a in union}
    union_closed = all(neg_of[a] in uset for a in union)
    fixed_chars = [a for a in union if neg_of[a] == a]
    seen = set()
    pairs = []
    for a in union:
        if a in seen or neg_of[a] == a:
            seen.add(a)
            continue
        pairs.append([list(a), list(neg_of[a])])
        seen.add(a)
        seen.add(neg_of[a])
    char_counts = {"total": len(union), "fixed": len(fixed_chars),
                   "pairs": len(pairs), "orbits": len(fixed_chars) + len(pairs)}
    orbit_arith_chars = char_counts["total"] == char_counts["fixed"] + 2 * char_counts["pairs"]

    def conj(F):
        return [(F[j][0] + F[j][1], -F[j][1]) for j in range(len(F))]

    partner = {}
    for i, F in enumerate(coeff_rows):
        Gw = [conj(F)[neg_idx[j]] for j in range(len(F))]
        hit = None
        for j, Fj in enumerate(coeff_rows):
            if Gw == Fj:
                hit = j
                break
        partner[str(i)] = hit
    fixed_dirs = [i for i in range(45) if partner[str(i)] == i]
    dir_pairs = []
    dseen = set()
    for i in range(45):
        j = partner[str(i)]
        if j is None or i in dseen:
            continue
        if j != i:
            dir_pairs.append([i, j])
        dseen.add(i)
        dseen.add(j)
    unmatched_dirs = [i for i in range(45) if partner[str(i)] is None]
    dir_counts = {"total": 45, "fixed": len(fixed_dirs), "pairs": len(dir_pairs),
                  "orbits": len(fixed_dirs) + len(dir_pairs),
                  "unmatched": len(unmatched_dirs)}
    orbit_arith_dirs = (45 == dir_counts["fixed"] + 2 * dir_counts["pairs"]
                        + dir_counts["unmatched"])

    export = {
        "schema": "wst-hodge-enlarged-census/v1",
        "degree": 6,
        "scope": ("Character census of the enlarged families' 45 cone-orbit "
                  "directions, in the census form consumed by the descent "
                  "machinery (lean/HodgeDescent.lean): characters are "
                  "6-tuples over {1,2,3,4,5} with digit sum 18; the Galois "
                  "action is digitwise negation a |-> 6 - a. Coefficients "
                  "are exact pairs (x, y) = x + y*zeta6 under the "
                  "cone_completion.fourier convention. Finite data only; "
                  "no geometric descent claim."),
        "sources": {
            "cone_completion_certificate": "witnesses/cone-completion.json",
            "cone_period_sha256": cert["cone_period_sha256"],
            "enlarged_basis_sha256": cert["known_matrix_sha256"],
            "surface_index": cert["surface_index"],
            "orbit_word_generators": "orbit_closure.G: indices 0-4 diagonal shifts, 5-9 adjacent swaps",
            "orbit_word_letters_used": letters,
        },
        "direction_count": 45,
        "directions": directions,
        "union_characters": [list(a) for a in union],
        "negation_orbits_on_characters": {
            "fixed": [list(a) for a in fixed_chars],
            "pairs": pairs,
            "counts": char_counts,
        },
        "negation_action_on_directions": {
            "partner": partner,
            "fixed_directions": fixed_dirs,
            "pairs": dir_pairs,
            "unmatched_directions": unmatched_dirs,
            "counts": dir_counts,
        },
        "checks": {
            "surface_support_matches_certificate": True,
            "cone_period_sha_matches_certificate": True,
            "extend_reconstructs_cone_tensor": True,
            "affine_rows_rank_mod3": rank45,
            "sum_preservation": bool(sum_ok),
            "negation_sum_preservation": bool(neg_sum_ok),
            "character_union_negation_closed": bool(union_closed),
            "character_orbit_arithmetic_fixed_plus_pairs": bool(orbit_arith_chars),
            "direction_orbit_arithmetic_fixed_plus_pairs": bool(orbit_arith_dirs),
        },
    }
    with open(OUT_PATH, "w") as f:
        json.dump(export, f, sort_keys=True)
        f.write("\n")
    print("DIRECTIONS", 45, "UNION", len(union), "FIXEDCH", len(fixed_chars),
          "PAIRS", len(pairs), "FIXEDDIR", len(fixed_dirs), "DIRPAIRS",
          len(dir_pairs), "UNMATCHED", len(unmatched_dirs), "RANK45", rank45)


if __name__ == "__main__":
    main()
