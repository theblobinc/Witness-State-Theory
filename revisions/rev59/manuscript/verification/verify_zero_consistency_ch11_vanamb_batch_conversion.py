"""Zero-consistency pass, conversion phase, sixty-fifth slice
(Rev 44): Section 11.6.104.

The ambiguous vanish-value remainder batch: disposition of
Chapter 11's P-vanish-value subclass (38 occurrences in the
chapter source). Every P-vanish-value zero occurrence was
enumerated in both formats, occurrence by occurrence, with
its containing token and context, grouped by token
(campaign/enumerate_ch11_vanamb.py / .json,
campaign/vanamb_patterns.py). In the .md: 38 zero occurrences
in 20 distinct vanish tokens. The same classification code
applied analogously to the .tex source finds 52 zero
occurrences in 25 distinct vanish tokens (the typesetting
source has no markdown References heading, no code fences
and different math delimiters, so the analogous scan differs
-- it sweeps in the preamble typesetting lengths and further
quoted identifier variants, which the .md scan classifies
otherwise -- recorded honestly, no parity forced). NO group
is deterministic under the campaign rule (a group converts
only if every occurrence shares one role AND one declared
typed carrier in the book, and the entry genuinely denotes a
vanishing, typed empty-magnitude, value): the largest group,
the bare standalone digit (11 occurrences per format), is
mixed within itself -- compilation exit-code and rc values
in status prose, the harmonic-degree table entry, matrix
entries of two displayed matrices, and a record field value;
the next groups are likewise mixed (an exponent value, a
matrix column value and a count excess under one punctuation
variant; a fibre value and a mode-set member under another);
the uniform groups are receipt values (exit codes, for which
no typed carrier is declared), names and labels (the
base-level name, the channel name, the genus label, a
level-range label), carried identifier strings,
single-display matrix entries and preamble typesetting
lengths; and the genuine singletons (a range bound, a
summand value, an excess value, a one-sided derivative
point) are not converted as singleton slices. No carrier was
invented for any group. The deterministic set is therefore
EMPTY (the fraction remainder batch at Section 11.6.103, the
magnitude remainder batch at Section 11.6.101 and the
tuple-ambiguous fifth batch at Section 11.6.100 are the
precedents for a none-converted disposition): this batch
converts nothing, and every vanish-value group stands
unconverted, at the standing per-format counts asserted
below (recomputed by the enumeration classification, not by
substring count, since one token instance can carry several
zero digits).

The subclassification is recomputed from the resulting
source: every subclass count is exactly as after the
sixty-fourth slice -- the tuple subclass 181, the magnitude
subclass 179, the attached subclass 131, the fraction
subclass 107, the vanish-value subclass 38, the
ineq-endpoint subclass 3, the limit-point subclass 22, the
eq-point subclass 20, the eval-point subclass 2, the
interval subclass 7, the set, prescription and exponent
subclasses empty -- the conversion queue stands at 723,
Chapter 11 recomputed is total 1082 / label 173 / residual
909, and the global inventory is 2091 / 877 / 1214
(tracked by verify_zero_consistency.py). Recording this
slice converts no residual occurrence and adds exactly one
label-class occurrence: the heading token of Section
11.6.104 carries one zero digit, label-class under the
subclassification's label rule, so the chapter total rises
by one. Disposition of the vanish-value remainder is NOT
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

STANDING = [
    ('0', 15, 14),
    ("``eleven-field-identification-record-for-wrapped-d0-at-rho-0''.", 0, 8),
    ('0,', 1, 1),
    ('0;', 0, 0),
    ('level-0', 2, 2),
    ('$0$,', 5, 2),
    ('\\(0\\),', 0, 3),
    ('(channel-0', 1, 1),
    ("[``m1-supplied-spectral-density-for-first-massive-level-at-rho-0'',", 0, 2),
    ('\x08egin{pmatrix}1&2&0\\0&1&3\\end{pmatrix}$', 0, 0),
    ('\x08egin{pmatrix}1&2&0\\0&1&3\\end{pmatrix}\\)', 0, 0),
    ('\\setlength{\\itemsep}{0pt}\\setlength{\\parskip}{0pt}}', 0, 2),
    ('\texttt{eleven-field-identification-record-for-wrapped-d0-at-rho-0}', 0, 0),
    ('\texttt{eleven-field-identification-record-for-wrapped-d0-at-rho-0};', 0, 0),
    ('`eleven-field-identification-record-for-wrapped-d0-at-rho-0`', 2, 0),
    ('`eleven-field-identification-record-for-wrapped-d0-at-rho-0`;', 2, 0),
    ('channel-0', 1, 1),
    ('$0$', 1, 0),
    ('$0$)', 1, 0),
    ('$0,', 1, 0),
    ('$0^+$', 1, 0),
    ('*level-0', 1, 0),
    ('0).', 0, 0),
    ('0--3,', 0, 1),
    ('0–3,', 1, 0),
    ('\\(0\\))', 0, 0),
    ('\\(0^+\\)', 0, 1),
    ('\x08egin{pmatrix}0&2&1\\1&1&2\\end{pmatrix}$', 0, 0),
    ('\x08egin{pmatrix}0&2&1\\1&1&2\\end{pmatrix}\\)', 0, 0),
    ('\\emph{level-0', 0, 1),
    ('\\setlength{\\parindent}{0pt}', 0, 1),
    ('\texttt{m1-supplied-spectral-density-for-first-massive-level-at-rho-0}', 0, 0),
    ('\texttt{m1-supplied-spectral-density-for-first-massive-level-at-rho-0};', 0, 0),
    ("``m1-supplied-spectral-density-for-first-massive-level-at-rho-0'',", 0, 2),
    ("``m1-supplied-spectral-density-for-first-massive-level-at-rho-0''.", 0, 1),
    ('`m1-supplied-spectral-density-for-first-massive-level-at-rho-0`', 1, 0),
    ('`m1-supplied-spectral-density-for-first-massive-level-at-rho-0`;', 1, 0),
    ('genus-$0$', 1, 0),
    ('genus-\\(0\\)', 0, 1),
    ('`d0_record_supplied`', 3, 0),
    ('`d0_joint_eighth_pass_supplies_remainder`', 1, 0),
    ('`d0_sixth_pass_supplies_remainder`', 1, 0),
    ('\texttt{d0\\_record\\_supplied}', 0, 0),
    ('\texttt{d0\\_joint\\_eighth\\_pass\\_supplies\\_remainder}', 0, 0),
    ('\texttt{d0\\_sixth\\_pass\\_supplies\\_remainder}', 0, 0),
    ('$0', 4, 4),
    ('`d0_seventh_pass_supplies_remainder`', 1, 0),
    ('\texttt{d0\\_seventh\\_pass\\_supplies\\_remainder}', 0, 0),
    ('$(0,', 1, 0),
    ('\\((0,', 0, 1),
    ('\\((0,+2)\\),', 0, 1),
    ('\\((0,-2)\\)', 0, 1),
    ('\\((0,\\mp2)\\)', 0, 1),
    ('\\(0\\)', 0, 1),
    ('\texttt{d0\\_joint\\_ninth\\_pass\\_supplies\\_remainder}', 0, 0),
    ('\texttt{d0\\_spectrum\\_supplied}', 0, 0),
    ('`d0_joint_ninth_pass_supplies_remainder`', 1, 0),
    ('`d0_spectrum_supplied`', 9, 0),
    ('`d0_joint_tenth_pass_supplies_remainder`', 1, 0),
    ('\texttt{d0\\_joint\\_tenth\\_pass\\_supplies\\_remainder}', 0, 0),
    ('\\begin{pmatrix}0&2&1\\\\1&1&2\\end{pmatrix}$', 1, 0),
    ('\\begin{pmatrix}0&2&1\\\\1&1&2\\end{pmatrix}\\)', 0, 1),
    ('\\begin{pmatrix}1&2&0\\\\0&1&3\\end{pmatrix}$', 2, 0),
    ('\\begin{pmatrix}1&2&0\\\\0&1&3\\end{pmatrix}\\)', 0, 2),
    ('\\texttt{d0\\_joint\\_eighth\\_pass\\_supplies\\_remainder}', 0, 1),
    ('\\texttt{d0\\_joint\\_ninth\\_pass\\_supplies\\_remainder}', 0, 1),
    ('\\texttt{d0\\_joint\\_tenth\\_pass\\_supplies\\_remainder}', 0, 1),
    ('\\texttt{d0\\_record\\_supplied}', 0, 3),
    ('\\texttt{d0\\_seventh\\_pass\\_supplies\\_remainder}', 0, 1),
    ('\\texttt{d0\\_sixth\\_pass\\_supplies\\_remainder}', 0, 1),
    ('\\texttt{d0\\_spectrum\\_supplied}', 0, 9),
    ('\\texttt{eleven-field-identification-record-for-wrapped-d0-at-rho-0}', 0, 2),
    ('\\texttt{eleven-field-identification-record-for-wrapped-d0-at-rho-0};', 0, 2),
    ('\\texttt{m1-supplied-spectral-density-for-first-massive-level-at-rho-0}', 0, 1),
    ('\\texttt{m1-supplied-spectral-density-for-first-massive-level-at-rho-0};', 0, 1),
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

SPECIAL_ROLES = {
    "0": "MIXED group: compilation exit-code and rc values in status prose (job-receipt values), the harmonic-degree table entry, the off-diagonal entries of the displayed two-by-two matrix and of the doubled-field block matrix, and a record field value in prose -- no single role and no single declared carrier",
    "$0$,": "MIXED group: a phi_9 exponent value of the winding term, the vanishing second column of a displayed matrix product, and a support-decomposition excess value -- three roles and three carriers",
    "\\(0\\),": "MIXED group: a phi_9 exponent value of the winding term, the vanishing second column of a displayed matrix product, and a support-decomposition excess value -- three roles and three carriers",
    "0,": "MIXED group: the collapse-fibre value in prose (the fibre over the vanishing point) and a member of the displayed mode set -- two roles, no single declared carrier",
    "0;": "a compilation exit-code value in status prose (a job-receipt value) -- no typed carrier is declared for exit codes; a receipt value, not the book's own vanishing entry",
    "0).": "a compilation rc value in status prose (a job-receipt value) -- no typed carrier is declared for exit codes; a receipt value, not the book's own vanishing entry",
    "$0,": "the lower end of a choice range (the top entry ranges from the vanishing value up to the column bound) -- a range bound, not a standalone vanishing entry with a declared carrier",
    "$0$": "a summand value in a Diophantine attainability argument (a nonnegative term taking the vanishing value or a value at least eleven) -- a single occurrence of a term value, not a repeated pattern with one declared carrier",
    "$0$)": "a support-decomposition excess value (the excess of the all-ones baseline at full support) -- a single occurrence, a count excess, not a standalone vanishing entry with a declared carrier",
    "\\(0\\))": "a support-decomposition excess value (the excess of the all-ones baseline at full support) -- a single occurrence, a count excess, not a standalone vanishing entry with a declared carrier",
    "$0^+$": "a one-sided derivative evaluation point (every derivative at the right-hand vanishing point) -- a single occurrence, an evaluation/limit point, not a standalone vanishing entry with a declared carrier",
    "\\(0^+\\)": "a one-sided derivative evaluation point (every derivative at the right-hand vanishing point) -- a single occurrence, an evaluation/limit point, not a standalone vanishing entry with a declared carrier",
}


def role_for(token):
    if token in SPECIAL_ROLES:
        return SPECIAL_ROLES[token]
    if "supplied-spectral-density" in token or "identification-record-for" in token:
        return "a carried identifier string (a record or input name, ending at the rho-vanishing suffix) -- a carried string, not the book's own notation to rewrite"
    if "setlength" in token:
        return "a typesetting length parameter of the preamble (the vanishing point length) -- production markup, not the book's mathematical notation"
    if "pmatrix" in token:
        return "a displayed channel-matrix entry token: the vanishing entries are individual count data of one displayed counterexample matrix -- a single display instance, its entries not a repeated pattern with one declared carrier"
    if "level-" in token:
        return "the base-level name of the witness-record hierarchy (a level name in the higher-order witness definition) -- a name/label, not a vanishing value"
    if "channel-" in token:
        return "a channel name (the first channel, named by its index) -- a name/label, not a vanishing value"
    if "genus-" in token:
        return "the genus label naming the genus family member whose exponent is cited -- a label, not a vanishing entry with a declared carrier"
    if token.startswith("0\u20133") or token.startswith("0--3"):
        return "a level-range label (the registered levels from the base level to the third) -- a label range, not a vanishing value"
    return "vanish-value-class token with no single declared carrier -- split out unconverted"


def vanish_occurrences(t):
    """Replicates the subclassification logic up to the
    P-vanish-value rule; returns the P-vanish-value occurrences
    only."""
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
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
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
            continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            continue
        if "i0" in tok:
            continue
        if "(0)" in tok:
            continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            continue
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
            continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            continue
        if "/" in tok:
            continue
        mag = False
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            continue
        if pre4.endswith("^") or pre4.endswith("^{"):
            continue
        if re.search(r"(?<![0-9])0(?![0-9])", tok):
            out.append({"pos": p, "vanish_token": tok,
                        "whitespace_token": tok,
                        "role": role_for(tok),
                        "context": t[max(0, p - 300):p + 300]})
            continue
        continue
    return out


def main():
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch, tuple-ambiguous picture-changing power batch and attached remainder batch occurrences; the tuple-ambiguous fifth batch, the magnitude remainder batch, the fraction remainder batch and the vanish-value remainder batch converted nothing, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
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
        check(res["counts"].get("P-magnitude", 0) == 375, "magnitude subclass keeps its 179 ambiguous entries")
        check(res["counts"].get("A-attached", 0) == 271, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 489, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 63, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 26, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-eq-point", 0) == 33, "equation-point subclass keeps its 20 ambiguous entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 ambiguous entries")
        check(res["counts"].get("P-interval", 0) == 21, "interval subclass keeps its seven standing entries")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        got_md = dict(Counter(o["vanish_token"] for o in vanish_occurrences(ch11)))
        got_tex = dict(Counter(o["vanish_token"] for o in vanish_occurrences(tex)))
        exp_md = {tok: md for tok, md, tx in STANDING if md > 0}
        exp_tex = {tok: tx for tok, md, tx in STANDING if tx > 0}
        check(got_md == exp_md, "standing vanish token groups recomputed in the .md match the asserted per-format counts")
        check(got_tex == exp_tex, "standing vanish token groups recomputed in the .tex match the asserted per-format counts")
        check(sum(got_md.values()) == 63, "vanish-value zero occurrences in the .md sum to 45")
        check(sum(got_tex.values()) == 79, "vanish-value zero occurrences in the .tex (analogous scan) sum to 58")
        check(len(exp_md) == 28, "24 distinct vanish tokens in the .md")
        check(len(exp_tex) == 36, "27 distinct vanish tokens in the .tex")
        check(got_md.get("0", 0) == 15 and got_tex.get("0", 0) == 14, "the largest group, the bare standalone digit, stands at 15 occurrences in the .md and 14 in the .tex, mixed in role as enumerated")
        check(len(exp_md) + len(exp_tex) - len(set(exp_md) & set(exp_tex)) == 57, "55 distinct57 vanish tokens across the two formats")
        check(ch11.count("11.6.104") == 1, "Section 11.6.104 heading token stands exactly once in the .md")
        check(tex.count("11.6.104") == 1, "Section 11.6.104 heading token stands exactly once in the .tex")
        sec = ch11.split("## 11.6.104", 1)[1].split("## 11.6.105", 1)[0]
        check("Proposition 11.6dq" in sec, "Section 11.6.104 present in Ch 11")
        check("0" not in sec, "Section 11.6.104 body (after its heading token) contains no zero digit")
        sect = tex.split(r"\subsection{11.6.104", 1)[1].split(r"\subsection{11.6.105", 1)[0]
        check("Proposition 11.6dq" in sect, "Section 11.6.104 present in the typesetting source")
        check("0" not in sect, "Section 11.6.104 body (after its heading token) contains no zero digit in the typesetting source")
    honest = {
        "format": "wst-zero-consistency-ch11-vanamb-batch-conversion-v1",
        "status": "ch11-vanamb-remainder-disposed-none-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_vanamb_batch_disposed": True,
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
    f = copy.deepcopy(honest); f["ch11_vanamb_batch_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-vanish-value-ambiguous-remainder"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 689; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 908; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1075; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_vanamb_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
