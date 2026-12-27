#!/usr/bin/env python3
"""
type_lint.py -- WST Type Linter v0 (static scanner)

Reads a chapter .md file, tags vanishing / infinitesimal / compressed symbols
with the type families of type-linter-cheat-sheet-2026-12-25.md (v0.1), and
flags steps whose static pattern matches a cheat-sheet red-flag rule.

CALIBRATION (binding): a flag means "witness owed", NOT "step disproved".
Supplying the dropped metadata named in the flag rehabilitates the step.
The scanner evaluates nothing: no algebra, no limits, no semantics beyond
the lexical patterns declared below. Anything it cannot check statically is
listed under UNCHECKED in the output header -- never silently skipped.

Granularity: one source line (in this manuscript a line is a paragraph).
Steps spanning multiple lines are only partially visible to v0.

Usage:
    python3 type_lint.py <chapter.md> [--out FILE]
    python3 type_lint.py --self-test

Class labels follow the manuscript (Ch. 11, Definition 11.4, sec. 11.1.4):
B = bijective lift; D = deterministic many-to-one, loss must be declared;
C = conditional on a side condition / witness; F = no lift exists.
(Cheat-sheet v0.1's gloss of F as "fenced" does not match the manuscript;
see the verification section of infinitesimal-type-matching-2026-12-25.md.)
"""

import re
import sys
from pathlib import Path

# --------------------------------------------------------------------------
# Tag lexicon. Each family: list of (regex, label) matched case-insensitively
# unless the pattern is case-sensitive by construction (e.g. \alpha').
# --------------------------------------------------------------------------

TAG_PATTERNS = {
    "INF_NILPOTENT": [
        r"\\epsilon\s*\^\s*\{?\s*2\s*\}?\s*=\s*0",
        r"\\theta\s*\^\s*2\s*=\s*0",
        r"nilpotent",
        r"grassmann",
        r"dual number",
        r"truncated jet",
        r"jet ring",
        r"first-order deformation",
    ],
    "INF_ASYMPTOTIC": [
        r"g_s",
        r"\\gs\b",
        r"asymptotic series",
        r"formal (loop |perturbative )?series",
        r"e\^\{-.*/?\s*g",
        r"e\^\{-c/g",
        r"flat term",
        r"beyond all orders",
        r"nonperturbative",
        r"non-perturbative",
        r"trans-series",
        r"instanton",
    ],
    "INF_REGULATOR": [
        r"regulator",
        r"cutoff",
        r"i\\epsilon\}",
        r"i\\epsilon\b",
        r"pole-shifter",
        r"proper-time cutoff",
        r"\\epsilon_\{?\\mathrm\{UV",
        r"\\epsilon_\{?UV",
    ],
    "INF_MODULI": [
        r"\bq\s*(\\to|\\rightarrow|->)\s*0",
        r"pinch",
        r"e\^\{2\\pi i \\tau\}",
        r"boundary degeneration",
        r"degenerating (cycle|handle|torus)",
    ],
    "INF_SCALE": [
        r"\\alpha\s*'",
        r"alpha'",
        r"point-particle limit",
        r"supergravity limit",
        r"low-energy (effective )?(limit|theory)",
    ],
    "INF_COHOMOLOGY": [
        r"Q\\psi",
        "Qψ",
        r"BRST",
        r"Q-exact",
        r"cohomology class",
        r"null state",
        r"exact term",
        r"pure-gauge",
    ],
    "INF_UV": [
        r"ultraviolet",
        r"\bUV\b",
        r"short-distance divergence",
    ],
    "INF_IR": [
        r"infrared",
        r"\bIR\b",
        r"volume divergence",
        r"large-volume",
    ],
    "EQ_ON_SHELL": [
        r"on-shell",
        r"on shell",
    ],
    "EQ_ASYMPTOTIC_MARK": [
        r"asymptotic equality",
        r"asymptotically equal",
    ],
    "ONE_PROJECTOR": [
        r"projector",
        r"projection operator",
    ],
    "ONE_GAUGE_VOLUME": [
        r"gauge volume",
        r"volume of the gauge group",
        r"orbit volume",
    ],
    "BRANCH_LOG": [
        r"\\log\s*\([^)]*\)\s*=\s*\\log",
        r"\\log\(ab\)",
        r"\\log\s*\(a\s*b\)",
    ],
    "CTX_BOUNDARY": [
        r"boundary term",
        r"\\int_\{?\\partial",
    ],
}

BRIDGE_RE = re.compile(
    r"(=|\\equiv|\\cong|\\sim|\\leftrightarrow|\\to|equals?|identified with|"
    r"setting .{0,40}equal|cancel|divide|invert|lift|interchange|swap)",
    re.IGNORECASE,
)
CANCEL_RE = re.compile(r"cancel", re.IGNORECASE)
LIFT_RE = re.compile(
    r"(lift|invert|unique|uniqueness|recover|back to the full|determines the full)",
    re.IGNORECASE,
)
ORDER_RE = re.compile(
    r"(either order|order of (the )?limits|swap|commut)", re.IGNORECASE
)
DROP_RE = re.compile(
    r"(drop|discard|neglect|vanish|set to zero|assumed zero|omitted)", re.IGNORECASE
)

# --------------------------------------------------------------------------
# Red-flag rules (cheat sheet v0.1). Each rule: id, name, predicate(tags, line)
# -> (audit class, witness owed) or None.
# --------------------------------------------------------------------------

def tags_of(line):
    found = set()
    for fam, pats in TAG_PATTERNS.items():
        for p in pats:
            if re.search(p, line, re.IGNORECASE):
                found.add(fam)
                break
    return found


def rule_r1(tags, line):
    if {"INF_NILPOTENT", "INF_ASYMPTOTIC"} <= tags and BRIDGE_RE.search(line):
        return ("D (claimed as B)",
                "non-perturbative sector map (jet ring vs trans-series)")
    return None


def rule_r2(tags, line):
    if {"INF_REGULATOR", "INF_COHOMOLOGY"} <= tags and CANCEL_RE.search(line):
        return ("C", "zero-mode insertion record")
    return None


def rule_r3(tags, line):
    if "INF_SCALE" in tags and LIFT_RE.search(line):
        return ("D (claimed as B)",
                "massive-tower witness (spectral data for the alpha' tower)")
    return None


def rule_r4(tags, line):
    if {"INF_MODULI", "INF_SCALE"} <= tags and ORDER_RE.search(line):
        return ("F/C", "vanishing-commutator proof for the two limits")
    return None


def rule_r5(tags, line):
    if {"INF_UV", "INF_IR"} <= tags and CANCEL_RE.search(line):
        return ("C", "duality bijection or explicit subtraction scheme")
    return None


def rule_r6(tags, line):
    if "EQ_ON_SHELL" in tags and re.search(r"off-shell|off shell", line, re.I):
        return ("D (claimed as B)",
                "off-shell extension / boundary inner-product check")
    if "INF_COHOMOLOGY" in tags and re.search(r"off-shell|off shell", line, re.I):
        return ("D (claimed as B)",
                "off-shell extension / boundary inner-product check")
    return None


def rule_r7(tags, line):
    if "EQ_ASYMPTOTIC_MARK" in tags and re.search(r"\\equiv|exactly equal|identical", line):
        return ("D", "non-perturbative correction bound (e^{-1/g} terms)")
    return None


def rule_r8(tags, line):
    if "ONE_PROJECTOR" in tags and re.search(r"dimensionless|=\s*1\b|acts as (the )?(number )?1", line, re.I):
        return ("D", "sector inventory (what the projector kills)")
    return None


def rule_r9(tags, line):
    if "ONE_GAUGE_VOLUME" in tags and re.search(r"divid|quotient|/", line) \
            and not re.search(r"faddeev", line, re.I):
        return ("C", "Faddeev-Popov determinant + zero-mode moduli")
    return None


def rule_r10(tags, line):
    if "BRANCH_LOG" in tags and not re.search(r"sheet|branch", line, re.I):
        return ("C", "sheet index k and cut placement")
    if re.search(r"squaring both sides|square both sides", line, re.I) \
            and not re.search(r"sheet|branch", line, re.I):
        return ("C", "sheet index k and cut placement")
    return None


def rule_r11(tags, line):
    if re.search(r"interchange|swap", line, re.I) and re.search(r"sum|series|\\sum", line, re.I) \
            and re.search(r"\\infty|tower|all n|every n", line, re.I):
        return ("C", "absolute-convergence witness (Fubini across a tower index)")
    return None


def rule_r12(tags, line):
    if "CTX_BOUNDARY" in tags and DROP_RE.search(line) \
            and not re.search(r"falloff|retained|carried|brane", line, re.I):
        return ("F", "boundary data (branes, falloff conditions)")
    return None


# --------------------------------------------------------------------------
# Fiber-Completion Obligations (Expansion Programme Tier 1, structural #1):
# for each rule, the EXACT fields a supplied witness must carry to discharge
# the flag. A flag is discharged only when every listed field is present in
# the witness record; a partial witness names the still-missing fields.
# --------------------------------------------------------------------------

FIBER_FIELDS = {
    "R1": ["sector_map_domain", "sector_map_codomain", "kernel_of_map",
           "nonperturbative_sector_image"],
    "R2": ["zero_mode_insertions", "regulator_limit_order",
           "residue_before_cancellation"],
    "R3": ["tower_spectrum", "level_truncation_error", "massive_state_witness"],
    "R4": ["limit_order", "commutator_vanishing_proof", "uniformity_domain"],
    "R5": ["subtraction_scheme", "duality_bijection", "finite_remainder"],
    "R6": ["off_shell_extension", "boundary_inner_product",
           "constraint_satisfaction_off_shell"],
    "R7": ["nonperturbative_correction_bound", "flat_term_inventory"],
    "R8": ["sector_inventory_killed", "sector_inventory_preserved",
           "projector_rank"],
    "R9": ["faddeev_popov_determinant", "zero_mode_moduli",
           "gauge_slice_definition"],
    "R10": ["sheet_index_k", "cut_placement", "branch_of_log"],
    "R11": ["absolute_convergence_witness", "tail_bound_uniform_in_index"],
    "R12": ["boundary_data", "falloff_conditions", "brane_inventory"],
    "G": ["transport_map", "dropped_metadata_record", "tag_change_justification"],
}


def fiber_obligation(rule_id, supplied_fields=None):
    """Return (all_fields, missing_fields) for a rule's fiber obligation."""
    all_fields = FIBER_FIELDS.get(rule_id, [])
    supplied = set(supplied_fields or [])
    return all_fields, [f for f in all_fields if f not in supplied]


INF_FAMILIES = {
    "INF_NILPOTENT", "INF_ASYMPTOTIC", "INF_REGULATOR", "INF_MODULI",
    "INF_SCALE", "INF_COHOMOLOGY", "INF_UV", "INF_IR",
}


def rule_generic(tags, line):
    """Composition rule: unmapped tag change across a bridge symbol."""
    inf = tags & INF_FAMILIES
    if len(inf) >= 2 and BRIDGE_RE.search(line):
        return ("C", "explicit transport map for the tag change "
                      "(dropped metadata = branch parameter)")
    return None


RULES = [
    ("R1", "NILPOTENT equated to ASYMPTOTIC", rule_r1),
    ("R2", "REGULATOR cancelled vs COHOMOLOGY", rule_r2),
    ("R3", "SCALE treated as invertible", rule_r3),
    ("R4", "MODULI x SCALE double limit swapped", rule_r4),
    ("R5", "UV cancelled vs IR (infty - infty)", rule_r5),
    ("R6", "on-shell / cohomology result used off-shell", rule_r6),
    ("R7", "ASYMPTOTIC chained as IDENTICAL", rule_r7),
    ("R8", "PROJECTOR multiplied as DIMENSIONLESS", rule_r8),
    ("R9", "GAUGE_VOLUME divided without FP determinant", rule_r9),
    ("R10", "log(ab) split / squaring without sheet index", rule_r10),
    ("R11", "sum order swapped across IDX_TOWER", rule_r11),
    ("R12", "boundary term dropped on open space", rule_r12),
    ("G", "unmapped tag change across a bridge (composition rule)", rule_generic),
]

UNCHECKED = [
    "EQ_ISO vs EQ_COHOMOLOGY where the text carries no explicit marker "
    "(isomorphism vs cohomology equality is a semantic distinction).",
    "EQ_IDENTICAL vs EQ_ASYMPTOTIC for plain '=' steps (no marker present).",
    "INF_SUM_ZETA replaced by its zeta-value (requires knowing a series was "
    "replaced by its analytic-continuation value).",
    "INF_MODULI_BOUNDARY read as a UV divergence (interpretive, not lexical).",
    "ONE_UNIT_CHOICE hidden inside a limit (requires dimensional analysis).",
    "ONE_PROJECTOR used as 1 without an explicit '= 1' / 'dimensionless' phrase.",
    "PHASE_GAUGE vs measurable relative phase (needs the physical setup).",
    "IDX_GAUGE_ORBIT summed unquotiented (needs quotient status of the sum).",
    "CTX_EXISTENCE_ONLY consumed where CTX_CONSTRUCTIVE is required "
    "(needs use-site analysis across paragraphs).",
    "CTX_COMMUTATOR_ORDER swaps not phrased as ordering changes "
    "(:AB: vs radial vs time ordering recognised only when stated).",
    "Zero-type (sec. 1 of the cheat sheet) mismatches inside the manuscript's "
    "own typed notation (mathsf Z records): the manuscript's registered "
    "checker (wst-typed-step-v1, sec. 11.1.4) owns that fragment; this "
    "scanner does not re-audit it.",
    "Any step spanning multiple lines/paragraphs: v0 scans line by line.",
    "Any symbol outside the declared lexicon of type_lint.py.",
]


def strip_comments(text):
    return re.sub(r"<!--.*?-->", "", text)


def scan_lines(lines):
    """Yield (lineno, rule_id, rule_name, tags, audit_class, witness, excerpt)."""
    flags = []
    for i, raw in enumerate(lines, start=1):
        line = strip_comments(raw)
        if not line.strip():
            continue
        tags = tags_of(line)
        if not tags:
            continue
        for rid, rname, fn in RULES:
            hit = fn(tags, line)
            if hit:
                cls, witness = hit
                excerpt = " ".join(line.split())[:180]
                flags.append((i, rid, rname, sorted(tags), cls, witness, excerpt))
                break  # one flag per line: first matching rule, cheat-sheet order
    return flags


def render_header(source_desc, n_lines, n_flagged_lines):
    out = []
    out.append("WST TYPE LINTER v0 -- static scan (scanner output, not findings "
               "about the mathematics)")
    out.append(f"source: {source_desc}")
    out.append(f"lines scanned: {n_lines}; lines flagged: {n_flagged_lines}")
    out.append("CALIBRATION: a flag means WITNESS OWED, not 'step disproved'. "
               "Supplying the named witness rehabilitates the step.")
    out.append("UNCHECKED (rules v0 cannot check statically -- listed, not skipped):")
    for u in UNCHECKED:
        out.append(f"  - {u}")
    out.append("-" * 72)
    return "\n".join(out)


def render_flags(flags):
    out = []
    for (lineno, rid, rname, tags, cls, witness, excerpt) in flags:
        out.append(f"LINE {lineno} | FLAG {rid}: {rname}")
        out.append(f"  tags: {' x '.join(tags)} | audit class: {cls} "
                   f"| witness owed: {witness}")
        fields, _missing = fiber_obligation(rid)
        if fields:
            out.append(f"  fiber-completion obligation (exact fields owed): "
                       f"{', '.join(fields)}")
        out.append(f"  text: {excerpt}")
    return "\n".join(out)


def lint_file(path):
    text = Path(path).read_text(encoding="utf-8")
    lines = text.splitlines()
    flags = scan_lines(lines)
    header = render_header(str(path), len(lines), len(flags))
    return header + "\n" + render_flags(flags) + "\n", flags


# --------------------------------------------------------------------------
# Self-test: fixture lines carry <!-- EXPECT-FLAG:Rn --> or <!-- CLEAN -->
# markers (stripped before scanning). Every planted violation must be
# flagged with its rule; no clean line may be flagged.
# --------------------------------------------------------------------------

FIXTURE = Path(__file__).with_name("self_test_fixture.md")


def self_test():
    lines = FIXTURE.read_text(encoding="utf-8").splitlines()
    expectations = []  # (lineno, kind, rule)
    for i, raw in enumerate(lines, start=1):
        m = re.search(r"<!--\s*EXPECT-FLAG:(\w+)\s*-->", raw)
        if m:
            expectations.append((i, "flag", m.group(1)))
        elif "<!-- CLEAN -->" in raw:
            expectations.append((i, "clean", None))
    flags = scan_lines(lines)
    by_line = {f[0]: f for f in flags}
    failures = []
    for (lineno, kind, rule) in expectations:
        if kind == "flag":
            if lineno not in by_line:
                failures.append(f"line {lineno}: expected flag {rule}, got none")
            elif by_line[lineno][1] != rule:
                failures.append(
                    f"line {lineno}: expected flag {rule}, got {by_line[lineno][1]}")
        else:
            if lineno in by_line:
                failures.append(
                    f"line {lineno}: expected CLEAN, got flag {by_line[lineno][1]}")
    n_flag_exp = sum(1 for e in expectations if e[1] == "flag")
    n_clean_exp = sum(1 for e in expectations if e[1] == "clean")
    print(f"self-test fixture: {FIXTURE}")
    print(f"planted violations: {n_flag_exp}; clean steps: {n_clean_exp}; "
          f"expectations checked: {len(expectations)}")
    if failures:
        print("SELF-TEST: FAIL")
        for f in failures:
            print("  " + f)
        return 1
    print("SELF-TEST: PASS (all planted violations flagged with the expected "
          "rule; all clean steps unflagged)")
    return 0


def main(argv):
    if "--self-test" in argv:
        return self_test()
    out_path = None
    rest = list(argv[1:])
    if "--out" in rest:
        i = rest.index("--out")
        out_path = rest[i + 1]
        del rest[i:i + 2]
    args = [a for a in rest if not a.startswith("--")]
    if len(args) != 1:
        print(__doc__)
        return 2
    report, flags = lint_file(args[0])
    if out_path:
        Path(out_path).write_text(report, encoding="utf-8")
        print(f"wrote {out_path}: {len(flags)} flagged lines")
    else:
        print(report)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
