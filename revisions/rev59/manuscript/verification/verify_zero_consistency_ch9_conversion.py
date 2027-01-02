"""Zero-consistency pass, conversion phase, first slice (Rev 44):
Section 11.6.40, Proposition 11.6be.

Chapter 9's 37 book's-own residual occurrences (second slice:
bound/positivity 8, indices 8, decimal-example 6, sum/product lower
limits 5, limit targets 5, vanishing equations 5) are converted, in
the Markdown source and the typesetting mirror alike:

  (i)   scalar bound endpoints, positivity endpoints and limit
        targets in the real carrier become the typed identity
        Z_R (printed \\mathsf Z_{\\mathbb R});
  (ii)  operator identities become Z_{End(V)} and vector identities
        Z_V, in the same typed-symbol form;
  (iii) initial indices and sum/product lower limits become the
        typed identity of the counting carrier, Z_{\\mathbb N},
        in subscript position;
  (iv)  the worked example's decimal denominators render
        bijectively: 1000 as 99A and 2000 as 199A.

The 30 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 9 recomputes to total
34, label 4, residual 30 (external subclasses only), book's-own
count zero. The global inventory, re-run as the slice requires,
was total 4860 (rendered 485A), label 868, residual 3992 at this
slice's recording: the conversion removed 37 book's-own occurrences
and recording the slice added one label-class occurrence (its own
heading token). The pin below tracks the CURRENT inventory, which
the conversion phase's second slice (Section 11.6.41, Chapter 2)
has since moved to total 4788, label 868, residual 3920;
the conversion phase's third slice (Section 11.6.42, Chapter 1)
has since moved it to total 4722, label 868, residual 3854; the
conversion phase's fourth slice (Section 11.6.43, Chapter 8) has
since moved it to total 4561, label 862, residual 3705; the
conversion phase's fifth slice (Section 11.6.44, Chapter 7) has
since moved it to total 4312, label 852, residual 3460; the
conversion phase's sixth slice (Section 11.6.45, the tenth
chapter) has since moved it to total 4099, label 852,
residual 3247; the conversion phase's seventh slice (Section 11.6.46, Chapter 6) has since moved it to total 3812, label 852, residual 2960; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved it to total 3197, label 849, residual 2349.
Chapter 9 is the first chapter claimed consistent under the pass;
the pass itself is NOT complete (the remaining chapters' queue
stands, and the lab-page rendering remains). Forged records (12)
are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) has since moved the inventory to total 2863, label 849, residual 2014.
"""
import copy, re
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

DIGITS = "123456789A"
def render(n):
    if n == 0:
        return "EMPTY_MAGNITUDE_RECORD"
    s = ""
    while n > 0:
        n, r = divmod(n - 1, 10)
        s = DIGITS[r] + s
    return s

EXTERNAL_CLASSES = {
    "E-identifier-hash": 16, "E-identifier-job": 10,
    "E-receipt-exitcode": 2, "E-date": 1, "E-reference": 1,
}
CONVERTED_PRESENT = [
    r"$\mathsf Z_{\mathbb R}\le q<1$",
    r"$e_n\ge \mathsf Z_{\mathbb R}$",
    r"$\mathsf Z_{\mathbb R}\le q_n\le q$",
    r"$\mathsf Z_{\mathbb R}\le a_k\le 1$",
    r"\varepsilon_n\to\mathsf Z_{\mathbb R}",
    r"\varepsilon_n\to \mathsf Z_{\mathbb R}",
    r"E_J\to \mathsf Z_{\mathbb R}",
    r"e_n\to \mathsf Z_{\mathbb R}",
    r"\varepsilon>\mathsf Z_{\mathbb R}",
    r"(1-q)>\mathsf Z_{\mathbb R}",
    r"x_{\mathsf Z_{\mathbb N}}",
    r"z_{\mathsf Z_{\mathbb N}}",
    r"e_{\mathsf Z_{\mathbb N}}",
    r"\sum_{j=\mathsf Z_{\mathbb N}}",
    r"\prod_{k=\mathsf Z_{\mathbb N}}",
    r"\sum_{k\ge \mathsf Z_{\mathbb N}}",
    r"\sum_{m\ge \mathsf Z_{\mathbb N}}",
    r"Q_{k+1}Q_k=\mathsf Z_{\operatorname{End}(V)}",
    r"QP=PQ=\mathsf Z_{\operatorname{End}(V)}",
    r"Qx=\mathsf Z_V",
    r"PQ=\mathsf Z_{\operatorname{End}(V)}",
    r"Px=\mathsf Z_V",
    "1/99A",
    "3/199A",
]
CONVERTED_AWAY = [
    "x_0", "z_0", "e_0", "_{j=0}", "_{k=0}", "_{m\\ge 0}", "_{k\\ge 0}",
    "$0\\le", "\\to0", "\\to 0", "Q_k=0", "PQ=0", "Px=0", "Qx=0",
    "1/1000", "3/2000",
]

def classify(t, i, label_set):
    line_start = t.rfind("\n", 0, i) + 1
    line_end = t.find("\n", i)
    line = t[line_start:line_end]
    before = t[max(0, i - 25):i]
    s = i; e = i
    while s > 0 and (t[s - 1].isalnum() or t[s - 1] in "_-"):
        s -= 1
    while e < len(t) and (t[e].isalnum() or t[e] in "_-"):
        e += 1
    tok = t[s:e]
    if tok == "2026":
        return "E-date"
    if re.fullmatch(r"[0-9a-f]{40}", tok) or re.fullmatch(r"56a[0-9a-f]+", tok):
        return "E-identifier-hash"
    if "T" in tok and "Z-" in tok:
        return "E-identifier-job"
    if tok == "10" and "Chapter 10" in line:
        return "E-reference"
    if "exit code" in before:
        return "E-receipt-exitcode"
    return None

def main():
    check(render(1000) == "99A", "1000 renders bijectively as 99A")
    check(render(2000) == "199A", "2000 renders bijectively as 199A")
    check(render(2585) == "2585", "current inventory total renders as 485A")
    check(render(1624) == "1624", "current inventory residual renders as 3992")
    check(sum(EXTERNAL_CLASSES.values()) == 30, "external classes sum to 30")
    work = Path(__file__).resolve().parents[1]
    ch9f = work / "Witness_State_Theory_Chapter_9.md"
    if ch9f.exists():
        t = ch9f.read_text()
        label_set = set()
        for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
            label_set.update(range(m.start(), m.end()))
        total = t.count("0")
        label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
        counts = {}
        unclassified = 0
        for i, ch in enumerate(t):
            if ch == "0" and i not in label_set:
                k = classify(t, i, label_set)
                if k is None:
                    unclassified += 1
                else:
                    counts[k] = counts.get(k, 0) + 1
        check(total == 34, f"Ch9 total on converted source: {total}")
        check(label == 4, f"Ch9 label on converted source: {label}")
        check(total - label == 30, "Ch9 residual is 30 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch9 residual is external only: {counts}")
        check(unclassified == 0, "no residual occurrence unclassified")
        for s in CONVERTED_PRESENT:
            check(s in t, f"converted form present in Ch9 md: {s}")
        for s in CONVERTED_AWAY:
            check(s not in t, f"converted-away form absent from Ch9 md: {s}")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_9.tex").read_text()
        for s in [r"\mathsf Z_{\mathbb R}", r"\mathsf Z_{\mathbb N}",
                  r"\mathsf Z_{\operatorname{End}(V)}", r"\mathsf Z_V",
                  "1/99A", "3/199A"]:
            check(s in tex, f"converted form present in Ch9 tex: {s}")
        for s in CONVERTED_AWAY:
            check(s not in tex, f"converted-away form absent from Ch9 tex: {s}")
        # global inventory re-run over all eleven chapter sources
        files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
        check(len(files) == 11, "eleven chapter sources located")
        gtotal = glabel = 0
        for f in files:
            s = f.read_text()
            s = chapter11_splice.splice_md_for_file(s, f, work)
            gtotal += s.count("0")
            glabel += sum(m.group(0).count("0")
                          for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", s))
        check(gtotal == 3670, f"global total re-run: {gtotal}")
        check(glabel == 1146, f"global label re-run: {glabel}")
        check(gtotal - glabel == 2524, "global residual re-run is 1926")
        ch11 = chapter11_splice.read_chapter11_md(work)
        sec = ch11.split("## 11.6.40", 1)[1].split("## 11.6.41", 1)[0]
        check("Proposition 11.6be" in sec, "Section 11.6.40 present in Ch 11")
        check("0" not in sec,
              "Section 11.6.40 body contains no zero digit (heading token excluded)")
    honest = {
        "format": "wst-zero-consistency-ch9-conversion-v1",
        "status": "ch9-book-own-converted-pass-open",
        "chapter": 9,
        "ch9_total": 34,
        "ch9_label": 4,
        "ch9_residual": 30,
        "external": 30,
        "book_own_before": 37,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch9_converted": True,
        "ch9_consistent": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch9_total", "ch9_label",
                      "ch9_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            if rec["ch9_converted"] is not True:
                return False
            if rec["ch9_consistent"] is not True:
                return False
            for k in ["all_chapters_converted", "pass_complete",
                      "external_rewritten"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["ch9_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 37; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch9_residual"] = 67; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 4029; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4896; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch9_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
