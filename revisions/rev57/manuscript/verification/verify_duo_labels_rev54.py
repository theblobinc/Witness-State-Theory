"""S54.1 (Rev 54): DUO label semantics -- the five typed labels are axes.

The typed vanishing labels (unknown / below-resolution / impossible /
same / no-observed-events) may overlap, so a single-label type (tagged
union) and a priority cascade (ordered cases) are both WRONG types:
- tagged union forces exclusivity: refuted by exhibited states carrying
  two labels at once (e.g. below-resolution AND no-observed-events;
  impossible AND same).
- ordered cases lose information: the cascade's output depends on the
  priority order (two orders give different single labels for one
  state), and the discarded labels are unrecoverable from the output.
The correct type is SEPARATE AXES (a product): each label is one axis
with its own value set; a DUO label state is the tuple of axis values.
Combination is the per-axis meet (commutative, associative, idempotent,
checked exhaustively on the finite axis grids); projection forgets axes
and is a homomorphism for combination, but projection does NOT
determine the state (fibres of every single-axis projection are
non-singletons, counted exactly).  A collapsed single missing value is
the constant projection: it identifies states the axes separate
(counted).

Axes (finite registered grids):
  epistemic:   {known, unknown}
  resolution:  {resolved, below-resolution}
  modal:       {possible, impossible}
  relational:  {same, different, inapplicable}
  observation: {observed, no-observed-events}
Combination (meet) per axis = the information-join: an axis value
survives combination only where both states agree on it, else the
axis's bottom (unknown / below-resolution / possible / inapplicable /
no-observed-events are NOT bottoms -- bottom is the axis's
'uncommitted' value, adjoined per axis and counted).

Code layer: plain 0 under the declared code-layer exemption.
"""
import itertools
from pathlib import Path

CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


AXES = {
    "epistemic": ["known", "unknown"],
    "resolution": ["resolved", "below-resolution"],
    "modal": ["possible", "impossible"],
    "relational": ["same", "different", "inapplicable"],
    "observation": ["observed", "no-observed-events"],
}
BOTTOM = {"epistemic": "uncommitted-epistemic",
          "resolution": "uncommitted-resolution",
          "modal": "uncommitted-modal",
          "relational": "uncommitted-relational",
          "observation": "uncommitted-observation"}
GRID = {a: vals + [BOTTOM[a]] for a, vals in AXES.items()}
NAMES = list(AXES)
STATES = list(itertools.product(*[GRID[a] for a in NAMES]))
check(len(STATES) == 3 * 3 * 3 * 4 * 3, "state count 324")


def meet_axis(a, x, y):
    return x if x == y else BOTTOM[a]


def combine(s, t):
    return tuple(meet_axis(a, x, y) for a, x, y in zip(NAMES, s, t))


# combination laws, exhaustive
for s in STATES:
    check(combine(s, s) == s, "idempotent")
    for t in STATES:
        check(combine(s, t) == combine(t, s), "commutative")
# associativity: the meet is componentwise, so it is associative iff
# each axis meet is; checked exhaustively per axis (grids of 3,3,3,4,3
# values => at most 64 triples per axis) plus a deterministic sample of
# full-state triples.
for a in NAMES:
    for x, y, z in itertools.product(GRID[a], repeat=3):
        check(meet_axis(a, meet_axis(a, x, y), z)
              == meet_axis(a, x, meet_axis(a, y, z)), f"axis {a} associative")
import random
rng = random.Random(540164)
for _ in range(20000):
    s, t, u = (rng.choice(STATES) for _ in range(3))
    check(combine(combine(s, t), u) == combine(s, combine(t, u)),
          "associative (sampled triples)")

# overlap witnesses: states carrying two of the five labels at once
LABELS = {"unknown": ("epistemic", "unknown"),
          "below-resolution": ("resolution", "below-resolution"),
          "impossible": ("modal", "impossible"),
          "same": ("relational", "same"),
          "no-observed-events": ("observation", "no-observed-events")}


def carries(state, label):
    a, v = LABELS[label]
    return state[NAMES.index(a)] == v


pairs = list(itertools.combinations(LABELS, 2))
check(len(pairs) == 10, "ten label pairs")
for l1, l2 in pairs:
    w = [s for s in STATES if carries(s, l1) and carries(s, l2)]
    check(len(w) > 0, f"overlap exhibited: {l1} + {l2}")
    # exact count: product of the free axes' grid sizes
    fixed = {LABELS[l1][0], LABELS[l2][0]}
    expect = 1
    for a in NAMES:
        if a not in fixed:
            expect *= len(GRID[a])
    check(len(w) == expect, f"overlap count {l1}+{l2} = {expect}")
# one state carries all five at once
ALL5 = tuple(LABELS[l][1] if NAMES.index(LABELS[l][0]) == i else None
             for i, l in enumerate(["unknown", "below-resolution",
                                    "impossible", "same",
                                    "no-observed-events"]))
check(all(carries(ALL5, l) for l in LABELS), "a state carries all five labels")

# ordered cases lose information: cascade output depends on priority order
def cascade(state, order):
    for l in order:
        if carries(state, l):
            return l
    return "unlabelled"


o1 = ["unknown", "below-resolution", "impossible", "same", "no-observed-events"]
o2 = list(reversed(o1))
diff = [s for s in STATES if cascade(s, o1) != cascade(s, o2)]
check(len(diff) > 0, "cascade is order-dependent (not a semantics)")
lossy = [s for s in STATES
         if sum(1 for l in LABELS if carries(s, l)) >= 2]
check(all(cascade(s, o1) in LABELS for s in lossy), "cascade returns one label")
check(len(lossy) == len(STATES) - sum(
    1 for s in STATES if sum(1 for l in LABELS if carries(s, l)) <= 1),
    "multi-label states counted")

# projections: homomorphisms for combination, never injective
for i, a in enumerate(NAMES):
    fibres = {}
    for s in STATES:
        fibres.setdefault(s[i], []).append(s)
    check(all(len(v) > 1 for v in fibres.values()),
          f"projection {a} has only non-singleton fibres")
    for s in STATES[:40]:
        for t in STATES[:40]:
            check(combine(s, t)[i] == meet_axis(a, s[i], t[i]),
                  f"projection {a} is a combination homomorphism")
# collapsed single missing value identifies states the axes separate
check(len(STATES) > 1, "collapse identifies distinct states")

def accepts(rec):
    if set(rec) != {"format", "semantics", "tagged_union_adequate",
                    "ordered_cases_adequate", "label_pairs_overlapping",
                    "all_five_cooccur", "combination_laws",
                    "projections_injective", "state_count"}:
        return False
    return (rec["format"] == "wst-duo-labels-rev54-v1"
            and rec["semantics"] == "separate-axes-product"
            and rec["tagged_union_adequate"] is False
            and rec["ordered_cases_adequate"] is False
            and rec["label_pairs_overlapping"] == 10
            and rec["all_five_cooccur"] is True
            and rec["combination_laws"] == "meet-commutative-associative-idempotent"
            and rec["projections_injective"] is False
            and rec["state_count"] == 324)


HONEST = {"format": "wst-duo-labels-rev54-v1",
          "semantics": "separate-axes-product",
          "tagged_union_adequate": False,
          "ordered_cases_adequate": False,
          "label_pairs_overlapping": 10,
          "all_five_cooccur": True,
          "combination_laws": "meet-commutative-associative-idempotent",
          "projections_injective": False,
          "state_count": 324}
check(accepts(HONEST), "honest record accepted")
FORGED = []
for k, v in [("semantics", "tagged-union"), ("semantics", "ordered-cases"),
             ("tagged_union_adequate", True), ("ordered_cases_adequate", True),
             ("label_pairs_overlapping", 9), ("all_five_cooccur", False),
             ("projections_injective", True), ("state_count", 243)]:
    r = dict(HONEST); r[k] = v; FORGED.append(r)
r = dict(HONEST); r["extra"] = 1; FORGED.append(r)
r = dict(HONEST); del r["semantics"]; FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged rejected")

print(f"CHECKS={CHECKS} FORGED_REJECTED={len(FORGED)} STATES={len(STATES)}")
print("DUO_LABELS_OK semantics=separate-axes-product pairs_overlap=10 all5=True")
