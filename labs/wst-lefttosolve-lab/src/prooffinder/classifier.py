"""Decidability classifier for the 92 frontier leaves of the
wp-hodge-conjecture reduction tree.

The classifier is a mechanical, evidence-recording pass.  It reads the
what's-left ledger (REMAINING-20261230.md), which carries, for every
frontier leaf, the ledger class assigned on Dec 30, 2026 -- (i) shell
analytic/encoding, (ii) genuine geometric content, (iii) finite /
computational -- together with the leaf's full statement text and a
character note.  It combines that with the leaf's position in the
reduction graph (REDUCTION-GRAPH-20261230.json) and, for the R3 route,
the shared-dependency analysis (R3-SHARED-DEPENDENCIES-20261231.json).

Classification categories (exactly the four named categories, plus an
explicit UNCLASSIFIED state for leaves whose shape the data does not
settle -- the classifier never invents a classification):

- EXACT-PROBE-DEFINABLE: a finite exact probe can decide or discharge
  the leaf.  Assigned to ledger class (iii) leaves only: finite
  dimensional linear algebra over Q or C, Farkas alternatives and rank
  counts, with no quantification over the geometry of varieties.
- LEAN-DRAFTABLE: a self-contained Lean statement / proof attempt can
  be generated from the leaf's verbatim statement and sent to fleet
  qualification.  Assigned to ledger class (ii) leaves whose statement
  carries an explicit finite band (a numeric bound on the ambient
  dimension index) and which do not have the core shape below.  The
  band does not make the leaf finite -- it makes the draft attempt
  well-scoped; qualification is decided only by the fleet compile,
  axiom audit and sorryAx check in the commit pipeline.
- CORE-BOUND: the leaf encodes the route's core difficulty.  Assigned
  to ledger class (ii) leaves that either (a) are the sole remaining
  leaf on a route's cheapest root-closure chain in the reduction
  graph, or (b) have the period-vanishing shape: the statement
  quantifies over all smooth projective varieties in the shell's sense,
  assumes that every test period of a cycle vanishes, and concludes
  that an algebraic / small-support cycle exists.  That shape is the
  Hodge-type content of the conjecture itself, restated at leaf scale.
- SHELL-INTERNAL: decidable only by proof inside the OMA shell's own
  analytic model.  Assigned to ledger class (i) leaves: statements
  about the shell's own machinery (chains, periods, ambient forms,
  neighbourhoods, de Rham representation in the shell).

Every classification records its evidence: the ledger class, the
character note, the statement features that fired the rule, and the
graph position.  No classification is a proof, a disproof, or a
difficulty measure.
"""

import json
import re

CATEGORIES = [
    "EXACT-PROBE-DEFINABLE",
    "LEAN-DRAFTABLE",
    "CORE-BOUND",
    "SHELL-INTERNAL",
    "UNCLASSIFIED",
]

LEAF_HEADER = re.compile(r"^#### `([^`]+)`\s*$", re.M)
CLASS_LINE = re.compile(r"^- Class: \((i|ii|iii)\)", re.M)
CHARACTER_LINE = re.compile(r"^- Character: (.+)$", re.M)
LEAN_BLOCK = re.compile(r"```lean\n(.*?)```", re.S)
BAND = re.compile(r"[≤<]\s*\d{2,}")
PERIOD_VANISHING = re.compile(r"period\s+\S+\s+\S+\s*=\s*0")


def parse_ledger(text):
    """Parse REMAINING-20261230.md into per-leaf records."""
    leaves = []
    parts = LEAF_HEADER.split(text)
    # parts: [prelude, name1, body1, name2, body2, ...]
    for i in range(1, len(parts) - 1, 2):
        name, body = parts[i], parts[i + 1]
        cls = CLASS_LINE.search(body)
        char = CHARACTER_LINE.search(body)
        block = LEAN_BLOCK.search(body)
        leaves.append({
            "leaf": name,
            "ledger_class": cls.group(1) if cls else None,
            "character": char.group(1).strip() if char else "",
            "def_text": block.group(1).strip() if block else "",
        })
    return leaves


def route_of(name):
    m = re.search(r"\.(R[123])\.", name + ".")
    return m.group(1) if m else "root"


def cheapest_route_leaves(graph):
    """Map leaf name -> route whose cheapest root-closure set contains it."""
    out = {}
    for route, info in (graph.get("routes") or {}).items():
        for leaf in info.get("leaves") or []:
            out[leaf] = route
    root = (graph.get("open_nodes_cheapest") or {}).get(graph.get("root", {}).get("name", "wp-hodge-conjecture"))
    return out


def probe_name_for(record):
    text = (record["character"] + " " + record["def_text"]).lower()
    if "farkas" in text:
        return "Exact Farkas-alternative probe over Q: extract the leaf's finite linear system, decide the alternative exactly with rational arithmetic, and record the Farkas certificate (or the feasible point) as the receipt."
    if "rank" in text or "dependent" in text or "independent" in text:
        return "Exact rank and dependence probe over Q: build the leaf's finite period / test-form matrix, compute its exact rational rank and nullspace, and record ranks and a nullspace basis as the receipt."
    if "fin" in text or "finite" in text:
        return "Finite enumeration and exact rational linear-algebra probe: enumerate the leaf's finite index set, solve its linear conditions exactly over Q, and record the solution set (or the exact obstruction) as the receipt."
    return "Finite exact linear-system probe over Q: extract the leaf's finite system of rational linear conditions, solve it exactly, and record the solution or the exact inconsistency certificate as the receipt."


def draft_strategy_for(record):
    return ("Extract the leaf's statement verbatim from its parent reduction file, "
            "generate a self-contained Lean draft in the shell's namespace at the "
            "leaf's stated finite band, attempt the proof with shell lemmas only, "
            "and send the draft to fleet qualification (compile rc 0, axiom audit, "
            "sorryAx absent) through the commit pipeline. A draft is not a proof "
            "until that qualification receipt exists.")


def classify_leaf(record, cheapest_map, r3_info):
    name = record["leaf"]
    cls = record["ledger_class"]
    def_text = record["def_text"]
    evidence = {
        "ledger_class": cls,
        "character": record["character"],
        "route": route_of(name),
        "in_route_cheapest_closing_set": name in cheapest_map,
        "has_finite_band": bool(BAND.search(def_text)),
        "has_period_vanishing_shape": bool(PERIOD_VANISHING.search(def_text))
            and "SmoothProj" in def_text and "∃" in def_text,
        "def_text_chars": len(def_text),
    }
    if name in (r3_info or {}):
        evidence["r3_dependency_set_size"] = len(r3_info[name])
        evidence["r3_shielded"] = name in R3_SHIELDED
        evidence["r3_independent"] = name in R3_INDEPENDENT
    if cls is None:
        return "UNCLASSIFIED", "The ledger entry carries no class line, so no classification rule can fire.", evidence, None
    if cls == "iii":
        return "EXACT-PROBE-DEFINABLE", "Ledger class (iii): finite / computational content with no quantification over the geometry of varieties.", evidence, probe_name_for(record)
    if cls == "i":
        return "SHELL-INTERNAL", "Ledger class (i): a statement about the shell's own analytic machinery; decidable only by proof inside that model.", evidence, None
    # cls == "ii": genuine geometric content
    if name in cheapest_map:
        return "CORE-BOUND", "Ledger class (ii) and the sole remaining leaf on its route's cheapest root-closure chain in the reduction graph: the leaf carries the route's remaining core content.", evidence, None
    if evidence["has_period_vanishing_shape"]:
        return "CORE-BOUND", "Ledger class (ii) with the period-vanishing shape: universal quantification over smooth projective varieties, vanishing of all test periods as hypothesis, existence of a cycle as conclusion. That is the conjecture's core shape at leaf scale.", evidence, None
    if evidence["has_finite_band"]:
        return "LEAN-DRAFTABLE", "Ledger class (ii) with an explicit finite band in the statement and no core shape detected: a well-scoped Lean draft attempt can be generated and sent to fleet qualification.", evidence, draft_strategy_for(record)
    return "UNCLASSIFIED", "Ledger class (ii) geometric content, but the statement has neither the detected core shape nor an explicit finite band, so the data held does not settle a category.", evidence, None


R3_SHIELDED = set()
R3_INDEPENDENT = set()


def load_r3(path):
    global R3_SHIELDED, R3_INDEPENDENT
    try:
        with open(path) as f:
            data = json.load(f)
    except (OSError, ValueError):
        return {}
    r3 = data.get("r3") or {}
    R3_SHIELDED = set((r3.get("shielded_leaves") or {}).keys())
    R3_INDEPENDENT = set(r3.get("independent_leaves") or [])
    return r3.get("dependency_sets") or {}


def classify_all(ledger_text, graph, r3_path=None):
    records = parse_ledger(ledger_text)
    cheapest_map = cheapest_route_leaves(graph)
    r3_info = load_r3(r3_path) if r3_path else {}
    out = []
    for rec in records:
        category, reason, evidence, probe = classify_leaf(rec, cheapest_map, r3_info)
        out.append({
            "leaf": rec["leaf"],
            "route": route_of(rec["leaf"]),
            "ledger_class": rec["ledger_class"],
            "character": rec["character"],
            "classification": category,
            "classification_reason": reason,
            "evidence": evidence,
            "named_probe_or_strategy": probe,
        })
    return out
