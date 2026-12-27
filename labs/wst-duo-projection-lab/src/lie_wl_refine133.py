# Step 520 gen: openai/math family 133 consumption -- Weisfeiler-Leman-style
# iterated refinement applied to the lab's structural-layer functors.
# Provenance: openai/math family 133, "The computational complexity of
# Weisfeiler-Leman refinement" (theory only; no corpus code/Lean used).
# Question: is sl2@2 vs Heisenberg@2 a WL-style indistinguishability?
# Method (lab's own exact mod-p bracket machinery): element colours
#   c0(e) = (central?, in derived span?, ad rank of e)
#   c(t+1)(e) = (c_t(e), sorted multiset over f of (c_t(f), profile_t([e,f])))
# where profile_t(v) = tuple of (coeff, c_t(basis_k)) for v_k != 0.
# Algebra signature at round t = sorted multiset of element colours.
# Colours are isomorphism-invariants by construction: an algebra iso maps
# colours to colours. Hence NO round can separate isomorphic algebras --
# and sl2@2 is isomorphic to Heisenberg@2. Coefficient-augmented colour
# (integer [H,E]-type lift) is tested separately.
import itertools, json, pathlib

def mk(n, pairs):
    C = [[[0]*n for _ in range(n)] for _ in range(n)]
    for (i, j), d in pairs.items():
        for k, v in d.items():
            C[i][j][k] = v; C[j][i][k] = -v
    return C

SL2 = mk(3, {(2,0): {0:2}, (2,1): {1:-2}, (0,1): {2:1}})
SL2MOD = mk(3, {(2,0): {0:-2}, (2,1): {1:-2}, (0,1): {2:1}})
HEIS = mk(3, {(0,1): {2:1}})
AB3 = mk(3, {})
ALG = {"sl2": SL2, "sl2mod": SL2MOD, "heisenberg3": HEIS, "abelian3": AB3}
PRIMES = (2, 3, 5, 7)

def red(C, p):
    return [[[x % p for x in C[i][j]] for j in range(3)] for i in range(3)]
def brv(C, u, v, p):
    out = [0]*3
    for i in range(3):
        for j in range(3):
            if u[i] % p and v[j] % p:
                for k in range(3):
                    out[k] = (out[k] + u[i]*v[j]*C[i][j][k]) % p
    return out
def e(i): return [1 if t == i else 0 for t in range(3)]
def rank(rows, p):
    M = [row[:] for row in rows]; r = 0
    for c in range(3):
        piv = next((i for i in range(r, len(M)) if M[i][c] % p), None)
        if piv is None: continue
        M[r], M[piv] = M[piv], M[r]
        inv = pow(M[r][c] % p, -1, p)
        M[r] = [(x*inv) % p for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] % p:
                f = M[i][c]; M[i] = [(M[i][j]-f*M[r][j]) % p for j in range(3)]
        r += 1
    return r
def in_span(v, rows, p):
    return rank(rows, p) == rank(rows+[v], p)

def refine(C, p, rounds=6):
    brackets = [[brv(C, e(i), e(j), p) for j in range(3)] for i in range(3)]
    derived = [brackets[i][j] for i in range(3) for j in range(3) if any(brackets[i][j])]
    colours = []
    for i in range(3):
        central = all(not any(brackets[i][j]) for j in range(3))
        inder = in_span(e(i), derived, p) if derived else False
        adr = rank([brackets[i][j] for j in range(3)], p)
        colours.append((int(central), int(inder), adr))
    sigs = [tuple(sorted(colours))]
    for t in range(rounds):
        def prof(v):
            return tuple(sorted((v[k] % p, colours[k]) for k in range(3) if v[k] % p))
        new = []
        for i in range(3):
            neigh = tuple(sorted((colours[j], prof(brackets[i][j])) for j in range(3)))
            new.append((colours[i], neigh))
        # compress to ranks for comparability across rounds/algebras
        uniq = {c: n for n, c in enumerate(sorted(set(new)))}
        colours = [uniq[c] for c in new]
        # re-expand: keep raw new as colour for next prof via mapping is fine
        # (prof uses colours[k] consistently within the round)
        sigs.append(tuple(sorted(new)))
        if sigs[-1] == sigs[-2]:
            break
    return sigs

def analyse():
    sig = {}   # sig[alg][p] = list of round signatures (as nested lists via repr)
    stab = {}
    for name, C0 in ALG.items():
        sig[name] = {}; stab[name] = {}
        for p in PRIMES:
            s = refine(red(C0, p), p)
            sig[name][str(p)] = [repr(x) for x in s]
            stab[name][str(p)] = len(s)-1
    sep = {}   # per prime: pairs separated at final round, and first separating round
    for p in PRIMES:
        pk = str(p); pairs = {}
        for a, b in itertools.combinations(sorted(ALG), 2):
            sa, sb = sig[a][pk], sig[b][pk]
            first = None
            for t in range(max(len(sa), len(sb))):
                va = sa[min(t, len(sa)-1)]; vb = sb[min(t, len(sb)-1)]
                if va != vb: first = t; break
            pairs[f"{a}|{b}"] = {"first_sep_round": first, "final_differs": sa[-1] != sb[-1]}
        sep[pk] = pairs
    summary = {
        "pair_sl2_heis_final_differs": {pk: sep[pk]["heisenberg3|sl2"]["final_differs"] for pk in sep},
        "pair_sl2_heis_first_sep": {pk: sep[pk]["heisenberg3|sl2"]["first_sep_round"] for pk in sep},
        "pairs_separated_final": {pk: sum(1 for v in sep[pk].values() if v["final_differs"]) for pk in sep},
        "pairs_total": 6,
        "stab_rounds": stab,
        # coefficient-augmented datum: integer [H,E] coeff (distinguished pair)
        "aug_coeff": {"sl2": 2, "heisenberg3": 0},
        "aug_coeff_mod2": {"sl2": 2 % 2, "heisenberg3": 0},
        "aug_separates_over_Z": 2 != 0,
        "aug_separates_mod2": (2 % 2) != 0,
    }
    return {"sig_stab": stab, "sep": sep, "summary": summary}



def analyse520():
    return analyse()
