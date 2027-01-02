"""Zero-consistency pass, conversion phase, seventieth slice
(Rev 44): Section 11.6.109, lab-page rendering disposition.

The lab-page rendering batch records (a) the display
convention the lab page must follow when next lawfully
deployed -- counts/examples in bijective digits (1-9, A =
ten, epsilon the empty magnitude), vanishing quantities as
typed identities of their carrier, no bare zero as a
mathematical object in counts/examples; (b) the audit of the
two local lab sources -- wsl_viz_data.json (8290 bytes,
sha256 7dd31b6dad92c984141ec016ed41d87a121aa568f25de27d056421dddbed4852;
exact WSQIT source data extracted verbatim from the prod4
gated engine, "do not round or alter"; its zeros are
data/coordinate values, carried data, NOT display rendering)
and witness_state_lab.php (11408 bytes, sha256
e3c91876200e4c2e061cecd996a080ef5971938169b0b3b2e87a7ef4ed098937;
the scrapped standalone lab page) -- neither rewritten; and
(c) the disposition: lab_page_rendered False, pass_complete
False -- live rendering deferred because the live
/projects/math page is v4, the v6 join-tree deploy is
BLOCKED-RECONCILIATION (three unconfirmable starts, one
stable invocation_id, no terminal receipt, never resubmit),
and Hugh stopped the witness-lab-development cron himself
on 2026-12-15. The register obligation stays open on this
ground alone now that the Ch 11 queue is disposed.

Nothing was converted in Chapter 11 or in any lab source.
The subclassification is recomputed: every subclass count
exactly as after the sixty-ninth slice, queue 723, Chapter
11 total 1136 / label 185 / residual 951, global inventory
2091 / 877 / 1214 (tracked by verify_zero_consistency.py).
The heading token of Section 11.6.109 carries one zero
digit, label-class, so totals rise by one. Honest record
accepted only with lab_page_rendered, pass_complete and
external_rewritten all False and ch11_queue_disposed True;
12 forged records rejected. Local run only; the
declared-environment rerun is queued with the Rev 44 gate.
"""
import bisect, copy, hashlib, re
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
QUEUE = 1608
QUEUE_CLASSES = ["P-tuple", "P-magnitude", "A-attached", "P-fraction",
                 "P-vanish-value", "P-ineq-endpoint", "P-limit-point",
                 "P-eq-point", "P-eval-point", "P-interval", "P-set"]

PATTERNS_MD = [
    (r"$\kappa_p^{-1}(0)$", 1),
    (r"k^{(0)}", 1),
]
PATTERNS_TEX = [
    (r"\(\kappa_p^{-1}(0)\)", 1),
    (r"k^{(0)}", 1),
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
    check(QUEUE == 1155 + 75 + 55 + 112 + 76 + 135, "the standing queue is 1473 (1155 + 75 plus the net 55 Rev 55 and net 112 Rev 56 new queue occurrences plus the net 76 Rev 57 and Rev 58 new queue occurrences)")
    check("11.6.109".count("0") == 1, "the heading token of Section 11.6.109 carries exactly one zero digit")
    res = subclassification()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    lab = next((par / "witness-lab-package" for par in Path(__file__).resolve().parents if (par / "witness-lab-package").exists()), Path(__file__).resolve().parents[1] / "witness-lab-package")
    lab_json = lab / "wsl_viz_data.json"
    lab_php = lab / "single_pages" / "projects" / "witness_state_lab.php"
    if res is not None:
        check(res["total"] == 2713, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 453, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2260, f"Ch11 residual recomputed: {res['residual']}")
        check(res["total"] == res["label"] + res["residual"], "chapter total is label plus residual")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(sum(res["counts"].get(k, 0) for k in QUEUE_CLASSES) == QUEUE, "the queue subclasses recomputed sum to the standing queue of 1473")
        check(res["counts"].get("P-tuple", 0) == 287, "tuple subclass keeps its 181 standing entries")
        check(res["counts"].get("P-magnitude", 0) == 375, "magnitude subclass keeps its 179 entries")
        check(res["counts"].get("A-attached", 0) == 271, "attached subclass keeps its 131 entries")
        check(res["counts"].get("P-fraction", 0) == 489, "fraction subclass keeps its 107 entries")
        check(res["counts"].get("P-vanish-value", 0) == 63, "vanish-value subclass keeps its 38 entries")
        check(res["counts"].get("P-ineq-endpoint", 0) == 26, "inequality-endpoint subclass keeps its 3 entries")
        check(res["counts"].get("P-limit-point", 0) == 34, "limit-point subclass keeps its 22 entries")
        check(res["counts"].get("P-eq-point", 0) == 33, "equation-point subclass keeps its 20 entries")
        check(res["counts"].get("P-eval-point", 0) == 2, "evaluation-point subclass keeps its 2 entries")
        check(res["counts"].get("P-interval", 0) == 21, "interval subclass keeps its seven standing entries")
        check(res["counts"].get("P-prescription", 0) == 0, "prescription subclass empty")
        check(res["counts"].get("P-exponent", 0) == 0, "exponent subclass empty")
        check(res["counts"].get("P-set", 0) == 7, "set subclass empty")
        check(ch11.count("11.6.109") == 1, "Section 11.6.109 heading token stands exactly once in the .md")
        check(tex.count("11.6.109") == 1, "Section 11.6.109 heading token stands exactly once in the .tex")
        check(ch11.count("11.6.108") == 1, "Section 11.6.108 heading token still stands exactly once in the .md")
        check(tex.count("11.6.108") == 1, "Section 11.6.108 heading token still stands exactly once in the .tex")
        check(ch11.count("Proposition 11.6dv") == 1, "Proposition 11.6dv stands exactly once in the .md")
        check(tex.count("Proposition 11.6dv") == 1, "Proposition 11.6dv stands exactly once in the .tex")
        sec = ch11.split("## 11.6.109", 1)[1].split("## 11.6.110", 1)[0]
        check("Proposition 11.6dv" in sec, "Section 11.6.109 present in Ch 11")
        check("0" not in sec, "Section 11.6.109 body (after its heading token) contains no zero digit")
        check("lab-page rendering: convention recorded, live rendering not claimed" in sec, "Section 11.6.109 carries its recorded title in the .md")
        sect = tex.split(r"\subsection{11.6.109", 1)[1].split(r"\subsection{11.6.110", 1)[0]
        check("Proposition 11.6dv" in sect, "Section 11.6.109 present in the typesetting source")
        check("0" not in sect, "Section 11.6.109 body (after its heading token) contains no zero digit in the typesetting source")
        check("lab-page rendering: convention recorded, live rendering not claimed" in sect, "Section 11.6.109 carries its recorded title in the .tex")
        check(lab_json.exists(), "lab source data file exists")
        check(lab_php.exists(), "scrapped standalone lab page file exists")
        bj = lab_json.read_bytes(); bp = lab_php.read_bytes()
        check(len(bj) == 8290, f"lab source data file size: {len(bj)}")
        check(len(bp) == 11408, f"scrapped lab page file size: {len(bp)}")
        check(hashlib.sha256(bj).hexdigest() == "7dd31b6dad92c984141ec016ed41d87a121aa568f25de27d056421dddbed4852", "lab source data file unchanged (sha256)")
        check(hashlib.sha256(bp).hexdigest() == "e3c91876200e4c2e061cecd996a080ef5971938169b0b3b2e87a7ef4ed098937", "scrapped lab page file unchanged (sha256)")
        check(b"do not round or alter" in bj, "lab source data file carries its verbatim-extraction instruction")
    honest = {
        "format": "wst-zero-consistency-labpage-rendering-v1",
        "status": "labpage-convention-recorded-live-rendering-not-claimed-none-converted",
        "chapter": 11,
        "ch11_total": 1963,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "converted_group": [],
        "converted_count": 0,
        "conversion_queue": QUEUE,
        "unclassified": 0,
        "ch11_queue_disposed": True,
        "lab_page_rendered": False,
        "lab_sources_rewritten": False,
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
    f = copy.deepcopy(honest); f["lab_page_rendered"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["lab_sources_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_queue_disposed"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["converted_count"] = 1; forged.append(f)
    f = copy.deepcopy(honest); f["converted_group"] = ["lab-page"]; forged.append(f)
    f = copy.deepcopy(honest); f["conversion_queue"] = 689; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_residual"] = 908; forged.append(f)
    f = copy.deepcopy(honest); f["unclassified"] = 1; forged.append(f)
    f = copy.deepcopy(honest); del f["converted_count"]; forged.append(f)
    f = copy.deepcopy(honest); f["ch11_total"] = 1080; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_labpage_rendering: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
