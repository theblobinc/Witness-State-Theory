"""OBS-DESC-G2 export: enlarged families' 45 cone-orbit directions in census schema.

Reconstructs the 45 independent cone-orbit directions of the single-cone
completion (witnesses/cone-completion.json) exactly over Z using the lab's
own instruments (shioda_surface.lattice, cone_completion.cone,
orbit_closure.Action), computes each direction's Fourier coefficients on
the Fermat sextic census characters (6-tuples over {1..5}, digit sum 18 --
the input form of lean/HodgeDescent.lean), and runs the descent finite
checks: negation-involution closure, sum preservation, and orbit-count
arithmetic (fixed points + pairs) at character level and at direction
level. Writes the census-schema export JSON to the path in argv[1].
"""
import json
import os
import sys
from itertools import product

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from shioda_surface import lattice, line, push, G5, hodge
from cone_completion import cone, support
from orbit_closure import Action, G
from orbit_saturation import sha
from independent_rank import rank_mod3

Z6 = np.array([[1, 0], [0, 1], [-1, 1], [-1, 0], [0, -1], [1, -1]], dtype=np.int64)

CERT_PATH = sys.argv[2] if len(sys.argv) > 2 else "cone-completion.json"
OUT_PATH = sys.argv[1]


def fourier_all(E, chars5):
    """Fourier coefficient pairs of period row E at every census character.

    Identical convention to cone_completion.fourier: coefficient at
    character a is sum_b E[b] * zeta6^(-(b . a[:5]) mod 6), coefficients
    returned as pairs (x, y) meaning x + y*zeta6.
    """
    K = (-(G5 @ chars5.T)) % 6            # (7776, nchars)
    ZK = Z6[K]                            # (7776, nchars, 2)
    return np.stack([E @ ZK[:, :, 0], E @ ZK[:, :, 1]], axis=1)  # (nchars, 2)


def main():
    cert = json.loads(open(CERT_PATH).read())
    words = cert["independent_orbit_words"]
    assert len(words) == 45, len(words)
    letters = sorted({j for w in words for j in w})

    m, meta = lattice()
    v = m[cert["surface_index"]]
    # Control: surface support in the landed certificate.
    ssup = sorted(tuple(a) for a in support(v, 2))
    assert [list(a) for a in ssup] == [list(a) for a in cert["surface_support"]], "surface support mismatch"
    # Controls: cone identity and norms from cone_completion.run.
    c = cone(v)
    assert np.array_equal(c, -push(v, line())), "cone/transfer mismatch"
    from cone_completion import pairing
    assert pairing(v, v, 2) == -234, "surface square"
    assert pairing(c.ravel(), c.ravel(), 4) == 1170, "cone primitive square"

    act = Action()
    z = c[(slice(0, 5),) * 5].ravel()
    assert sha(z) == cert["cone_period_sha256"], "cone period sha"
    assert np.array_equal(act.extend(z), c.ravel()), "extend control"

    chars = hodge(4)                       # 1751 census characters, sum 18
    assert len(chars) == 1751
    chars5 = np.array([a[:5] for a in chars], dtype=np.int64)
    idx = {a: i for i, a in enumerate(chars)}
    neg_idx = np.array([idx[tuple(6 - x for x in a)] for a in chars], dtype=np.int64)

    directions = []
    coeff_rows = []
    aff_rows = []
    for i, w in enumerate(words):
        row = z.copy()
        for j in w:
            row = act.apply(act.extend(row), G[j])
        aff_rows.append(row)
        E = act.extend(row)
        F = fourier_all(E, chars5)        # (1751, 2)
        coeff_rows.append(F)
        sup = [j for j in range(len(chars)) if F[j, 0] != 0 or F[j, 1] != 0]
        directions.append({
            "index": i,
            "orbit_word": [int(j) for j in w],
            "aff5_row_sha256": sha(row),
            "support_size": len(sup),
            "support": [list(chars[j]) for j in sup],
            "coefficients": [[int(F[j, 0]), int(F[j, 1])] for j in sup],
        })

    # F3 independence of the 45 affine rows (independent replay tier).
    rank45 = int(rank_mod3(np.vstack(aff_rows)))
    assert rank45 == 45, rank45

    # Descent finite checks.
    # (a) sum preservation: every exported character sums to 18 and its
    #     digitwise negation also sums to 18.
    sum_ok = all(sum(a) == 18 for d in directions for a in d["support"])
    neg_sum_ok = all(sum(6 - x for x in a) == 18 for d in directions for a in d["support"])

    # (b) character-level union and negation orbits.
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

    # (c) direction-level negation: G_w(a) = conj(F_w(neg a)); conj in the
    #     (1, zeta6) basis sends (x, y) to (x + y, -y).
    def conj(F):
        out = np.empty_like(F)
        out[:, 0] = F[:, 0] + F[:, 1]
        out[:, 1] = -F[:, 1]
        return out
    partner = {}
    for i, F in enumerate(coeff_rows):
        Gw = conj(F[neg_idx])
        hit = None
        for j, Fj in enumerate(coeff_rows):
            if np.array_equal(Gw, Fj):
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
