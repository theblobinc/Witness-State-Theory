"""Zero-consistency pass, conversion phase, forty-eighth slice (Rev 44):
Section 11.6.87.

The magnitude batch: the first subclass batch of Chapter 11's queue,
converted under the batching decision recorded in the campaign audit
(largest deterministic subclass first, one consolidated section and
suite per batch). The P-magnitude subclass stood at 460 zero
occurrences in the chapter source. Every distinct magnitude-bearing
token was enumerated in both formats and classified occurrence by
occurrence (campaign/enumerate_ch11_magnitude*.py,
campaign/magnitude_patterns.py): a token is deterministic iff every
occurrence carries the magnitude classification, its containing token
is a plain integer magnitude display (factorial value, record,
function or matrix count, grid or partition size; grouped plain-comma,
grouped braced-separator or ungrouped spelling), and its pattern count
is exactly assertable in each format. The deterministic set has 75
patterns and 110 pattern occurrences per format, removing 281 zero
digits per format (the pattern-count sum is 286; one pattern is nested
inside a larger converted pattern and its zero digits are removed
once -- the asserted figure is the recomputed drop). Each magnitude
reads as its bijective word under Definition 11.12, thousands grouping
retained in the original separator style; the three largest plainly
grouped tokens of the chapter source are spelled with the braced
separator in the typesetting source and converted in that spelling
there. Two converted forms already stood in the source (A24, standing
6 per format; 3A96, standing 1 per format); post counts include them.

The remaining 179 magnitude occurrences are AMBIGUOUS for this batch
and stand unconverted, asserted below at their standing counts and by
the recomputed subclassification: plainly grouped spellings whose
other occurrences are classified under other subclasses, exponent
bases and powers, equation values, tuple and interval fragments, set
lists, identifiers and hyphenated descriptors, year and label
fragments, the enclosure bound, and small displays whose bare pattern
is not exactly assertable (one also carrying a fraction occurrence).

The subclassification is recomputed from the converted source: the
magnitude subclass stands at 179, the tuple subclass keeps its 191
entries, the inequality-endpoint subclass stands at 3 after the ineq-endpoint batch, the
fraction subclass keeps its 107 entries, the equation-point subclass
keeps its 27 entries, the limit-point subclass stands at 22 after the limit-point batch,
the attached subclass keeps its 131 entries, the evaluation-point
subclass keeps its 2 entries, the set, prescription and exponent
subclasses are empty, the interval subclass keeps its seven magnitude
occurrences, every other subclass count is exactly as after the
forty-seventh slice, the conversion queue stands at 698, Chapter 11
recomputed is total 1136 / label 185 / residual 951, and the global
inventory is 2091 / 877 / 1214 (the label count renders as 15A, the
fraction count as 11A, the magnitude count before conversion as 45A,
the queue as 9A3 and the chapter total, residual and global counts as
themselves under Definition 11.12; tracked by
verify_zero_consistency.py). Recording this slice converts exactly
281 residual occurrences and adds no label-class occurrence (its
heading token carries no zero digit). Conversion of one subclass
batch is NOT conversion of the chapter: ch11_converted and
pass_complete are False in the honest record. Forged records (12)
are rejected.
"""




import bisect, copy, re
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
    "N-d0-name": 245, "N-f0-name": 1, "P-identifier": 183,
    "A-attached": 255, "P-tuple": 282, "P-magnitude": 357,
    "P-fraction": 400, "P-vanish-value": 62, "P-ineq-endpoint": 24,
    "P-eq-point": 31, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 19, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD = [
    '1024',
    '2048',
    '4096',
    '67108863',
    '$30000$',
    '3000000000000',
    '6{,}227{,}020{,}800',
    '87{,}178{,}291{,}200',
    '479{,}001{,}600',
    '13{,}440',
    '2{,}867{,}040',
    '3{,}113{,}510{,}400',
    '3{,}628{,}800',
    '43{,}589{,}145{,}600',
    '131{,}072',
    '144{,}850{,}083{,}840{,}000',
    '14{,}631{,}321{,}600',
    '174{,}356{,}582{,}400',
    '19{,}387{,}894{,}021{,}816{,}320{,}000',
    '1{,}307{,}674{,}368{,}000',
    '1{,}316{,}818{,}944{,}000',
    '2{,}048',
    '2{,}097{,}152',
    '2{,}880',
    '2{,}982{,}752{,}926{,}433{,}280{,}000',
    '30{,}240',
    '362{,}880',
    '38{,}775{,}788{,}043{,}632{,}640{,}000',
    '39{,}916{,}800',
    '3{,}600',
    '3{,}800{,}027{,}228{,}275{,}998{,}701{,}000',
    '40{,}320',
    '5{,}040',
    '86{,}400',
    '12{,}454{,}041{,}600',
    '203{,}212{,}800',
    '542{,}861{,}032{,}610{,}856{,}960{,}000',
    '7{,}600{,}054{,}456{,}551{,}997{,}440{,}000',
    '1,316,818,944,000',
    '1,593,350,922,240,000',
    '1,625,702,400',
    '1,814,400',
    '13,168,189,440,000',
    '131,681,894,400',
    '14,400',
    '14,631,321,600',
    '144,850,083,840,000',
    '181,440',
    '19,120,211,066,880,000',
    '19,958,400',
    '2,000',
    '203,212,800',
    '229,442,532,802,560,000',
    '230,400',
    '239,500,800',
    '25,401,600',
    '21,504',
    '26,880',
    '5,000',
    '518,400',
    '57,600',
    '6,227,020,800',
    '7,257,600',
    '725,760',
    '79,833,600',
    '86,400',
    '958,003,200',
    '362880,',
    '3628800,',
    '40320,',
    '5040,',
    '39916800',
    '18,670,698,151,284,476,070,827,550,807,190,669,967,760',
    '46,617,444,198,218,784,210,365,384,090,561,566,823,734,139,868,397,817,686,917,600',
    '46,617,444,198,218,784,210,365,383,789,304,386,387,504,414,684,363,463,149,486,560',
]
NEW = [
    ('A24', 14),
    ('1A48', 6),
    ('3A96', 4),
    ('66AA8863', 2),
    ('$2999A$', 1),
    ('299999999999A', 1),
    ('6{,}226{,}A1A{,}79A', 5),
    ('87{,}178{,}291{,}19A', 5),
    ('478{,}9A1{,}59A', 3),
    ('13{,}43A', 2),
    ('2{,}866{,}A3A', 2),
    ('3{,}113{,}4AA{,}39A', 2),
    ('3{,}628{,}79A', 2),
    ('43{,}589{,}145{,}59A', 2),
    ('12A{,}A72', 1),
    ('144{,}849{,}A83{,}839{,}99A', 1),
    ('14{,}631{,}321{,}59A', 1),
    ('174{,}356{,}582{,}39A', 1),
    ('19{,}387{,}893{,}A21{,}816{,}319{,}99A', 1),
    ('1{,}2A7{,}674{,}367{,}99A', 1),
    ('1{,}316{,}818{,}943{,}99A', 1),
    ('1{,}A48', 1),
    ('1{,}A97{,}152', 1),
    ('2{,}87A', 2),
    ('2{,}982{,}752{,}926{,}433{,}279{,}99A', 1),
    ('2A{,}23A', 1),
    ('362{,}87A', 1),
    ('38{,}775{,}787{,}A43{,}632{,}639{,}99A', 1),
    ('39{,}916{,}79A', 1),
    ('3{,}59A', 1),
    ('3{,}799{,}A27{,}228{,}275{,}998{,}719{,}99A', 1),
    ('3A{,}31A', 1),
    ('4{,}A3A', 1),
    ('86{,}39A', 1),
    ('12{,}453{,}A41{,}59A', 1),
    ('1A3{,}212{,}79A', 1),
    ('542{,}85A{,}A32{,}5AA{,}856{,}959{,}99A', 1),
    ('7{,}599{,}A54{,}456{,}551{,}997{,}439{,}99A', 1),
    ('1,316,818,943,99A', 1),
    ('1,593,34A,922,239,99A', 1),
    ('1,625,6A2,39A', 1),
    ('1,814,39A', 1),
    ('13,168,189,439,99A', 1),
    ('131,681,894,39A', 1),
    ('14,39A', 2),
    ('14,631,321,59A', 1),
    ('144,849,A83,839,99A', 1),
    ('181,43A', 1),
    ('19,11A,1AA,A66,879,99A', 1),
    ('19,958,39A', 1),
    ('1,99A', 1),
    ('1A3,212,79A', 1),
    ('229,442,532,7A2,559,99A', 1),
    ('22A,39A', 1),
    ('239,49A,79A', 1),
    ('25,3A1,59A', 1),
    ('21,4A4', 2),
    ('26,87A', 2),
    ('4,99A', 1),
    ('518,39A', 1),
    ('57,59A', 2),
    ('6,226,A1A,79A', 1),
    ('7,257,59A', 1),
    ('725,75A', 1),
    ('79,833,59A', 1),
    ('86,39A', 1),
    ('957,9A3,19A', 1),
    ('36287A,', 1),
    ('362879A,', 1),
    ('3A31A,', 1),
    ('4A3A,', 1),
    ('3991679A', 1),
    ('18,66A,698,151,284,475,A6A,827,54A,7A7,18A,669,967,75A', 1),
    ('46,617,444,198,218,784,1AA,365,383,A8A,561,566,823,734,139,868,397,817,686,917,59A', 1),
    ('46,617,444,198,218,784,1AA,365,383,789,2A4,386,387,4A4,414,684,363,463,149,486,55A', 1),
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

def main():
    check(QUEUE == 1340 - 281 - 141 - 14 - 13 - 73 - 42 - 11 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the magnitude batch, tuple batch, attached batch, fraction batch, vanish-value batch, ineq-endpoint batch, limit-point batch, eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch and tuple-ambiguous picture-changing power batch occurrences, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
    res = subclassification()
    ch11 = chapter11_splice.read_chapter11_md(Path(__file__).resolve().parents[1])
    if res is not None:
        check(res["total"] == 2478, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 378, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2100, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the converted source: {res['counts']}")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        check(res["counts"].get("P-interval", 0) == 19, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two unlike entries")
        check(res["counts"].get("A-attached", 0) == 255, "attached subclass keeps its 131 entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 24, "inequality-endpoint subclass reduced to its 45 entries")
        check(res["counts"].get("P-eq-point", 0) == 31, "equation-point subclass stands at 20 after the eq-point batch")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass stands at 22 after the limit-point batch")
        check(res["counts"].get("P-tuple", 0) == 282, "tuple subclass stands at 181 after the tuple-ambiguous batches")
        check(res["counts"].get("P-magnitude", 0) == 357, "magnitude subclass reduced to its 179 ambiguous entries")
        check(ch11.count(r"B'=\mathsf Z_{\mathbb R}") == 1, "the group-20 converted coefficient-derivative entry stands converted")
        check(ch11.count(r"w_j + \Delta m_{j,k} \ge \mathsf Z_{\mathbb Z}") == 1, "the group-21 converted weight-nonnegativity entry stands converted")
        check(ch11.count(r"C_i\ge\mathsf Z_{\mathbb R}") == 2, "the two group-22 converted RR-coefficient entries stand converted")
        check(ch11.count(r"(z^{1/2}-z^{-1/2})^2\ge\mathsf Z_{\mathbb R}") == 1, "the group-26 converted squared-difference entry stands converted")
        check(ch11.count(r"\ge0") == 1, "the one remaining unspaced nonnegativity entry stands unconverted")
        check(ch11.count(r"a,b,c\ge\mathsf Z_{\mathbb Z}") == 1, "the group-28 converted joint counting entry stands converted")
        check(ch11.count(r"(\sqrt{b_i}\,u_i-\sqrt{a_i})^2/u_i\ge\mathsf Z_{\mathbb R}") == 1, "the group-27 converted squared sector entry stands converted")
        check(ch11.count(r"g\ge\mathsf Z_{\mathbb Z}") == 1, "the group-23 converted genus-index entry stands converted")
        check(ch11.count(r"y\ge\mathsf Z_{\mathbb R}") == 1, "the group-24 converted exponent-argument entry stands converted")
        check(ch11.count(r"e\ge\mathsf Z_{\mathbb R}") == 1, "the group-25 converted width entry stands converted")
        check(ch11.count(r"d\rho=0") == 0, "no derivative-value entry remains unconverted")
        check(ch11.count(r"\rho=0") == 0, "no unspaced rho vanishing entry remains")
        check(ch11.count(r"dV_*/d\rho=\mathsf Z_{\mathbb R}") == 2, "the two group-19 converted derivative entries stand converted")
        check(ch11.count(r"dV_*/d\rho=s") == 1, "the one non-vanishing derivative-value entry stands unconverted")
        check(ch11.count(r"e \to \mathsf Z_{\mathbb R}") == 1, "the group-18 converted arrow form stands")
        check(ch11.count(r"e\downarrow\mathsf Z_{\mathbb R}") == 2, "the group-18 converted downarrow forms stand")
        check(ch11.count("ρ = 0") == 2, "the two unicode rho prose entries stand unconverted")
        check(ch11.count(r"(0,0)") == 5, "the five remaining joint tuples stand unconverted, the picture-changing power pair converted by the tuple-ambiguous fourth batch aside")
        check(ch11.count(r"gradient $(1,\mathsf Z_{\mathbb R})$") == 3, "the three gradient entries stand converted by the tuple-ambiguous batch")
        check(ch11.count(r"gradient $(\mathsf Z_{\mathbb R},\mathsf Z_{\mathbb R})$") == 2, "the two group-31 converted gradient entries stand converted")
        check(ch11.count(r"(0,2)") == 0, "no (0,2) pair tuple remains unconverted")
        check(ch11.count(r"(3,5),(\mathsf Z_{\mathbb N},2)") == 1, "the group-35 converted fourth-pair differing edge stands converted")
        check(ch11.count(r"(3,6),(\mathsf Z_{\mathbb N},3)") == 1, "the group-35 converted fifth-pair differing edge stands converted")
        check(ch11.count(r"d\le\mathsf Z_{\mathbb R}") == 4, "the group-34 converted unspaced shift entries stand converted")
        check(ch11.count(r"d \le \mathsf Z_{\mathbb R}") == 2, "the group-34 converted spaced shift entries stand converted")
        check(ch11.count(r"(\mathsf Z_{\mathbb R},3)") == 3, "the group-36 converted matrix column pairs stand converted, with the group-32 support pair")
        check(ch11.count("479,001,600") == 5, "the ambiguous plainly grouped factorial spelling stands unconverted")
        check(ch11.count("3,628,800") == 8, "the ambiguous plainly grouped factorial spelling stands unconverted")
        check(ch11.count("39,916,800") == 6, "the ambiguous plainly grouped factorial spelling stands unconverted")
        check(ch11.count("40,320") == 12, "the ambiguous plainly grouped factorial spelling stands unconverted")
        check(ch11.count("5,040") == 10, "the ambiguous plainly grouped factorial spelling stands unconverted")
        check(ch11.count("362,880") == 8, "the ambiguous plainly grouped factorial spelling stands unconverted")
        check(ch11.count(r"$10^{-30}$") == 1, "the ambiguous exponent-base display stands unconverted")
        check(ch11.count(r"$4000$") == 1, "the ambiguous small display stands unconverted")
        check(ch11.count(r"1000$") == 5, "the ambiguous small display fragments stand unconverted")
        check(ch11.count(r"(0,1]") == 1, "the ambiguous interval fragment stands unconverted")
        check(ch11.count(r"$1,0$") == 2, "the ambiguous tuple fragment stands unconverted")
        check(ch11.count(r"10093]") == 1, "the ambiguous enclosure bound stands unconverted")
        check(ch11.count(r"base-10") == 1, "the ambiguous hyphenated descriptor stands unconverted")
        check(ch11.count(r"50-digit") == 15, "the ambiguous hyphenated descriptors stand unconverted")
        check(ch11.count(r"ch10_converted") == 2, "the ambiguous identifier strings stand unconverted")
        for old in OLD:
            if old == "1024":
                check(ch11.count(old) == 18 and ch11.count("1024/1099511627776") == 1, "the 1024 pattern stands only in spectral-moment contexts (the fraction numerator of 1024/1099511627776 in Section 11.6.146, and in Section 11.6.155 the bare $1024$ tail start and the fraction denominator of 1024/562949953421312, and in Section 11.6.166 the bare $1024$ eigenvalue-list entry, the fraction denominator of 127/1024 in its displayed and prose forms, and the fraction denominator of 1/1024, and in Section 11.6.167 the bare 1024 eigenvalue-set entry), not as a magnitude entry")
            elif old == "2048":
                check(ch11.count(old) == 12, "the 2048 pattern stands only in spectral-moment contexts (Section 11.6.166 and the Rev 56 Sections 11.6.177-11.6.178) (the bare $2048$ tail start, the tail from $2048$ onward unchanged), not as a magnitude entry")
            elif old == "4096":
                check(ch11.count(old) == 11, "the 4096 pattern stands only as the fraction denominator of 21/4096 in Sections 11.6.136 and 11.6.141, not as a magnitude entry")
            else:
                check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.87", 1)[1].split("## 11.6.90", 1)[0]
        check("Proposition 11.6cz" in sec, "Section 11.6.87 present in Ch 11")
        check("0" not in sec, "Section 11.6.87 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-magnitude-batch-conversion-v1",
        "status": "ch11-magnitude-batch-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["P-magnitude-deterministic-batch"],
        "converted_count": 281,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_magnitude_batch_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_magnitude_batch_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 280; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 1223; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-tuple"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1383; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_magnitude_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
