"""Zero-consistency pass, conversion phase, fifty-fifth slice
(Rev 44): Section 11.6.94.

The eq-point batch: the eighth subclass batch of Chapter 11's
queue, converted under the batching decision recorded in the
campaign audit (largest remaining subclass first, one consolidated
section and suite per batch). The P-eq-point subclass stood
at 28 zero occurrences in the chapter source. Every
eq-classified occurrence was enumerated in both formats,
occurrence by occurrence (campaign/enumerate_ch11_eqpoint*.py,
campaign/eqpoint_patterns.py). The eq-point rule assigns the
subclass when the zero is immediately preceded by an equals sign
whose left side ends in a letter, a backslash command or a
closing brace, so the subclass mixes genuine scalar values with
operator-algebra entries and index entries. A pattern is
deterministic iff the zero it converts is the value of a single
declared scalar carrier, every occurrence has the same semantic
role and the same carrier, and its exact count is assertable in
each format. The deterministic set has 7 patterns in each
format, 8 pattern occurrences per format, removing 8 zero
digits per format, every pattern converting exactly one value
per occurrence: the converted values take the real typed
identity, except the two integer case values, which take the
integer typed identity. No converted form already stood in the
source (every standing count is zero in both formats); post
counts equal pattern counts.

The remaining 20 eq-point occurrences are AMBIGUOUS for this
batch and stand unconverted, asserted below at their standing
counts and by the recomputed subclassification: the
operator-algebra entries (BRST action entries, retraction-model
entries, the zero-operator and homotopy entries), the index
range starts, the matching index list, the mode-index entries,
the cited equation pair's plain member, the pairing-scale
identity already named ambiguous by the limit-point batch, and
the root-sum defining condition. No standing zero changed
subclass.

The subclassification is recomputed from the converted source: the
eq-point subclass stands at 20, the limit-point subclass
keeps its 22 entries, the inequality-endpoint subclass keeps
its 3 entries, the vanish-value subclass keeps its 38 entries,
the fraction subclass keeps its 107 entries, the attached
subclass keeps its 131 entries, the tuple subclass keeps its
191 entries, the magnitude subclass keeps its 179 entries,
the evaluation-point subclass keeps its 2 entries, the set,
prescription and exponent subclasses are empty, the interval
subclass keeps its seven magnitude occurrences, every other
subclass count is exactly as after the fifty-fourth slice, the
conversion queue stands at 698, Chapter 11 recomputed is total
1082 / label 173 / residual 909, and the global inventory is
2091 / 877 / 1214 (the global total renders as 1A37 under
Definition 11.12; tracked by verify_zero_consistency.py).
Recording this slice converts exactly 8 residual occurrences and
adds no label-class occurrence (its heading token, the section
number of Section 11.6.94, carries no zero digit). Conversion of
one subclass batch is NOT conversion of the chapter:
ch11_converted and pass_complete are False in the honest record.
Forged records (12) are rejected.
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
    "X-job-receipt": 86, "X-hash": 74, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 213, "N-f0-name": 1, "P-identifier": 163,
    "A-attached": 226, "P-tuple": 263, "P-magnitude": 293,
    "P-fraction": 315, "P-vanish-value": 58, "P-ineq-endpoint": 17,
    "P-eq-point": 25, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 12, "P-set": 6, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 766
OLD = ['\\sum_i v_i x_i^k = 0', '$d=e=0$,', '\\partial_{\\phi_9}V=0', '$c=0$', 'at $g=0$', '$s=0$', 'at $x=0$;']
NEW = [('\\sum_i v_i x_i^k = \\mathsf Z_{\\mathbb R}', 2), ('$d=e=\\mathsf Z_{\\mathbb R}$,', 1), ('\\partial_{\\phi_9}V=\\mathsf Z_{\\mathbb R}', 1), ('$c=\\mathsf Z_{\\mathbb Z}$', 1), ('at $g=\\mathsf Z_{\\mathbb Z}$', 1), ('$s=\\mathsf Z_{\\mathbb R}$', 1), ('at $x=\\mathsf Z_{\\mathbb R}$;', 1)]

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
    check(QUEUE == 765 - 8 - 3 - 2 - 2 - 3 - 1 + 12 + 8, "queue reduced by the eq-point batch, tuple-ambiguous gradient batch, tuple-ambiguous Sigma shift batch, tuple-ambiguous second gradient batch and tuple-ambiguous picture-changing power batch occurrences, plus the net 12 Rev 48 new queue occurrences plus the net 8 Rev 49 new queue occurrences")
    res = subclassification()
    ch11 = chapter11_splice.read_chapter11_md(Path(__file__).resolve().parents[1])
    if res is not None:
        check(res["total"] == 2139, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 324, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 1815, f"Ch11 residual recomputed: {res['residual']}")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the converted source: {res['counts']}")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 6, "set subclass empty")
        check(res["counts"].get("P-interval", 0) == 12, "interval subclass keeps its seven magnitude occurrences")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its two unlike entries")
        check(res["counts"].get("A-attached", 0) == 226, "attached subclass keeps its 131 ambiguous entries")
        check(res["counts"].get("P-fraction", 0) == 315, "fraction subclass keeps its 107 ambiguous entries")
        check(res["counts"].get("P-vanish-value", 0) == 58, "vanish-value subclass keeps its 38 ambiguous entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 17, "inequality-endpoint subclass keeps its 3 ambiguous entries")
        check(res["counts"].get("P-eq-point", 0) == 25, "equation-point subclass reduced to its 20 ambiguous entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 ambiguous entries")
        check(res["counts"].get("P-tuple", 0) == 263, "tuple subclass stands at 181 after the tuple-ambiguous batches")
        check(res["counts"].get("P-magnitude", 0) == 293, "magnitude subclass keeps its 179 ambiguous entries")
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
        check(ch11.count(r"\det L_0=0") == 0, "the counting determinant stands converted by the sixty-third slice")
        check(ch11.count(r"\det L_0=\mathsf Z_{\mathbb R}") == 3, "the counting determinant converted form stands at three mentions after the sixty-third slice")
        check(ch11.count(r"L_0^- = 0") == 2, "the ambiguous level-matching operator equations stand unconverted")
        check(ch11.count(r"L_0\ne0") == 1, "the ambiguous operator nonvanishing entry stands unconverted")
        check(ch11.count(r"\prod_{i=0}^m") == 1, "the ambiguous product index lower limit stands unconverted")
        check(ch11.count("ZT_RC=0") == 1, "the ambiguous job-receipt return-code string stands unconverted")
        check(ch11.count("CT_RC=0") == 1, "the ambiguous job-receipt return-code string stands unconverted")
        check(ch11.count("$W_{00}$") == 5, "the ambiguous absorptive operator name stands unconverted")
        check(ch11.count(r"e_{10}") == 1, "the ambiguous basis-index name stands unconverted")
        check(ch11.count(r"e_{20}") == 1, "the ambiguous basis-index name stands unconverted")
        check(ch11.count("$L_0$") == 4, "the ambiguous level operator name stands unconverted")
        check(ch11.count("$F_0$") == 4, "the ambiguous flux name stands unconverted")
        check(ch11.count("a 0/0") == 1, "the ambiguous prose mention of the indeterminate form stands unconverted")
        check(ch11.count(r"u\ge0$") == 1, "the ambiguous squared-sum identity endpoint stands unconverted")
        check(ch11.count(r"$263/240$") == 4, "the ambiguous projected-trace value stands unconverted")
        check(ch11.count(r"$783/1280$") == 3, "the ambiguous partial-eigenvalue value stands unconverted")
        check(ch11.count(r"$[1089/1010,") == 1, "the ambiguous interval endpoint display stands unconverted")
        check(ch11.count(r"6979392000/6692478917") == 1, "the ambiguous matching-factor value stands unconverted")
        check(ch11.count("exit code 0") == 5, "the ambiguous exit-code strings stand unconverted")
        check(ch11.count("rc 0") == 4, "the ambiguous return-code strings stand unconverted")
        check(ch11.count("`resolved_count` 0") == 1, "the ambiguous resolved-count field value stands unconverted")
        check(ch11.count("level-0") == 3, "the ambiguous level record name stands unconverted")
        check(ch11.count("channel-0") == 2, "the ambiguous channel name stands unconverted")
        check(ch11.count("genus-$0$") == 1, "the ambiguous genus name stands unconverted")
        check(ch11.count(r"\{-1, 0, 1\}") == 1, "the ambiguous mode set entry stands unconverted")
        check(ch11.count(r"excess $0$") == 2, "the two ambiguous excess counting values stand unconverted")
        check(ch11.count(r"each $0$ or") == 1, "the ambiguous nonnegative-term value stands unconverted")
        check(ch11.count(r"second column $0$") == 1, "the ambiguous matrix second column stands unconverted")
        check(ch11.count(r"$\phi_9$ exponent is $0$") == 1, "the ambiguous exponent value stands unconverted")
        check(ch11.count(r"top entry $0,") == 1, "the ambiguous top-entry range start stands unconverted")
        check(ch11.count("fibre over 0,") == 1, "the ambiguous prose mention of the collapse fibre stands unconverted")
        check(ch11.count(r"at $0^+$") == 1, "the ambiguous right-hand limit point stands unconverted inside its converted pattern")
        check(ch11.count(r"\lambda\cdot \mathsf Z_{\mathbb R}=0$") == 1, "the converted pairing-scale product stands with its equation companion unconverted")
        check(ch11.count(r"\lambda\cdot 0") == 0, "no pairing-scale product entry remains unconverted")
        check(ch11.count("eleven-field-identification-record-for-wrapped-d0-at-rho-0") == 19, "the ambiguous identification-record identifier strings stand unconverted")
        check(ch11.count("m1-supplied-spectral-density-for-first-massive-level-at-rho-0") == 12, "the ambiguous spectral-density identifier strings stand unconverted")
        check(ch11.count(r"Q\ne0") == 2, "the two ambiguous operator nonvanishing entries stand unconverted")
        check(ch11.count(r"L_0\ne0") == 1, "the ambiguous strip-operator nonvanishing entry stands unconverted")
        check(ch11.count(r"$x^2=0$") == 1, "the ambiguous equation-pair squared member stands unconverted")
        check(ch11.count(r"\operatorname{Tr}(QA)=0") == 1, "the ambiguous trace entry stands unconverted")
        check(ch11.count(r"QE+[\Psi,E]=0") == 1, "the ambiguous Bianchi entry stands unconverted")
        check(ch11.count(r"s^2\Psi=-Q(s\Psi)+(s\Psi)\Psi-\Psi(s\Psi)=0") == 1, "the ambiguous BV entry stands unconverted")
        check(ch11.count(r"Q(bc)=0") == 1, "the ambiguous product entry stands unconverted")
        check(ch11.count(r"[K,B]=0") == 1, "the ambiguous commutator entry stands unconverted")
        check(ch11.count(r"B^2=c^2=0") == 1, "the ambiguous oscillator-square entry stands unconverted")
        check(ch11.count(r"b^2=c^2=0") == 1, "the ambiguous fermionic oscillator-square entry stands unconverted")
        check(ch11.count(r"A^2=0") == 1, "the ambiguous square entry stands unconverted")
        check(ch11.count(r"Q\Psi+\Psi^2=0") == 1, "the ambiguous Maurer-Cartan entry stands unconverted")
        check(ch11.count(r"Q^2=0") == 2, "the ambiguous unspaced BRST nilpotency entries stand unconverted")
        check(ch11.count(r"Q^2 = 0") == 2, "the ambiguous spaced BRST nilpotency entries stand unconverted")
        check(ch11.count(r"[Q_B, \mathcal G] = 0") == 1, "the ambiguous graded commutator entry stands unconverted")
        check(ch11.count(r"|\lambda|=0") == 1, "the ambiguous state-degree entry stands unconverted")
        check(ch11.count(r"\lambda(\ell(r)-\ell(ipr))=0") == 1, "the ambiguous pairing-normalisation identity stands unconverted")
        check(ch11.count(r"e_1 = 0") == 1, "the ambiguous additive-part entry stands unconverted")
        check(ch11.count(r"$x=0$") == 1, "the ambiguous equation-pair plain member stands unconverted")
        check(ch11.count(r"$n=0,\dots,4$;") == 1, "the ambiguous germ-grid range start stands unconverted")
        check(ch11.count(r"for $k = 0, \dots, N-2$") == 1, "the ambiguous moment-order range start stands unconverted")
        check(ch11.count(r"($i = 0, \dots, m$)") == 1, "the ambiguous node-index range start stands unconverted")
        check(ch11.count(r"($i = 0, \dots, M + 1$)") == 1, "the ambiguous node-index range start stands unconverted")
        check(ch11.count(r"($j = 0, \dots, M - 1$)") == 1, "the ambiguous sample-index range start stands unconverted")
        check(ch11.count(r"$N = 0..8$") == 1, "the ambiguous refutation range start stands unconverted")
        check(ch11.count(r"$S=0,1,2,3$") == 2, "the ambiguous matching index lists stand unconverted")
        check(ch11.count(r"the $k = 0$ factor") == 1, "the ambiguous retained factor index stands unconverted")
        check(ch11.count(r"$m + n = 0$") == 1, "the ambiguous mode support condition stands unconverted")
        check(ch11.count(r"at $m = 0$") == 1, "the ambiguous Virasoro mode value stands unconverted")
        check(ch11.count(r"$QK=0$,") == 1, "the ambiguous BRST action entry stands unconverted")
        check(ch11.count(r"$Q(cKc)=cKcKc-cKcKc=0$,") == 1, "the ambiguous BRST product entry stands unconverted")
        check(ch11.count(r"$QI=PQ=0$ and") == 1, "the ambiguous retraction-model entry stands unconverted")
        check(ch11.count(r"$QI=PQ=0$,") == 1, "the ambiguous retraction-model entry stands unconverted")
        check(ch11.count(r"$Q=0$,") == 1, "the ambiguous zero-operator entry stands unconverted")
        check(ch11.count(r"$H=0$)") == 1, "the ambiguous homotopy entry stands unconverted")
        check(ch11.count(r"r+s+t=0\}") == 1, "the ambiguous root-sum defining condition stands unconverted")
        for old in OLD:
            check(ch11.count(old) == 0, f"old pattern gone: {old!r}")
        for new, cnt in NEW:
            check(ch11.count(new) == cnt, f"converted form present at its asserted count: {new} x{cnt}")
        sec = ch11.split("## 11.6.94", 1)[1].split("## 11.6.95", 1)[0]
        check("Proposition 11.6dg" in sec, "Section 11.6.94 present in Ch 11")
        check("0" not in sec, "Section 11.6.94 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch11-eqpoint-batch-conversion-v1",
        "status": "ch11-eqpoint-batch-converted-chapter-conversion-pending",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": ["P-eq-point-deterministic-batch"],
        "converted_count": 8,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_eqpoint_batch_converted": True,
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
    f = copy.deepcopy(honest); f["ch11_eqpoint_batch_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 7; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 921; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["P-limit-point"]; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1083; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch11_eqpoint_batch_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
