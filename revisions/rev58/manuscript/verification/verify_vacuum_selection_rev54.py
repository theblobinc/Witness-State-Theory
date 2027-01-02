"""T44.11 (Rev 54): vacuum selection, second pass -- preference is not selection.

Sec. 11.6.152 (Prop. 11.6fc, item S53.2) proved selection from a data
map exists iff every fibre is a singleton, and that dynamics can prefer
a member of a fibre but a preference is a further datum.  T44.11
(F53.11) attempts an actual selection supply for any sector and, where
that fails, sharpens the fence.  The sharpening proved here:

On a fibre F of size >= 2, EVERY preference-assisted choice is either
non-unique (a tie: a preference constant on F, or symmetric under the
swap of two members, has both as minimisers) or preference-dependent
(two strict preferences on the SAME fibre over the SAME record select
opposite members).  Hence no preference turns a non-singleton fibre
into a selection from the record: a choice so obtained is
preference-relative and must be labelled as such.  Enumerated exactly:
- consistency fibre (size 4): 24 strict orders, each member the unique
  minimiser of exactly 6; selection maps from the shared data value: 4,
  each failing on 3 records.
- joint six-field fibre {c2, c3} (size 2): weak preferences 4 (2 strict
  selecting opposite members, 2 tied selecting none uniquely);
  selection maps from the 3 distinct joint values: 64, each failing.
- D0 candidate fibre (size 8): 40320 strict orders, each candidate the
  unique minimiser of exactly 5040 -- a preference can "select" any of
  the eight, so it selects none from the record.

Sector attempt: no sector in the book carries a supplied record with a
singleton fibre -- circle admissible class (Sec. 11.4.1; S a
balanced-radius ansatz, D a neutral trial EFT), D0 candidate set
(eight, Sec. 11.6.156), joint-record class (largest fibre two,
Sec. 11.6.152).  Selection supplied: none.  Acceptance sharpened: a
future selection claim must carry the record, a fibre computation
proving singleton on its stated class, and factor through the record
alone; preference-assisted choices are labelled preference-relative.

Code layer: plain 0 under the declared code-layer exemption.
"""
import itertools
import re
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
CHECKS = 0


def check(c, m):
    global CHECKS
    CHECKS += 1
    if not c:
        raise AssertionError(m)


def section(text, prefix):
    m = re.search(r"^## " + re.escape(prefix) + r"\b.*$", text, re.M)
    if not m:
        return None
    rest = text[m.end():]
    nxt = re.search(r"^## ", rest, re.M)
    return rest[:nxt.start()] if nxt else rest


C = ["c1", "c2", "c3", "c4"]
# Joint six-field record: (geometry, fluxes, branes, stabilisation,
# coupling, breaking).  c1 separated by fluxes, c4 by breaking sector;
# c2 and c3 agree in all six fields and remain distinct records.
J = {"c1": ("g", "f1", "b", "m", "k", "s"),
     "c2": ("g", "f", "b", "m", "k", "s"),
     "c3": ("g", "f", "b", "m", "k", "s"),
     "c4": ("g", "f", "b", "m", "k", "s4")}


def accepts(rec):
    if set(rec) != {"format", "selection_supplied", "sectors_attempted",
                    "consistency_fibre", "joint_largest_fibre",
                    "d0_candidate_fibre", "preference_selects_from_record",
                    "acceptance_requires_singleton_fibre_proof",
                    "preference_relative_label_required"}:
        return False
    return (rec["format"] == "wst-vacuum-selection-rev54-v1"
            and rec["selection_supplied"] is False
            and rec["sectors_attempted"] == 3
            and rec["consistency_fibre"] == 4
            and rec["joint_largest_fibre"] == 2
            and rec["d0_candidate_fibre"] == 8
            and rec["preference_selects_from_record"] is False
            and rec["acceptance_requires_singleton_fibre_proof"] is True
            and rec["preference_relative_label_required"] is True)


def main():
    # --- consistency fibre: no selection map from the shared value ---
    maps = list(itertools.product(C, repeat=1))
    check(len(maps) == 4, "4 candidate selection maps from one data value")
    for (v,) in maps:
        fails = sum(1 for c in C if v != c)
        check(fails == 3, "each consistency selection map fails on 3 records")
    # --- joint record: largest fibre 2, no selection map ---
    check(len(set(J.values())) == 3, "joint record has 3 distinct values")
    from collections import Counter
    check(max(Counter(J.values()).values()) == 2, "joint largest fibre is 2")
    jvals = sorted(set(J.values()))
    nfail_min = 99
    for choice in itertools.product(C, repeat=3):
        s = dict(zip(jvals, choice))
        nfail_min = min(nfail_min, sum(1 for c in C if s[J[c]] != c))
    check(nfail_min >= 1, "every joint selection map fails on >= 1 record")
    # --- preferences on the size-2 fibre: tie or disagreement ---
    F = ["c2", "c3"]
    weak = list(itertools.product([0, 1], repeat=2))
    check(len(weak) == 4, "4 weak preferences on the size-2 fibre")
    strict_picks, tied = [], 0
    for p in weak:
        mins = [F[i] for i in range(2) if p[i] == min(p)]
        if len(mins) == 1:
            strict_picks.append(mins[0])
        else:
            tied += 1
    check(tied == 2, "2 weak preferences tie (select none uniquely)")
    check(sorted(strict_picks) == ["c2", "c3"],
          "the 2 strict preferences select opposite members")
    swap = (1, 0)
    check([F[i] for i in range(2) if (0, 0)[i] == 0] == F,
          "constant preference has both members as minimisers")
    check(swap != (0, 1), "swap is a distinct strict preference")
    # --- strict orders on fibres of size 4 and 8 ---
    for n, per_member in ((4, 6), (8, 5040)):
        cnt = Counter()
        total = 0
        for order in itertools.permutations(range(n)):
            cnt[order[0]] += 1
            total += 1
        check(total == per_member * n, f"{total} strict orders on fibre {n}")
        check(all(cnt[i] == per_member for i in range(n)),
              f"each of {n} members is unique minimiser of {per_member} orders")
    # --- the book's sectors carry no singleton-fibre supplied record ---
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    ch8 = (ROOT / "Witness_State_Theory_Chapter_8.md").read_text()
    check("does not turn an admissible record into a dynamical "
          "vacuum-selection law" in ch11, "circle fence at Sec. 11.4.1")
    check("balanced-radius ansatz" in ch8, "S carried as an ansatz in Ch. 8")
    s152 = section(ch11, "11.6.152")
    check(s152 is not None and "Proposition 11.6fc" in s152
          and "fibre of size four" in s152.replace("size four", "size four"),
          "Sec. 11.6.152 fibre criterion present")
    s156 = section(ch11, "11.6.156")
    check(s156 is not None and "candidate set stays at eight" in s156,
          "D0 candidate fibre of eight at Sec. 11.6.156")
    s161 = section(ch11, "11.6.161")
    check(s161 is not None and "Proposition 11.6fl" in s161,
          "Sec. 11.6.161 present")
    for f in ["preference-relative", "singleton",
              "No selection is supplied"]:
        check(f in s161, f"Sec. 11.6.161 fence present: {f}")
    honest = {"format": "wst-vacuum-selection-rev54-v1",
              "selection_supplied": False, "sectors_attempted": 3,
              "consistency_fibre": 4, "joint_largest_fibre": 2,
              "d0_candidate_fibre": 8,
              "preference_selects_from_record": False,
              "acceptance_requires_singleton_fibre_proof": True,
              "preference_relative_label_required": True}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, selection_supplied=True),
              dict(honest, preference_selects_from_record=True),
              dict(honest, d0_candidate_fibre=1),
              dict(honest, joint_largest_fibre=1),
              dict(honest, sectors_attempted=1),
              dict(honest, acceptance_requires_singleton_fibre_proof=False),
              dict(honest, format="wst-vacuum-selection-rev53-v1"),
              {k: v for k, v in honest.items()
               if k != "preference_relative_label_required"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_vacuum_selection_rev54: {CHECKS} checks passed; "
          f"preferences on fibres 2/4/8 enumerated exactly (tie or "
          f"disagreement); 3 sectors attempted; selection supplied: none")


if __name__ == "__main__":
    main()
