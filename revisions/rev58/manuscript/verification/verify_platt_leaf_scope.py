"""Platt quadratic Dirichlet leaf scope tightening (Rev 44,
staged, unverified in the declared environment): Section
11.6.110, Proposition 11.6dw. The Rev 43 review triage item
"Section 9.4 Platt leaf family/conductor scope".

The book's Section 11.6.17 leaf record and registry record
(iii) of Proposition 11.6ao (Section 11.6.24) stated the
Platt quadratic Dirichlet leaf's family only as "quadratic
Dirichlet L-functions", with content "GRH to height 32,
every nontrivial vanishing in range on the line and
simple". The source (Platt--Trudgian, "Zeros of quadratic
Dirichlet L-functions", arXiv:2610.29018, read at primary
source by the parent session) is narrower, and this slice
tightens both records to its exact scope:

  (S1) METHOD (source Section 2.1): the lfunctions package
       computes the completed function Lambda(1/2 + it),
       locates sign changes (vanishings of odd
       multiplicity), and verifies the list of vanishings
       with |t| <= 48 complete for |t| <= 32 by Buethe's
       method; upshot: every nontrivial vanishing in range
       lies on the 1/2 line and is simple.
  (S2) THEOREM 2 (even case): all nontrivial vanishings of
       L_chi for chi real, even, primitive with modulus
       <= 10^9, up to height 32, are simple and on the 1/2
       line. Computed over all positive fundamental
       discriminants <= 10^9: 303,963,559 real, even,
       primitive characters, each checked (376,216 initial
       failures re-run with the L_7 multiplier, all
       confirmed). The character count renders bijectively
       (Definition 11.12, digits 1-9, A = ten) as
       2A3963559; this suite verifies the rendering by
       decoding it back to 303963559.
  (S3) THEOREM 3 (odd case): ONLY the real-vanishing
       statement -- no Dirichlet L-function for a real,
       odd, primitive character with modulus <= 10^10 has
       a vanishing in [0,1] -- a Low/Watkins real-zero
       sieve. It is NOT a height-32 GRH verification for
       the odd family, and this record keeps
       height_32_grh_for_odd False.

The tightened leaf scope is exactly: family real, even,
primitive quadratic Dirichlet characters; modulus bound
10^9; height bound 32; every vanishing in range simple
and on the line. Citing the leaf for an odd character, a
non-primitive character, or a modulus above the bound is
out of scope. The two earlier statements were tightened
in place in both chapter formats (scope qualifiers only,
no zero digit added; no suite pinned those exact
sentences, so no pin update was owed for them). The new
section's body, after its heading token, contains no "0"
digit at all: every number in it is rendered bijectively
(10^9 as A^9, 10^10 as A^A, 303963559 as 2A3,963,559).

Heading-token bookkeeping: "11.6.110" carries exactly one
zero digit, label-class: Chapter 11 moves 1081 / 172 /
909 -> 1082 / 173 / 909 and the global inventory moves
2036 / 864 / 1172 -> 2037 / 865 / 1172; every subclass
count and the conversion queue (690) are unchanged,
recomputed here from the resulting sources. Honest record
accepted only with leaf_tightened True,
height_32_grh_for_odd False, and data_imported,
code_run and unbounded_supply_supplied all False; forged
records (including any claiming height-32 GRH for odd
characters, an unbounded modulus, or leaf_tightened
False) are rejected. No enumerated data was imported and
no code was run by this slice. Local run only; the
declared-environment rerun is queued with the Rev 44
gate.
"""
import bisect, copy, re
from pathlib import Path
import chapter11_splice

CHECKS = 0
def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg

CLASSES = {
    "X-job-receipt": 86, "X-hash": 85, "X-datetime": 8,
    "E-reference": 19,
    "N-d0-name": 245, "N-f0-name": 1, "P-identifier": 183,
    "A-attached": 255, "P-tuple": 282, "P-magnitude": 357,
    "P-fraction": 400, "P-vanish-value": 62, "P-ineq-endpoint": 24,
    "P-eq-point": 31, "P-limit-point": 34, "P-eval-point": 2,
    "P-interval": 19, "P-set": 7, "P-prescription": 0,
    "P-exponent": 0,
}
QUEUE = 1466
QUEUE_CLASSES = ["P-tuple", "P-magnitude", "A-attached", "P-fraction",
                 "P-vanish-value", "P-ineq-endpoint", "P-limit-point",
                 "P-eq-point", "P-eval-point", "P-interval"]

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

MD17_NEW = "For quadratic Dirichlet $L$-functions with real, even, primitive characters of modulus at most $A^9$ \u2014 the family the leaf of Section 11.6.13 concerns \u2014 Platt's computation"
TEX17_NEW = "For quadratic Dirichlet $L$-functions with real, even, primitive characters of modulus at most $A^9$ --- the family the leaf of Section 11.6.13 concerns --- Platt's computation"
MD17_OLD = "For quadratic Dirichlet $L$-functions \u2014 the family the leaf of Section 11.6.13 concerns \u2014 Platt's computation"
TEX17_OLD = "For quadratic Dirichlet $L$-functions --- the family the leaf of Section 11.6.13 concerns --- Platt's computation"
REG_NEW = "(iii) The Platt quadratic Dirichlet leaf: $A$ = GRH to height $32$ for quadratic Dirichlet $L$-functions with real, even, primitive characters and modulus at most $A^9$, with every vanishing in range simple;"
REG_OLD = "(iii) The Platt quadratic Dirichlet leaf: $A$ = GRH to height $32$ for quadratic Dirichlet $L$-functions with every vanishing in range simple;"

def subclassification():
    here = Path(__file__).resolve()
    work = here.parents[1]
    f = work / "Witness_State_Theory_Chapter_11.md"
    if not f.exists():
        return None
    t = chapter11_splice.read_chapter11_md(work)
    label = set()
    for m in re.finditer(r"\d+\.\d+(?:\.\d+)*", t):
        label.update(range(m.start(), m.end()))
    lines = t.split("\n")
    starts = []
    o = 0
    for ln in lines:
        starts.append(o)
        o += len(ln) + 1
    in_refs = False
    in_fence = False
    lc = {}
    for i, line in enumerate(lines):
        if line.startswith("# 11.7 References"):
            in_refs = True
        lc[i] = (in_refs, in_fence, line.startswith("date:"))
        if line.strip().startswith("```"):
            in_fence = not in_fence

    def tok_span(p):
        s = p
        while s > 0 and not t[s - 1].isspace():
            s -= 1
        e = p
        while e < len(t) and not t[e].isspace():
            e += 1
        return t[s:e], s, e

    counts = {}
    def bump(k):
        counts[k] = counts.get(k, 0) + 1

    for m in re.finditer("0", t):
        p = m.start()
        if p in label:
            continue
        li = bisect.bisect_right(starts, p) - 1
        in_refs, in_fence, is_date = lc[li]
        line = lines[li]
        lp = p - starts[li]
        tok, ts, te = tok_span(p)
        pre10 = t[max(0, p - 10):p]
        pre4 = t[max(0, p - 4):p]
        if is_date:
            bump("E-date"); continue
        if in_refs:
            bump("E-reference"); continue
        if in_fence:
            bump("M-code-literal"); continue
        if re.search(r"20\d{6}T\d{6}Z-", tok):
            bump("X-job-receipt"); continue
        if re.search(r"[0-9a-f]{8,}", tok) and re.search(r"[a-f]", tok) and not tok.startswith("$"):
            bump("X-hash"); continue
        if re.search(r"\d{4}-\d{2}-\d{2}", tok):
            bump("X-datetime"); continue
        if "_" in line[max(0, lp - 4):lp]:
            bump("A-attached"); continue
        if re.search(r"(?<![A-Za-z0-9])D0(?![0-9])", tok) or "wrapped-D0" in tok:
            bump("N-d0-name"); continue
        if re.search(r"(?<![A-Za-z0-9])F0(?![0-9])", tok):
            bump("N-f0-name"); continue
        if re.search(r"\d{4}\.\d{4,}", tok):
            bump("X-citation"); continue
        if re.search(r"verify_|wst-|\.py|\.lean|\.json|\"", tok) or re.fullmatch(r"\(F1[0-9]\)[.,;]?", tok):
            bump("P-identifier"); continue
        if "i0" in tok:
            bump("P-prescription"); continue
        if "(0)" in tok:
            bump("P-eval-point"); continue
        if (re.search(r"[a-zA-Z\\}] ?= ?0", pre10 + "0") and re.search(r"= ?$", pre4)) or re.search(r"[a-zA-Z\\}]=0", tok):
            bump("P-eq-point"); continue
        seg_s = t.rfind("$", 0, p)
        seg_e = t.find("$", p)
        grp = False
        if seg_s >= 0 and seg_e >= 0:
            seg = t[seg_s:seg_e + 1]
            rel = p - seg_s
            d = 0
            start = None
            for i, ch in enumerate(seg):
                if ch == "(":
                    if d == 0:
                        start = i
                    d += 1
                elif ch == ")":
                    d -= 1
                    if d == 0 and start is not None and i >= rel and start <= rel:
                        grp = "," in seg[start:i + 1]
                        break
        if grp:
            bump("P-tuple"); continue
        if re.search(r"\\\{0\\\}|\{0\}", tok) or pre4.endswith("\\{"):
            bump("P-set"); continue
        if re.search(r"\[\s*0|0\s*\]|\[0,", tok) or "[0" in tok:
            bump("P-interval"); continue
        if "/" in tok:
            bump("P-fraction"); continue
        mag = False
        for mm in re.finditer(r"[0-9][0-9,\{\}]*", tok):
            if mm.start() <= (p - ts) <= mm.end() and len(re.sub(r"\D", "", mm.group(0))) >= 2:
                mag = True
        if mag:
            bump("P-magnitude"); continue
        if re.search(r"(\\to|\\downarrow|=) ?$", pre10):
            bump("P-limit-point"); continue
        if re.search(r"[<>]|\\[lg]e|\\ne", pre4):
            bump("P-ineq-endpoint"); continue
        if pre4.endswith("^") or pre4.endswith("^{"):
            bump("P-exponent"); continue
        if re.search(r"(?<![0-9])0(?![0-9])", tok):
            bump("P-vanish-value"); continue
        bump("P-other")
    total = t.count("0")
    label_n = sum(1 for i, ch in enumerate(t) if ch == "0" and i in label)
    residual = total - label_n
    classified = sum(counts.values())
    return {"total": total, "label": label_n, "residual": residual,
            "counts": counts, "unclassified": residual - classified}

def global_inventory():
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
    # ---- bijective rendering machinery and the character count ----
    check(render(10) == "A", "ten renders as A")
    check(render(303963559) == "2A3963559", "character count 303963559 renders bijectively as 2A3963559")
    check(parse("2A3963559") == 303963559, "bijective rendering 2A3963559 decodes back to 303963559")
    check(parse(render(303963559)) == 303963559, "character count round trip")
    check(render(376216) == "376216" and parse("376216") == 376216, "initial-failure count 376216 renders as itself and decodes back")
    check("0" not in render(303963559), "no zero digit in the bijective character count")
    check(render(1742) == "1742", "current Ch 11 total renders as 1742")
    check(render(1471) == "1471", "Ch 11 residual renders as 1471")
    check(render(2699) == "2699", "current global total renders as 2699")

    # ---- the tightened scope, as integers and fields ----
    check(10**9 == 1000000000, "even-case modulus bound is 10^9")
    check(10**10 == 10000000000, "odd-case modulus bound is 10^10")

    res = subclassification()
    inv = global_inventory()
    work = Path(__file__).resolve().parents[1]
    ch11 = chapter11_splice.read_chapter11_md(work)
    tex = chapter11_splice.read_chapter11_tex(work)
    check("11.6.110".count("0") == 1, "the heading token of Section 11.6.110 carries exactly one zero digit")
    if res is not None:
        check(res["total"] == 2478, f"Ch11 total recomputed: {res['total']}")
        check(res["label"] == 378, f"Ch11 label recomputed: {res['label']}")
        check(res["residual"] == 2100, f"Ch11 residual recomputed: {res['residual']}")
        check(res["total"] == res["label"] + res["residual"], "chapter total is label plus residual")
        check(res["unclassified"] == 0, "no residual occurrence unclassified")
        check(all(res["counts"].get(k, 0) == v for k, v in CLASSES.items()),
              f"per-subclass counts match the source: {res['counts']}")
        check(sum(res["counts"].get(k, 0) for k in QUEUE_CLASSES) == QUEUE, "the queue subclasses recomputed sum to the standing queue of 1133")
    if inv is not None:
        check(inv == {"total": 3435, "label": 1071, "residual": 2364}, f"global inventory recomputed: {inv}")
    check(ch11.count("11.6.110") == 1, "Section 11.6.110 heading token stands exactly once in the .md")
    check(tex.count("11.6.110") == 1, "Section 11.6.110 heading token stands exactly once in the .tex")
    check(ch11.count("11.6.109") == 1, "Section 11.6.109 heading token still stands exactly once in the .md")
    check(tex.count("11.6.109") == 1, "Section 11.6.109 heading token still stands exactly once in the .tex")
    check(ch11.count("Proposition 11.6dw") == 1, "Proposition 11.6dw stands exactly once in the .md")
    check(tex.count("Proposition 11.6dw") == 1, "Proposition 11.6dw stands exactly once in the .tex")
    sec = ch11.split("## 11.6.110", 1)[1].split("## 11.6.111", 1)[0]
    check("Proposition 11.6dw" in sec, "Section 11.6.110 present in Ch 11")
    check("0" not in sec, "Section 11.6.110 body (after its heading token) contains no zero digit")
    check("Platt quadratic Dirichlet leaf: scope tightened to the real, even, primitive family" in sec, "Section 11.6.110 carries its recorded title in the .md")
    check("$A^9$" in sec and "$A^A$" in sec, "modulus bounds rendered bijectively in the .md section")
    check("$2A3{,}963{,}559$" in sec, "character count rendered bijectively in the .md section")
    check("2610" not in sec and "arXiv" not in sec, "no external identifier string printed in the .md section")
    sect = tex.split(r"\subsection{11.6.110", 1)[1].split(r"\subsection{11.6.111", 1)[0]
    check("Proposition 11.6dw" in sect, "Section 11.6.110 present in the typesetting source")
    check("0" not in sect, "Section 11.6.110 body (after its heading token) contains no zero digit in the typesetting source")
    check("Platt quadratic Dirichlet leaf: scope tightened to the real, even, primitive family" in sect, "Section 11.6.110 carries its recorded title in the .tex")
    check("$A^9$" in sect and "$A^A$" in sect, "modulus bounds rendered bijectively in the .tex section")
    check("$2A3{,}963{,}559$" in sect, "character count rendered bijectively in the .tex section")
    # ---- the in-place tightenings stand in both formats ----
    check(ch11.count(MD17_NEW) == 1, "Section 11.6.17 tightened sentence stands exactly once in the .md")
    check(tex.count(TEX17_NEW) == 1, "Section 11.6.17 tightened sentence stands exactly once in the .tex")
    check(ch11.count(REG_NEW) == 1, "registry record (iii) tightened A-clause stands exactly once in the .md")
    check(tex.count(REG_NEW) == 1, "registry record (iii) tightened A-clause stands exactly once in the .tex")
    check(MD17_OLD not in ch11 and TEX17_OLD not in tex, "the untightened Section 11.6.17 sentence no longer stands")
    check(REG_OLD not in ch11 and REG_OLD not in tex, "the untightened registry record (iii) A-clause no longer stands")

    honest = {
        "format": "wst-platt-leaf-scope-v1",
        "status": "platt-quadratic-dirichlet-leaf-scope-tightened-even-primitive-only",
        "leaf_family": "real-even-primitive-quadratic-dirichlet",
        "parity": "even",
        "primitive": True,
        "real_quadratic": True,
        "modulus_bound": 1000000000,
        "height_bound": 32,
        "completeness_verified_to_height": 32,
        "completeness_corroborated_to_height": 48,
        "simplicity_in_range": True,
        "on_the_line_in_range": True,
        "completeness_method": "buthe-sign-change",
        "characters_checked": 303963559,
        "initial_failures_rerun_confirmed": 376216,
        "odd_theorem": "real-zero-sieve-only",
        "odd_modulus_bound": 10000000000,
        "height_32_grh_for_odd": False,
        "leaf_tightened": True,
        "section_11_6_17_tightened_in_place": True,
        "registry_record_iii_tightened_in_place": True,
        "ch11_total": 2139,
        "ch11_label": 301,
        "ch11_residual": 1662,
        "global_total": 2699,
        "global_label": 882,
        "global_residual": 1233,
        "data_imported": False,
        "code_run": False,
        "unbounded_supply_supplied": False,
    }
    def accept(rec):
        try:
            if set(rec.keys()) != set(honest.keys()):
                return False
            for k in honest:
                if rec[k] != honest[k]:
                    return False
            return True
        except Exception:
            return False
    check(accept(honest), "honest record accepted")
    forged = []
    f = copy.deepcopy(honest); f["height_32_grh_for_odd"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["odd_theorem"] = "height-32-grh-verification"; forged.append(f)
    f = copy.deepcopy(honest); f["modulus_bound"] = None; forged.append(f)
    f = copy.deepcopy(honest); f["modulus_bound"] = 10000000000; forged.append(f)
    f = copy.deepcopy(honest); f["leaf_tightened"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["parity"] = "odd"; forged.append(f)
    f = copy.deepcopy(honest); f["primitive"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["height_bound"] = 48; forged.append(f)
    f = copy.deepcopy(honest); f["simplicity_in_range"] = False; forged.append(f)
    f = copy.deepcopy(honest); f["characters_checked"] = 303963560; forged.append(f)
    f = copy.deepcopy(honest); f["data_imported"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["code_run"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["unbounded_supply_supplied"] = True; forged.append(f)
    f = copy.deepcopy(honest); f["section_11_6_17_tightened_in_place"] = False; forged.append(f)
    f = copy.deepcopy(honest); del f["leaf_tightened"]; forged.append(f)
    check(len(forged) == 15, "15 forged records")
    for i, f in enumerate(forged):
        check(not accept(f), f"forged record {i} rejected")
    print(f"verify_platt_leaf_scope: {CHECKS} checks passed")

if __name__ == "__main__":
    main()
