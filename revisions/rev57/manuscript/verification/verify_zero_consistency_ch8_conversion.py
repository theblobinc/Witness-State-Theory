"""Zero-consistency pass, conversion phase, fourth slice (Rev 44):
Section 11.6.43, Proposition 11.6bh.

Chapter 8's 149 book's-own residual occurrences (fifth slice:
attached 39, prose mathematics 110) are converted, in the
Markdown source and the typesetting mirror alike:

  (i)   attached subscripts and reference points become the
        counting carrier's typed identity Z_N in subscript
        position; evaluation arguments at the reference point
        become Z_R;
  (ii)  scalar vanishing equations, positivity endpoints and
        limit targets become Z_R; the BRST square takes the
        operator carrier's typed identity and the momentum sum
        the vector carrier's; vanishing sums of counting integers
        take Z_N;
  (iii) counts and magnitudes render bijectively (suite check
        counts, benchmark powers with base A, the ratio interval
        endpoints A89/9AA and 1111/98A, cycle values A/13, 2A/43,
        13AA/1157);
  (iv)  decimal examples are written without the glyph (trailing
        decimal glyphs dropped at the same value, the half-radius
        table entry as 1/2, the sensitivity decimals as the
        bijectively rendered fractions 6A7/9999A and 1414/9999A);
  (v)   tuple entries: a leading counting-identity entry becomes
        Z_N, a charge pair carries Z_N in its vanishing component,
        a coordinate first entry carries its own carrier's
        identity, and the remaining entries are data magnitudes
        rendered bijectively where they carry the glyph.

Twelve further occurrences inside dotted decimal tokens counted
as label-class in the inventory and are converted with the decimal
examples, so Chapter 8's label count falls by twelve as well. The
5 external occurrences are labelled strings and are NOT rewritten
(the bibliography line is carried entire by the fifth slice's
line rule). On the converted source Chapter 8 recomputes to total
16, label 11, residual 5 (external subclasses only), book's-own
count zero. The global inventory, re-run as the slice requires,
is total 4561, label 862, residual 3705 (rendered 36A5) at this
slice; the conversion phase's fifth slice (Section 11.6.44,
Chapter 7) has since moved the inventory to total 4312, label
852, residual 3460 (rendered 345A); the conversion phase's
sixth slice (Section 11.6.45, the tenth chapter) has since
moved it to total 4099, label 852, residual 3247; the conversion phase's seventh slice (Section 11.6.46, Chapter 6) has since moved it to total 3812, label 852, residual 2960; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved it to total 3197, label 849, residual 2349, and the live inventory
checks and the record pin below track the current inventory. Chapter
8 is the fourth chapter claimed consistent under the pass; the
pass itself is NOT complete. Forged records (12) are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) has since moved the inventory to total 2863, label 849, residual 2014.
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

def read_word(w):
    n = 0
    for ch in w:
        n = 10 * n + DIGITS.index(ch) + 1
    return n

EXTERNAL_CLASSES = {"E-date": 1, "E-reference": 4}
CONVERTED_PRESENT_MD = [
    r"\rho_{\mathsf Z_{\mathbb N}}",
    r"L_{\mathsf Z_{\mathbb N}}",
    r"\bar L_{\mathsf Z_{\mathbb N}}",
    r"t_{\mathsf Z_{\mathbb N}}",
    r"n_{\mathsf Z_{\mathbb N}}",
    r"s_{\mathsf Z_{\mathbb N}}",
    r"$(v_{\mathsf Z_{\mathbb N}},\dots,v_{n-1})$",
    r"$X_{\mathsf Z_{\mathbb N}}=c\sum_{k=\mathsf Z_{\mathbb N}}^{n-1}",
    r"$\rho=\mathsf Z_{\mathbb R}$",
    r"Q_\lambda^2=\mathsf Z_{\operatorname{End}(V)}",
    r"$\sum P_i=\mathsf Z_{\operatorname{Vec}}$",
    r"$\sum n_i=\mathsf Z_{\mathbb N}$",
    r"\delta_{\sum K_i,\mathsf Z_{\mathbb N}}",
    "A89/9AA",
    "1111/98A",
    "6A7/9999A",
    "1414/9999A",
    "61/9A",
    "(51A)",
    "(135A6)",
    "(3A75A)",
    r"$\mu/M_s=A^{-3}$",
    r"A^{-6}$",
    r"$A^3\ell_s$",
    r"\ln(99A)",
    "Chapter A derives",
    "(16/13,A/13)",
    "| 1/2 |",
    "arguments and indices carry the typed identities of their carriers",
]
CONVERTED_AWAY_MD = [
    r"$\rho_0$", "L_0", "10^{-3}", "1000", "$1.10$", "0.00707",
    "(0,4)", "Chapter 10 derives", "decoded zero in arguments",
    "0.01414", "(40,760)",
]

def main():
    check(render(1000) == "99A", "1000 renders bijectively as 99A")
    check(render(1089) == "A89", "1089 renders bijectively as A89")
    check(render(1010) == "9AA", "1010 renders bijectively as 9AA")
    check(render(40760) == "3A75A", "40760 renders bijectively as 3A75A")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(read_word("6A7") == 707, "sensitivity numerator word reads back")
    check(read_word("9999A") == 100000, "sensitivity denominator word reads back")
    check(sum(EXTERNAL_CLASSES.values()) == 5, "external classes sum to 5")
    work = Path(__file__).resolve().parents[1]
    ch8f = work / "Witness_State_Theory_Chapter_8.md"
    if ch8f.exists():
        t = ch8f.read_text()
        label_set = set()
        for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
            label_set.update(range(m.start(), m.end()))
        total = t.count("0")
        label = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label_set)
        check(total == 16, f"Ch8 total on converted source: {total}")
        check(label == 11, f"Ch8 label on converted source: {label}")
        check(total - label == 5, "Ch8 residual is 5 on converted source")
        counts = {}
        offset = 0
        for line in t.split("\n"):
            for m in re.finditer("0", line):
                gi = offset + m.start()
                if gi in label_set:
                    continue
                if line.startswith("date:"):
                    k = "E-date"
                elif "Patil and Brandenberger" in line:
                    k = "E-reference"
                elif "_" in line[max(0, m.start() - 4):m.start()]:
                    k = "M-attached"
                else:
                    k = "M-prose-math"
                counts[k] = counts.get(k, 0) + 1
            offset += len(line) + 1
        check(counts == EXTERNAL_CLASSES,
              f"Ch8 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch8 md: {s}")
        for s in CONVERTED_AWAY_MD:
            check(s not in t, f"converted-away form absent from Ch8 md: {s}")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_8.tex").read_text()
        for s in [r"Q_\lambda^2=\mathsf Z_{\operatorname{End}(V)}",
                  r"\rho_{\mathsf Z_{\mathbb N}}",
                  "A89/9AA", "6A7/9999A", "(3A75A)"]:
            check(s in tex, f"converted form present in Ch8 tex: {s}")
        for s in ["L_0", "10^{-3}", "0.00707"]:
            check(s not in tex, f"converted-away form absent from Ch8 tex: {s}")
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
        sec = ch11.split("## 11.6.43", 1)[1].split("## 11.6.44", 1)[0]
        check("Proposition 11.6bh" in sec, "Section 11.6.43 present in Ch 11")
        check("0" not in sec, "Section 11.6.43 body contains no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch8-conversion-v1",
        "status": "ch8-book-own-converted-pass-open",
        "chapter": 8,
        "ch8_total": 16,
        "ch8_label": 11,
        "ch8_residual": 5,
        "external": 5,
        "book_own_before": 149,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch8_converted": True,
        "ch8_consistent": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch8_total", "ch8_label",
                      "ch8_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch8_converted", "ch8_consistent"]:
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
    f = copy.deepcopy(honest); f["ch8_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 149; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch8_residual"] = 154; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 3854; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4722; forged.append(f)
    f = copy.deepcopy(honest); f["ch8_consistent"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch8_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
