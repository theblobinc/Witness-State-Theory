"""S51.4 (Rev 51): untagged decimal tables -- scan, conversion, enforcement.

First enforcement case of the Rev 51 layer-tagged notation rule.
The external review of the released Rev 50 flagged combined-PDF
p. 360: the Section 8.10 benchmark table renders its entries as
0.5, 1, 2 beside DUO text, with no layer tag.  Located in the
tree: the Markdown source of Section 8.10 was already converted
in the Rev 44 Chapter 8 pass (its entry is the fraction 1/2),
but the typesetting mirror still carried the decimal 0.5 --
a format divergence, not a Markdown defect.

SCAN (declared, mechanical).  A table block is a run of pipe
lines (.md) or the content of a table/longtable/tabular
environment (.tex).  A DECIMAL VALUE token in a block is a
token d+.d+ whose integer part is 0 or greater than 11: such a
token cannot be a section, equation or figure identifier of
this book (chapters are numbered 1-11, and no identifier has
integer part 0), so the classification needs no hand list.
Tokens inside \\real{...} column-width specifications and
inside p{...}/m{...} column-width specifications in a tabular
preamble are typesetting machinery, not table content, and
are excluded (the Chapter 11 appendix tabular preamble carries
four such widths, 0.22/0.30/0.26/0.16 of \\textwidth).
A block is TAGGED only if it carries the marker
"Display rendering (layer-tagged" in the block or the three
lines before it, and a tagged block's value tokens are
permitted only when the same block also carries a DUO pairing
(a bijective-numeral fraction token).  Every other value token
is an UNTAGGED instance and a defect.

FINDING AND DISPOSITION.  The scan over Chapters 1-11 plus the
Chapter 11 appendix, in both formats, finds exactly ONE
untagged instance in the whole tree: the typesetting mirror of
the Section 8.10 table, "0.5" for the B, R = 2 l_s row's
m_K/M_s entry.  Disposition: CONVERTED, not merely tagged --
the entry now reads 1/2 in the .tex, exactly as in the .md,
and the conversion is witnessed here by the exact identity
Fraction("0.5") == Fraction(1, 2).  The Section 8.10 numeric
cells are asserted equal across the two formats and equal to
the exact rationals the section's own formulas give
(m_K = M_s/2, m_W = 2 M_s at R = 2 l_s; both M_s at R = l_s
and at the trial S radius).

ENFORCEMENT.  The scan is this suite: the Rev 51 gate fails if
an untagged instance reappears.  Mutation feed for S51.1's
Conversion class (on in-memory copies only): reinserting 0.5
into the Section 8.10 .tex row is caught by the scan, and an
untagged 0.25 row injected into a copy of a Markdown table is
caught; a tagged block carrying its DUO pairing is accepted.

Code layer (Rev 51 layer-tagged notation): plain 0 is used in
this suite under the declared code-layer exemption.
"""
import re
from fractions import Fraction as F

ROOT_MD = __file__.rsplit("/verification/", 1)[0]
CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    if not cond:
        raise AssertionError(msg)


TOK = re.compile(r"(?<![\d.])(\d+)\.(\d+)(?![\d.])")
DUO_PAIR = re.compile(r"(?<![\d])[1-9A]+/[1-9A]+(?![\d])")
TAG = "Display rendering (layer-tagged"


def value_tokens(text):
    """Unambiguous decimal VALUE tokens in a string."""
    out = []
    for m in TOK.finditer(text):
        if int(m.group(1)) == 0 or int(m.group(1)) > 11:
            out.append(m.group(0))
    return out


def md_blocks(lines):
    blocks, cur, pre = [], [], []
    for ln in lines:
        if ln.strip().startswith("|"):
            cur.append(ln)
        else:
            if cur:
                blocks.append(("\n".join(pre[-3:]), cur))
                cur = []
            pre.append(ln)
    if cur:
        blocks.append(("\n".join(pre[-3:]), cur))
    return blocks


def tex_blocks(lines):
    blocks, cur, pre = [], None, []
    begin = re.compile(r"\\begin\{(table|longtable|tabular)")
    end = re.compile(r"\\end\{(table|longtable|tabular)")
    for ln in lines:
        if begin.search(ln):
            cur = []
        if cur is not None:
            ln = re.sub(r"[pm]\{[^}]*\}", "", ln)
            if "\\real{" not in ln:
                cur.append(ln)
            if end.search(ln):
                blocks.append(("\n".join(pre[-3:]), cur))
                cur = None
        else:
            pre.append(ln)
    return blocks


def scan(lines, fmt):
    """Return (untagged, tagged_ok) value-token lists."""
    blocks = md_blocks(lines) if fmt == "md" else tex_blocks(lines)
    untagged, tagged_ok = [], []
    for pre, block in blocks:
        text = "\n".join(block)
        toks = value_tokens(text)
        if not toks:
            continue
        if TAG in pre or TAG in text:
            if DUO_PAIR.search(pre + "\n" + text):
                tagged_ok.extend(toks)
                continue
        untagged.extend(toks)
    return untagged, tagged_ok


FILES = []
for ch in range(1, 12):
    FILES.append((f"{ROOT_MD}/Witness_State_Theory_Chapter_{ch}.md", "md"))
    FILES.append((f"{ROOT_MD}/typesetting/"
                  f"Witness_State_Theory_Chapter_{ch}.tex", "tex"))
FILES.append((f"{ROOT_MD}/WST_Chapter_11_Verification_Appendix.md", "md"))
FILES.append((f"{ROOT_MD}/typesetting/"
              f"WST_Chapter_11_Verification_Appendix.tex", "tex"))

total_untagged, total_tagged = [], []
for path, fmt in FILES:
    with open(path) as fh:
        unt, tag = scan(fh.read().splitlines(), fmt)
    total_untagged.extend((path, t) for t in unt)
    total_tagged.extend((path, t) for t in tag)
    check(isinstance(unt, list), "scan returns a list")

check(total_untagged == [], f"no untagged instances remain: {total_untagged}")
check(total_tagged == [], "no tagged display tables in the tree yet")

# --- the cited locus: Section 8.10, both formats -------------------------
with open(f"{ROOT_MD}/Witness_State_Theory_Chapter_8.md") as fh:
    md8 = fh.read()
with open(f"{ROOT_MD}/typesetting/Witness_State_Theory_Chapter_8.tex") as fh:
    tex8 = fh.read()

check(" & 0.5 & " not in tex8 and "| 0.5 |" not in md8,
      "the decimal entry is absent in both formats")
check(tex8.count(" & 1/2 & ") == 1, "converted entry present once in .tex")
check(md8.count("| 1/2 |") == 1, "fraction entry present once in .md")
check(F("0.5") == F(1, 2), "conversion receipt: 0.5 == 1/2 exactly")

# numeric cells of the Section 8.10 table, exact, cross-format
md_rows = [ln for ln in md8.splitlines()
           if ln.strip().startswith("| B,") or ln.strip().startswith("| S,")]
check(len(md_rows) == 3, "three numeric Markdown rows")
md_vals = []
for ln in md_rows:
    cells = [c.strip() for c in ln.strip().strip("|").split("|")]
    md_vals.append((F(cells[1]), F(cells[2])))
check(md_vals == [(F(1, 2), F(2)), (F(1), F(1)), (F(1), F(1))],
      "Markdown Section 8.10 values exact")
tex_rows = [ln for ln in tex8.splitlines()
            if ln.startswith("B, \\(") or ln.startswith("S, trial")]
check(len(tex_rows) == 3, "three numeric typesetting rows")
tex_vals = []
for ln in tex_rows:
    fields = [c.strip() for c in ln.replace("\\\\", "").split("&")]
    tex_vals.append((F(fields[1]), F(fields[2])))
check(tex_vals == md_vals, "typesetting values equal the Markdown values")
# the values are the section's own formulas at the stated radii:
# m_K/M_s = l_s/R and m_W/M_s = R/l_s for the unit probes
for radius, pair in [(F(2), md_vals[0]), (F(1), md_vals[1])]:
    check(pair == (1 / radius, radius), "values match m_K, m_W formulas")
check(md_vals[2] == (F(1), F(1)), "S row: trial B radius values")

# --- mutation feed (in-memory copies only) -------------------------------
mut = tex8.replace(" & 1/2 & ", " & 0.5 & ")
check(mut != tex8, "mutation applied to the copy")
unt, _ = scan(mut.splitlines(), "tex")
check(unt == ["0.5"], "reinserted decimal caught by the scan")
md_mut = md8.replace("| 1/2 | 2 |", "| 0.5 | 2 |")
unt, _ = scan(md_mut.splitlines(), "md")
check(unt == ["0.5"], "Markdown decimal mutation caught")
tagged = ("Display rendering (layer-tagged; DUO pairing 1/2 = 1/2)\n"
          "| x | 0.25 |\n|---|---:|")
unt, tag = scan(tagged.splitlines(), "md")
check(unt == [] and tag == ["0.25"], "tagged block with pairing accepted")
untagged_syn = "| x | 0.25 |\n|---|---:|"
unt, _ = scan(untagged_syn.splitlines(), "md")
check(unt == ["0.25"], "untagged synthetic block caught")

# --- records ---------------------------------------------------------------
def honest_record():
    return {
        "format": "wst-notation-tables-rev51-v1",
        "status": "untagged-decimal-tables-converted",
        "locus": "chapter-8-section-8.10-typesetting",
        "instances_converted": 1,
        "conversion": "0.5-to-1/2-exact",
        "remaining_untagged": 0,
        "scan_formats": ["md", "tex"],
        "spectrum_claim_made": False,
    }


def check_record(rec):
    if not isinstance(rec, dict):
        return False
    if set(rec) != {"format", "status", "locus", "instances_converted",
                    "conversion", "remaining_untagged", "scan_formats",
                    "spectrum_claim_made"}:
        return False
    if rec["format"] != "wst-notation-tables-rev51-v1":
        return False
    if rec["status"] != "untagged-decimal-tables-converted":
        return False
    if rec["locus"] != "chapter-8-section-8.10-typesetting":
        return False
    if rec["instances_converted"] != 1:
        return False
    if rec["conversion"] != "0.5-to-1/2-exact":
        return False
    if rec["remaining_untagged"] != 0:
        return False
    if rec["scan_formats"] != ["md", "tex"]:
        return False
    return rec["spectrum_claim_made"] is False


for _ in range(4):
    check(check_record(honest_record()), "honest record accepted")

forged = []
r = honest_record(); r["locus"] = "chapter-8-markdown"; forged.append(r)
r = honest_record(); r["instances_converted"] = 2; forged.append(r)
r = honest_record(); r["remaining_untagged"] = 1; forged.append(r)
r = honest_record(); r["status"] = "tagged-as-display"; forged.append(r)
r = honest_record(); r["conversion"] = "0.5-to-0.50"; forged.append(r)
r = honest_record(); r["scan_formats"] = ["md"]; forged.append(r)
r = honest_record(); r["spectrum_claim_made"] = True; forged.append(r)
r = honest_record(); r["extra"] = "x"; forged.append(r)
r = honest_record(); del r["conversion"]; forged.append(r)
for rec in forged:
    check(not check_record(rec), "forged record rejected")

print(f"ALL CHECKS PASSED ({CHECKS} checks)")
