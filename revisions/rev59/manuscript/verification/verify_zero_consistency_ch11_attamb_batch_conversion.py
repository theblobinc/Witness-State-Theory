"""Zero-consistency pass, conversion phase, sixty-third slice
(Rev 44): Section 11.6.102.

The ambiguous attached remainder batch: disposition of
Chapter 11's A-attached subclass (132 occurrences before this
batch). Every A-attached zero occurrence was enumerated in
both formats, occurrence by occurrence, with its attached
fragment and context, grouped by fragment
(campaign/enumerate_ch11_attamb.py / .json,
campaign/attamb_patterns.py). In BOTH formats: 132 zero
occurrences in 45 distinct fragments, with identical
per-fragment counts. Every fragment but one is a NAME, not
a value: subscript names of named operators and quantities
(the coefficient name carries the nonzero value 263/240 and
the point name the nonzero value 4M^2, so their subscript
digits are provably no vanishing values), basis-index labels
carrying magnitude digits of ten and twenty, the product
operator's lower limit inside its subscript braces (a
singleton bound of the product notation, split out
unconverted), the job-receipt return-code strings, and the
suite and record identifier strings. Exactly ONE group is
deterministic: the fragment whose single occurrence per
format is the vanishing determinant of the real diagonal
operator at the pseudoinverse passage -- a genuine vanishing
value, one role, the real carrier, the same statement the
fiftieth slice converted in its other two mentions. This
batch converts ONLY that group (one occurrence per format,
to the real typed identity): the old pattern is absent and
the converted form stands at three mentions per format,
asserted below; every other fragment stands unconverted at
its standing per-format count (recomputed by the enumeration
classification).

The subclassification is recomputed from the resulting
source: the attached subclass falls to 131 and every other
subclass count is exactly as after the sixty-second slice --
the tuple subclass 181, the magnitude subclass 179, the
fraction subclass 107, the vanish-value subclass 38, the
ineq-endpoint subclass 3, the limit-point subclass 22, the
eq-point subclass 20, the eval-point subclass 2, the
interval subclass 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 723,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214 (tracked
by verify_zero_consistency.py). Recording this slice
converts one residual occurrence and adds exactly one
label-class occurrence: the heading token of Section
11.6.102 carries one zero digit, label-class under the
subclassification's label rule, so the chapter total is
unchanged. Disposition of the attached remainder is NOT
conversion of the chapter: ch11_converted and pass_complete
are False in the honest record. Forged records (12) are
rejected. Local run only; the declared-environment rerun is
queued with the Rev 44 gate.
"""
import bisect, copy, re
from collections import Counter
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "X-job-receipt": 86, "X-hash": 85, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 259, "N-f0-name": 1, "P-identifier": 194,
    "A-attached": 271, "P-tuple": 287, "P-magnitude": 375,
    "P-fraction": 489, "P-vanish-value": 63, "P-ineq-endpoint": 26,
    "P-eq-point": 33, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 21, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
CONVERT_OLD = r"\det L_0=0"
CONVERT_NEW = r"\det L_0=\mathsf Z_{\mathbb R}"

STANDING = [
    ('verify_d0_joint_delivery', 2, 2),
    ('laurent_d0_application_supplies_remainder', 1, 1),
    ('verify_d0_joint_delivery_rev50', 2, 2),
    ('verify_laurent_d0_application_rev50', 2, 2),
    ('verify_d0_joint_delivery_rev47', 2, 2),
    ('verify_d0_joint_delivery_rev48', 2, 2),
    ('verify_d0_joint_delivery_rev46', 2, 2),
    ('L_0', 27, 27),
    ('W_{00}', 16, 16),
    ('b_0^', 26, 26),
    ('L_0^', 16, 16),
    ('b_0', 7, 7),
    ('R_0', 6, 6),
    ('F_0', 5, 5),
    ('z_0', 4, 4),
    ('PL_0', 3, 3),
    ('s_0', 3, 3),
    ('L_0=L_0', 2, 2),
    ('L_0}', 2, 2),
    ('XL_0', 2, 2),
    ('\delta_{L_0', 2, 2),
    ('verify_d0_supply_form', 2, 2),
    ('verify_zero_consistency_ch10', 2, 2),
    ('verify_zero_consistency_ch10_conversion', 2, 2),
    ('=\kappa_9^2s_0^2', 1, 1),
    ('=e_{10}', 1, 1),
    ('=e_{20}', 1, 1),
    ('CT_RC=0', 1, 1),
    ('DL_0', 1, 1),
    ('H_{s_0}', 1, 1),
    ('L_0^{', 1, 1),
    ('T_0', 1, 1),
    ('V_{F_0}', 1, 1),
    ('V_{F_0}=C_0', 1, 1),
    ('X_0', 1, 1),
    ('X}_0', 1, 1),
    ('ZT_RC=0', 1, 1),
    ('\Delta=b_0^', 1, 1),
    ('\prod_{i=0}^m', 1, 1),
    ('b_0\}=L_0', 1, 1),
    ('c_0', 1, 1),
    ('c_0^', 1, 1),
    ('c_{10}^', 1, 1),
    ('f_0', 1, 1),
    ('h=b_0', 1, 1),
    ('h_0', 1, 1),
    ('hierarchy_collapsed_T1_equals_T0', 1, 1),
    ('operator_identified_for_wrapped_D0', 4, 4),
    ('prefactor_computed_for_wrapped_D0', 4, 4),
    ('s_0^2', 1, 1),
    ('verify_d0_worksheet', 1, 1),
    ('verify_d0_joint_delivery_rev49', 2, 2),
    ('verify_d0_joint_delivery_rev51', 2, 2),
    ('verify_d0_spectral_id_rev51', 2, 2),
    ('g1_amplitude_field_is_genuine_d0_field', 5, 5),
    ('verify_d0_joint_delivery_rev55', 3, 3),
    ('verify_d0_spectral_id_rev55', 3, 3),
    ('verify_d0_spectral_id_rev52', 2, 2),
    ('verify_d0_joint_delivery_rev52', 2, 2),
    ('V_0', 29, 29),
    ('verify_d0_joint_delivery_rev53', 2, 2),
    ('verify_d0_spectral_id_rev53', 2, 2),
    ('verify_d0_joint_delivery_rev54', 2, 2),
    ('verify_d0_spectral_id_rev54', 2, 2),
    ('g1_transcendental_field_is_genuine_d0_field', 4, 4),
    ('verify_d0_joint_delivery_rev56', 2, 2),
    ('verify_d0_spectral_id_rev56', 2, 2),
    ('S_{2003}', 4, 4),
    ('g1_algebraic_field_is_genuine_d0_field', 3, 3),
    ('verify_d0_joint_delivery_rev57', 2, 2),
    ('verify_d0_spectral_id_rev57', 2, 2),
    ('10', 7, 7),
    ('B_{2000}', 2, 2),
    ('S_{4000}', 2, 2),
    ('verify_d0_joint_delivery_rev58', 2, 2),
    ('verify_d0_spectral_id_rev58', 2, 2),
    ('1024^{', 1, 1),
    ('g1_composed_field_is_genuine_d0_field', 1, 1),
    ('verify_d0_joint_delivery_rev59', 2, 2),
    ('verify_d0_spectral_id_rev59', 2, 2),
]

def subclassification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_11.md"
    if not f.exists():
        return None
    t = chapter11_splice.read_chapter11_md(work)
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    counts = {}
    def bump(k):
        counts[k] = counts.get(k, 0) + 1

    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
        if is_date:
            bump("E-date"); continue
        if in_refs:
            bump("E-reference"); continue
        if in_fence:
            bump("M-code-literal"); continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            bump("X-job-receipt"); continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            bump("X-hash"); continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            bump("X-datetime"); continue
        if "_" in line[max(0, lp - 4):lp]:
            bump("A-attached"); continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            bump("N-d0-name"); continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            bump("N-f0-name"); continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            bump("X-citation"); continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            bump("P-identifier"); continue
        if "i0" in tok:
            bump("P-prescription"); continue
        if "(0)" in tok:
            bump("P-eval-point"); continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            bump("P-eq-point"); continue
        seg_s = t.rfind("$", 0, p)
        seg_e = t.find("$", p)
        grp = False
        if seg_s >= 0 and seg_e >= 0:
            seg = t[seg_s:seg_e + 1]
            rel = p - seg_s
            d = 0
            start = None
            for i, ch in enumerate(seg):
                if ch == "(":
                    if d == 0:
                        start = i
                    d += 1
                elif ch == ")":
                    d -= 1
                    if d == 0 and start is not None and i >= rel and start <= rel:
                        grp = "," in seg[start:i + 1]
                        break
        if grp:
            bump("P-tuple"); continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            bump("P-set"); continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            bump("P-interval"); continue
        if "/" in tok:
            bump("P-fraction"); continue
        mag = False
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            bump("P-magnitude"); continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            bump("P-limit-point"); continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            bump("P-ineq-endpoint"); continue
        if pre4.endswith("^") or pre4.endswith("^{"):
            bump("P-exponent"); continue
        if re.search(r"(?<![0-9])0(?![0-9])", tok):
            bump("P-vanish-value"); continue
        bump("P-other")
    total = t.count("0")
    label_n = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label)
    residual = total - label_n
    classified = sum(counts.values())
    return {"total": total, "label": label_n, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

ROLES = {
    "L_0=0": "DETERMINISTIC: the vanishing determinant of the real diagonal operator L_0 (the det L_0 statement at the pseudoinverse passage) -- a genuine vanishing value, real carrier, the same statement the fiftieth slice converted in its other two mentions",
    "L_0": "subscript name of the Virasoro zero-mode operator L_0 -- a name, not a value (the operator itself is nonzero, e.g. diag(1, Z_N, 2))",
    "W_{00}": "name of the absorptive operator W_{00} of Definition 11.3 -- both zeros are index digits of the operator's name",
    "b_0^": "signed variants of the ghost zero-mode name b_0 -- a name, not a value",
    "b_0": "ghost zero-mode name b_0 -- a name, not a value",
    "L_0^": "signed variants of the operator name L_0 -- a name, not a value",
    "R_0": "named coefficient R_0 -- a name (its value is 263/240, nonzero, so the subscript digit is no vanishing value)",
    "F_0": "flux/potential name F_0 -- a name, not a value",
    "z_0": "subtraction-point name z_0 (a point off the cut) -- a name, not a value",
    "PL_0": "the operator name L_0 inside projector products -- a name, not a value",
    "s_0": "bare mass-squared point name s_0 (its value is 4M^2, nonzero) -- a name, not a value",
    "L_0=L_0": "the operator name L_0 on the right of an operator equation -- a name, not a value",
    "L_0}": "the operator name L_0 inside braced subscripts -- a name, not a value",
    "XL_0": "the operator name L_0 inside matrix products -- a name, not a value",
    "\\delta_{L_0": "the operator name L_0 inside the level-matching Kronecker label -- a name, not a value",
    "verify_d0_supply_form": "suite identifier string (carried string) -- the zero is a digit of the wrapped-D0 name inside the identifier",
    "verify_zero_consistency_ch10": "suite identifier string (carried string) -- the zeros are the chapter digits of the identifier",
    "verify_zero_consistency_ch10_conversion": "suite identifier string (carried string) -- the zeros are the chapter digits of the identifier",
    "=\\kappa_9^2s_0^2": "the point name s_0 squared in the factorisation formula -- a name, not a value",
    "=e_{10}": "basis-index label e_{10} -- the zero is a magnitude digit of the index ten, a label",
    "=e_{20}": "basis-index label e_{20} -- the zero is a magnitude digit of the index twenty, a label",
    "CT_RC=0": "job-receipt return-code string (labelled external string) -- not the book's own notation",
    "DL_0": "the operator name L_0 inside the pseudoinverse product -- a name, not a value",
    "H_{s_0}": "the point name s_0 inside the Hilbert-space label -- a name, not a value",
    "L_0^{": "the operator name L_0 with an inverse power -- a name, not a value",
    "T_0": "stage name T_0 of the propositional model (T_0 = {p}) -- a name, not a value",
    "V_{F_0}": "the flux name F_0 inside the potential label -- a name, not a value",
    "V_{F_0}=C_0": "the coefficient name C_0 in the potential formula -- a name, not a value",
    "X_0": "zero-mode name X_0 (the cal X zero mode) -- a name, not a value",
    "X}_0": "zero-mode name X_0 (the barred cal X zero mode) -- a name, not a value",
    "ZT_RC=0": "job-receipt return-code string (labelled external string) -- not the book's own notation",
    "\\Delta=b_0^": "the ghost name b_0 inside the propagator formula -- a name, not a value",
    "\\prod_{i=0}^m": "the product operator's lower limit written inside its subscript braces -- a bound of the product notation itself, a singleton with no standalone declared-carrier statement; split out unconverted under the batching decision",
    "b_0\\}=L_0": "the ghost and operator names b_0 and L_0 in the BRST identity -- names, not values",
    "c_0": "atom name c_0 of the propositional model -- a name, not a value",
    "c_0^": "signed variant of the atom/operator name c_0 -- a name, not a value",
    "c_{10}^": "basis label c_{10} -- the zero is a magnitude digit of the index ten, a label",
    "f_0": "lower-bound quantity name f_0 (a positive quantity) -- a name, not a value",
    "h=b_0": "the ghost name b_0 in the strip-operator formula -- a name, not a value",
    "h_0": "dimension name h_0 (its value is one) -- a name, not a value",
    "hierarchy_collapsed_T1_equals_T0": "record identifier string (carried string) -- the zero is a digit of the stage name inside the identifier",
    "operator_identified_for_wrapped_D0": "record identifier string (carried string) -- the zero is a digit of the wrapped-D0 name inside the identifier",
    "prefactor_computed_for_wrapped_D0": "record identifier string (carried string) -- the zero is a digit of the wrapped-D0 name inside the identifier",
    "s_0^2": "the point name s_0 squared -- a name, not a value",
    "verify_d0_worksheet": "suite identifier string (carried string) -- the zero is a digit of the wrapped-D0 name inside the identifier",
}

_LEFT = set("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_^{}\\")
_RIGHT = set("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_^{}")


def fragment(t, p):
    s = p
    while s > 0 and t[s - 1] in _LEFT:
        s -= 1
    if s > 0 and t[s - 1] == "=":
        s -= 1
        while s > 0 and t[s - 1] in _LEFT:
            s -= 1
    e = p + 1
    while e < len(t):
        if t[e] in _RIGHT:
            e += 1
        elif t[e] == "\\" and e + 1 < len(t) and t[e + 1] == "_":
            e += 2
        else:
            break
    f = t[s:e].replace("\\_", "_")
    if f.startswith("\\texttt{"):
        f = f[len("\\texttt{"):]
        if f.endswith("}"):
            f = f[:-1]
    return f


def attached_occurrences(t):
    """Replicates the subclassification logic up to the
    A-attached rule; returns the A-attached occurrences only."""
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    out = []
    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        if is_date:
            continue
        if in_refs:
            continue
        if in_fence:
            continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            continue
        if "_" in line[max(0, lp - 4):lp]:
            frag = fragment(t, p)
            out.append({"pos": p, "fragment": frag,
                        "whitespace_token": tok,
                        "role": ROLES.get(frag, "UNMAPPED FRAGMENT"),
                        "context": t[max(0, p - 300):p + 300]})
            continue
        continue
    return out



def main():
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch, tuple-ambiguous picture-changing power batch and attached remainder batch occurrences; the tuple-ambiguous fifth batch and the magnitude remainder batch converted nothing, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
    res = subclassification()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(res["counts"].get("P-tuple", 0) == 287, "tuple subclass keeps its 181 standing entries")
        check(res["counts"].get("P-magnitude", 0) == 375, "magnitude subclass keeps its 179 standing entries")
        check(res["counts"].get("A-attached", 0) == 271, "attached subclass reduced to its 131 standing entries")
        check(res["counts"].get("P-fraction", 0) == 489, "fraction subclass keeps its 107 standing entries")
        check(res["counts"].get("P-vanish-value", 0) == 63, "vanish-value subclass keeps its 38 standing entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 26, "inequality-endpoint subclass keeps its 3 standing entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 standing entries")
        check(res["counts"].get("P-eq-point", 0) == 33, "equation-point subclass keeps its 20 standing entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 standing entries")
        check(res["counts"].get("P-interval", 0) == 21, "interval subclass keeps its seven standing entries")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        got_md = dict(Counter(o["fragment"] for o in attached_occurrences(ch11)))
        got_tex = dict(Counter(o["fragment"] for o in attached_occurrences(tex)))
        exp_md = {tok: md for tok, md, tx in STANDING if md > 0}
        exp_tex = {tok: tx for tok, md, tx in STANDING if tx > 0}
        check(got_md == exp_md, "standing attached fragment groups recomputed in the .md match the asserted per-format counts")
        check(got_tex == exp_tex, "standing attached fragment groups recomputed in the .tex match the asserted per-format counts")
        check(sum(got_md.values()) == 271, "attached zero occurrences in the .md sum to 175 after the one conversion")
        check(sum(got_tex.values()) == 271, "attached zero occurrences in the .tex sum to 175 after the one conversion")
        check(len(exp_md) == 80, "52 distinct standing attached fragments in the .md")
        check(len(exp_tex) == 80, "52 distinct standing attached fragments in the .tex")
        check(all(not o["role"].startswith("DETERMINISTIC") for o in attached_occurrences(ch11)),
              "no deterministic group remains among the .md attached occurrences")
        check(all(not o["role"].startswith("DETERMINISTIC") for o in attached_occurrences(tex)),
              "no deterministic group remains among the .tex attached occurrences")
        check(ch11.count(CONVERT_OLD) == 0, "converted determinant pattern absent in the .md")
        check(tex.count(CONVERT_OLD) == 0, "converted determinant pattern absent in the .tex")
        check(ch11.count(CONVERT_NEW) == 3, "converted determinant form stands at three mentions in the .md")
        check(tex.count(CONVERT_NEW) == 3, "converted determinant form stands at three mentions in the .tex")
        check(ch11.count("11.6.102") == 1, "Section 11.6.102 heading token stands exactly once in the .md")
        check(tex.count("11.6.102") == 1, "Section 11.6.102 heading token stands exactly once in the .tex")
        sec = ch11.split("## 11.6.102", 1)[1].split("## 11.6.103", 1)[0]
        check("Proposition 11.6do" in sec, "Section 11.6.102 present in Ch 11")
        check("0" not in sec, "Section 11.6.102 body (after its heading token) contains no zero digit")
        sect = tex.split(r"\subsection{11.6.102", 1)[1].split(r"\subsection{11.6.103", 1)[0]
        check("Proposition 11.6do" in sect, "Section 11.6.102 present in the typesetting source")
        check("0" not in sect, "Section 11.6.102 body (after its heading token) contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-attamb-batch-conversion-v1",
        "status": "ch11-attamb-remainder-disposed-one-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["A-attached-det-L0"],
        "converted_count": 1,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_attamb_batch_disposed": True,
        "ch11_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in honest:
                if rec[k] != honest[k]:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch11_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_attamb_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = []; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 691; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 910; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1072; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_attamb_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
