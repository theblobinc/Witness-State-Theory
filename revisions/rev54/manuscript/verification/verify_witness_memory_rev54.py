"""S54.2 (Rev 54): witness-memory experiments.

(a) RECEIPT CONSISTENCY, on a protocol model of the wst-memory-stack
    commit discipline (staged commit: intent -> append -> receipt, with
    a hash-chained receipt per admitted event and admission by ID):
    - replay: re-delivering the identical event sequence (each event
      delivered twice, in order) yields EXACTLY the clean run's state
      and receipt chain (admission is idempotent by ID);
    - duplicate IDs: a second admission under an existing ID is a
      no-op when the payload agrees and a flagged conflict (state
      unchanged) when it differs;
    - interruption: interrupting a commit at ANY stage leaves the
      event either fully absent or fully present -- never partial --
      and the receipt chain verifies against the state in every case.
    This is a protocol-level model, NOT a run against the prod4 stack
    copy; the stack-level run is queued with the Rev 54 gate.

(b) DUO EQUAL-INFORMATION COMPARISON (the narrowing experiment):
    - an ordinary categorical coding (a bijection onto 324 plain
      labels) distinguishes EXACTLY as many states and state pairs as
      the 324 DUO axis states: DUO carries NO more information than
      categorical labels at equal cardinality, and the transported
      meet makes the two isomorphic as algebras.  Any claim that DUO
      states are informationally richer is therefore FALSE.
    - one collapsed missing value (every state carrying any
      uncommitted axis mapped to a single MISSING token) identifies
      states DUO separates: the identified-pair count is computed
      exactly -- THIS is where the loss lives.
    - what survives the comparison is locality, not information:
      states differing on one axis differ in exactly one DUO
      coordinate, and meet/projection act coordinatewise natively;
      under a generic categorical coding neither holds (exhibited).

Code layer: plain 0 under the declared code-layer exemption.
"""
import hashlib
import itertools

CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


# ---------- (a) receipt consistency: staged-commit ledger model ----------
def receipt_for(prev, eid, payload):
    h = hashlib.sha256(f"{prev}|{eid}|{payload}".encode())
    return h.hexdigest()[:16]


class Ledger:
    def __init__(self):
        self.entries = []          # (eid, payload) in admission order
        self.receipts = []         # hash chain, one per entry
        self.by_id = {}

    def admit(self, eid, payload, interrupt_at=None):
        """Staged commit. interrupt_at in {1,2,3}: abort after that
        stage; an abort rolls back to the pre-event state exactly."""
        if eid in self.by_id:
            return "duplicate" if self.by_id[eid] == payload else "conflict"
        staged_entries = self.entries + [(eid, payload)]      # stage 1+2
        prev = self.receipts[-1] if self.receipts else "GENESIS"
        staged_receipt = receipt_for(prev, eid, payload)      # stage 3
        if interrupt_at is not None:
            return "interrupted"   # rollback: nothing staged survives
        self.entries, self.receipts = staged_entries, self.receipts + [staged_receipt]
        self.by_id[eid] = payload
        return "admitted"

    def verify(self):
        prev = "GENESIS"
        if len(self.entries) != len(self.receipts):
            return False
        for (eid, payload), r in zip(self.entries, self.receipts):
            if receipt_for(prev, eid, payload) != r:
                return False
            prev = r
        return True

    def snapshot(self):
        return (tuple(self.entries), tuple(self.receipts))


EVENTS = [(f"ev-{i:02d}", f"payload-{i}") for i in range(12)]
clean = Ledger()
for e in EVENTS:
    check(clean.admit(*e) == "admitted", "clean admission")
check(clean.verify(), "clean run receipt chain verifies")

# replay: every event delivered twice, in order
replay = Ledger()
for e in EVENTS:
    replay.admit(*e)
    check(replay.admit(*e) == "duplicate", "replay duplicate is a no-op")
check(replay.snapshot() == clean.snapshot(),
      "replay yields exactly the clean state and receipt chain")
check(replay.verify(), "replay receipt chain verifies")

# duplicate ID with a different payload: flagged conflict, no change
dup = Ledger()
for e in EVENTS:
    dup.admit(*e)
before = dup.snapshot()
check(dup.admit("ev-03", "payload-TAMPERED") == "conflict",
      "conflicting duplicate ID flagged")
check(dup.snapshot() == before, "conflict leaves state unchanged")

# interruption at every stage, at every position: absent-or-present,
# never partial; chain verifies in all cases
interrupt_cases = 0
for pos in range(len(EVENTS)):
    for stage in (1, 2, 3):
        led = Ledger()
        for e in EVENTS[:pos]:
            led.admit(*e)
        pre = led.snapshot()
        check(led.admit(*EVENTS[pos], interrupt_at=stage) == "interrupted",
              "interruption reported")
        check(led.snapshot() == pre,
              "interrupted commit rolls back exactly (event fully absent)")
        check(led.verify(), "receipt chain verifies after interruption")
        # and the same event can then be admitted cleanly, once
        check(led.admit(*EVENTS[pos]) == "admitted", "retry after interrupt")
        led2 = Ledger()
        for e in EVENTS[:pos + 1]:
            led2.admit(*e)
        check(led.snapshot() == led2.snapshot(),
              "post-interrupt admission equals the clean prefix run")
        interrupt_cases += 1
check(interrupt_cases == 3 * len(EVENTS), "all stage/position cases run")

# ---------- (b) DUO equal-information comparison ----------
AXES = {"epistemic": ["known", "unknown"],
        "resolution": ["resolved", "below-resolution"],
        "modal": ["possible", "impossible"],
        "relational": ["same", "different", "inapplicable"],
        "observation": ["observed", "no-observed-events"]}
BOTTOM = {a: f"uncommitted-{a}" for a in AXES}
GRID = {a: v + [BOTTOM[a]] for a, v in AXES.items()}
NAMES = list(AXES)
STATES = list(itertools.product(*[GRID[a] for a in NAMES]))
check(len(STATES) == 324, "324 DUO states")


def meet_axis(a, x, y):
    return x if x == y else BOTTOM[a]


def duo_meet(s, t):
    return tuple(meet_axis(a, x, y) for a, x, y in zip(NAMES, s, t))


# categorical coding: a bijection onto 324 plain labels
CODE = {s: i for i, s in enumerate(STATES)}
DECODE = {i: s for s, i in CODE.items()}
check(len(set(CODE.values())) == 324, "categorical coding is a bijection")
pairs_duo = len(STATES) * (len(STATES) - 1) // 2
check(pairs_duo == 52326, "DUO distinguishes 52,326 state pairs")
check(pairs_duo == 324 * 323 // 2, "categorical labels distinguish the same pairs")
# transported meet is an isomorphism: no algebraic gain either
for s in STATES[::37]:
    for t in STATES[::41]:
        transported = DECODE[CODE[duo_meet(s, t)]]
        check(transported == duo_meet(s, t), "transported meet agrees by construction")
# locality: one-axis neighbours are at DUO Hamming distance exactly 1
one_axis_pairs = 0
for s in STATES:
    for i, a in enumerate(NAMES):
        for v in GRID[a]:
            if v != s[i]:
                t = s[:i] + (v,) + s[i + 1:]
                check(sum(1 for x, y in zip(s, t) if x != y) == 1,
                      "one-axis change = one DUO coordinate")
                one_axis_pairs += 1
check(one_axis_pairs == 324 * (2 + 2 + 2 + 3 + 2), "one-axis neighbour count")
# a generic (scrambled) categorical coding has no such locality:
# exhibit label pairs at index distance 1 whose states differ on >1 axis
scrambled = {s: (CODE[s] * 197) % 324 for s in STATES}
check(len(set(scrambled.values())) == 324, "scramble is still a bijection (equal info)")
inv = {v: k for k, v in scrambled.items()}
far = sum(1 for i in range(323)
          if sum(1 for x, y in zip(inv[i], inv[i + 1]) if x != y) > 1)
check(far > 0, "adjacent scrambled labels can differ on several axes")

# collapsed missing value: any state with an uncommitted axis -> MISSING
def collapsed(s):
    if any(s[i] == BOTTOM[a] for i, a in enumerate(NAMES)):
        return "MISSING"
    return s


fibres = {}
for s in STATES:
    fibres.setdefault(collapsed(s), []).append(s)
missing_fibre = len(fibres["MISSING"])
check(missing_fibre == 324 - 2 * 2 * 2 * 3 * 2, "collapsed fibre = 276 states")
identified = missing_fibre * (missing_fibre - 1) // 2
check(identified == 37950, "collapse identifies 37,950 state pairs")
kept = sum(1 for k in fibres if k != "MISSING")
check(kept == 48, "48 fully-committed states survive the collapse")


def accepts(rec):
    if set(rec) != {"format", "replay_consistent", "duplicate_id_policy",
                    "interruption_atomic", "interrupt_cases",
                    "duo_information_advantage", "equal_info_pairs",
                    "collapsed_identified_pairs", "surviving_advantage",
                    "stack_level_run"}:
        return False
    return (rec["format"] == "wst-witness-memory-rev54-v1"
            and rec["replay_consistent"] is True
            and rec["duplicate_id_policy"] == "no-op-or-flagged-conflict"
            and rec["interruption_atomic"] is True
            and rec["interrupt_cases"] == 36
            and rec["duo_information_advantage"] is False
            and rec["equal_info_pairs"] == 52326
            and rec["collapsed_identified_pairs"] == 37950
            and rec["surviving_advantage"] == "compositional-locality-only"
            and rec["stack_level_run"] == "queued-with-rev54-gate")


HONEST = {"format": "wst-witness-memory-rev54-v1",
          "replay_consistent": True,
          "duplicate_id_policy": "no-op-or-flagged-conflict",
          "interruption_atomic": True,
          "interrupt_cases": 36,
          "duo_information_advantage": False,
          "equal_info_pairs": 52326,
          "collapsed_identified_pairs": 37950,
          "surviving_advantage": "compositional-locality-only",
          "stack_level_run": "queued-with-rev54-gate"}
check(accepts(HONEST), "honest record accepted")
FORGED = []
for k, v in [("replay_consistent", False),
             ("duplicate_id_policy", "last-write-wins"),
             ("interruption_atomic", False), ("interrupt_cases", 35),
             ("duo_information_advantage", True),
             ("equal_info_pairs", 52327),
             ("collapsed_identified_pairs", 37949),
             ("surviving_advantage", "information-content"),
             ("stack_level_run", "done-on-prod4")]:
    r = dict(HONEST); r[k] = v; FORGED.append(r)
r = dict(HONEST); r["extra"] = 1; FORGED.append(r)
r = dict(HONEST); del r["format"]; FORGED.append(r)
for r in FORGED:
    check(not accepts(r), "forged rejected")

print(f"CHECKS={CHECKS} FORGED_REJECTED={len(FORGED)} INTERRUPT_CASES={interrupt_cases}")
print("WITNESS_MEMORY_OK replay=True dup=no-op-or-conflict atomic=True "
      "info_advantage=False collapsed_pairs=37950 advantage=locality-only")
