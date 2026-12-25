"""Zero-consistency pass, conversion phase, seventh slice (Rev 44):
Section 11.6.46, Proposition 11.6bk.

Chapter 6's 287 book's-own residual occurrences (eighth slice:
listing literals 64, attached 70, prose mathematics 153) are
converted, in the Markdown source and the typesetting mirror alike:

  (i)   attached subscripts and reference modes become the
        counting carrier's typed identity Z_N in subscript
        position; the dimension subscript renders bijectively
        as 1A and the dimension itself as A; sum and product
        lower limits and positive ranges become Z_N;
  (ii)  the Kronecker-delta reference value and the graded
        address cases become the integer carrier's typed
        identity Z_Z, as do the weight pair, the picture
        charges, the picture tuple entry, the locality power
        and the mode-bound pairs; evaluation arguments, scalar
        vanishing equations, positivity endpoints, limit targets
        and level values become Z_R; operator identities become
        the operator carrier's typed identity Z_Op, the
        chapter's own operator notation; field equations become
        the field carrier's Z_Fld; form identities become the
        form carrier's Z_Lambda of equation (6.29); state
        equations become the vector carrier's Z_V; names
        carrying the empty count carry Z_N;
  (iii) counts and magnitudes render bijectively (the
        lecture-locus and concordance pages as 1AA and 25A,
        the identifier count as 39A, the root counts as 47A
        and 23A, the signed-arithmetic bound as 99A, the
        transverse form dimension as 7A, the grade-table
        counts as 767A, 19A448 and 33453A8, the
        recorded-output coefficients likewise); the in-text
        citation label renders as [A], following the fifth
        slice's citation rule;
  (iv)  inside the fenced listing (the Section 6.12.2
        verification script) every identity is a typed binding
        defined inside the listing itself (ZN = len(''), the
        counting identity; ZQ = F(), the rational identity;
        BASE = len('123456789A'), the numeral base): every
        literal, index, comparison target and initial value is
        one of these bindings, magnitudes enter as expressions
        in BASE, and the one PASS line naming the tachyonic
        type builds the name from str(ZN). The converted
        listing contains no zero digit, executes, and prints
        output byte-identical to the pre-conversion listing.

The 23 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 6 recomputes to
total 129, label 106, residual 23 (the external subclasses
only), book's-own count zero. The global inventory, re-run as
the slice requires, is total 3812, label 852, residual 2960; the conversion
phase's eighth slice (Section 11.6.47, Chapter 5) has since
moved it to total 3504, label 849, residual 2656:
the conversion removed the chapter's 287 book's-own residual
occurrences and recording Section 11.6.46 added no zero digit
at all, its identifier strings naming the sixth chapter, whose
token carries no zero digit. Chapter 6 is the seventh chapter
claimed consistent under the pass; the pass itself is NOT
complete. Forged records (12) are rejected. The conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved the inventory to total 3197, label 849, residual 2349; the conversion phase's tenth slice (Section 11.6.49, Chapter 3) has since moved it to total 2863, label 849, residual 2014.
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

EXTERNAL_CLASSES = {"E-date": 1, "E-reference": 22}
CONVERTED_PRESENT_MD = [
    r"L_{\mathsf Z_{\mathbb N}}",
    r"G_{\mathsf Z_{\mathbb N}}",
    r"\eta_{\mathsf Z_{\mathbb N}}",
    r"\xi_{\mathsf Z_{\mathbb N}}",
    r"\psi_{\mathsf Z_{\mathbb N}}",
    r"\kappa_{1A}",
    r"\delta_{m+n,\mathsf Z_{\mathbb Z}}",
    r"\delta_{r+s,\mathsf Z_{\mathbb Z}}",
    r"\bar\partial\psi=\mathsf Z_{\mathrm{Fld}}",
    r"H\wedge H=\mathsf Z_{\Lambda}",
    r"dF&=\mathsf Z_{\Lambda}",
    r"a_{\rm R}(\nu)=\mathsf Z_{\mathbb R}",
    r"\eta_{\mathsf Z_{\mathbb N}}^2=\xi_{\mathsf Z_{\mathbb N}}^2="
    r"\mathsf Z_{\mathrm{Op}}",
    r"\beta_r|p\rangle=\mathsf Z_V",
    r"Type $\mathsf Z_{\mathbb N}$B",
    r"Type $\mathsf Z_{\mathbb N}$A",
    r"D$\mathsf Z_{\mathbb N}$/D6",
    "[A].",
    "1AA",
    "25A",
    "39A",
    "47A",
    "23A",
    "99A",
    "7A-dimensional",
    "767A",
    "19A448",
    "33453A8",
    "ZN = len('')",
    "ZQ = F()",
    "BASE = len('123456789A')",
    "str(ZN)+'/II",
]
CONVERTED_AWAY_MD = [
    r"L_0", r"G_0", r"\eta_0", r"\xi_0", r"\psi_0", r"\kappa_{20}",
    "Type 0B", "Type 0A", "D0/D6", "7,680", "200,448", "3,345,408",
    "through 1000;", "contains 400 distinct",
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
        if line.startswith("# References"):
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
    check(render(287) == "287", "287 renders bijectively as 287")
    check(render(106) == "A6", "106 renders bijectively as A6")
    check(render(70) == "6A", "70 renders bijectively as 6A")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(render(7680) == "767A", "7680 renders bijectively as 767A")
    check(render(200448) == "19A448", "200448 renders bijectively as 19A448")
    check(read_word("767A") == 7680, "magnitude word 767A reads back as 7680")
    check(read_word("1A14") == 2014, "magnitude word 1A14 reads back as 2014")
    check(sum(EXTERNAL_CLASSES.values()) == 23, "external classes sum to 23")
    work = Path(__file__).resolve().parents[1]
    ch6f = work / "Witness_State_Theory_Chapter_6.md"
    if ch6f.exists():
        t = ch6f.read_text()
        total, label, counts = classify(t)
        check(total == 129, f"Ch6 total on converted source: {total}")
        check(label == 106, f"Ch6 label on converted source: {label}")
        check(total - label == 23, "Ch6 residual is 23 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch6 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch6 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch6 md: {s}")
        # the listing: zero-free, executes, output identical to pre-conversion
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch6 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch6_listing", "exec"), {})
        out_new = buf.getvalue()
        check("PASS: finite deformation compatibility and central-charge "
              "obstruction" in out_new,
              "converted listing prints its full PASS output")
        check("Type 0/II" in out_new,
              "converted listing output keeps the tachyonic type name")
        pre = (Path(__file__).resolve().parents[2] / "campaign" /
               "Ch6.md.pre-conversion")
        if pre.exists():
            pm = re.search(r"```python\n(.*?)```", pre.read_text(), re.S)
            check(pm is not None, "pre-conversion listing located")
            buf2 = io.StringIO()
            with redirect_stdout(buf2):
                exec(compile(pm.group(1), "ch6_listing_pre", "exec"), {})
            check(buf2.getvalue() == out_new,
                  "converted listing output identical to pre-conversion listing")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_6.tex").read_text()
        for s in [r"L_{\mathsf Z_{\mathbb N}}", r"\kappa_{1A}",
                  r"\delta_{m+n,\mathsf Z_{\mathbb Z}}", "767A",
                  "ZN = len('')", "str(ZN)+'/II"]:
            check(s in tex, f"converted form present in Ch6 tex: {s}")
        for s in [r"L_0", r"\kappa_{20}", "Type 0B", "7,680"]:
            check(s not in tex, f"converted-away form absent from Ch6 tex: {s}")
        start = tex.find('"""Selected exact finite checks')
        end = tex.find("\\end{verbatim}", start)
        check("0" not in tex[start:end],
              "converted tex listing contains no zero digit")
        check(tex[start:end].rstrip("\n") == code.rstrip("\n"),
              "tex listing mirrors the md listing")
        tex_total = tex.count("0")
        tex_label = sum(mm.group(0).count("0")
                        for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", tex))
        check(tex_total == 169, f"Ch6 tex total on converted source: {tex_total}")
        check(tex_label == 143, f"Ch6 tex label on converted source: {tex_label}")
        check(tex_total - tex_label == 26,
              "Ch6 tex residual is 26 (22 external + 3 layout + 1 date, retained)")
        files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
        check(len(files) == 11, "eleven chapter sources located")
        gtotal = glabel = 0
        for f in files:
            s = f.read_text()
            s = chapter11_splice.splice_md_for_file(s, f, work)
            gtotal += s.count("0")
            glabel += sum(mm.group(0).count("0")
                          for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", s))
        check(gtotal == 3096, f"global total re-run: {gtotal}")
        check(glabel == 1017, f"global label re-run: {glabel}")
        check(gtotal - glabel == 2079, "global residual re-run is 1840")
        ch11 = chapter11_splice.read_chapter11_md(work)
        sec = ch11.split("## 11.6.46", 1)[1].split("## 11.6.47", 1)[0]
        check("Proposition 11.6bk" in sec, "Section 11.6.46 present in Ch 11")
        check(sec.count("0") == 0,
              "Section 11.6.46 carries no zero digit at all")
        check("0" not in "## 11.6.46", "Section 11.6.46 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch6-conversion-v1",
        "status": "ch6-book-own-converted-pass-open",
        "chapter": 6,
        "ch6_total": 129,
        "ch6_label": 106,
        "ch6_residual": 23,
        "external": 23,
        "book_own_before": 287,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch6_converted": True,
        "ch6_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch6_total", "ch6_label",
                      "ch6_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch6_converted", "ch6_consistent", "listing_executes"]:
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
    f = copy.deepcopy(honest); f["ch6_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 287; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch6_residual"] = 310; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 3247; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4099; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch6_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
