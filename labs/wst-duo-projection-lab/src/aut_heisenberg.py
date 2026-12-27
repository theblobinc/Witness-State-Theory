import pathlib, json, itertools
H = pathlib.Path(__file__).parent
# Step 526 gen: |Aut(Heisenberg3, F_p)| exactly.
# h3: basis X,Y,Z with [X,Y]=Z, all other basis brackets 0.
# Claim (verified by brute force at p=2,3 below): an automorphism is
# determined by phi(X)=aX+bY+uZ, phi(Y)=cX+dY+vZ with ad-bc != 0 and
# phi(Z)=(ad-bc)Z; u,v free. Hence |Aut| = |GL(2,p)| * p^2
# = (p^2-1)(p^2-p) p^2. Brute force enumerates ALL 3x3 matrices over
# F_p (p^9 maps) and checks bracket preservation on all basis pairs
# plus det != 0 -- no structural assumption enters the count.
# Cross-check: brute-force |Aut(sl2,F_p)| at p=2,3 with the sl2
# structure constants (step 515: 24 at p=2). Note |Aut(h3,F2)| = 24
# = |Aut(sl2,F2)|: Aut order does not separate the pair at p=2 either.

def det3(m, p):
    return (m[0]*(m[4]*m[8]-m[5]*m[7]) - m[1]*(m[3]*m[8]-m[5]*m[6])
            + m[2]*(m[3]*m[7]-m[4]*m[6])) % p

def brute_aut(sc, p):
    # sc[i][j] = coefficient tuple of [e_i, e_j]; a map is given by the
    # images of the basis vectors (columns), stored as 3 tuples.
    cnt = 0
    zviol = 0  # for h3 only: phi(Z) != (ad-bc) Z occurrences among auts
    for flat in itertools.product(range(p), repeat=9):
        img = [tuple(flat[3*k:3*k+3]) for k in range(3)]
        m = (img[0][0], img[1][0], img[2][0],
             img[0][1], img[1][1], img[2][1],
             img[0][2], img[1][2], img[2][2])
        if det3(m, p) == 0:
            continue
        ok = True
        for i in range(3):
            for j in range(3):
                lhs = [0, 0, 0]
                for a in range(3):
                    for b in range(3):
                        c = sc[i][j]
                        pass
                # bracket of images via bilinearity from sc of images:
                # [img_i, img_j] computed from the algebra's own table on
                # arbitrary vectors:
                bi = bracket_vec(sc, img[i], img[j], p)
                rhs = tuple(sum(sc[i][j][k] * img[k][t] for k in range(3)) % p
                            for t in range(3))
                if bi != rhs:
                    ok = False; break
            if not ok:
                break
        if ok:
            cnt += 1
            if sc is SC_H3:
                det2 = (img[0][0]*img[1][1] - img[0][1]*img[1][0]) % p
                if img[2] != (0, 0, det2):
                    zviol += 1
    return cnt, zviol

def bracket_vec(sc, x, y, p):
    out = [0, 0, 0]
    for i in range(3):
        for j in range(3):
            if x[i] and y[j]:
                for k in range(3):
                    out[k] = (out[k] + x[i]*y[j]*sc[i][j][k]) % p
    return tuple(out)

Z3 = (0, 0, 0)
# Heisenberg: [X,Y]=Z, [Y,X]=-Z (=-Z mod p; at p=2, -Z=Z, consistent)
def sc_h3(p):
    sc = [[Z3]*3 for _ in range(3)]
    sc[0][1] = (0, 0, 1 % p); sc[1][0] = (0, 0, (-1) % p)
    return [[tuple(v % p for v in sc[i][j]) for j in range(3)] for i in range(3)]

def sc_sl2(p):
    # basis H,E,F: [H,E]=2E, [H,F]=-2F, [E,F]=H (indices H=0,E=1,F=2)
    sc = [[Z3]*3 for _ in range(3)]
    def S(i, j, t):
        sc[i][j] = t
    S(0, 1, (0, 2 % p, 0)); S(1, 0, (0, (-2) % p, 0))
    S(0, 2, (0, 0, (-2) % p)); S(2, 0, (0, 0, 2 % p))
    S(1, 2, (1 % p, 0, 0)); S(2, 1, ((-1) % p, 0, 0))
    return [[tuple(v % p for v in sc[i][j]) for j in range(3)] for i in range(3)]

SC_H3 = None

def formula_h3(p):
    return (p*p - 1) * (p*p - p) * p * p

def analyse():
    global SC_H3
    recs = {}
    for p in (2, 3, 5, 7, 11, 13):
        recs[p] = {"p": p, "formula": formula_h3(p)}
    brute = {}
    for p in (2, 3):
        SC_H3 = sc_h3(p)
        cnt, zviol = brute_aut(SC_H3, p)
        brute[p] = {"p": p, "brute": cnt, "formula": formula_h3(p),
                    "z_violations": zviol, "match": cnt == formula_h3(p)}
    sl2 = {}
    for p in (2, 3):
        cnt, _ = brute_aut(sc_sl2(p), p)
        sl2[p] = {"p": p, "brute": cnt}
    summary = {"records": 6,
               "h3_formula_p2": recs[2]["formula"], "h3_formula_p3": recs[3]["formula"],
               "h3_formula_p5": recs[5]["formula"], "h3_formula_p7": recs[7]["formula"],
               "h3_formula_p11": recs[11]["formula"], "h3_formula_p13": recs[13]["formula"],
               "h3_brute_p2": brute[2]["brute"], "h3_brute_p3": brute[3]["brute"],
               "h3_zviol_p2": brute[2]["z_violations"], "h3_zviol_p3": brute[3]["z_violations"],
               "sl2_brute_p2": sl2[2]["brute"], "sl2_brute_p3": sl2[3]["brute"]}
    return {"formula": {str(k): v for k, v in recs.items()},
            "brute_h3": {str(k): v for k, v in brute.items()},
            "brute_sl2": {str(k): v for k, v in sl2.items()},
            "summary": summary}

def analyse526():
    return analyse()
