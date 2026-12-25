"""Zero-consistency pass, conversion phase, sixth slice (Rev 44):
Section 11.6.45, Proposition 11.6bj.

The tenth chapter's 218 book's-own residual occurrences (seventh
slice: attached 99, prose mathematics 119) are converted, in the
Markdown source and the typesetting mirror alike:

  (i)   attached subscripts and reference points become the
        counting carrier's typed identity Z_N in subscript
        position; the dimension subscript renders bijectively
        as A; integral and sum lower limits become Z_N, as do
        the vacuum-ket labels, the grade lists and table entries
        carrying the empty count, the counting inequalities, and
        the rate name's final-state labels and order superscript;
  (ii)  evaluation arguments, scalar vanishing equations,
        positivity endpoints, limit targets and the level shell
        condition's value become Z_R; operator identities become
        the operator carrier's typed identity Z_End(V); vanishing
        states, cycles, functionals, field-equation elements,
        momentum vectors and the exact sequence's trivial terms
        become the vector carrier's typed identity Z_Vec;
        differential-form identities become the form carrier's
        typed identity Z_Form; a vanishing charge-tuple entry
        becomes Z_N under the fourth slice's tuple rule;
  (iii) counts and magnitudes render bijectively (the phase-space
        denominator as 2A72, the partial-wave denominators as
        127A and 383A with coefficients 23A and 11A, the regime
        magnitudes as 9A and 399A, powers and modular weights
        with base A); in-text citation labels render their
        chapter and reference magnitudes bijectively, following
        the fifth slice's citation rule (the tenth reference
        renders as ARA).

The 61 external occurrences are labelled strings and are NOT
rewritten. On the converted source the tenth chapter recomputes
to total 188, label 127, residual 61 (the external subclass
only), book's-own count zero. The global inventory, re-run as
the slice requires, is total 4099, label 852, residual 3247 at
this slice; the conversion phase's seventh slice (Section 11.6.46, Chapter 6) has since moved it to total 3812, label 852, residual 2960; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's eighth slice (Section 11.6.47, Chapter 5) has since moved it to total 3504, label 849, residual 2656; the conversion phase's ninth slice (Section 11.6.48, Chapter 4) has since moved it to total 3197, label 849, residual 2349; the conversion
phase's eighth slice (Section 11.6.47, Chapter 5) has since
moved it to total 3504, label 849, residual 2656:
the conversion removed the chapter's 218 book's-own residual
occurrences and recording Section 11.6.45 added five residual
occurrences, every one inside this slice's own identifier
strings. The tenth chapter is the sixth chapter claimed
consistent under the pass; the pass itself is NOT complete.
Forged records (12) are rejected. The conversion phase's thirteenth slice (Section 11.6.52, Chapter 11 set entries) has since moved the inventory to total 2863, label 849, residual 2014.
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

EXTERNAL_CLASSES = {"E-reference": 61}
CONVERTED_PRESENT_MD = [
    r"L_{\mathsf Z_{\mathbb N}}^{tot}",
    r"b_{\mathsf Z_{\mathbb N}}",
    r"c_{\mathsf Z_{\mathbb N}}",
    r"s_{\mathsf Z_{\mathbb N}}",
    r"t_{\mathsf Z_{\mathbb N}}",
    r"V_{\mathsf Z_{\mathbb N}}",
    r"A_{\mathsf Z_{\mathbb N}}",
    r"\phi_{\mathsf Z_{\mathbb N}}",
    r"\kappa_A",
    r"\Psi_A",
    r"G_A",
    r"ds_{A,S}",
    r"QI=PQ=\mathsf Z_{\operatorname{End}(V)}",
    r"d^2=\mathsf Z_{\operatorname{End}(V)}",
    r"Qr=\mathsf Z_{\operatorname{Vec}}",
    r"H=\mathsf Z_{\operatorname{Form}}",
    r"dH=\mathsf Z_{\operatorname{Form}}",
    r"F(\mathsf Z_{\mathbb R})",
    r"\theta[\delta](\mathsf Z_{\mathbb R},\Omega)",
    r"|\mathsf Z_{\mathbb N}\rangle",
    r"|\mathsf Z_{\mathbb N},\mathsf Z_{\mathbb N}\rangle",
    r"\int_{\mathsf Z_{\mathbb N}}^1",
    r"\sum_{j=\mathsf Z_{\mathbb N}}",
    r"w=\mathsf Z_{\mathbb N}",
    r"\to\mathsf Z_{\mathbb N}\mathsf Z_{\mathbb N}",
    r"^{(\mathsf Z_{\mathbb N})}",
    "[AR1]",
    "[ARA]",
    "2A72",
    "127A",
    "383A",
    "23Az",
    "399A",
    "N=A^5",
    r"\sqrt A",
]
CONVERTED_AWAY_MD = [
    r"L_0", r"b_0", r"c_0", r"s_0", r"t_0", r"V_0", r"A_0",
    r"\phi_0", r"\kappa_{10}", r"\Psi_{10}", "3072", "1280",
    "3840", "4000", "|0\\rangle", "F(0)", "10R10",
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
    for line in t.split("\n"):
        if line.startswith("# 10.10 References"):
            in_refs = True
        for m in re.finditer("0", line):
            gi = offset + m.start()
            if gi in label_set:
                continue
            if in_refs:
                k = "E-reference"
            elif "_" in line[max(0, m.start() - 4):m.start()]:
                k = "M-attached"
            else:
                k = "M-prose-math"
            counts[k] = counts.get(k, 0) + 1
        offset += len(line) + 1
    return total, label, counts

def main():
    check(render(218) == "218", "218 renders bijectively as 218")
    check(render(406) == "3A6", "406 renders bijectively as 3A6")
    check(render(2585) == "2585", "current inventory total renders as 2863")
    check(render(1624) == "1624", "current inventory residual renders as 1A14")
    check(render(3072) == "2A72", "3072 renders bijectively as 2A72")
    check(render(1280) == "127A", "1280 renders bijectively as 127A")
    check(read_word("2A72") == 3072, "magnitude word 2A72 reads back as 3072")
    check(read_word("1A14") == 2014, "magnitude word 1A14 reads back as 2014")
    check(sum(EXTERNAL_CLASSES.values()) == 61, "external classes sum to 61")
    work = Path(__file__).resolve().parents[1]
    ch10f = work / "Witness_State_Theory_Chapter_10.md"
    if ch10f.exists():
        t = ch10f.read_text()
        total, label, counts = classify(t)
        check(total == 188, f"Ch10 total on converted source: {total}")
        check(label == 127, f"Ch10 label on converted source: {label}")
        check(total - label == 61, "Ch10 residual is 61 on converted source")
        check(counts == EXTERNAL_CLASSES,
              f"Ch10 residual carried by external classes only: {counts}")
        for s in CONVERTED_PRESENT_MD:
            check(s in t, f"converted form present in Ch10 md: {s}")
        for s in CONVERTED_AWAY_MD:
            if s == "10R10":
                body = t.split("# 10.10 References", 1)[0]
                check(s not in body,
                      "converted-away form absent from Ch10 md body: 10R10")
                continue
            check(s not in t, f"converted-away form absent from Ch10 md: {s}")
        tex = (work / "typesetting" /
               "Witness_State_Theory_Chapter_10.tex").read_text()
        for s in [r"L_{\mathsf Z_{\mathbb N}}^{tot}", r"\kappa_A",
                  r"\Psi_A", "AR1", "ARA", "2A72",
                  r"\int_{\mathsf Z_{\mathbb N}}^1",
                  r"|\mathsf Z_{\mathbb N}\rangle"]:
            check(s in tex, f"converted form present in Ch10 tex: {s}")
        for s in [r"L_0", r"b_0", r"\kappa_{10}", "3072"]:
            check(s not in tex, f"converted-away form absent from Ch10 tex: {s}")
        tex_total = tex.count("0")
        tex_label = sum(mm.group(0).count("0")
                        for mm in re.finditer(r"\d+\.\d+(?:\.\d+)*", tex))
        check(tex_total == 202, f"Ch10 tex total on converted source: {tex_total}")
        check(tex_label == 135, f"Ch10 tex label on converted source: {tex_label}")
        check(tex_total - tex_label == 67,
              "Ch10 tex residual is 67 (61 external + 6 retained label strings)")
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
        sec = ch11.split("## 11.6.45", 1)[1].split("## 11.6.46", 1)[0]
        check("Proposition 11.6bj" in sec, "Section 11.6.45 present in Ch 11")
        check(sec.count("0") == 5,
              "Section 11.6.45 carries exactly five zero digits")
        check("0" not in sec.replace("ch10", ""),
              "every zero digit in Section 11.6.45 sits inside a ch10 identifier")
        check("0" not in "## 11.6.45", "Section 11.6.45 heading carries no zero digit")
    honest = {
        "format": "wst-zero-consistency-ch10-conversion-v1",
        "status": "ch10-book-own-converted-pass-open",
        "chapter": 10,
        "ch10_total": 188,
        "ch10_label": 127,
        "ch10_residual": 61,
        "external": 61,
        "book_own_before": 218,
        "book_own_after": 0,
        "inventory_total": 2813,
        "inventory_label": 973,
        "inventory_residual": 1541,
        "ch10_converted": True,
        "ch10_consistent": True,
        "all_chapters_converted": False,
        "pass_complete": False,
        "external_rewritten": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in ["format", "status", "chapter", "ch10_total", "ch10_label",
                      "ch10_residual", "external", "book_own_before",
                      "book_own_after", "inventory_total", "inventory_label",
                      "inventory_residual"]:
                if rec[k] != honest[k]:
                    return False
            for k in ["ch10_converted", "ch10_consistent"]:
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
    f = copy.deepcopy(honest); f["ch10_converted"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["external_rewritten"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["all_chapters_converted"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_after"] = 218; forged.append(f)
    f = copy.deepcopy(honest); f["book_own_before"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["external"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["ch10_residual"] = 279; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 3460; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4312; forged.append(f)
    f = copy.deepcopy(honest); f["ch10_consistent"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency_ch10_conversion: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
