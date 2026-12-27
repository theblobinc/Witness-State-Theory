import pathlib, json, itertools
H = pathlib.Path(__file__).parent
# Step 524 gen: p=5 Aut completeness for sl3 via eigenline-decomposition
# Cartan counting + root-space stabilizer backtracking.
# Step 523 counted split Cartans at p=3 by enumerating all p^8 elements;
# at p=5 that is 390625 elements with a centralizer each -- replaced here
# by an exact construction: a split Cartan is the trace-zero diagonal
# algebra of an unordered decomposition of F_p^3 into three distinct
# eigenlines. The construction is cross-checked at p=2 (28) and p=3 (234)
# against steps 518/523. At p=5 the six root functionals on H0 are
# pairwise distinct (verified), so the stabilizer is counted by the
# step-523 joint-eigenspace backtracking (all spaces 1-dimensional).
# Expected: 3875 Cartans x stabilizer 192 = 744000 = 2*|PGL(3,5)|.

def mats(p):
    def e(i, j):
        m = [0]*9; m[3*i+j] = 1 % p; return tuple(m)
    def add(*ms):
        return tuple(sum(x) % p for x in zip(*ms))
    def neg(m):
        return tuple((-x) % p for x in m)
    E = {(i, j): e(i, j) for i in range(3) for j in range(3) if i != j}
    h1 = add(e(0, 0), neg(e(1, 1))); h2 = add(e(1, 1), neg(e(2, 2)))
    basis = [E[(0,1)], E[(0,2)], E[(1,0)], E[(1,2)], E[(2,0)], E[(2,1)], h1, h2]
    return basis, E, h1, h2

def mmul(a, b, p):
    return tuple(sum(a[3*i+k]*b[3*k+j] for k in range(3)) % p for i in range(3) for j in range(3))

def bracket(a, b, p):
    ab, ba = mmul(a, b, p), mmul(b, a, p)
    return tuple((x - y) % p for x, y in zip(ab, ba))

def det3(m, p):
    return (m[0]*(m[4]*m[8]-m[5]*m[7]) - m[1]*(m[3]*m[8]-m[5]*m[6]) + m[2]*(m[3]*m[7]-m[4]*m[6])) % p

def minv(g, p):
    d = det3(g, p); di = pow(d, -1, p)
    adj = (g[4]*g[8]-g[5]*g[7], g[2]*g[7]-g[1]*g[8], g[1]*g[5]-g[2]*g[4],
           g[5]*g[6]-g[3]*g[8], g[0]*g[8]-g[2]*g[6], g[2]*g[3]-g[0]*g[5],
           g[3]*g[7]-g[4]*g[6], g[1]*g[6]-g[0]*g[7], g[0]*g[4]-g[1]*g[3])
    return tuple((c * di) % p for c in adj)

def analyse_prime(p, full):
    basis, E, h1, h2 = mats(p)
    def to_coeff(m):
        co = [0]*8
        co[0] = m[1]; co[1] = m[2]; co[2] = m[3]; co[3] = m[5]; co[4] = m[6]; co[5] = m[7]
        co[6] = m[0]; co[7] = (m[0] + m[4]) % p
        return tuple(co)
    SC = [[to_coeff(bracket(basis[i], basis[j], p)) for j in range(8)] for i in range(8)]
    def br_co(x, y):
        out = [0]*8
        for i in range(8):
            if x[i]:
                for j in range(8):
                    if y[j]:
                        s = SC[i][j]
                        for k in range(8): out[k] = (out[k] + x[i]*y[j]*s[k]) % p
        return tuple(out)
    def nullity_ad(x):
        cols = [br_co(x, tuple(1 if k == j else 0 for k in range(8))) for j in range(8)]
        rows = [[cols[j][i] for j in range(8)] for i in range(8)]
        r = 0
        for c in range(8):
            piv = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
            if piv is None: continue
            rows[r], rows[piv] = rows[piv], rows[r]
            inv = pow(rows[r][c] % p, -1, p)
            rows[r] = [(v * inv) % p for v in rows[r]]
            for i in range(len(rows)):
                if i != r and rows[i][c] % p:
                    f = rows[i][c] % p
                    rows[i] = [(v - f * w) % p for v, w in zip(rows[i], rows[r])]
            r += 1
        return 8 - r
    # eigenlines: canonical reps (first nonzero coordinate = 1)
    lines = []
    for v in itertools.product(range(p), repeat=3):
        if not any(v): continue
        f = next(x for x in v if x)
        lines.append(tuple((x * pow(f, -1, p)) % p for x in v))
    lines = sorted(set(lines))
    cartans = {}
    for trip in itertools.combinations(lines, 3):
        # columns = line reps; spanning iff det != 0
        g = tuple(trip[j][i] for i in range(3) for j in range(3))
        if det3(g, p) == 0: continue
        gi = minv(g, p)
        elems = set()
        for a in range(p):
            for b in range(p):
                c = (-a - b) % p
                D = (a, 0, 0, 0, b, 0, 0, 0, c)
                elems.add(to_coeff(mmul(mmul(g, D, p), gi, p)))
        key = frozenset(elems)
        if key not in cartans:
            cartans[key] = (g, gi)
    res = {"p": p, "lines": len(lines), "split_cartans": len(cartans),
           "cartan_size": p * p}
    if full:
        # every Cartan: abelian (basis gens commute) + contains a regular
        # element (eigenvalues 0,1,2 in its own basis) whose centralizer
        # has dimension exactly 2 (self-centralizing, checked per Cartan)
        bad = 0
        for key, (g, gi) in cartans.items():
            D = (0, 0, 0, 0, 1, 0, 0, 0, p - 1)
            reg = to_coeff(mmul(mmul(g, D, p), gi, p))
            if nullity_ad(reg) != 2: bad += 1
            ks = sorted(key)
            if br_co(ks[1], ks[p + 1]) != (0,)*8: bad += 1
        res["cartan_bad"] = bad
        # root functionals on H0: pairwise distinct at p=5?
        h1c = (0,0,0,0,0,0,1,0); h2c = (0,0,0,0,0,0,0,1)
        lam_of = {}
        for idx in range(8):
            ei = tuple(1 if k == idx else 0 for k in range(8))
            r1 = br_co(h1c, ei); r2 = br_co(h2c, ei)
            lam_of[idx] = (r1[idx] % p, r2[idx] % p)
        root_lams = [lam_of[i] for i in range(6)]
        res["roots_distinct"] = len(set(root_lams)) == 6 and (0, 0) not in root_lams
        spaces = {}
        for lam in set(lam_of.values()):
            idxs = [i for i in range(8) if lam_of[i] == lam]
            spaces[lam] = [tuple(1 if k == i else 0 for k in range(8)) for i in idxs]
        def space_vecs(lam):
            bs = spaces[lam]
            return [tuple(sum(a * bs[t][k] for t, a in enumerate(ab)) % p for k in range(8))
                    for ab in itertools.product(range(p), repeat=len(bs)) if any(ab)]
        stab = 0; psi_ok = 0
        for psi in itertools.product(range(p), repeat=4):
            a, b, c, d = psi
            if (a*d - b*c) % p == 0: continue
            det = (a*d - b*c) % p; di = pow(det, -1, p)
            ia, ib, ic, idd = (d*di) % p, (-b*di) % p, (-c*di) % p, (a*di) % p
            def target(idx):
                u, v = lam_of[idx]
                return ((ia*u + ic*v) % p, (ib*u + idd*v) % p)
            if any(target(i) not in spaces for i in range(8)): continue
            psi_ok += 1
            imgH = {6: (0,0,0,0,0,0, a, c), 7: (0,0,0,0,0,0, b, d)}
            def psiH(hv):
                return (0,0,0,0,0,0, (a*hv[0] + b*hv[1]) % p, (c*hv[0] + d*hv[1]) % p)
            tgt = {i: space_vecs(target(i)) for i in (0, 2, 3, 5)}
            for v0 in tgt[0]:
                for v2 in tgt[2]:
                    if br_co(v0, v2) != psiH(SC[0][2][6:8]): continue
                    for v3 in tgt[3]:
                        v1 = br_co(v0, v3)
                        if v1 == (0,)*8 or v1 not in space_vecs(target(1)): continue
                        for v5 in tgt[5]:
                            if br_co(v3, v5) != psiH(SC[3][5][6:8]): continue
                            v4 = br_co(v5, v2)
                            if v4 == (0,)*8 or v4 not in space_vecs(target(4)): continue
                            img = [v0, v1, v2, v3, v4, v5, imgH[6], imgH[7]]
                            ok = True
                            for i in range(8):
                                for j in range(8):
                                    lhs = br_co(img[i], img[j])
                                    rhs = tuple(sum(SC[i][j][k] * img[k][t] for k in range(8)) % p for t in range(8))
                                    if lhs != rhs: ok = False; break
                                if not ok: break
                            if ok: stab += 1
        gl_order = (p**3 - 1) * (p**3 - p) * (p**3 - p**2)
        res.update({"root_perms": psi_ok, "stabilizer": stab,
                    "aut_total": len(cartans) * stab,
                    "gl_order": gl_order, "pgl_order": gl_order // (p - 1),
                    "two_pgl": 2 * gl_order // (p - 1)})
    return res

def analyse():
    r5 = analyse_prime(5, True)
    r3 = analyse_prime(3, False)
    r2 = analyse_prime(2, False)
    summary = {"records": 3,
               "p5_split_cartans": r5["split_cartans"], "p5_cartan_bad": r5["cartan_bad"],
               "p5_roots_distinct": r5["roots_distinct"], "p5_root_perms": r5["root_perms"],
               "p5_stabilizer": r5["stabilizer"], "p5_aut_total": r5["aut_total"],
               "p5_two_pgl": r5["two_pgl"], "p5_lines": r5["lines"],
               "p3_split_cartans": r3["split_cartans"], "p2_split_cartans": r2["split_cartans"]}
    return {"r5": r5, "r3": r3, "r2": r2, "summary": summary}

def analyse524():
    return analyse()
