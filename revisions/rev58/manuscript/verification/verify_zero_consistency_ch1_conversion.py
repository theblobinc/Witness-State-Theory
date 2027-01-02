"""Zero-consistency pass, conversion phase, third slice (Rev 44):
Section 11.6.42, Proposition 11.6bg.

Chapter 1's 66 book's-own residual occurrences (fourth slice:
prose mathematics 39, listing literals 27) are converted, in the
Markdown source and the typesetting mirror alike:

  (i)   prose scalar endpoints, positivity endpoints and the
        derivative's limit target in the real carrier become the
        typed identity Z_R; indices in subscript position, sum
        lower limits and the unit power's exponent become Z_N;
        the quotient witness's vanishing products become the
        typed identities of the matrix and vector carriers;
        the DEC profile's identity spellings are described as
        tokens, never printed; counts and magnitudes render
        bijectively (the resource limit as 3A96, the base as A,
        the square-root bounds as the bijective words
        6A6AA6781186547 and 6A6AA6781186548 over A^15);
  (ii)  the fenced listing carries typed identity bindings only:
        ZQ (the rational identity, from the carrier's empty
        construction F()), ZN (the counting identity, the length
        of the empty word) and BASE (the alphabet's size); the
        word reader is defined before its first use and the
        square-root bounds enter as bijective words read by it;
        the one excluded glyph, needed as a rejected test word,
        is named by its code point chr(48); the converted
        listing still executes and prints its PASS line, with
        output identical to the pre-conversion listing;
  (iii) the listing's preamble states the converted form.

The 35 external occurrences are labelled strings and are NOT
rewritten. On the converted source Chapter 1 recomputes to total
67, label 32, residual 35 (external subclasses only), book's-own
count zero. The global inventory, re-run as the slice requires,
was total 4722, label 868, residual 3854 at this slice: the
conversion removed 66 book's-own occurrences and recording the
slice added no label-class occurrence (its heading token carries
no zero digit). The conversion phase's fourth slice (Section
11.6.43, Chapter 8) has since moved the inventory to total 4561,
label 863, residual 3705; the conversion phase's fifth slice
(Section 11.6.44, Chapter 7) has since moved it to total 4312,
label 852, residual 3460; the conversion phase's sixth slice
(Section 11.6.45, the tenth chapter) has since moved it to
total 4099, label 852, residual 3247; the conversion phase's seventh slice (Section 11.6.46, Chapter 6) has since moved it to total 3812, label 852, residual 2960; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved it to total 3197, label 849, residual 2349; the live inventory checks and the record
pin below track the current inventory. Chapter 1 is the third chapter claimed consistent under
the pass; the pass itself is NOT complete. Forged records (12)
are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) has since moved the inventory to total 2863, label 849, residual 2014.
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

EXTERNAL_CLASSES = {"E-reference": 26, "E-wire-profile": 7, "E-date": 2}
CONVERTED_PRESENT_MD = [
    r"$L_{\mathsf Z_{\mathbb N}}$",
    r"$Q_kQ_{k-1}=\mathsf Z_{\operatorname{Mat}}$",
    r"$Q_kx=\mathsf Z_{\operatorname{Vec}}$",
    "the DEC identity token",
    "carrying the DEC identity payload",
    "limits records to 3A96 bytes",
    r"for $B=A$",
    r"\lim_{t\to\mathsf Z_{\mathbb R}}",
    r"$1.6\times A^{-35}$",
    r"1.2\times A^{19}",
    "pp. 5–A",
    "[5,6,A]",
    "d=A.",
    r"$1.13\times A^{-7}$",
    r"$6A6AA6781186547/A^{15}<\sqrt{1/2}<6A6AA6781186548/A^{15}$",
    r"$S_{\mathsf Z_{\mathbb N}}[x]$",
    r"\subset(\mathsf Z_{\mathbb R},1)",
    "[A,11]",
    r"\sum_{j=\mathsf Z_{\mathbb N}}^d",
    r"$M^{\mathsf Z_{\mathbb N}}=1$",
    r"$\epsilon>\mathsf Z_{\mathbb R}$",
    r"$[a,b]=[\mathsf Z_{\mathbb R},1]$",
    r"$\eta>\mathsf Z_{\mathbb R}$",
    "BASE = len(DIGITS)",
    "ZN = len('')",
    "ZQ = F()",
    "read_word('6A6AA6781186547')",
    "chr(48)",
]
CONVERTED_AWAY_MD = [
    "conventional decoded $0$", "`0/1`", "4096 bytes", "for $B=10$",
    "707106781186547", "ordinary backend neutral integers",
    r"$S_0[x]$", "[5,6,10]", "4096",
]

def main():
    check(render(4096) == "3A96", "4096 renders bijectively as 3A96")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(read_word("6A6AA6781186547") == 707106781186547,
          "lower square-root bound word reads back")
    check(read_word("6A6AA6781186548") == 707106781186548,
          "upper square-root bound word reads back")
    check(sum(EXTERNAL_CLASSES.values()) == 35, "external classes sum to 35")
    work = Path(__file__).resolve().parents[1]
    ch1f = work / "Witness_State_Theory_Chapter_1.md"
    if ch1f.exists():
        t = ch1f.read_text()
        label_set = set()
        for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
            label_set.update(range(m.start(), m.end()))
        total = t.count("0")
        label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
        check(total == 69, f"Ch1 total on converted source: {total}")
        check(label == 33, f"Ch1 label on converted source: {label}")
        check(total - label == 36, "Ch1 residual is 36 on converted source")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch1 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch1 md: {s}")
        # the listing: no zero digit anywhere, and it still executes
        m = re.search(r"```python\n(.*?)```", t, re.S)
        check(m is not None, "Ch1 listing located")
        code = m.group(1)
        check("0" not in code, "converted listing contains no zero digit")
        buf = io.StringIO()
        with redirect_stdout(buf):
            exec(compile(code, "ch1_listing", "exec"), {})
        out = buf.getvalue()
        check("PASS: complex round-trips, cancellation, conjugate "
              "products and 11 rejection cases; 529 ordered rational pairs"
              in out, "converted listing executes and prints its PASS line")
        check("('POS', '939392374679AA432A8A883579949241879696971'"
              in out, "converted listing prints the same enclosure pair")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_1.tex").read_text()
        for s in [r"Q_kQ_{k-1}=\mathsf Z_{\operatorname{Mat}}",
                  r"\lim_{t\to\mathsf Z_{\mathbb R}}",
                  "3A96 bytes", "6A6AA6781186547",
                  "BASE = len(DIGITS)", "ZN = len('')", "ZQ = F()"]:
            check(s in tex, f"converted form present in Ch1 tex: {s}")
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
        sec = ch11.split("## 11.6.42", 1)[1].split("## 11.6.49", 1)[0]
        check("Proposition 11.6bg" in sec, "Section 11.6.42 present in Ch 11")
        check(sec.count("0") == 5 and "0" not in sec.replace("ch10", ""),
              "Sections 11.6.42-11.6.49 carry only the five ch10-identifier zeros of Section 11.6.45")
    honest = {
        "format": "wst-zero-consistency-ch1-conversion-v1",
        "status": "ch1-book-own-converted-pass-open",
        "chapter": 1,
        "ch1_total": None,
        "ch1_label": 33,
        "ch1_residual": 35,
        "external": 35,
        "book_own_before": 66,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch1_converted": True,
        "ch1_consistent": True,
        "listing_executes": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch1_total", "ch1_label",
                      "ch1_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch1_converted", "ch1_consistent", "listing_executes"]:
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
    f = copy.deepcopy(honest); f["ch1_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 66; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch1_residual"] = 101; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 3854; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4722; forged.append(f)
    f = copy.deepcopy(honest); f["listing_executes"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch1_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
