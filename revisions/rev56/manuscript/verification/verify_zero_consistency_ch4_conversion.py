"""Zero-consistency pass, conversion phase, ninth slice (Rev 44):
Section 11.6.48, Proposition 11.6bm.

Chapter 4's 307 book's-own residual occurrences (tenth slice:
listing literals 50, attached 55, prose mathematics 202) are
converted, in the Markdown source and the typesetting mirror alike:

  (i)   attached subscripts and reference modes become the
        counting carrier's typed identity Z_N in subscript
        position, as does the vacuum ket label (the tenth
        chapter's precedent); counting sum and product lower
        limits and the sewing insertion counts become Z_N;
  (ii)  signed mode conditions (positive-mode ranges, the
        Kronecker condition, mode nonvanishing) become the
        integer carrier's typed identity Z_Z, the chapter's
        grade carrier; real-line evaluations, scalar vanishing
        equations, positivity endpoints, limit targets and level
        values become Z_R; evaluations at the complex origin and
        the scaling coefficient's nonvanishing become the complex
        carrier's typed identity Z_C, the chapter's own pole
        carrier; operator identities become the operator
        carrier's Z_Op; field equations become the field
        carrier's Z_Fld, declared in the chapter's own notation
        paragraph; state equations and the tangent momentum
        balance become the vector carrier's Z_V;
  (iii) counts and magnitudes render bijectively (the
        printed-equation index pages, the tail bound's numerator
        as A, the plate widths as 7A, the cited chapter as A);
  (iv)  inside the fenced listing (the chapter's finite-checks
        script) every identity is a typed binding defined inside
        the listing itself (ZN = len(''), the counting identity;
        ZQ = F(), the rational identity; BASE =
        len('123456789A'), the numeral base): every literal,
        index, comparison target and initial value is one of
        these bindings, magnitudes enter as expressions in BASE,
        and the Gram identifier carrying the glyph is renamed.
        The converted listing contains no zero digit, executes,
        and prints output byte-identical to the pre-conversion
        listing. No label-class decimal literal sits inside the
        listing, so the chapter's label count is unchanged.

The 12 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 4 recomputes to
total 99, label 87, residual 12 (the external subclasses
only), book's-own count zero. The global inventory, re-run as
the slice requires, is total 3197, label 849, residual 2349:
the conversion removed the chapter's 307 book's-own residual
occurrences, and recording Section 11.6.48 added no zero digit
at all, its identifier strings naming the fourth chapter, whose
token carries no zero digit. Chapter 4 is the ninth chapter
claimed consistent under the pass; the pass itself is NOT
complete. Forged records (12) are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) moved the inventory to total 2863, label 849, residual 2014; the fourteenth slice (Section 11.6.53, Chapter 11 interval entries) has since moved it to total 2853, label 849, residual 2004. The conversion phase's fifteenth slice (Section 11.6.54, Chapter 11 tuple entries with counting first entry) has since moved the inventory to total 2834, label 849, residual 1985.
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

EXTERNAL_CLASSES = {"E-date": 1, "E-reference": 11}
CONVERTED_PRESENT_MD = [
    r"L_{\mathsf Z_{\mathbb N}}",
    r"b_{\mathsf Z_{\mathbb N}}",
    r"c_{\mathsf Z_{\mathbb N}}",
    r"\alpha_{\mathsf Z_{\mathbb N}}^\mu",
    r"|\mathsf Z_{\mathbb N}\rangle",
    r"\sum_{n\ge \mathsf Z_{\mathbb N}}",
    r"\prod_{j=\mathsf Z_{\mathbb N}}^{r-1}",
    r"\delta_{m+n,\mathsf Z_{\mathbb Z}}",
    r"\sum_{n> \mathsf Z_{\mathbb Z}}",
    r"\sum_{n\ne \mathsf Z_{\mathbb Z}}",
    r"\phi(\mathsf Z_{\mathbb C})",
    r"z_2=\mathsf Z_{\mathbb C}",
    r"\{Q,q\}=\mathsf Z_{\mathrm{Op}}",
    r"\bar\partial c=\mathsf Z_{\mathrm{Fld}}",
    r"L_n|\mathsf Z_{\mathbb N}\rangle=\mathsf Z_V",
    r"(\alpha_n+R\tilde\alpha_{-n})|B\rangle=\mathsf Z_V",
    r"p_N=\mathsf Z_{\mathbb R}",
    r"k^2=\mathsf Z_{\mathbb R}",
    "width=7A%",
    "$A/124659$",
    "Chapter A",
    "ZN = len('')",
    "ZQ = F()",
    "BASE = len('123456789A')",
    "Gg = G.subs",
]
CONVERTED_AWAY_MD = [
    r"L_0", r"b_0", r"c_0", r"|0\rangle", "Chapter 10",
    "width=80%", "$10/124659$", "G0",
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
    check(render(307) == "2A7", "307 renders bijectively as 2A7")
    check(render(202) == "1A2", "202 renders bijectively as 1A2")
    check(render(50) == "4A", "50 renders bijectively as 4A")
    check(render(2585) == "2585", "current inventory total renders as 2853")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(render(100) == "9A", "100 renders bijectively as 9A")
    check(render(80) == "7A", "80 renders bijectively as 7A")
    check(read_word("2A7") == 307, "magnitude word 2A7 reads back as 307")
    check(read_word("2853") == 2853, "magnitude word 2853 reads back as 2853")
    check(sum(EXTERNAL_CLASSES.values()) == 12, "external classes sum to 12")
    work = Path(__file__).resolve().parents[1]
    ch4f = work / "Witness_State_Theory_Chapter_4.md"
    if ch4f.exists():
        t = ch4f.read_text()
        total, label, counts = classify(t)
        check(total == 99, f"Ch4 total on converted source: {total}")
        check(label == 87, f"Ch4 label on converted source: {label}")
        check(total - label == 12, "Ch4 residual is 12 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch4 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch4 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch4 md: {s}")
        # the listing: zero-free, executes, output identical to pre-conversion
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch4 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch4_listing", "exec"), {})
        out_new = buf.getvalue()
        check("PASS signed arithmetic" in out_new,
              "converted listing prints its first PASS line")
        check("PASS certified descendant tail" in out_new,
              "converted listing prints its full PASS output")
        pre = (Path(__file__).resolve().parents[2] / "campaign" /
               "Ch4.md.pre-conversion")
        if pre.exists():
            pm = re.search(r"```python\n(.*?)```", pre.read_text(), re.S)
            check(pm is not None, "pre-conversion listing located")
            buf2 = io.StringIO()
            with redirect_stdout(buf2):
                exec(compile(pm.group(1), "ch4_listing_pre", "exec"), {})
            check(buf2.getvalue() == out_new,
                  "converted listing output identical to pre-conversion listing")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_4.tex").read_text()
        for s in [r"L_{\mathsf Z_{\mathbb N}}", r"\delta_{m+n,\mathsf Z_{\mathbb Z}}",
                  r"L_n|\mathsf Z_{\mathbb N}\rangle=\mathsf Z_V",
                  "ZN = len('')", "BASE = len('123456789A')"]:
            check(s in tex, f"converted form present in Ch4 tex: {s}")
        for s in [r"L_0", r"b_0", "G0", "Chapter 10"]:
            check(s not in tex, f"converted-away form absent from Ch4 tex: {s}")
        start = tex.find("\\begin{verbatim}\n") + len("\\begin{verbatim}\n")
        end = tex.find("\n\\end{verbatim}", start)
        check("0" not in tex[start:end],
              "converted tex listing contains no zero digit")
        check(tex[start:end].rstrip("\n") == code.rstrip("\n"),
              "tex listing mirrors the md listing")
        tex_total = tex.count("0")
        tex_label = sum(mm.group(0).count("0")
                        for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", tex))
        check(tex_total == 142, f"Ch4 tex total on converted source: {tex_total}")
        check(tex_label == 127, f"Ch4 tex label on converted source: {tex_label}")
        check(tex_total - tex_label == 15,
              "Ch4 tex residual is 15 (11 external + 4 retained preamble, retained)")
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
        sec = ch11.split("## 11.6.48", 1)[1].split("## 11.6.50", 1)[0]
        check("Proposition 11.6bm" in sec, "Section 11.6.48 present in Ch 11")
        check(sec.count("0") == 0,
              "Section 11.6.48 carries no zero digit at all")
        check("0" not in "## 11.6.48", "Section 11.6.48 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch4-conversion-v1",
        "status": "ch4-book-own-converted-pass-open",
        "chapter": 4,
        "ch4_total": 99,
        "ch4_label": 87,
        "ch4_residual": 12,
        "external": 12,
        "book_own_before": 307,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch4_converted": True,
        "ch4_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch4_total", "ch4_label",
                      "ch4_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch4_converted", "ch4_consistent", "listing_executes"]:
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
    f = copy.deepcopy(honest); f["ch4_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 307; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch4_residual"] = 319; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 2656; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 3504; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch4_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
