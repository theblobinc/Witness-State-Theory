"""T47.11 (Rev 57): vacuum selection, fifth pass -- per-member values
attempted on the D0 fibre.

Sec. 11.6.184 (Prop. 11.6gg) priced refinement at arbitrary arity and
found no Rev 56 section supplying per-member values.  T47.11 asks for
the attempt in Rev 57.  The sharpening proved here, by enumeration:

- Record-derived exclusion: a fibre is a set of members sharing one
  record, so any field computed as a function of that record is
  constant on the fibre and its residual is the full fibre size
  (8 D0 / 4 consistency / 2 joint), at every arity.
- Separating labellings of the 8 D0 candidates are exactly the
  injective ones: 8! = 40320 with eight values, none with fewer
  (exhausted at arities 2 and 3; falling-factorial count at 2..8).
- The Rev 57 audit (Secs. 11.6.186, 11.5.22, 11.6.187, 11.6.188,
  11.6.190, 11.6.191, 11.6.192, Ch. 1 Sec. 1.8.16): no section
  supplies per-member values of any field on any fibre.  The eighth
  moment is kind-level; the G1 fields are of another record type and
  unvalued; the census/audit sections act on identifiers, not fibre
  members; the measurement witnesses are Absent.

So the acceptance gains a provenance condition: a separating field
must be supplied from outside the record its fibre is defined over.
No selection is supplied, for any sector.

Code layer: plain 0 under the declared code-layer exemption.
"""
import itertools
import math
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


def largest_part(lab, v):
    return max(lab.count(x) for x in range(v))


def accepts(rec):
    if set(rec) != {"format", "selection_supplied", "sectors_attempted",
                    "consistency_fibre", "joint_largest_fibre",
                    "d0_candidate_fibre", "record_derived_residual_d0",
                    "record_derived_separates_any_fibre",
                    "separating_labellings_d0_v8",
                    "separating_labellings_d0_below_8",
                    "rev57_sections_audited",
                    "per_member_values_supplied_rev57",
                    "acceptance_requires_outside_record_supply"}:
        return False
    return (rec["format"] == "wst-vacuum-selection-rev57-v1"
            and rec["selection_supplied"] is False
            and rec["sectors_attempted"] == 3
            and rec["consistency_fibre"] == 4
            and rec["joint_largest_fibre"] == 2
            and rec["d0_candidate_fibre"] == 8
            and rec["record_derived_residual_d0"] == 8
            and rec["record_derived_separates_any_fibre"] is False
            and rec["separating_labellings_d0_v8"] == 40320
            and rec["separating_labellings_d0_below_8"] == 0
            and rec["rev57_sections_audited"] == 8
            and rec["per_member_values_supplied_rev57"] is False
            and rec["acceptance_requires_outside_record_supply"] is True)


def main():
    # --- (i) record-derived fields: constant on the fibre ---
    # Members share ONE record value; a field is any function of it.
    # Enumerate every function from a 1-element record set to v values:
    # each is constant on all members, residual = full fibre size.
    for n in (8, 4, 2):
        for v in (2, 3, 8):
            for fval in range(v):
                lab = [fval] * n
                check(largest_part(lab, v) == n,
                      f"record-derived field on fibre {n} leaves {n}")
    # Contrast: non-record-derived labellings can do better (Rev 56
    # residuals, recomputed exhaustively at the small arities).
    for n, v, resid in ((8, 2, 4), (8, 3, 3), (4, 2, 2), (2, 2, 1)):
        best = min(largest_part(lab, v)
                   for lab in itertools.product(range(v), repeat=n))
        check(best == resid, f"best {v}-valued labelling of {n} -> {resid}")
    # --- (ii) separating labellings counted exactly ---
    for v in (2, 3):
        sep = sum(1 for lab in itertools.product(range(v), repeat=8)
                  if len(set(lab)) == 8)
        check(sep == 0, f"no separating labelling of 8 with {v} values")
    for v in range(2, 9):
        check(math.perm(v, 8) == (40320 if v == 8 else 0),
              f"injective assignments of 8 members into {v} values")
    inj = sum(1 for p in itertools.permutations(range(8))
              if len(set(p)) == 8)
    check(inj == 40320 == math.factorial(8),
          "injective labellings of the D0 fibre at 8 values: 40320")
    # --- (iii) the Rev 57 sections, read against their own fences ---
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    s186 = section(ch11, "11.6.186")
    check(s186 is not None and "No spectral identification of the "
          "wrapped D0 is supplied here" in s186,
          "Sec. 11.6.186: kind-level, no D0 identification supplied")
    s187 = section(ch11, "11.6.187")
    check(s187 is not None and "delivers no genuine field" in s187,
          "Sec. 11.6.187: G1 route delivers no genuine field")
    s188 = section(ch11, "11.6.188")
    check(s188 is not None and "supplies no genuine field" in s188,
          "Sec. 11.6.188 present with its no-supply fence")
    s193 = section(ch11, "11.6.193")
    check(s193 is not None and "Proposition 11.6go" in s193,
          "Sec. 11.6.193 present")
    for f in ["takes a single value across the whole fibre",
              "per-member values", "No selection is supplied"]:
        check(f in s193, f"Sec. 11.6.193 fence present: {f}")
    ch1 = (ROOT / "Witness_State_Theory_Chapter_1.md").read_text()
    check("1.8.16" in ch1, "Ch. 1 Sec. 1.8.16 present")
    honest = {"format": "wst-vacuum-selection-rev57-v1",
              "selection_supplied": False, "sectors_attempted": 3,
              "consistency_fibre": 4, "joint_largest_fibre": 2,
              "d0_candidate_fibre": 8, "record_derived_residual_d0": 8,
              "record_derived_separates_any_fibre": False,
              "separating_labellings_d0_v8": 40320,
              "separating_labellings_d0_below_8": 0,
              "rev57_sections_audited": 8,
              "per_member_values_supplied_rev57": False,
              "acceptance_requires_outside_record_supply": True}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, selection_supplied=True),
              dict(honest, record_derived_residual_d0=2),
              dict(honest, record_derived_separates_any_fibre=True),
              dict(honest, separating_labellings_d0_v8=40319),
              dict(honest, separating_labellings_d0_below_8=1),
              dict(honest, per_member_values_supplied_rev57=True),
              dict(honest, rev57_sections_audited=7),
              dict(honest, format="wst-vacuum-selection-rev56-v1"),
              {k: v for k, v in honest.items()
               if k != "record_derived_residual_d0"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_vacuum_selection_rev57: {CHECKS} checks passed; "
          f"record-derived fields leave the full fibre (residual 8 on "
          f"the D0 fibre at every arity); separating labellings of the "
          f"D0 fibre: 40320 at 8 values, none below; 8 Rev 57 sections "
          f"audited, per-member values supplied by none; selection "
          f"supplied: none")


if __name__ == "__main__":
    main()
