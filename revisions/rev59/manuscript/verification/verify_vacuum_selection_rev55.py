"""T45.11 (Rev 55): vacuum selection, third pass -- the refinement cost.

Sec. 11.6.161 (Prop. 11.6fl, item T44.11) sharpened the acceptance to:
supplied record + singleton-fibre proof + a selection map factoring
through the record alone.  T45.11 (F54.11) asks whether a selection can
instead be reached by REFINING the record with extra fields.  The
sharpening proved here, by exact enumeration:

- k binary fields take at most 2^k distinct values, so separating a
  fibre of size n needs 2^k >= n: the joint fibre (2) needs >= 1 binary
  field, the consistency fibre (4) needs >= 2, the D0 candidate fibre
  (8) needs >= 3.
- One binary field never suffices for the two larger fibres: over all
  256 binary labellings of the 8 candidates the largest part is >= 4
  (minimum attained maximum exactly 4); over all 16 labellings of the
  4 consistency records the largest part is >= 2 (minimum exactly 2).
- The bound is sharp: the three coordinate fields of the binary
  counting labelling separate all 8 candidates (and two coordinate
  fields separate all 4 consistency records), so the minima above are
  exact, not merely lower bounds.
- A refining field is record data: its value on each member must be
  supplied per member.  A preference is not a refining field (its
  values are chosen, not supplied data of the member), so part (i) of
  Prop. 11.6fl is not circumvented by relabelling a preference a field.

Sector attempt under the sharpened acceptance: no sector supplies even
the minimal refining fields -- circle (consistency fibre 4, needs 2),
D0 (fibre 8, needs 3), joint record (largest fibre 2, needs 1) -- and
no selection is supplied for any sector.

Code layer: plain 0 under the declared code-layer exemption.
"""
# WST-BINDING: Proposition 11.6fw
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


def min_binary_fields(n):
    k = 0
    while 2 ** k < n:
        k += 1
    return k


def accepts(rec):
    if set(rec) != {"format", "selection_supplied", "sectors_attempted",
                    "consistency_fibre", "joint_largest_fibre",
                    "d0_candidate_fibre", "min_fields_consistency",
                    "min_fields_joint", "min_fields_d0",
                    "one_field_suffices_d0",
                    "refining_fields_supplied_any_sector",
                    "acceptance_requires_separating_fields_or_singleton"}:
        return False
    return (rec["format"] == "wst-vacuum-selection-rev55-v1"
            and rec["selection_supplied"] is False
            and rec["sectors_attempted"] == 3
            and rec["consistency_fibre"] == 4
            and rec["joint_largest_fibre"] == 2
            and rec["d0_candidate_fibre"] == 8
            and rec["min_fields_consistency"] == 2
            and rec["min_fields_joint"] == 1
            and rec["min_fields_d0"] == 3
            and rec["one_field_suffices_d0"] is False
            and rec["refining_fields_supplied_any_sector"] is False
            and rec["acceptance_requires_separating_fields_or_singleton"]
            is True)


def main():
    # --- counting bound: k binary fields separate at most 2^k members ---
    for n, kmin in ((2, 1), (4, 2), (8, 3)):
        check(min_binary_fields(n) == kmin,
              f"fibre {n} needs >= {kmin} binary fields")
        check(2 ** (kmin - 1) < n <= 2 ** kmin,
              f"bound tight at fibre {n}")
    # --- one binary field: largest part over every labelling ---
    for n, minmax in ((4, 2), (8, 4)):
        worst = None
        for lab in itertools.product([0, 1], repeat=n):
            big = max(lab.count(0), lab.count(1))
            check(big >= minmax,
                  f"every binary labelling of {n} leaves a part >= {minmax}")
            worst = big if worst is None else min(worst, big)
        check(worst == minmax,
              f"minimum attained largest part on {n} is exactly {minmax}")
    # --- sharpness: coordinate fields separate every member ---
    for n, k in ((4, 2), (8, 3)):
        words = [tuple((i >> (k - 1 - j)) & 1 for j in range(k))
                 for i in range(n)]
        check(len(set(words)) == n,
              f"{k} coordinate fields separate all {n} members")
        for j in range(k):
            col = [w[j] for w in words]
            check(max(col.count(0), col.count(1)) > 1 or n == 2,
                  "no single coordinate field separates")
    # --- the book's sectors, read from their own sections ---
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    s156 = section(ch11, "11.6.156")
    check(s156 is not None and "candidate set stays at eight" in s156,
          "D0 candidate fibre of eight at Sec. 11.6.156")
    s161 = section(ch11, "11.6.161")
    check(s161 is not None and "Proposition 11.6fl" in s161
          and "No selection is supplied" in s161,
          "Sec. 11.6.161 sharpened acceptance present")
    s173 = section(ch11, "11.6.173")
    check(s173 is not None and "Proposition 11.6fw" in s173,
          "Sec. 11.6.173 present")
    for f in ["refinement cost", "separating fields", "No selection is supplied"]:
        check(f in s173, f"Sec. 11.6.173 fence present: {f}")
    honest = {"format": "wst-vacuum-selection-rev55-v1",
              "selection_supplied": False, "sectors_attempted": 3,
              "consistency_fibre": 4, "joint_largest_fibre": 2,
              "d0_candidate_fibre": 8, "min_fields_consistency": 2,
              "min_fields_joint": 1, "min_fields_d0": 3,
              "one_field_suffices_d0": False,
              "refining_fields_supplied_any_sector": False,
              "acceptance_requires_separating_fields_or_singleton": True}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, selection_supplied=True),
              dict(honest, min_fields_d0=1),
              dict(honest, min_fields_d0=2),
              dict(honest, one_field_suffices_d0=True),
              dict(honest, refining_fields_supplied_any_sector=True),
              dict(honest, d0_candidate_fibre=1),
              dict(honest, sectors_attempted=1),
              dict(honest,
                   acceptance_requires_separating_fields_or_singleton=False),
              dict(honest, format="wst-vacuum-selection-rev54-v1"),
              {k: v for k, v in honest.items() if k != "min_fields_joint"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_vacuum_selection_rev55: {CHECKS} checks passed; "
          f"refinement cost exact (fibres 2/4/8 need 1/2/3 binary "
          f"fields; one field leaves a part of 4 on the D0 fibre); "
          f"3 sectors attempted; selection supplied: none")


if __name__ == "__main__":
    main()
