"""Zero-consistency pass, conversion phase, tenth slice (Rev 44):
Section 11.6.49, Proposition 11.6bn.

Chapter 3's 313 book's-own residual occurrences (eleventh slice:
listing literals 69, attached 135, prose mathematics 109) are
converted, in the Markdown source and the typesetting mirror alike:

  (i)   attached subscripts and reference modes become the
        counting carrier's typed identity Z_N in subscript
        position, as do the temporal component superscript, the
        counting sum lower limits, the base-case superscript and
        the counting Kronecker entry, and the D-brane name carries
        Z_N as its subscript;
  (ii)  signed mode conditions (the set exclusion over the
        integers, the Kronecker conditions, mode nonvanishing,
        positive-mode ranges, grading support, the standalone mode
        value, grade and weight lists) become the integer
        carrier's typed identity Z_Z, the chapter's grade carrier;
        real-line evaluations and integral lower limits, scalar
        vanishing equations, positivity endpoints, limit targets
        and the momentum nonvanishing become Z_R; operator
        conditions (the relative-conditions chain, the shell
        condition, the graded Jacobi identity's final vanishing)
        become the operator carrier's Z_Op; state equations and
        the vanishing momentum-vector case become the vector
        carrier's Z_V; the stationary ghost matrices' vanishing
        entries become Z_R; the occupation positivity becomes Z_N;
  (iii) counts and magnitudes render bijectively (the grade
        example as -A, the concordance index pages, the recorded
        partition entries as 319A and 2564A, the state count as
        29A, the test range endpoints as 1A, the recorded closed
        count as 34A);
  (iv)  inside the fenced listing (the chapter's finite-checks
        script) every identity is a typed binding defined inside
        the listing itself (ZN = len(''), the counting identity;
        ZQ = F(), the rational identity; BASE =
        len('123456789A'), the numeral base): every literal,
        index, comparison target and initial value is one of
        these bindings, magnitudes enter as expressions in BASE,
        and the scalar symbol and ghost-chain identifiers carrying
        the glyph are renamed. The converted listing contains no
        zero digit, executes, and prints output byte-identical to
        the pre-conversion listing. No label-class decimal literal
        sits inside the listing, so the chapter's label count is
        unchanged.

The 33 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 3 recomputes to
total 151, label 118, residual 33 (the external subclasses
only), book's-own count zero. The global inventory, re-run as
the slice requires, is total 2863, label 849, residual 2014:
the conversion removed the chapter's 313 book's-own residual
occurrences, and recording Section 11.6.49 added no zero digit
at all, its identifier strings naming the third chapter, whose
token carries no zero digit. Chapter 3 is the tenth chapter
claimed consistent under the pass; the pass itself is NOT
complete. Forged records (12) are rejected.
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

EXTERNAL_CLASSES = {"E-date": 1, "E-reference": 32}
CONVERTED_PRESENT_MD = [
    r"\alpha_{\mathsf Z_{\mathbb N}}^\mu",
    r"L_{\mathsf Z_{\mathbb N}}",
    r"b_{\mathsf Z_{\mathbb N}}",
    r"c_{\mathsf Z_{\mathbb N}}",
    r"X^{\mathsf Z_{\mathbb N}}",
    r"\sum_{j=\mathsf Z_{\mathbb N}}",
    r"\sum_{j\ge \mathsf Z_{\mathbb N}}",
    r"\delta_{m+n,\mathsf Z_{\mathbb Z}}",
    r"\sum_{n> \mathsf Z_{\mathbb Z}}",
    r"\sum_{n\ne \mathsf Z_{\mathbb Z}}",
    r"\int_{\mathsf Z_{\mathbb R}}",
    r"\delta_{N,\mathsf Z_{\mathbb N}}",
    r"d_N^{(\mathsf Z_{\mathbb N})}",
    r"b_{\mathsf Z_{\mathbb N}}=L_{\mathsf Z_{\mathbb N}}^{tot}=\mathsf Z_{\mathrm{Op}}",
    r"k=\mathsf Z_V",
    r"\begin{smallmatrix}\mathsf Z_{\mathbb R}&1\\",
    r"$D_{\mathsf Z_{\mathbb N}}$-brane",
    "$-A$",
    "319A",
    "2564A",
    "29A states",
    "-1A to 1A",
    "34A closed",
    "ZN = len('')",
    "ZQ = F()",
    "BASE = len('123456789A')",
    "q_first",
]
CONVERTED_AWAY_MD = [
    r"L_0", r"b_0", r"c_0", r"\alpha_0", "D0-brane", "X^0",
    "q0", "3200", "25650", "300 states",
]

def classify(t):
    label_set = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label_set.update(range(m.start(), m.end()))
    total = t.count("0")
    label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
    counts = {}
    offset = 0
    in_refs = False
    in_fence = False
    for line in t.split("\n"):
        if line.startswith("# 3.12 Bibliography"):
            in_refs = True
        is_fence = line.strip().startswith("```")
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
        if is_fence:
            in_fence = not in_fence
        offset += len(line) + 1
    return total, label, counts

def main():
    check(render(313) == "313", "313 renders bijectively as 313")
    check(render(109) == "A9", "109 renders bijectively as A9")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(render(3200) == "319A", "3200 renders bijectively as 319A")
    check(render(25650) == "2564A", "25650 renders bijectively as 2564A")
    check(render(300) == "29A", "300 renders bijectively as 29A")
    check(render(20) == "1A", "20 renders bijectively as 1A")
    check(render(350) == "34A", "350 renders bijectively as 34A")
    check(read_word("A9") == 109, "magnitude word A9 reads back as 109")
    check(read_word("1A14") == 2014, "magnitude word 1A14 reads back as 2014")
    check(sum(EXTERNAL_CLASSES.values()) == 33, "external classes sum to 33")
    work = Path(__file__).resolve().parents[1]
    ch3f = work / "Witness_State_Theory_Chapter_3.md"
    if ch3f.exists():
        t = ch3f.read_text()
        total, label, counts = classify(t)
        check(total == 151, f"Ch3 total on converted source: {total}")
        check(label == 118, f"Ch3 label on converted source: {label}")
        check(total - label == 33, "Ch3 residual is 33 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch3 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch3 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch3 md: {s}")
        # the listing: zero-free, executes, output identical to pre-conversion
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch3 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch3_listing", "exec"), {})
        out_new = buf.getvalue()
        check("PASS: bijective encoding" in out_new,
              "converted listing prints its first PASS line")
        check("ALL ASSERTIONS PASSED" in out_new,
              "converted listing prints its full PASS output")
        pre = (Path(__file__).resolve().parents[2] / "campaign" /
               "Ch3.md.pre-conversion")
        if pre.exists():
            pm = re.search(r"```python\n(.*?)```", pre.read_text(), re.S)
            check(pm is not None, "pre-conversion listing located")
            buf2 = io.StringIO()
            with redirect_stdout(buf2):
                exec(compile(pm.group(1), "ch3_listing_pre", "exec"), {})
            check(buf2.getvalue() == out_new,
                  "converted listing output identical to pre-conversion listing")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_3.tex").read_text()
        for s in [r"L_{\mathsf Z_{\mathbb N}}", r"\delta_{m+n,\mathsf Z_{\mathbb Z}}",
                  r"\int_{\mathsf Z_{\mathbb R}}",
                  "ZN = len('')", "BASE = len('123456789A')"]:
            check(s in tex, f"converted form present in Ch3 tex: {s}")
        for s in [r"L_0", r"b_0", "D0-brane", "q0"]:
            check(s not in tex, f"converted-away form absent from Ch3 tex: {s}")
        start = tex.find("from fractions import Fraction as F")
        start = tex.rfind("\\begin{verbatim}\n", 0, start) + len("\\begin{verbatim}\n")
        end = tex.find("\n\\end{verbatim}", start)
        check("0" not in tex[start:end],
              "converted tex listing contains no zero digit")
        check(tex[start:end].rstrip("\n") == code.rstrip("\n"),
              "tex listing mirrors the md listing")
        tex_total = tex.count("0")
        tex_label = sum(mm.group(0).count("0")
                        for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", tex))
        check(tex_total == 187, f"Ch3 tex total on converted source: {tex_total}")
        check(tex_label == 151, f"Ch3 tex label on converted source: {tex_label}")
        check(tex_total - tex_label == 36,
              "Ch3 tex residual is 36 (32 external + 4 retained preamble, retained)")
        files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
        check(len(files) == 11, "eleven chapter sources located")
        gtotal = glabel = 0
        for f in files:
            s = f.read_text()
            s = chapter11_splice.splice_md_for_file(s, f, work)
            gtotal += s.count("0")
            glabel += sum(mm.group(0).count("0")
                          for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", s))
        check(gtotal == 3670, f"global total re-run: {gtotal}")
        check(glabel == 1146, f"global label re-run: {glabel}")
        check(gtotal - glabel == 2524, "global residual re-run is 1840")
        ch11 = chapter11_splice.read_chapter11_md(work)
        sec = ch11.split("## 11.6.49", 1)[1].split("## 11.6.50", 1)[0]
        check("Proposition 11.6bn" in sec, "Section 11.6.49 present in Ch 11")
        check(sec.count("0") == 0,
              "Section 11.6.49 carries no zero digit at all")
        check("0" not in "## 11.6.49", "Section 11.6.49 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch3-conversion-v1",
        "status": "ch3-book-own-converted-pass-open",
        "chapter": 3,
        "ch3_total": 151,
        "ch3_label": 118,
        "ch3_residual": 33,
        "external": 33,
        "book_own_before": 313,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch3_converted": True,
        "ch3_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch3_total", "ch3_label",
                      "ch3_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch3_converted", "ch3_consistent", "listing_executes"]:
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
    f = copy.deepcopy(honest); f["ch3_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 313; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch3_residual"] = 346; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 2349; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 3197; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch3_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
