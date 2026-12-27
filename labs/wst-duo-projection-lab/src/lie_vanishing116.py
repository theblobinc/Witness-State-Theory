# Step 519 gen: openai/math family 116 consumption -- vanishing table for
# bracket expressions across p in {2,3,5} (and over Z), starting from
# J_modified(H,E,F) = 4H. Provenance: openai/math family 116, manuscript
# "Uniform Matrix Hitting Points in Every Positive Characteristic".
# Algebras (structure constants over Z, basis order as named):
#   sl2:      basis (E,F,H), [H,E]=2E, [H,F]=-2F, [E,F]=H
#   sl2mod:   sl2 with [H,E]:=-2E (reversed consistently), others unchanged
#   heis:     basis (X,Y,Z), [X,Y]=Z, Z central -- distinguished triple in
#             (H,E,F) roles is (Z,X,Y), the mod-2 isomorphism correspondence
#   abelian3: all brackets 0 (control)
# Distinguished triple roles: sl2/sl2mod (H,E,F); heis (Z,X,Y); abelian (e3,e1,e2).
import itertools, json, pathlib

def mk(n, pairs):
    # pairs: {(i,j): {k: coeff}} for i<j; antisymmetrise
    C = [[[0]*n for _ in range(n)] for _ in range(n)]
    for (i, j), d in pairs.items():
        for k, v in d.items():
            C[i][j][k] = v; C[j][i][k] = -v
    return C

SL2 = mk(3, {(2,0): {0:2}, (2,1): {1:-2}, (0,1): {2:1}})       # (E,F,H): [H,E]=2E,[H,F]=-2F,[E,F]=H
SL2MOD = mk(3, {(2,0): {0:-2}, (2,1): {1:-2}, (0,1): {2:1}})   # [H,E]:=-2E
HEIS = mk(3, {(0,1): {2:1}})                                    # (X,Y,Z): [X,Y]=Z
AB3 = mk(3, {})
ALG = {"sl2": (SL2, (2,0,1)), "sl2mod": (SL2MOD, (2,0,1)),
       "heisenberg3": (HEIS, (2,0,1)), "abelian3": (AB3, (2,0,1))}
# distinguished indices: sl2 (H,E,F)=(2,0,1); heis (Z,X,Y)=(2,0,1); abelian (2,0,1)

def red(C, p):
    if p is None: return C
    return [[[x % p for x in C[i][j]] for j in range(3)] for i in range(3)]
def br(C, u, v, p):
    out = [0]*3
    for i in range(3):
        for j in range(3):
            if u[i] and v[j]:
                for k in range(3):
                    out[k] += u[i]*v[j]*C[i][j][k]
    return [x % p for x in out] if p else out
def e(i): return [1 if t == i else 0 for t in range(3)]
def add(*vs, p=None):
    out = [sum(v[i] for v in vs) for i in range(3)]
    return [x % p for x in out] if p else out
def isz(v): return all(x == 0 for x in v)

# expressions on distinguished (a,b,c) = (H-role, E-role, F-role)
EXPR = {
 "J(a,b,c)": lambda C,a,b,c,p: add(br(C,a,br(C,b,c,p),p), br(C,b,br(C,c,a,p),p), br(C,c,br(C,a,b,p),p), p=p),
 "[a,[b,c]]": lambda C,a,b,c,p: br(C,a,br(C,b,c,p),p),
 "[a,b]": lambda C,a,b,c,p: br(C,a,b,p),
 "[a,[a,b]]": lambda C,a,b,c,p: br(C,a,br(C,a,b,p),p),
 "[b,[c,a]]": lambda C,a,b,c,p: br(C,b,br(C,c,a,p),p),
 "[[a,b],c]": lambda C,a,b,c,p: br(C,br(C,a,b,p),c,p),
 "[a,[a,[a,b]]]": lambda C,a,b,c,p: br(C,a,br(C,a,br(C,a,b,p),p),p),
 "[[b,c],[a,c]]": lambda C,a,b,c,p: br(C,br(C,b,c,p),br(C,a,c,p),p),
}
def analyse():
    table = {}   # table[alg][pkey][expr] = distinguished value (list)
    agg = {}     # agg[alg][pkey][expr] = nonzero count over all 27 basis triples
    for name, (C0, (ia, ib, ic)) in ALG.items():
        table[name] = {}; agg[name] = {}
        for p in (None, 2, 3, 5):
            pk = "Z" if p is None else str(p)
            C = red(C0, p)
            a, b, c = e(ia), e(ib), e(ic)
            table[name][pk] = {en: f(C, a, b, c, p) for en, f in EXPR.items()}
            cnt = {}
            for en, f in EXPR.items():
                n = 0
                for (x, y, z) in itertools.product(range(3), repeat=3):
                    if not isz(f(C, e(x), e(y), e(z), p)): n += 1
                cnt[en] = n
            agg[name][pk] = cnt
    return table, agg



def analyse519():
    table, agg = analyse()
    sep = {}
    for en in EXPR:
        sep[en] = {
            "dist_p2_differs": table["sl2"]["2"][en] != table["heisenberg3"]["2"][en],
            "agg_p2_differs": agg["sl2"]["2"][en] != agg["heisenberg3"]["2"][en],
            "dist_Z_differs": table["sl2"]["Z"][en] != table["heisenberg3"]["Z"][en],
        }
    summary = {
        "jmod_Z": table["sl2mod"]["Z"]["J(a,b,c)"],
        "jmod_p2": table["sl2mod"]["2"]["J(a,b,c)"],
        "jmod_p3": table["sl2mod"]["3"]["J(a,b,c)"],
        "jmod_p5": table["sl2mod"]["5"]["J(a,b,c)"],
        "j_sl2_all_zero": all(isz(table["sl2"][pk]["J(a,b,c)"]) and agg["sl2"][pk]["J(a,b,c)"] == 0 for pk in ("Z", "2", "3", "5")),
        "jmod_agg": {pk: agg["sl2mod"][pk]["J(a,b,c)"] for pk in ("Z", "2", "3", "5")},
        "any_separator_p2": any(v["dist_p2_differs"] or v["agg_p2_differs"] for v in sep.values()),
        "separators_Z": [en for en, v in sep.items() if v["dist_Z_differs"]],
        "HE_coeff_sl2_Z": table["sl2"]["Z"]["[a,b]"],
        "HE_coeff_heis_Z": table["heisenberg3"]["Z"]["[a,b]"],
    }
    return {"table": table, "agg": agg, "sep": sep, "summary": summary}
