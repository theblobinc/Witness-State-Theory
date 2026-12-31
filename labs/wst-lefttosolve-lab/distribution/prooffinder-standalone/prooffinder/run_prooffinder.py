"""Driver for the prooffinder engine v1.

Runs the decidability classifier over all 92 frontier leaves and the
ranked queue builder, and writes PROOFFINDER-QUEUE-<date>.json and
PROOFFINDER-QUEUE-<date>.md into challenges/hodge/.  The markdown is
written in full sentences: classification counts per route and per
category, the head of the ranked queue with its named probes, the
leverage picture, and an honest statement of what this engine can and
cannot do toward completing the tree.
"""

import argparse
import json
import os
import sys
from collections import Counter, defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import classifier
import probe_queue


def render_markdown(classified, queue_data, graph):
    counts = Counter(c["classification"] for c in classified)
    by_route = defaultdict(Counter)
    for c in classified:
        by_route[c["route"]][c["classification"]] += 1
    ledger_counts = Counter(c["ledger_class"] for c in classified)
    lines = []
    lines.append("# Prooffinder queue for the wp-hodge-conjecture tree")
    lines.append("")
    lines.append("This document is the output of the prooffinder engine, a streamlined proof-finding and proof-commit pipeline built over the reduction graph of the Open Math Agents wp-hodge-conjecture tree as imported into our tree. The engine classifies every one of the ninety-two frontier leaves by what kind of work could decide or discharge it, ranks that work into a single queue, and provides a commit pipeline that lands a proof artifact in the tree only when its qualification evidence meets an exact bar. Nothing in this document is a proof, and no classification in it is a claim about how hard a leaf truly is in any absolute sense: the classifications record what the ledger data, the statement shapes and the graph positions support, and leaves whose shape the data does not settle are marked unclassified with the reason stated.")
    lines.append("")
    lines.append("## Classification counts")
    lines.append("")
    lines.append("The ledger classification that the engine starts from divides the ninety-two leaves into %d leaves of class (i), which concern the shell's own analytic machinery, %d leaves of class (ii), which carry genuine geometric content, and %d leaves of class (iii), which are finite and computational in character." % (ledger_counts.get("i", 0), ledger_counts.get("ii", 0), ledger_counts.get("iii", 0)))
    lines.append("")
    for cat in classifier.CATEGORIES:
        lines.append("The engine classifies %d leaves as %s." % (counts.get(cat, 0), cat))
    lines.append("")
    for route in ("R1", "R2", "R3"):
        parts = ", ".join("%d %s" % (n, cat) for cat, n in sorted(by_route[route].items()))
        lines.append("On the %s route the classification is: %s." % (route, parts))
    lines.append("")
    lines.append("## The shared obstruction at the head of the queue")
    lines.append("")
    so = queue_data["shared_obstruction"]
    lines.append("The single highest-leverage shared obstruction in the frontier is the internal node %s, which lies on %d of the %d chains of the R3 route. It is not itself a frontier leaf, and no finite probe in this engine decides it. It is flagged at the head of the queue because any result that discharged it directly would remove the shared obstruction from more than three quarters of the R3 frontier at once, which makes it the highest-leverage target in the tree even though it is also among the hardest." % (so["node"], so["chains_through"], so["chains_total_r3"]))
    lines.append("")
    lines.append("## The head of the ranked queue")
    lines.append("")
    lines.append("The queue ranks exact-probe-definable leaves first, because a finite exact computation can settle them outright, then Lean-draftable leaves, then unclassified leaves, then shell-internal leaves, and core-bound leaves last. The first entries of the queue are:")
    lines.append("")
    for entry in queue_data["queue"][:15]:
        probe = entry["named_probe_or_strategy"] or "No finite probe or draft strategy is named for this leaf, because its classification does not admit one."
        lines.append("Rank %d: %s, on the %s route, classified %s, at cost class %s. %s" % (entry["rank"], entry["leaf"], entry["route"], entry["classification"], entry["estimated_cost_class"], probe))
        lines.append("")
    lines.append("## Leverage")
    lines.append("")
    lines.append("Leverage in this queue is a graph fact, not a difficulty judgement. A leaf that belongs to its route's cheapest root-closure set is marked as such, because the reduction graph shows that discharging that leaf, with the rest of its chain already closed, would close the root through that route. For the R3 route the queue also carries each leaf's dependency-set size from the shared-dependency analysis, whether the leaf is shielded by an already closed node on its chain, and whether it is independent of every other R3 leaf. The fact that a route's cheapest closing set has size one is a fact about the shape of the graph, not about difficulty: the single leaf in such a set is the self-similar core hypothesis that carries the route's remaining content, and the engine records it as core-bound rather than as an easy win.")
    lines.append("")
    lines.append("## What this engine can and cannot do")
    lines.append("")
    lines.append("The engine can classify and rank the whole frontier mechanically and reproducibly, name a concrete finite exact probe for every leaf whose content is finite, name a draft strategy for every bounded geometric leaf, keep the shared obstructions visible instead of treating the frontier as ninety-two independent problems, and land proof artifacts into the tree through a commit pipeline that refuses anything whose qualification evidence does not meet the bar. The engine cannot prove a core-bound leaf, cannot decide a shell-internal leaf except by proof inside the shell's own analytic model, and cannot turn a graph-shape fact into a difficulty fact. Completion of the tree to the Millennium statement would require discharging the core-bound leaves, which encode the conjecture's own content; the engine's contribution to that completion is to clear everything around the core that can be cleared exactly, to keep the core precisely identified, and to make every genuine discharge land in the tree with its receipts, so that the remaining distance is always measured honestly.")
    lines.append("")
    return "\n".join(lines)


def main(argv=None):
    ap = argparse.ArgumentParser(description="Prooffinder engine driver")
    ap.add_argument("--ledger", required=True)
    ap.add_argument("--graph", required=True)
    ap.add_argument("--r3-shared", default=None)
    ap.add_argument("--out-dir", required=True)
    ap.add_argument("--date-tag", default="20261231")
    args = ap.parse_args(argv)
    with open(args.ledger) as f:
        ledger_text = f.read()
    with open(args.graph) as f:
        graph = json.load(f)
    r3_data = None
    if args.r3_shared:
        with open(args.r3_shared) as f:
            r3_data = json.load(f)
    classified = classifier.classify_all(ledger_text, graph, args.r3_shared)
    queue_data = probe_queue.build_queue(classified, graph, r3_data)
    payload = {
        "problem": "wp-hodge-conjecture",
        "date_tag": args.date_tag,
        "leaf_count": len(classified),
        "classification_counts": dict(Counter(c["classification"] for c in classified)),
        "ledger_class_counts": dict(Counter(c["ledger_class"] for c in classified)),
        "classified": classified,
        "shared_obstruction": queue_data["shared_obstruction"],
        "queue": queue_data["queue"],
        "honesty_note": "Classifications and rankings are mechanical facts about ledger classes, statement shapes and graph positions. A classification is not a proof, a disproof, or an absolute difficulty measure. A proof commit is a qualified artifact with receipts for one named node, never a claim that the Millennium problem is solved.",
    }
    os.makedirs(args.out_dir, exist_ok=True)
    json_path = os.path.join(args.out_dir, "PROOFFINDER-QUEUE-%s.json" % args.date_tag)
    md_path = os.path.join(args.out_dir, "PROOFFINDER-QUEUE-%s.md" % args.date_tag)
    with open(json_path, "w") as f:
        json.dump(payload, f, indent=2, sort_keys=True)
    with open(md_path, "w") as f:
        f.write(render_markdown(classified, queue_data, graph))
    print(json.dumps({"leaf_count": len(classified),
                      "classification_counts": payload["classification_counts"],
                      "json": json_path, "md": md_path}, indent=2, sort_keys=True))
    return 0


if __name__ == "__main__":
    sys.exit(main())
