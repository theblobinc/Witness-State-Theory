"""Cheapest-closure layer over the OR-AND hypergraph.

Cost model (the Dijkstra layer of the scaffold): discharging a frontier
leaf costs 1; a proved node costs 0 and needs no leaves. For an open node,
each reduction is an AND hyperedge whose cost is the size of the union of
its children's cheapest leaf sets, and the node itself is an OR over its
reductions, taking the minimum. The cheapest leaf set of a node is the
smallest set of frontier leaves whose discharge closes the node.

Because every hyperedge points from a node to strictly longer names, the
hypergraph is a DAG and name-depth is a valid label-setting order: this
module evaluates the AND-OR generalisation of Dijkstra's algorithm in
decreasing depth order (deepest nodes first), which settles each node's
label exactly once, the same guarantee Dijkstra's ordering gives on an
ordinary graph. Sets are kept as frozensets and unioned explicitly, so
shared leaves below several children are counted once.
"""


def cheapest_closure(graph):
    """Return {node: {"cost": int, "leaves": [...], "via": rid or None}}."""
    nodes = graph["nodes"]
    result = {}
    for name in sorted(nodes, key=lambda n: -nodes[n]["depth"]):
        data = nodes[name]
        if data["state"] == "proved":
            result[name] = {"cost": 0, "leaves": [], "via": None}
        elif data["state"] == "closed":
            # Closed by a reduction whose children are all closed; the
            # cheapest such reduction still costs 0 leaves in total.
            best = None
            for red in data["reductions"]:
                s = frozenset()
                for c in red["children"]:
                    s = s | frozenset(result[c]["leaves"])
                if best is None or len(s) < len(best[0]):
                    best = (s, red["id"])
            result[name] = {"cost": 0, "leaves": sorted(best[0]),
                            "via": best[1]}
        elif data["state"] == "leaf":
            result[name] = {"cost": 1, "leaves": [name], "via": None}
        else:  # open internal node: OR over reductions, AND within each
            best = None
            for red in data["reductions"]:
                s = frozenset()
                for c in red["children"]:
                    s = s | frozenset(result[c]["leaves"])
                if best is None or len(s) < len(best[0]):
                    best = (s, red["id"])
            result[name] = {"cost": len(best[0]), "leaves": sorted(best[0]),
                            "via": best[1]}
    return result


def route_analysis(graph, cheapest):
    """Per-route (R1/R2/R3) cheapest closure of the root via that route.

    Forcing the root through one named reduction gives that route's leaf
    set: the union of the cheapest leaf sets of the reduction's children.
    Also reports the route's total frontier-leaf count for comparison.
    """
    nodes = graph["nodes"]
    root = graph["root"]
    routes = {}
    for red in nodes[root]["reductions"]:
        s = frozenset()
        for c in red["children"]:
            s = s | frozenset(cheapest[c]["leaves"])
        frontier = [n for n in graph["leaves"]
                    if nodes[n]["route"] == red["id"]]
        routes[red["id"]] = {
            "cost": len(s),
            "leaves": sorted(s),
            "children": red["children"],
            "frontier_leaves_in_route": len(frontier),
        }
    return routes


def cheapest_chain(graph, cheapest, start=None):
    """Trace the chosen reductions from `start` (default: the root) down
    to frontier leaves, as a list of (node, via) steps in breadth order."""
    nodes = graph["nodes"]
    start = start or graph["root"]
    seen, order, queue = set(), [], [start]
    while queue:
        n = queue.pop(0)
        if n in seen:
            continue
        seen.add(n)
        via = cheapest[n]["via"]
        order.append({"node": n, "via": via,
                      "cost": cheapest[n]["cost"]})
        if via:
            for red in nodes[n]["reductions"]:
                if red["id"] == via:
                    queue.extend(red["children"])
    return order
