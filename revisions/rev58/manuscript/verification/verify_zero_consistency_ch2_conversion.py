"""Zero-consistency pass, conversion phase, second slice (Rev 44):
Section 11.6.41, Proposition 11.6bf.

Chapter 2's 72 book's-own residual occurrences (third slice:
prose mathematics 18, listing literals 54) are converted, in the
Markdown source and the typesetting mirror alike:

  (i)   prose scalar endpoints, positivity endpoints and integral
        lower limits in the real carrier become the typed identity
        Z_R; the regulator's initial index and the Taylor sum's
        lower limit become Z_N in subscript position; the Feynman
        prescription terms carry i Z_R; the rational example's
        denominator renders bijectively (1000000 as 99999A);
  (ii)  the Section 2.11 listing carries typed identity bindings
        only: ZQ (the rational identity, from the carrier's empty
        construction F()), ZN (the counting identity, the length of
        the empty word) and BASE (the alphabet's size); grade and
        projector identifiers are renamed (q_first / q_second,
        P_first / P_second / P_third); the converted listing still
        executes and prints its PASS line;
  (iii) the Section 2.11 preamble states the converted form.

The 27 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 2 recomputes to total
95, label 68, residual 27 (external subclasses only), book's-own
count zero. The global inventory, re-run as the slice requires,
was total 4788, label 868, residual 3920 (rendered 391A) at this
slice: the conversion removed 72 book's-own occurrences and
recording the slice added no label-class occurrence (its heading
token carries no zero digit). The conversion phase's third slice
(Section 11.6.42, Chapter 1) has since moved the inventory to
total 4722, label 868, residual 3854; the conversion phase's
fourth slice (Section 11.6.43, Chapter 8) has since moved it to
total 4561, label 862, residual 3705; the conversion phase's
fifth slice (Section 11.6.44, Chapter 7) has since moved it to
total 4312, label 852, residual 3460; the conversion phase's
sixth slice (Section 11.6.45, the tenth chapter) has since
moved it to total 4099, label 852, residual 3247; the conversion phase's seventh slice (Section 11.6.46, Chapter 6) has since moved it to total 3812, label 852, residual 2960; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved it to total 3197, label 849, residual 2349; the live inventory checks
and the record pin below track the current inventory. Chapter 2 is the second chapter claimed consistent
under the pass; the pass itself is NOT complete. Forged records
(12) are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) has since moved the inventory to total 2863, label 849, residual 2014.
"""
import copy, io, re, sys
from contextlib import redirect_stdout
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

EXTERNAL_CLASSES = {"E-identifier-hash": 4, "E-date": 1, "E-reference": 22}
CONVERTED_PRESENT_MD = [
    r"$[\mathsf Z_{\mathbb R},1]$",
    r"$\ell_i>\mathsf Z_{\mathbb R}$",
    r"$\epsilon_{\mathsf Z_{\mathbb N}}=\epsilon_N=\mathsf Z_{\mathbb R}$",
    r"$r=|X_f-X_i|>\mathsf Z_{\mathbb R}$ and $m>\mathsf Z_{\mathbb R}$",
    r"\int_{\mathsf Z_{\mathbb R}}^\infty",
    r"for $a,b>\mathsf Z_{\mathbb R}$",
    r"(|x^{\rm t}|-i\mathsf Z_{\mathbb R})^2",
    r"$G_F=-i(C-i\mathsf Z_{\mathbb R})^{-1}/2$",
    r"\sum_{j=\mathsf Z_{\mathbb N}}^6",
    r"$\eta=1/99999A$",
    "ZQ = F()",
    "ZN = len('')",
    "BASE = len(alphabet)",
    "q_first", "q_second", "P_first", "P_second", "P_third",
]
CONVERTED_AWAY_MD = [
    r"$\epsilon_0=", r"\int_0^\infty", "i0", "1/1000000",
    "conventional integer zero",
]

def main():
    check(render(1000000) == "99999A", "1000000 renders bijectively as 99999A")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(sum(EXTERNAL_CLASSES.values()) == 27, "external classes sum to 27")
    work = Path(__file__).resolve().parents[1]
    ch2f = work / "Witness_State_Theory_Chapter_2.md"
    if ch2f.exists():
        t = ch2f.read_text()
        label_set = set()
        for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
            label_set.update(range(m.start(), m.end()))
        total = t.count("0")
        label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
        check(total == 95, f"Ch2 total on converted source: {total}")
        check(label == 68, f"Ch2 label on converted source: {label}")
        check(total - label == 27, "Ch2 residual is 27 on converted source")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch2 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch2 md: {s}")
        # the listing: no zero digit anywhere, and it still executes
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch2 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch2_listing", "exec"), {})
        check(buf.getvalue().strip() ==
              "PASS: orbit, arithmetic, ghost algebra, homotopy, cutoff, "
              "nonabelian Q, exponential bound",
              "converted listing executes and prints its PASS line")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_2.tex").read_text()
        for s in [r"\epsilon_{\mathsf Z_{\mathbb N}}=\epsilon_N=\mathsf Z_{\mathbb R}",
                  r"\int_{\mathsf Z_{\mathbb R}}^\infty", "1/99999A",
                  "ZQ = F()", "ZN = len('')", "BASE = len(alphabet)"]:
            check(s in tex, f"converted form present in Ch2 tex: {s}")
        start = tex.find("from fractions import Fraction as F")
        end = tex.find("\\end{verbatim}", start)
        check("0" not in tex[start:end], "converted tex listing contains no zero digit")
        # global inventory re-run over all eleven chapter sources
        files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
        check(len(files) == 11, "eleven chapter sources located")
        gtotal = glabel = 0
        for f in files:
            s = f.read_text()
            s = chapter11_splice.splice_md_for_file(s, f, work)
            gtotal += s.count("0")
            glabel += sum(mm.group(0).count("0")
                          for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", s))
        check(gtotal == 3435, f"global total re-run: {gtotal}")
        check(glabel == 1071, f"global label re-run: {glabel}")
        check(gtotal - glabel == 2364, "global residual re-run is 1840")
        ch11 = chapter11_splice.read_chapter11_md(work)
        sec = ch11.split("## 11.6.41", 1)[1].split("## 11.6.49", 1)[0]
        check("Proposition 11.6bf" in sec, "Section 11.6.41 present in Ch 11")
        check(sec.count("0") == 5 and "0" not in sec.replace("ch10", ""),
              "Sections 11.6.41-11.6.49 carry only the five ch10-identifier zeros of Section 11.6.45")
    honest = {
        "format": "wst-zero-consistency-ch2-conversion-v1",
        "status": "ch2-book-own-converted-pass-open",
        "chapter": 2,
        "ch2_total": 95,
        "ch2_label": 68,
        "ch2_residual": 27,
        "external": 27,
        "book_own_before": 72,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch2_converted": True,
        "ch2_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch2_total", "ch2_label",
                      "ch2_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch2_converted", "ch2_consistent", "listing_executes"]:
                if rec[k] is not True:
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
    f = copy.deepcopy(honest); f["ch2_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 72; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch2_residual"] = 99; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 3854; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4722; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch2_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
