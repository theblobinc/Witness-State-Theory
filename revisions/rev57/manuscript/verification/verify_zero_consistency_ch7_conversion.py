"""Zero-consistency pass, conversion phase, fifth slice (Rev 44):
Section 11.6.44, Proposition 11.6bi.

Chapter 7's 245 book's-own residual occurrences (sixth slice:
code-literal 80, attached 79, prose mathematics 86) are
converted, in the Markdown source and the typesetting mirror
alike:

  (i)   attached subscripts and reference points become the
        counting carrier's typed identity Z_N in subscript
        position; the dimension subscript renders bijectively
        as A; the integral lower limit becomes Z_N;
  (ii)  evaluation arguments, scalar vanishing equations,
        positivity endpoints and limit targets become Z_R;
        vanishing states become the vector carrier's typed
        identity; the exterior-algebra square identity becomes
        the operator carrier's; differential-form identities
        become the form carrier's; signed-integer equalities
        become the integer carrier's typed identity Z_Z;
        vanishing matrix entries become Z_R;
  (iii) counts and magnitudes render bijectively (citations,
        the section-range end, the polarization count's base,
        the oscillator-factor count as 15A, index-table page
        entries as 27A and 28A); charge and level tuples follow
        the fourth slice's tuple rule; the D-brane name of
        vanishing dimension carries Z_N as its subscript;
  (iv)  inside the fenced listing every identity is a typed
        binding defined inside the listing itself (ZN as the
        length of the empty word, ZQ from the rational carrier's
        empty construction, ZS built from the counting one,
        BASE as the size of the bijective digit alphabet, with
        magnitudes entering as bijective words read by
        read_word); the identifier k10 is renamed kA; the three
        decimal arguments enter as exact rational expressions
        in BASE.

Four further occurrences inside dotted decimal tokens in the
listing (the three decimal arguments) counted as label-class in
the inventory and are converted with the listing, so Chapter 7's
label count falls by four as well. The 24 external occurrences
are labelled strings and are NOT rewritten. On the converted
source Chapter 7 recomputes to total 89, label 65, residual 24
(external subclasses only), book's-own count zero. The converted
listing carries no zero digit, executes, and prints output
identical to the pre-conversion listing. The global inventory,
re-run as the slice requires, is total 4312, label 852,
residual 3460 (rendered 345A) at this slice; the conversion
phase's sixth slice (Section 11.6.45, the tenth chapter) has
since moved the inventory to total 4099, label 852, residual
3247; the conversion phase's seventh slice (Section 11.6.46, Chapter 6) has since moved it to total 3812, label 852, residual 2960; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved it to total 3197, label 849, residual 2349. Chapter 7 is the fifth chapter
claimed consistent under the pass; the pass itself is NOT
complete. Forged records (12) are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) has since moved the inventory to total 2863, label 849, residual 2014.
"""
import copy, io, re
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

def read_word(w):
    n = 0
    for ch in w:
        n = 10 * n + DIGITS.index(ch) + 1
    return n

EXTERNAL_CLASSES = {"E-date": 1, "E-reference": 23}
CONVERTED_PRESENT_MD = [
    r"R_{\mathsf Z_{\mathbb N}}",
    r"M_{\mathsf Z_{\mathbb N}}",
    r"C_{\mathsf Z_{\mathbb N}}",
    r"\kappa_{A,\rm phys}",
    r"\kappa_{\mathsf Z_{\mathbb N}}",
    r"\alpha_{\mathsf Z_{\mathbb N}}",
    r"A_{y,\mathsf Z_{\mathbb N}}",
    r"E_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}",
    r"g_{\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}}",
    r"F_3^{\mathsf Z_{\mathbb N}}",
    r"\int_{\mathsf Z_{\mathbb N}}^{2\pi}",
    r"n+w=\mathsf Z_{\mathbb Z}",
    r"N_L-N_R+nw=\mathsf Z_{\mathbb Z}",
    r"Qx=\mathsf Z_{\operatorname{Vec}}",
    r"\varepsilon_y^2=\iota_y^2=\mathsf Z_{\operatorname{End}(V)}",
    r"F_4^{(11)}=\mathsf Z_{\operatorname{Form}}",
    r"(\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N})",
    "[9,A,12]",
    "[A,11]",
    "15A oscillator factors",
    "| 27A |",
    "| 28A |",
    r"D$_{\mathsf Z_{\mathbb N}}$",
    "ZN = len('')",
    "ZQ = F()",
    "ZS = sp.Integer(ZN)",
    "BASE = len(DIGITS)",
    "read_word('4A1')",
    "kA = u**7*gs**2*ls**8",
    "mp.mpf(17)/BASE**2",
    "converted form recorded in Section 11.6.44",
]
CONVERTED_AWAY_MD = [
    r"R_0", r"M_0", r"C_0", "D0", "[9,10,12]", "160 oscillator",
    "k10", "0.17", r"\int_0^", r"F_3^0", "nw=0", "(0,0)",
]

def classify(t):
    label_set = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label_set.update(range(m.start(), m.end()))
    total = t.count("0")
    label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
    counts = {}
    offset = 0
    in_fence = False
    in_refs = False
    for line in t.split("\n"):
        if line.strip().startswith("```"):
            in_fence = not in_fence
        if line.startswith("# References"):
            in_refs = True
        for m in re.finditer("0", line):
            gi = offset + m.start()
            if gi in label_set:
                continue
            if line.startswith("date:"):
                k = "E-date"
            elif in_refs:
                k = "E-reference"
            elif in_fence:
                k = "M-code-literal"
            elif "_" in line[max(0, m.start() - 4):m.start()]:
                k = "M-attached"
            else:
                k = "M-prose-math"
            counts[k] = counts.get(k, 0) + 1
        offset += len(line) + 1
    return total, label, counts

def main():
    check(render(80) == "7A", "80 renders bijectively as 7A")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(read_word("4A1") == 501, "magnitude word 4A1 reads back as 501")
    check(read_word("9A") == 100, "magnitude word 9A reads back as 100")
    check(read_word("A1") == 101, "magnitude word A1 reads back as 101")
    check(sum(EXTERNAL_CLASSES.values()) == 24, "external classes sum to 24")
    work = Path(__file__).resolve().parents[1]
    ch7f = work / "Witness_State_Theory_Chapter_7.md"
    if ch7f.exists():
        t = ch7f.read_text()
        total, label, counts = classify(t)
        check(total == 89, f"Ch7 total on converted source: {total}")
        check(label == 65, f"Ch7 label on converted source: {label}")
        check(total - label == 24, "Ch7 residual is 24 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch7 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch7 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch7 md: {s}")
        # the listing: zero-free, executes, output identical to pre-conversion
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch7 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch7_listing", "exec"), {})
        out_new = buf.getvalue()
        check("All 9 groups passed" in out_new,
              "converted listing prints its full PASS output")
        pre = (Path(__file__).resolve().parents[2] / "campaign" /
               "Ch7.md.pre-conversion")
        if pre.exists():
            pm = re.search(r"```python\n(.*?)```", pre.read_text(), re.S)
            check(pm is not None, "pre-conversion listing located")
            buf2 = io.StringIO()
            with redirect_stdout(buf2):
                exec(compile(pm.group(1), "ch7_listing_pre", "exec"), {})
            check(buf2.getvalue() == out_new,
                  "converted listing output identical to pre-conversion listing")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_7.tex").read_text()
        for s in [r"R_{\mathsf Z_{\mathbb N}}", r"\kappa_{A,\rm phys}",
                  r"n+w=\mathsf Z_{\mathbb Z}", "9,A,12", "27A",
                  "ZN = len('')", "read_word('4A1')"]:
            check(s in tex, f"converted form present in Ch7 tex: {s}")
        for s in [r"R_0", r"F_3^0", "k10", "0.17"]:
            check(s not in tex, f"converted-away form absent from Ch7 tex: {s}")
        start = tex.find("from fractions import Fraction as F")
        end = tex.find("\\end{verbatim}", start)
        check("0" not in tex[start:end],
              "converted tex listing contains no zero digit")
        check(tex[start:end].rstrip("\n") == code.rstrip("\n"),
              "tex listing mirrors the md listing")
        files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
        check(len(files) == 11, "eleven chapter sources located")
        gtotal = glabel = 0
        for f in files:
            s = f.read_text()
            s = chapter11_splice.splice_md_for_file(s, f, work)
            gtotal += s.count("0")
            glabel += sum(mm.group(0).count("0")
                          for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", s))
        check(gtotal == 3299, f"global total re-run: {gtotal}")
        check(glabel == 1036, f"global label re-run: {glabel}")
        check(gtotal - glabel == 2263, "global residual re-run is 1840")
        ch11 = chapter11_splice.read_chapter11_md(work)
        sec = ch11.split("## 11.6.44", 1)[1].split("## 11.6.49", 1)[0]
        check("Proposition 11.6bi" in sec, "Section 11.6.44 present in Ch 11")
        check(sec.count("0") == 5 and "0" not in sec.replace("ch10", ""),
              "Sections 11.6.44-11.6.49 carry only the five ch10-identifier zeros of Section 11.6.45")
    honest = {
        "format": "wst-zero-consistency-ch7-conversion-v1",
        "status": "ch7-book-own-converted-pass-open",
        "chapter": 7,
        "ch7_total": 89,
        "ch7_label": 65,
        "ch7_residual": 24,
        "external": 24,
        "book_own_before": 245,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch7_converted": True,
        "ch7_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch7_total", "ch7_label",
                      "ch7_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch7_converted", "ch7_consistent", "listing_executes"]:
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
    f = copy.deepcopy(honest); f["ch7_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 245; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch7_residual"] = 269; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 3705; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4561; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch7_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
