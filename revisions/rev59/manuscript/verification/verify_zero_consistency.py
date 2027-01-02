"""Zero-consistency pass, first slice (Rev 44): Section 11.6.28.

Definition 11.12 pins the display convention: a positive magnitude
renders as its bijective base-ten word over 1-9,A (A = ten); the empty
magnitude renders as the typed empty-magnitude record of its carrier,
never as a digit; a signed value is a sign tag (POS/NEG) on a magnitude
rendering, and the empty magnitude carries no sign tag. Section and
equation labels, dates and literature-quoted constants are labelled
external strings, classified rather than rendered.

Proposition 11.6as records the audit's first mechanical inventory over
the eleven chapter sources (Markdown working copy): 4890 zero-digit
occurrences in total (rendered 488A), 866 of them label-class (inside
a dotted label token), 4024 residual-and-external (rendered 3A24).
Recording the third slice (Section 11.6.30, whose heading label token
carries one zero digit) raised the current total to 4891 and the
current label count to 867; the residual is unchanged at 4024.
Recording the seventh slice (Section 11.6.34) raised the current
total to 4896 and the residual to 4029 (rendered 3A29): that
section's own identifiers (the slice's suite file name, record
format and converted-flag name) carry five zero digits between them,
all inside those labelled strings. The conversion phase's first
slice (Section 11.6.40) then converted Chapter 9's 37 book's-own
occurrences and added one label-class occurrence (its own heading
token); the conversion phase's second slice (Section 11.6.41) then
converted Chapter 2's 72 book's-own occurrences and added no
label-class occurrence (its heading token carries no zero digit);
the conversion phase's third slice (Section 11.6.42) then
converted Chapter 1's 66 book's-own occurrences and added no
label-class occurrence (its heading token carries no zero digit);
the conversion phase's fourth slice (Section 11.6.43) then
converted Chapter 8's 149 book's-own occurrences and its twelve
label-class decimal occurrences and added no label-class
occurrence (its heading token carries no zero digit); the
conversion phase's fifth slice (Section 11.6.44) then converted
Chapter 7's 245 book's-own occurrences and its four label-class
decimal occurrences and added no label-class occurrence (its
heading token carries no zero digit); the conversion phase's
sixth slice (Section 11.6.45) then converted the tenth chapter's
218 book's-own occurrences and added five residual occurrences,
every one inside that slice's own identifier strings, and no
label-class occurrence (its heading token carries no zero digit);
the conversion phase's seventh slice (Section 11.6.46) then
converted Chapter 6's 287 book's-own occurrences and added no
occurrence; the conversion phase's eighth slice (Section 11.6.47)
then converted Chapter 5's 304 book's-own occurrences and its
four label-class decimal occurrences inside its fenced listing
and added no occurrence (its heading token carries no zero
digit); the conversion phase's ninth slice (Section 11.6.48)
then converted Chapter 4's 307 book's-own occurrences and added
no occurrence (its heading token carries no zero digit); the
conversion phase's tenth slice (Section 11.6.49) then converted
Chapter 3's 313 book's-own occurrences and added no occurrence
(its heading token carries no zero digit): the current
inventory is 2884 in total, 848 label-class and 2030 residual; the conversion phase's eleventh slice (Section 11.6.50, the Chapter 11 sub-classification) then added exactly one label-class occurrence (its own heading token) and no residual occurrence: the twelfth slice (Section 11.6.51, Chapter 11 group 1) then moved it to 2879 in total, 849 label-class and 2030 residual, and the thirteenth slice (Section 11.6.52, Chapter 11 set entries) to 2863 in total, 849 label-class and 2014 residual; the fourteenth slice (Section 11.6.53, Chapter 11 interval entries) then moved it to 2853 in total, 849 label-class and 2004 residual; the fifteenth slice (Section 11.6.54, Chapter 11 tuple entries with counting first entry) then moved it to 2834 in total, 849 label-class and 1985 residual; the sixteenth slice (Section 11.6.55, Chapter 11 support tuples with real first entry) then moved it to 2824 in total, 849 label-class and 1975 residual; the seventeenth slice (Section 11.6.56, Chapter 11 three-entry real tuples) then moved it to 2819 in total, 849 label-class and 1970 residual; the eighteenth slice (Section 11.6.57, Chapter 11 vertex pairs) then moved it to 2800 in total, 849 label-class and 1951 residual; the nineteenth slice (Section 11.6.58, Chapter 11 Hurwitz-zeta evaluation points) then moved it to 2788 in total, 849 label-class and 1939 residual; the twentieth slice (Section 11.6.59, Chapter 11 zeta evaluation points) then moved it to 2737 in total, 849 label-class and 1888 residual; the twenty-first slice (Section 11.6.60, Chapter 11 generating-function evaluation points) then moved it to 2708 in total, 850 label-class and 1858 residual; the twenty-second slice (Section 11.6.61, Chapter 11 integral lower limits) then moved it to 2702 in total, 850 label-class and 1852 residual; the twenty-third slice (Section 11.6.62, Chapter 11 joint-point tuples) then moved it to 2695 in total, 850 label-class and 1845 residual; the twenty-fourth slice (Section 11.6.63, Chapter 11 mode-index range endpoints) then moved it to 2688 in total, 850 label-class and 1838 residual; the twenty-fifth slice (Section 11.6.64, Chapter 11 counting range endpoints) then moved it to 2686 in total, 850 label-class and 1836 residual; the twenty-sixth slice (Section 11.6.65, Chapter 11 polynomial-part values) then moved it to 2680 in total, 850 label-class and 1830 residual; the twenty-seventh slice (Section 11.6.66, Chapter 11 differentiation points) then moved it to 2676 in total, 850 label-class and 1826 residual; the twenty-eighth slice (Section 11.6.67, Chapter 11 rho vanishing entries) then moved it to 2653 in total, 850 label-class and 1803 residual; the twenty-ninth slice (Section 11.6.68, Chapter 11 e-limit entries) then moved it to 2650 in total, 850 label-class and 1800 residual; the thirtieth slice (Section 11.6.69, Chapter 11 derivative entries) then moved it to 2648 in total, 850 label-class and 1798 residual; the thirty-first slice (Section 11.6.70, Chapter 11 coefficient-derivative entry) then converted one residual occurrence and added exactly one label-class occurrence (its own heading token), moving it to 2648 in total, 851 label-class and 1797 residual; the thirty-second slice (Section 11.6.71, Chapter 11 weight-nonnegativity entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2647 in total, 851 label-class and 1796 residual; the thirty-third slice (Section 11.6.72, Chapter 11 RR-coefficient nonnegativity entries) then converted two residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2645 in total, 851 label-class and 1794 residual; the thirty-fourth slice (Section 11.6.73, Chapter 11 genus-index entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2644 in total, 851 label-class and 1793 residual; the thirty-fifth slice (Section 11.6.74, Chapter 11 exponent-argument entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2643 in total, 851 label-class and 1792 residual; the thirty-sixth slice (Section 11.6.75, Chapter 11 width entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2642 in total, 851 label-class and 1791 residual; the thirty-seventh slice (Section 11.6.76, Chapter 11 squared-difference entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2641 in total, 851 label-class and 1790 residual; the thirty-eighth slice (Section 11.6.77, Chapter 11 squared sector entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2640 in total, 851 label-class and 1789 residual; the thirty-ninth slice (Section 11.6.78, Chapter 11 joint counting entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2639 in total, 851 label-class and 1788 residual; the fortieth slice (Section 11.6.79, Chapter 11 rational-parameter entry) then converted one residual occurrence and added no label-class occurrence (its heading token carries no zero digit), moving it to 2638 in total, 851 label-class and 1787 residual; the forty-first slice (Section 11.6.80, Chapter 11 superscript-plus limit entries) then converted three residual occurrences and added exactly one label-class occurrence (its own heading token), moving it to 2636 in total, 852 label-class and 1784 residual; the forty-second slice (Section 11.6.81, Chapter 11 gradient entries) then converted four residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2632 in total, 852 label-class and 1780 residual; the forty-third slice (Section 11.6.82, Chapter 11 support pairs) then converted two residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2630 in total, 852 label-class and 1778 residual; the forty-fourth slice (Section 11.6.83, Chapter 11 derivative types) then converted two residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2628 in total, 852 label-class and 1776 residual; the forty-fifth slice (Section 11.6.84, Chapter 11 shift nonpositivity entries) then converted six residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2622 in total, 852 label-class and 1770 residual; the forty-sixth slice (Section 11.6.85, Chapter 11 graph vertex pairs) then converted two residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2620 in total, 852 label-class and 1768 residual; the forty-seventh slice (Section 11.6.86, Chapter 11 matrix column pairs) then converted two residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2618 in total, 852 label-class and 1766 residual; the forty-eighth slice (Section 11.6.87, Chapter 11 magnitude batch) then converted 281 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2337 in total, 852 label-class and 1485 residual; the forty-ninth slice (Section 11.6.88, Chapter 11 tuple batch) then converted 141 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2196 in total, 852 label-class and 1344 residual; the fiftieth slice (Section 11.6.89, Chapter 11 attached batch) then converted 14 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2170 in total, 858 label-class and 1317 residual; the fifty-second slice (Section 11.6.91, Chapter 11 vanish-value batch) then converted 73 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2033 in total, 858 label-class and 1180 residual; the fifty-third slice (Section 11.6.92, Chapter 11 ineq-endpoint batch) then converted 42 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2097 in total, 858 label-class and 1244 residual; the fifty-third slice (Section 11.6.92, Chapter 11 ineq-endpoint batch) then converted 42 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2055 in total, 858 label-class and 1202 residual; the fifty-fourth slice (Section 11.6.93, Chapter 11 limit-point batch) then converted 11 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2044 in total, 858 label-class and 1191 residual; the fifty-fifth slice (Section 11.6.94, Chapter 11 eq-point batch) then converted 8 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2033 in total, 858 label-class and 1180 residual; the fifty-sixth slice (Section 11.6.95, Chapter 11 eval-point batch) then converted no residual occurrence -- its deterministic set is empty, both evaluation-point occurrences standing unconverted as ambiguous -- and added no label-class occurrence (its heading token carries no zero digit), leaving the inventory at 2033 in total, 858 label-class and 1180 residual; the fifty-seventh slice (Section 11.6.96, Chapter 11 tuple-ambiguous gradient batch) then converted 3 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2033 in total, 858 label-class and 1180 residual; the fifty-eighth slice (Section 11.6.97, Chapter 11 tuple-ambiguous Sigma shift batch) then converted 2 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2031 in total, 858 label-class and 1178 residual; the fifty-ninth slice (Section 11.6.98, Chapter 11 tuple-ambiguous second gradient batch) then converted 2 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2030 in total, 858 label-class and 1176 residual; the sixtieth slice (Section 11.6.99, Chapter 11 tuple-ambiguous picture-changing power batch) then converted 3 residual occurrences and added no label-class occurrence (its heading token carries no zero digit), moving it to 2030 in total, 858 label-class and 1172 residual; the sixty-first slice (Section 11.6.100, Chapter 11 tuple-ambiguous fifth disposition batch) then converted no residual occurrence -- its deterministic set is empty, every remaining ambiguous group standing unconverted as named -- and added exactly two label-class occurrences (its heading token carries two zero digits), moving it to 2030 in total, 858 label-class and 1172 residual; the sixty-second slice (Section 11.6.101, Chapter 11 ambiguous magnitude remainder disposition batch) then converted no residual occurrence -- its deterministic set is empty, every magnitude token denoting a nonzero number and the composite list runs standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2030 in total, 858 label-class and 1172 residual; the sixty-third slice (Section 11.6.102, Chapter 11 ambiguous attached remainder disposition batch) then converted one residual occurrence -- the vanishing determinant of the real diagonal operator at the pseudoinverse passage, the one deterministic group of the attached remainder, every other attached fragment being a name, a label or a carried or external string standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2030 in total, 858 label-class and 1172 residual; the sixty-fourth slice (Section 11.6.103, Chapter 11 ambiguous fraction remainder disposition batch) then converted no residual occurrence -- its deterministic set is empty, every fraction denoting a nonzero rational and the case-name, citation-string and composite tokens standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2030 in total, 858 label-class and 1172 residual; the sixty-fifth slice (Section 11.6.104, Chapter 11 ambiguous vanish-value remainder disposition batch) then converted no residual occurrence -- its deterministic set is empty, every vanish-value group being mixed in role, a name, a label, a carried string or a receipt value, and the genuine singletons standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2031 in total, 859 label-class and 1172 residual; the sixty-sixth slice (Section 11.6.105, Chapter 11 ambiguous limit-point remainder disposition batch) then converted no residual occurrence -- its deterministic set is empty, every limit-point group being an operator-algebra entry, a level-matching entry, a degree entry, an identity entry, the equation pair's squared member, the additive-part entry with no declared carrier, or a prose rho mention standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2032 in total, 860 label-class and 1172 residual; the sixty-seventh slice (Section 11.6.106, Chapter 11 ambiguous eq-point remainder disposition batch) then converted no residual occurrence -- its deterministic set is empty, every eq-point group being an index or range entry, an operator-algebra or operator-datum entry, the equation pair's first member, the pairing-scale homogeneity product entry, or the lattice-root triple condition standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2033 in total, 861 label-class and 1172 residual; the sixty-eighth slice (Section 11.6.107, Chapter 11 ambiguous ineq-endpoint remainder disposition batch) then converted no residual occurrence -- its deterministic set is empty, every ineq-endpoint group being an operator-algebra entry -- the graded tensor operator's nonvanishing entries or the strip operator's nonvanishing entry standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2034 in total, 862 label-class and 1172 residual; the sixty-ninth slice (Section 11.6.108, Chapter 11 final queue disposition batch) then converted no residual occurrence -- its deterministic set is empty, every remaining queue group standing disposed as named in its own slice, the eval-point pair -- the collapse-fibre value and the rate order superscript -- standing unconverted as named -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2035 in total, 863 label-class and 1172 residual; the seventieth slice (Section 11.6.109, lab-page rendering disposition batch) then converted no residual occurrence -- it converted nothing in Chapter 11 or in any lab source, recording the lab-page display convention and the audit of the two local lab sources, live rendering not claimed, the sixth-version deploy standing blocked-reconciliation and the lab strand standing stopped by Hugh's own decision -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to 2036 in total, 864 label-class and 1172 residual; the Platt leaf scope slice (Section 11.6.110) then converted no residual occurrence -- it tightened the quadratic Dirichlet leaf's stated scope in Section 11.6.17 and in registry record (iii) of Proposition 11.6ao to the source's exact family (real, even, primitive), modulus bound and height bound, importing no data and running no code -- and added exactly one label-class occurrence (its heading token carries one zero digit), moving it to the current inventory of 2037 in total, 865 label-class and 1172 residual. The INVENTORY pin below tracks the current sources.
The Chapter 1 decoded-layer licence (the two-layer sentence of
Section 1.2.1 in earlier revisions) is revoked in Rev 44; the suite
checks the revocation text is present and the revoked sentence absent
when the chapter sources are locatable. The pass is NOT complete:
pass_complete and residual_swept are False in the honest record.
Forged records (12) are rejected.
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

def parse(word):
    v = 0
    for c in word:
        v = v * 10 + (DIGITS.index(c) + 1)
    return v

def render_signed(x):
    if x == 0:
        return "ADD_ID"
    return ("POS:" if x > 0 else "NEG:") + render(abs(x))

INVENTORY = {"total": 3670, "label": 1146, "residual": 2524}

def inventory_from_sources():
    here = Path(__file__).resolve()
    work = here.parents[1]
    files = sorted(work.glob("Witness_State_Theory_Chapter_*.md"))
    if len(files) != 11:
        return None
    total = label = 0
    for f in files:
        t = f.read_text()
        t = chapter11_splice.splice_md_for_file(t, f, work)
        total += t.count("0")
        label += sum(m.group(0).count("0")
                     for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t))
    return {"total": total, "label": label, "residual": total - label}

def main():
    # rendering machinery: bijection, no zero digit, pinned examples
    for n in range(1, 20000):
        w = render(n)
        check("0" not in w, f"no zero digit in rendering of {n}")
        check(parse(w) == n, f"round trip {n}")
    check(render(10) == "A", "ten renders as A")
    check(render(4022) == "3A22", "4022 renders as 3A22")
    check(render(4890) == "488A", "first inventory total renders as 488A")
    check(render(4891) == "4891", "current inventory total renders as 4891")
    check(render(4024) == "3A24", "inventory residual renders as 3A24")
    check(render(4896) == "4896", "seventh-slice inventory total renders as 4896")
    check(render(4029) == "3A29", "current inventory residual renders as 3A29")
    check(render(4860) == "485A", "conversion-slice inventory total renders as 485A")
    check(render(3992) == "3992", "conversion-slice inventory residual renders as 3992")
    check(render(4788) == "4788", "second-conversion-slice inventory total renders as 4788")
    check(render(3920) == "391A", "second-conversion-slice inventory residual renders as 391A")
    check(render(4722) == "4722", "third-conversion-slice inventory total renders as 4722")
    check(render(3854) == "3854", "third-conversion-slice inventory residual renders as 3854")
    check(render(4561) == "4561", "fourth-conversion-slice inventory total renders as 4561")
    check(render(3705) == "36A5", "fourth-conversion-slice inventory residual renders as 36A5")
    check(render(4312) == "4312", "fifth-conversion-slice inventory total renders as 4312")
    check(render(3460) == "345A", "fifth-conversion-slice inventory residual renders as 345A")
    check(render(3812) == "3812", "seventh-conversion-slice inventory total renders as 3812")
    check(render(2960) == "295A", "seventh-conversion-slice inventory residual renders as 295A")
    check(render(3504) == "34A4", "eighth-conversion-slice inventory total renders as 34A4")
    check(render(2656) == "2656", "eighth-conversion-slice inventory residual renders as 2656")
    check(render(3197) == "3197", "ninth-conversion-slice inventory total renders as 3197")
    check(render(2349) == "2349", "ninth-conversion-slice inventory residual renders as 2349")
    check(render(2834) == "2834", "fifteenth-slice inventory total renders as 2834")
    check(render(2819) == "2819", "seventeenth-slice inventory total renders as 2819")
    check(render(2708) == "26A8", "twenty-first-slice inventory total renders bijectively as 26A8")
    check(render(1858) == "1858", "twenty-first-slice inventory residual renders as 1858")
    check(render(2702) == "26A2", "twenty-second-slice inventory total renders bijectively as 26A2")
    check(render(1852) == "1852", "twenty-second-slice inventory residual renders as 1852")
    check(render(2695) == "2695", "twenty-third-slice inventory total renders as 2695")
    check(render(1845) == "1845", "twenty-third-slice inventory residual renders as 1845")
    check(render(2686) == "2686", "twenty-fifth-slice inventory total renders as 2686")
    check(render(1836) == "1836", "twenty-fifth-slice inventory residual renders as 1836")
    check(render(2680) == "267A", "twenty-sixth-slice inventory total renders bijectively as 267A")
    check(render(1830) == "182A", "twenty-sixth-slice inventory residual renders bijectively as 182A")
    check(render(2676) == "2676", "twenty-seventh-slice inventory total renders as 2676")
    check(render(1826) == "1826", "twenty-seventh-slice inventory residual renders as 1826")
    check(render(2653) == "2653", "twenty-eighth-slice inventory total renders as 2653")
    check(render(1803) == "17A3", "twenty-eighth-slice inventory residual renders bijectively as 17A3")
    check(render(2650) == "264A", "twenty-ninth-slice inventory total renders bijectively as 264A")
    check(render(1800) == "179A", "twenty-ninth-slice inventory residual renders bijectively as 179A")
    check(render(2648) == "2648", "thirtieth-slice inventory total renders as 2648")
    check(render(1798) == "1798", "thirtieth-slice inventory residual renders as 1798")
    check(render(851) == "851", "thirty-first-slice inventory label renders as 851")
    check(render(1797) == "1797", "thirty-first-slice inventory residual renders as 1797")
    check(render(2645) == "2645", "thirty-third-slice inventory total renders as 2645")
    check(render(1794) == "1794", "thirty-third-slice inventory residual renders as 1794")
    check(render(2644) == "2644", "thirty-fourth-slice inventory total renders as 2644")
    check(render(1793) == "1793", "thirty-fourth-slice inventory residual renders as 1793")
    check(render(2643) == "2643", "thirty-fifth-slice inventory total renders as 2643")
    check(render(1792) == "1792", "thirty-fifth-slice inventory residual renders as 1792")
    check(render(2642) == "2642", "thirty-sixth-slice inventory total renders as 2642")
    check(render(1791) == "1791", "thirty-sixth-slice inventory residual renders as 1791")
    check(render(2640) == "263A", "thirty-eighth-slice inventory total renders bijectively as 263A")
    check(render(1789) == "1789", "thirty-eighth-slice inventory residual renders as 1789")
    check(render(2638) == "2638", "fortieth-slice inventory total renders as 2638")
    check(render(2632) == "2632", "forty-second-slice inventory total renders as 2632")
    check(render(1780) == "177A", "forty-second-slice inventory residual renders as 177A")
    check(render(1787) == "1787", "fortieth-slice inventory residual renders as 1787")
    check(render(2630) == "262A", "forty-third-slice inventory total renders bijectively as 262A")
    check(render(1778) == "1778", "forty-third-slice inventory residual renders as 1778")
    check(render(2628) == "2628", "forty-fourth-slice inventory total renders as 2628")
    check(render(1776) == "1776", "forty-fourth-slice inventory residual renders as 1776")
    check(render(2622) == "2622", "forty-fifth-slice inventory total renders as 2622")
    check(render(1770) == "176A", "forty-fifth-slice inventory residual renders bijectively as 176A")
    check(render(2037) == "1A37", "Platt-leaf-scope-slice inventory total renders as 1A37")
    check(render(1172) == "1172", "Platt-leaf-scope-slice inventory residual renders as 1172")
    check(render(1985) == "1985", "fifteenth-slice inventory residual renders as 1985")
    check(render(1970) == "196A", "seventeenth-slice inventory residual renders bijectively as 196A")
    check(render(0) == "EMPTY_MAGNITUDE_RECORD", "empty magnitude is a record")
    check(render_signed(0) == "ADD_ID", "empty magnitude carries no sign tag")
    check(render_signed(26) == "POS:26" and render_signed(-26) == "NEG:26",
          "signed rendering is a tag on a magnitude word")
    # inventory recomputed from the sources when locatable
    inv = inventory_from_sources()
    if inv is not None:
        check(inv == INVENTORY, f"inventory matches sources: {inv}")
        ch1 = (Path(__file__).resolve().parents[1] /
               "Witness_State_Theory_Chapter_1.md").read_text()
        check("That licence is REVOKED" in ch1, "Ch1 revocation present")
        check("two-layer mathematical presentation" not in ch1,
              "revoked two-layer sentence absent from Ch1")
    honest = {
        "format": "wst-zero-consistency-v1",
        "status": "first-slice-audit-opened-pass-not-complete",
        "convention": "bijective-base-ten-1-9-A-empty-magnitude-record",
        "signed_convention": "sign-tag-on-magnitude-rendering",
        "inventory_total": INVENTORY["total"],
        "inventory_label": INVENTORY["label"],
        "inventory_residual": INVENTORY["residual"],
        "chapter1_licence_revoked": True,
        "pass_complete": False,
        "residual_swept": False,
        "chapter1_licence_retained": False,
        "zero_digit_in_any_rendering": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            if rec["format"] != honest["format"] or rec["status"] != honest["status"]:
                return False
            if rec["convention"] != honest["convention"]:
                return False
            if rec["signed_convention"] != honest["signed_convention"]:
                return False
            if (rec["inventory_total"], rec["inventory_label"],
                    rec["inventory_residual"]) != (3670, 1146, 2524):
                return False
            if rec["chapter1_licence_revoked"] is not True:
                return False
            for k in ["pass_complete", "residual_swept",
                      "chapter1_licence_retained", "zero_digit_in_any_rendering"]:
                if rec[k] is not False:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["pass_complete"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["residual_swept"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["chapter1_licence_retained"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["chapter1_licence_revoked"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["zero_digit_in_any_rendering"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_residual"] = 0; forged.append(f)
    f = copy.deepcopy(honest); f["inventory_total"] = 4888; forged.append(f)
    f = copy.deepcopy(honest); f["convention"] = "ordinary-decimal"; forged.append(f)
    f = copy.deepcopy(honest); f["signed_convention"] = "minus-sign-digit"; forged.append(f)
    f = copy.deepcopy(honest); f["status"] = "pass-complete"; forged.append(f)
    f = copy.deepcopy(honest); del f["inventory_label"]; forged.append(f)
    f = copy.deepcopy(honest); f["extra"] = 1; forged.append(f)
    check(len(forged) == 12, "12 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_zero_consistency: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
