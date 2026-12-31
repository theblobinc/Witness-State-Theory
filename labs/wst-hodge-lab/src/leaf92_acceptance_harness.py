#!/usr/bin/env python3
"""Leaf-92 step-2 acceptance harness (work_id fermat114-acceptance-harness-20261231).

Implements acceptance checks A1-A4 of docs/FERMAT-114-BRIDGE-AMENDMENT-2-20261231.md
(Amendment 2 to the Fermat-114 bridge obligation; the task brief's filename
LEAF92-GAMMA-LAMBDA-STEP2-AMENDMENT-20261231.md does not exist in the tree --
Amendment 2 is the document that carries A1-A4, quoted verbatim in
docs/LEAF92-ACCEPTANCE-HARNESS-20261231.md).

Amendment 2, acceptance checks for any claimed discharge of step 2:
  (A1) Profile equality is computed in exact arithmetic and reproduced
       cross-node (prod3 and vm1) with byte-identical results.
  (A2) The cycle is given by an explicit construction -- a join construction,
       a carrier-certificate reconstruction, a literature identification, or
       new geometry -- and the construction carries its own verification
       receipts.
  (A3) Algebraicity is established by the construction itself: the exhibited
       object is an actual algebraic cycle on X^4_114, not marked Betti data
       and not a profile-model class.
  (A4) The z_lambda-component check is stated and verified: the pairing of
       the exhibited profile with z_lambda equals -72 gamma, or the named
       scalar multiple or Galois conjugate of it declared in the exhibiting
       record.

Usage:
  leaf92_acceptance_harness.py PACKAGE.json --bridge BRIDGE_WITNESS.json --out OUT.json
  leaf92_acceptance_harness.py --compare OUT_PROD3.json OUT_VM1.json

The per-node run recomputes the candidate profile from the package's
explicit_terms in exact rational arithmetic (fractions.Fraction; the field
Q(zeta_114) as polynomials modulo Phi_114, coefficients as recorded in
src/fermat114_pham_seed_test.py), compares it with the claimed profile,
extracts the pairing with z_lambda (from the bridge-construction witness),
and audits the package structure for A2/A3. Its output JSON is canonical
(sorted keys, no timestamps, no hostnames) so that the prod3 and vm1 outputs
for the same package must be byte-identical; --compare emits the final A1
verdict from two such outputs. A3 additionally requires, for a
by-construction claim, that the harness's own recomputation from the
package's explicit terms succeeded -- a citation to an unrefereed source as
the algebraicity justification fails A3 with that source named.

SPDX-License-Identifier: MIT
"""
import json, sys
from fractions import Fraction as F
from math import gcd

M = 114
N = 56
UNITS = [u for u in range(1, M) if gcd(u, M) == 1]

# Phi_114 coefficients (descending), as recorded in src/fermat114_pham_seed_test.py
PHI_DESC = [1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0,
            1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1, 0, -1, -1, 0, 1, 1]
PHI_ASC = PHI_DESC[::-1]
DEG = 36
ZERO = tuple(F(0) for _ in range(DEG))
ONE = tuple(F(1) if i == 0 else F(0) for i in range(DEG))


def zpow(e):
    r = [F(0)] * (DEG + 1); r[0] = F(1); cur = 0
    for _ in range(e % M if e >= M else e):
        nxt = [F(0)] * (DEG + 2)
        for i in range(cur + 1):
            if r[i]: nxt[i + 1] += r[i]
        cur += 1
        if cur == DEG:
            c = nxt[DEG]
            if c:
                for j in range(DEG): nxt[j] -= c * PHI_ASC[j]
            nxt = nxt[:DEG] + [F(0)]; cur = DEG - 1
            while cur > 0 and nxt[cur] == 0: cur -= 1
        r = nxt[:DEG + 1]
    return tuple(r[:DEG])


ZPOW = [zpow(e) for e in range(M)]
GAMMA = tuple(F(2) if i == 19 else (F(-1) if i == 0 else F(0)) for i in range(DEG))  # 2*zeta^19 - 1


def eadd(a, b): return tuple(x + y for x, y in zip(a, b))
def escale(a, q): return tuple(F(q) * x for x in a)
def emul(a, b):
    tmp = [F(0)] * (2 * DEG - 1)
    for i, x in enumerate(a):
        if x:
            for j, y in enumerate(b):
                if y: tmp[i + j] += x * y
    for k in range(2 * DEG - 2, DEG - 1, -1):
        c = tmp[k]
        if c:
            for j in range(DEG): tmp[k - DEG + j] -= c * PHI_ASC[j]
    return tuple(tmp[:DEG])


def sigma(u, a):
    acc = [F(0)] * DEG
    for j, c in enumerate(a):
        if c:
            p = ZPOW[(u * j) % M]
            for i in range(DEG): acc[i] += c * p[i]
    return tuple(acc)


def fstr(q):
    q = F(q)
    return str(q.numerator) if q.denominator == 1 else "%d/%d" % (q.numerator, q.denominator)


def parse_rat(x):
    if isinstance(x, int): return F(x)
    return F(str(x))


def eres(r):
    r %= M
    v = [F(0)] * N
    if r == 0 or r == 57: return v
    if r < 57: v[r - 1] += 1
    else: v[M - r - 1] -= 1
    return v


def profile_word(word):
    v = [F(0)] * N
    for a in word:
        v = [x + y for x, y in zip(v, eres(a))]
    return v


def admissible(l, a):
    g = gcd(a, M); e = M // g; i = a // g
    return (e % l == 0) and (i % l != 0) and (e // l >= 3)


def expand_term(term):
    """Return (mode, vector, notes). mode 'rational': list of 56 Fractions.
    mode 'field': list of 56 field elements (tuples of 36 Fractions)."""
    t = term.get("type")
    coeff = parse_rat(term.get("coeff", "1"))
    notes = []
    if t == "residues":
        v = [F(0)] * N
        for r in term["residues"]:
            v = [x + y for x, y in zip(v, eres(int(r)))]
        return "rational", [coeff * x for x in v], notes
    if t == "standard_element":
        l, a = int(term["l"]), int(term["a"])
        if not admissible(l, a):
            notes.append("standard_element s_%d(%d) is NOT admissible under the recorded admissibility criterion" % (l, a))
        residues = [a + (M * j) // l for j in range(l)] + [-l * a]
        v = [F(0)] * N
        for r in residues:
            v = [x + y for x, y in zip(v, eres(r))]
        return "rational", [coeff * x for x in v], notes
    if t == "pham_marked_orbit":
        rep = [int(x) for x in term["representative"]]
        # profile(c_O) = sum_u (zeta^(76u) - zeta^(38u)) p(u.a), field-valued
        Cf = [[F(0)] * N for _ in range(DEG)]
        for u in UNITS:
            w = tuple(sorted((u * a) % M for a in rep))
            p = profile_word(w)
            c = tuple(ZPOW[(76 * u) % M][j] - ZPOW[(38 * u) % M][j] for j in range(DEG))
            for i in range(N):
                if p[i]:
                    for j in range(DEG):
                        Cf[j][i] += coeff * c[j] * p[i]
        vec = [tuple(Cf[j][i] for j in range(DEG)) for i in range(N)]
        return "field", vec, notes
    raise ValueError("unknown term type: %r" % (t,))


def to_field(vec_rat):
    return [tuple([x] + [F(0)] * (DEG - 1)) for x in vec_rat]


def claimed_to_field(claimed):
    enc = claimed.get("encoding")
    if enc == "rational_vector":
        return to_field([parse_rat(x) for x in claimed["vector"]])
    if enc == "gamma_times_rational":
        return [escale(GAMMA, parse_rat(x)) for x in claimed["rational_vector"]]
    if enc == "field_vector":
        return [tuple(parse_rat(x) for x in el) for el in claimed["vector"]]
    raise ValueError("unknown claimed_profile encoding: %r" % (enc,))


def stated_to_field(stated):
    v = stated["value"]
    enc = v.get("encoding")
    if enc == "rational":
        return escale(ONE, parse_rat(v["value"]))
    if enc == "gamma_multiple":
        return escale(GAMMA, parse_rat(v["coefficient"]))
    if enc == "field":
        return tuple(parse_rat(x) for x in v["value"])
    raise ValueError("unknown stated_pairing encoding: %r" % (enc,))


def field_str(a):
    return [fstr(x) for x in a]


def main():
    if len(sys.argv) >= 2 and sys.argv[1] == "--compare":
        a = open(sys.argv[2], "rb").read(); b = open(sys.argv[3], "rb").read()
        ja, jb = json.loads(a), json.loads(b)
        identical = (a == b)
        local = ja["checks"]["A1"]["local_profile_equality"] == "PASS" and \
                jb["checks"]["A1"]["local_profile_equality"] == "PASS"
        out = {"mode": "compare", "byte_identical": identical,
               "candidate_id": ja.get("candidate_id"),
               "A1": "PASS" if (identical and local) else "FAIL",
               "reason": "outputs byte-identical and local profile equality holds on both nodes"
                         if (identical and local) else
                         "outputs differ across nodes or local profile equality failed"}
        print(json.dumps(out, sort_keys=True))
        return 0 if out["A1"] == "PASS" else 1

    pkg_path = sys.argv[1]
    bridge_path = sys.argv[sys.argv.index("--bridge") + 1]
    out_path = sys.argv[sys.argv.index("--out") + 1]
    pkg = json.load(open(pkg_path))
    bridge = json.load(open(bridge_path))
    zlam = [parse_rat(x) for x in bridge["results"]["z_lambda"]]
    assert sum(x * x for x in zlam) == F(40, 9), "z_lambda control failed"

    reasons = {"A1": [], "A2": [], "A3": [], "A4": []}
    status = {}

    # ---------- A2: package completeness (structural) ----------
    missing = []
    if pkg.get("schema") != "wst-leaf92-candidate/v1": missing.append("schema != wst-leaf92-candidate/v1")
    if not pkg.get("candidate_id"): missing.append("candidate_id")
    if pkg.get("claim_level") not in ("profile_level", "step2_discharge"): missing.append("claim_level")
    if not pkg.get("construction_type"): missing.append("construction_type")
    terms = pkg.get("explicit_terms")
    if not isinstance(terms, list) or not terms:
        missing.append("explicit_terms (non-empty list)")
        terms = []
    else:
        for i, t in enumerate(terms):
            tt = t.get("type")
            if tt == "residues" and not isinstance(t.get("residues"), list): missing.append("explicit_terms[%d].residues" % i)
            if tt == "standard_element" and ("l" not in t or "a" not in t): missing.append("explicit_terms[%d].l/.a" % i)
            if tt == "pham_marked_orbit" and not isinstance(t.get("representative"), list): missing.append("explicit_terms[%d].representative" % i)
            if tt not in ("residues", "standard_element", "pham_marked_orbit"): missing.append("explicit_terms[%d].type (unknown)" % i)
    if not isinstance(pkg.get("claimed_profile"), dict) or "encoding" not in pkg.get("claimed_profile", {}):
        missing.append("claimed_profile{encoding,...}")
    if not isinstance(pkg.get("stated_pairing"), dict) or "value" not in pkg.get("stated_pairing", {}):
        missing.append("stated_pairing{value,...}")
    if not isinstance(pkg.get("algebraicity"), dict) or "basis" not in pkg.get("algebraicity", {}):
        missing.append("algebraicity{basis,...}")
    receipts = pkg.get("receipts")
    if not isinstance(receipts, list) or not receipts:
        missing.append("receipts (non-empty list of {path, sha256})")
    else:
        for i, r in enumerate(receipts):
            if not r.get("path") or len(str(r.get("sha256", ""))) != 64:
                missing.append("receipts[%d].path/.sha256" % i)
    if missing:
        status["A2"] = "FAIL"; reasons["A2"].append("missing or malformed package items: " + "; ".join(missing))
    else:
        status["A2"] = "PASS"; reasons["A2"].append("package carries every required item: explicit construction terms, claimed profile, stated pairing, algebraicity declaration, and verification receipts with paths and sha256 hashes")

    # ---------- recomputation (feeds A1, A3, A4) ----------
    recomputed = None; pairing = None; recomp_error = None
    try:
        mode = "rational"
        acc_rat = [F(0)] * N
        acc_field = None
        term_notes = []
        for t in terms:
            m, vec, notes = expand_term(t)
            term_notes += notes
            if m == "field":
                if acc_field is None: acc_field = to_field(acc_rat)
                acc_field = [eadd(x, y) for x, y in zip(acc_field, vec)]
                mode = "field"
            elif acc_field is not None:
                acc_field = [eadd(x, y) for x, y in zip(acc_field, to_field(vec))]
            else:
                acc_rat = [x + y for x, y in zip(acc_rat, vec)]
        recomputed_field = acc_field if acc_field is not None else to_field(acc_rat)
        recomputed = recomputed_field
        pairing = ZERO
        for i in range(N):
            if zlam[i]: pairing = eadd(pairing, escale(recomputed_field[i], zlam[i]))
        reasons["A1"] += term_notes
    except Exception as e:
        recomp_error = "%s: %s" % (type(e).__name__, e)

    # ---------- A1 (local part; cross-node via --compare) ----------
    if recomp_error:
        status["A1"] = "FAIL"; reasons["A1"].append("recomputation from explicit_terms failed: " + recomp_error)
        local_eq = "FAIL"
    else:
        try:
            claimed_field = claimed_to_field(pkg["claimed_profile"])
            eq = all(claimed_field[i] == recomputed[i] for i in range(N))
        except Exception as e:
            eq = False; reasons["A1"].append("claimed_profile could not be parsed: %s: %s" % (type(e).__name__, e))
        local_eq = "PASS" if eq else "FAIL"
        if eq: reasons["A1"].append("profile recomputed exactly from explicit_terms equals the claimed profile")
        else: reasons["A1"].append("profile recomputed exactly from explicit_terms does NOT equal the claimed profile")
        status["A1"] = "PASS_LOCAL_PENDING_CROSS_NODE" if eq else "FAIL"

    # ---------- A3: algebraicity by construction ----------
    alg = pkg.get("algebraicity", {}) if isinstance(pkg.get("algebraicity"), dict) else {}
    basis = alg.get("basis")
    if basis == "citation":
        status["A3"] = "FAIL"
        reasons["A3"].append("algebraicity rests on a cited external proposition, not on the construction itself: %s" % alg.get("citation", "(citation field not named)"))
    elif basis == "marked_betti_data":
        status["A3"] = "FAIL"
        reasons["A3"].append("the exhibited object is marked Betti data, not an algebraic cycle: %s" % alg.get("detail", ""))
    elif basis == "by_construction":
        ad = pkg.get("algebraic_data", {})
        has_data = isinstance(ad, dict) and (ad.get("defining_equations") or ad.get("coordinate_data"))
        if alg.get("justification_uses_citation"):
            status["A3"] = "FAIL"; reasons["A3"].append("by-construction claim still lists a citation as its algebraicity justification: %s" % alg.get("citation", ""))
        elif not has_data:
            status["A3"] = "FAIL"; reasons["A3"].append("by-construction claim carries no explicit algebraic data (algebraic_data.defining_equations or .coordinate_data is empty)")
        elif recomp_error:
            status["A3"] = "FAIL"; reasons["A3"].append("the class could not be computed by the harness from the package's explicit terms: " + recomp_error)
        else:
            status["A3"] = "PASS"; reasons["A3"].append("explicit algebraic data present and the class was computed by the harness's own exact routines from the package's explicit terms; no citation carries the algebraicity")
    else:
        status["A3"] = "FAIL"; reasons["A3"].append("algebraicity.basis is %r, not 'by_construction'" % (basis,))

    # ---------- A4: z_lambda-component (pairing) ----------
    if recomp_error or pairing is None:
        status["A4"] = "FAIL"; reasons["A4"].append("no recomputed pairing exists (recomputation failed)")
    else:
        try:
            stated = stated_to_field(pkg["stated_pairing"])
            eq = (stated == pairing)
        except Exception as e:
            eq = False; reasons["A4"].append("stated_pairing could not be parsed: %s: %s" % (type(e).__name__, e))
        if not eq:
            status["A4"] = "FAIL"; reasons["A4"].append("recomputed pairing with z_lambda does not equal the stated pairing value")
        else:
            reasons["A4"].append("recomputed pairing with z_lambda equals the stated pairing value exactly")
            if pkg.get("claim_level") == "step2_discharge":
                rel = pkg.get("stated_pairing", {}).get("relation", {})
                kind = rel.get("kind")
                minus72g = escale(GAMMA, -72)
                ok = False
                if kind == "equal_to_minus72gamma": ok = (pairing == minus72g)
                elif kind == "scalar_multiple":
                    s = parse_rat(rel.get("scalar", "0")); ok = (s != 0 and pairing == escale(minus72g, s))
                elif kind == "galois_conjugate":
                    u = int(rel.get("conjugate_unit", 0)); ok = (u in UNITS and pairing == sigma(u, minus72g))
                if ok:
                    status["A4"] = "PASS"; reasons["A4"].append("and the stated value stands in the declared Amendment-2 relation (%s) to -72 gamma" % kind)
                else:
                    status["A4"] = "FAIL"; reasons["A4"].append("step2_discharge claim: the pairing is not -72 gamma nor the declared scalar multiple / Galois conjugate of it (relation kind %r did not verify)" % (kind,))
            else:
                status["A4"] = "PASS"

    out = {
        "schema": "wst-leaf92-acceptance-result/v1",
        "work_id": "fermat114-acceptance-harness-20261231",
        "candidate_id": pkg.get("candidate_id"),
        "claim_level": pkg.get("claim_level"),
        "recomputed_profile_encoding": "field_vector" if (recomputed is not None and any(any(x != 0 for x in el[1:]) for el in recomputed)) else "rational_vector",
        "recomputed_profile": (field_str_vec(recomputed) if recomputed is not None else None),
        "pairing_with_z_lambda": (field_str(pairing) if pairing is not None else None),
        "checks": {
            "A1": {"status": status["A1"], "local_profile_equality": local_eq,
                   "cross_node": "PENDING_PEER_COMPARISON (use --compare on the prod3 and vm1 outputs)",
                   "reasons": reasons["A1"]},
            "A2": {"status": status["A2"], "reasons": reasons["A2"]},
            "A3": {"status": status["A3"], "reasons": reasons["A3"]},
            "A4": {"status": status["A4"], "reasons": reasons["A4"]},
        },
    }
    text = json.dumps(out, sort_keys=True, separators=(",", ":")) + "\n"
    open(out_path, "w").write(text)
    print("HARNESSDONE", pkg.get("candidate_id"), status)
    return 0


def field_str_vec(vec):
    out = []
    for el in vec:
        if all(x == 0 for x in el[1:]):
            out.append(fstr(el[0]))
        else:
            out.append(field_str(el))
    return out


if __name__ == "__main__":
    sys.exit(main())
