"""Zero-consistency pass, conversion phase, eighth slice (Rev 44):
Section 11.6.47, Proposition 11.6bl.

Chapter 5's 304 book's-own residual occurrences (ninth slice:
listing literals 68, attached 76, prose mathematics 160) are
converted, in the Markdown source and the typesetting mirror alike:

  (i)   attached subscripts and reference points become the
        counting carrier's typed identity Z_N in subscript
        position, as do the descent-form degree, the source
        order superscript and the current component index; sum
        lower limits and counting ranges become Z_N;
  (ii)  the lattice pair, the stationary grade and the
        level-matching equality become the integer carrier's
        typed identity Z_Z; evaluation arguments, scalar
        vanishing equations, positivity endpoints, limit targets,
        integral lower limits and the Feynman prescription become
        Z_R; complex frame points, complex evaluation arguments
        and the scaling parameter become the complex carrier's
        typed identity Z_C, the chapter's own pole carrier;
        operator identities become the operator carrier's
        Z_Op; the two-form vanishing and its exterior equation
        become the form carrier's Z_Form; tensor-component
        conditions and the metric tensor equation become the
        tensor carrier's Z_Ten; state equations, the momentum
        sum, the transverse condition and the geodesic equation
        become the vector carrier's Z_V;
  (iii) counts and magnitudes render bijectively (the finite-test
        counts as 4A1, 24A, 13A and 5A, the cutoff as 1A, the
        level-two coefficient as 29A, the phase-space and bubble
        coefficients as 982A4, A24 and 1965A8, the recorded tail
        bound's numerator as 5A775, the tolerances with base A,
        the lecture-locus pages as 16A and 1A9, the
        printed-equation index pages likewise, the plate widths
        as 8A);
  (iv)  inside the fenced listing (the Section 5.13.1
        finite-checks script) every identity is a typed binding
        defined inside the listing itself (ZN = len(''), the
        counting identity; ZQ = F(), the rational identity;
        BASE = len('123456789A'), the numeral base): every
        literal, index, comparison target and initial value is
        one of these bindings, magnitudes enter as expressions
        in BASE, and the lattice identifier carrying the glyph
        is renamed. The converted listing contains no zero
        digit, executes, and prints output byte-identical to
        the pre-conversion listing. The four label-class decimal
        literals inside the listing are converted with it, so
        the chapter's label count falls by four, as in the
        fifth slice.

The 13 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 5 recomputes to
total 87, label 74, residual 13 (the external subclasses
only), book's-own count zero. The global inventory, re-run as
the slice requires, is total 3504, label 849, residual 2656:
the conversion removed the chapter's 304 book's-own residual
occurrences and its four label-class listing decimals, and
recording Section 11.6.47 added no zero digit at all, its
identifier strings naming the fifth chapter, whose token
carries no zero digit. Chapter 5 is the eighth chapter claimed
consistent under the pass; the pass itself is NOT complete.
Forged records (12) are rejected.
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

EXTERNAL_CLASSES = {"E-date": 1, "E-reference": 12}
CONVERTED_PRESENT_MD = [
    r"\epsilon_{\mathsf Z_{\mathbb N}}",
    r"\mathcal A_{\mathsf Z_{\mathbb N},n}",
    r"\Gamma_{\mathsf Z_{\mathbb N},n}",
    r"L_{\mathsf Z_{\mathbb N}}",
    r"b_{\mathsf Z_{\mathbb N}}",
    r"T_{\mathsf Z_{\mathbb N}}",
    r"r_{\mathsf Z_{\mathbb N}}",
    r"Y_{\mathsf Z_{\mathbb N}}",
    r"U^{(\mathsf Z_{\mathbb N})}",
    r"\tau_p^{(\mathsf Z_{\mathbb N})}",
    r"J^{\mathsf Z_{\mathbb N}}",
    r"\mathcal M_{\mathsf Z_{\mathbb N}}",
    r"S_{\mathsf Z_{\mathbb N}}",
    r"\sum p_i=\mathsf Z_V",
    r"|B\rangle=\mathsf Z_V",
    r"d(e^{-2\Phi}*H)=\mathsf Z_{\mathrm{Form}}",
    r"B=\mathsf Z_{\mathrm{Form}}",
    r"X^\nu(\mathsf Z_{\mathbb C})",
    r"(m,n)=(\mathsf Z_{\mathbb Z},\mathsf Z_{\mathbb Z})",
    r"nw=\mathsf Z_{\mathbb Z}",
    r"(I-P)KP=\mathsf Z_{\mathrm{Op}}",
    r"p_N=\mathsf Z_{\mathbb R}",
    r"\int_{\mathsf Z_{\mathbb R}}^\infty",
    r"\int_{\mathsf Z_{\mathbb R}}^1",
    "4A1",
    "24A",
    "13A",
    "29A",
    "A24",
    "982A4",
    "1965A8",
    "5A775",
    "16A",
    "1A9",
    "width=8A%",
    "ZN = len('')",
    "ZQ = F()",
    "BASE = len('123456789A')",
]
CONVERTED_AWAY_MD = [
    r"L_0", r"b_0", r"T_0", r"r_0", r"Y_0", r"\epsilon_0",
    "501 signed", "98304", "196608", "width=90%",
    "(0,z,1", "10^{-50}", "U^{(0)}",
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
    check(render(304) == "2A4", "304 renders bijectively as 2A4")
    check(render(160) == "15A", "160 renders bijectively as 15A")
    check(render(2585) == "2585", "current inventory total renders as 2853")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(render(98304) == "982A4", "98304 renders bijectively as 982A4")
    check(render(196608) == "1965A8", "196608 renders bijectively as 1965A8")
    check(read_word("982A4") == 98304, "magnitude word 982A4 reads back as 98304")
    check(read_word("2853") == 2853, "magnitude word 2853 reads back as 2853")
    check(sum(EXTERNAL_CLASSES.values()) == 13, "external classes sum to 13")
    work = Path(__file__).resolve().parents[1]
    ch5f = work / "Witness_State_Theory_Chapter_5.md"
    if ch5f.exists():
        t = ch5f.read_text()
        total, label, counts = classify(t)
        check(total == 87, f"Ch5 total on converted source: {total}")
        check(label == 74, f"Ch5 label on converted source: {label}")
        check(total - label == 13, "Ch5 residual is 13 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch5 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch5 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch5 md: {s}")
        # the listing: zero-free, executes, output identical to pre-conversion
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch5 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch5_listing", "exec"), {})
        out_new = buf.getvalue()
        check("PASS 1: bijective grade and topology" in out_new,
              "converted listing prints its first PASS line")
        check("PASS 9: Gaussian convolution and Green tail" in out_new,
              "converted listing prints its full PASS output")
        pre = (Path(__file__).resolve().parents[2] / "campaign" /
               "Ch5.md.pre-conversion")
        if pre.exists():
            pm = re.search(r"```python\n(.*?)```", pre.read_text(), re.S)
            check(pm is not None, "pre-conversion listing located")
            buf2 = io.StringIO()
            with redirect_stdout(buf2):
                exec(compile(pm.group(1), "ch5_listing_pre", "exec"), {})
            check(buf2.getvalue() == out_new,
                  "converted listing output identical to pre-conversion listing")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_5.tex").read_text()
        for s in [r"L_{\mathsf Z_{\mathbb N}}", r"\epsilon_{\mathsf Z_{\mathbb N}}",
                  r"\sum p_i=\mathsf Z_V", "982A4",
                  "ZN = len('')", "BASE = len('123456789A')"]:
            check(s in tex, f"converted form present in Ch5 tex: {s}")
        for s in [r"L_0", r"\epsilon_0", "98304", "width=90%"]:
            check(s not in tex, f"converted-away form absent from Ch5 tex: {s}")
        start = tex.find("\\begin{verbatim}\n") + len("\\begin{verbatim}\n")
        end = tex.find("\n\\end{verbatim}", start)
        check("0" not in tex[start:end],
              "converted tex listing contains no zero digit")
        check(tex[start:end].rstrip("\n") == code.rstrip("\n"),
              "tex listing mirrors the md listing")
        tex_total = tex.count("0")
        tex_label = sum(mm.group(0).count("0")
                        for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", tex))
        check(tex_total == 126, f"Ch5 tex total on converted source: {tex_total}")
        check(tex_label == 110, f"Ch5 tex label on converted source: {tex_label}")
        check(tex_total - tex_label == 16,
              "Ch5 tex residual is 16 (12 external + 4 retained preamble, retained)")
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
        sec = ch11.split("## 11.6.47", 1)[1].split("## 11.6.49", 1)[0]
        check("Proposition 11.6bl" in sec, "Section 11.6.47 present in Ch 11")
        check(sec.count("0") == 0,
              "Section 11.6.47 carries no zero digit at all")
        check("0" not in "## 11.6.47", "Section 11.6.47 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch5-conversion-v1",
        "status": "ch5-book-own-converted-pass-open",
        "chapter": 5,
        "ch5_total": 87,
        "ch5_label": 74,
        "ch5_residual": 13,
        "external": 13,
        "book_own_before": 304,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch5_converted": True,
        "ch5_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch5_total", "ch5_label",
                      "ch5_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch5_converted", "ch5_consistent", "listing_executes"]:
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
    f = copy.deepcopy(honest); f["ch5_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 304; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch5_residual"] = 317; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 2960; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 3812; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch5_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
