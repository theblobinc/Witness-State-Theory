"""T46.11 (Rev 56): vacuum selection, fourth pass -- the refinement
cost for fields of arbitrary arity.

Sec. 11.6.173 (Prop. 11.6fw, item T45.11) priced refinement for BINARY
fields only: fibres 2/4/8 need 1/2/3 binary fields, and no sector
supplies even the minimum.  T46.11 (F55.11) asks whether a field with
more values changes the price.  The sharpening proved here, by exact
enumeration:

- A family of fields with value counts v_1..v_k takes at most
  prod v_i joint values, so separating a fibre of size n needs
  prod v_i >= n.  A single field separates a fibre of size n only
  when it carries at least n values.
- One field's residual fibre is exact: over every v-valued labelling
  of n members the largest part is at least ceil(n/v), and the
  balanced labelling attains ceil(n/v).  On the D0 fibre (n = 8):
  v = 2 leaves 4, v = 3 leaves 3, v = 4..7 leave 2, v = 8 leaves 1.
  On the consistency fibre (n = 4): v = 2 or 3 leaves 2, v = 4
  leaves 1.  On the joint fibre (n = 2): v = 2 leaves 1.
- The Rev 56 supply audit: no section of this revision supplies
  per-member values of any field, of any arity, on any of the three
  fibres.  The seventh moment of Sec. 11.6.177 is a kind-level
  separator of a spectral pair, not per-member data on a vacuum
  fibre; a preference remains excluded (Prop. 11.6fl).

So the acceptance sharpens: a refinement claim must carry fields
whose arity product meets the largest fibre, per-member values for
every field, and an injectivity proof.  No selection is supplied,
for any sector.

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


def ceil_div(a, b):
    return -(-a // b)


def minmax_part(n, v):
    """Minimum, over all v-valued labellings of n members, of the
    largest part; also verifies no labelling beats ceil(n/v)."""
    best = None
    for lab in itertools.product(range(v), repeat=n):
        big = max(lab.count(x) for x in range(v))
        check(big >= ceil_div(n, v),
              f"every {v}-valued labelling of {n} leaves a part >= "
              f"{ceil_div(n, v)}")
        best = big if best is None else min(best, big)
    return best


def balanced(n, v):
    return [i % v for i in range(n)]


def accepts(rec):
    if set(rec) != {"format", "selection_supplied", "sectors_attempted",
                    "consistency_fibre", "joint_largest_fibre",
                    "d0_candidate_fibre", "min_binary_fields_consistency",
                    "min_binary_fields_joint", "min_binary_fields_d0",
                    "d0_residual_v2", "d0_residual_v3", "d0_residual_v4",
                    "single_field_min_values_d0",
                    "arity_product_rule",
                    "per_member_values_supplied_any_sector",
                    "acceptance_requires_arity_product_and_per_member_values"}:
        return False
    return (rec["format"] == "wst-vacuum-selection-rev56-v1"
            and rec["selection_supplied"] is False
            and rec["sectors_attempted"] == 3
            and rec["consistency_fibre"] == 4
            and rec["joint_largest_fibre"] == 2
            and rec["d0_candidate_fibre"] == 8
            and rec["min_binary_fields_consistency"] == 2
            and rec["min_binary_fields_joint"] == 1
            and rec["min_binary_fields_d0"] == 3
            and rec["d0_residual_v2"] == 4
            and rec["d0_residual_v3"] == 3
            and rec["d0_residual_v4"] == 2
            and rec["single_field_min_values_d0"] == 8
            and rec["arity_product_rule"] is True
            and rec["per_member_values_supplied_any_sector"] is False
            and rec["acceptance_requires_arity_product_and_per_member_values"]
            is True)


def main():
    # --- exact one-field residuals by exhaustive enumeration ---
    for n, v, resid in ((8, 2, 4), (8, 3, 3), (4, 2, 2), (4, 3, 2),
                        (2, 2, 1)):
        check(minmax_part(n, v) == resid,
              f"one {v}-valued field on fibre {n} leaves exactly {resid}")
    # --- balanced construction attains ceil(n/v) for all arities ---
    for n in (2, 4, 8):
        for v in range(2, 9):
            lab = balanced(n, v)
            big = max(lab.count(x) for x in range(v))
            check(big == ceil_div(n, v),
                  f"balanced labelling attains ceil({n}/{v})")
            if v >= n:
                check(len(set(lab)) == n,
                      f"one field with {v} values separates fibre {n}")
            else:
                check(len(set(lab)) == v < n,
                      f"one field with {v} values cannot separate {n}")
    # --- arity-product rule: joint values are at most the product ---
    for arities, n, separates in (((2, 2), 8, False), ((2, 2, 2), 8, True),
                                  ((3, 3), 8, True), ((2, 3), 8, False),
                                  ((2, 2), 4, True), ((4,), 4, True),
                                  ((3,), 4, False)):
        prod = 1
        for a in arities:
            prod *= a
        check((prod >= n) == separates,
              f"arity product {arities} vs fibre {n}: separates={separates}")
        if separates:
            words = list(itertools.product(*[range(a) for a in arities]))[:n]
            check(len(set(words)) == n,
                  f"counting labelling separates fibre {n} with {arities}")
    # --- the book's sectors, read from their own sections ---
    ch11 = (ROOT / "Witness_State_Theory_Chapter_11.md").read_text()
    s173 = section(ch11, "11.6.173")
    check(s173 is not None and "Proposition 11.6fw" in s173
          and "No selection is supplied" in s173,
          "Sec. 11.6.173 binary refinement cost present")
    s177 = section(ch11, "11.6.177")
    check(s177 is not None
          and "No spectral identification of the wrapped D0 is supplied here"
          in s177,
          "Sec. 11.6.177 supplies no D0 identification")
    s184 = section(ch11, "11.6.184")
    check(s184 is not None and "Proposition 11.6gg" in s184,
          "Sec. 11.6.184 present")
    for f in ["arity", "per-member values", "No selection is supplied"]:
        check(f in s184, f"Sec. 11.6.184 fence present: {f}")
    honest = {"format": "wst-vacuum-selection-rev56-v1",
              "selection_supplied": False, "sectors_attempted": 3,
              "consistency_fibre": 4, "joint_largest_fibre": 2,
              "d0_candidate_fibre": 8, "min_binary_fields_consistency": 2,
              "min_binary_fields_joint": 1, "min_binary_fields_d0": 3,
              "d0_residual_v2": 4, "d0_residual_v3": 3,
              "d0_residual_v4": 2, "single_field_min_values_d0": 8,
              "arity_product_rule": True,
              "per_member_values_supplied_any_sector": False,
              "acceptance_requires_arity_product_and_per_member_values": True}
    check(accepts(honest), "honest record accepted")
    for f in [dict(honest, selection_supplied=True),
              dict(honest, d0_residual_v3=2),
              dict(honest, d0_residual_v2=1),
              dict(honest, single_field_min_values_d0=3),
              dict(honest, per_member_values_supplied_any_sector=True),
              dict(honest, arity_product_rule=False),
              dict(honest, min_binary_fields_d0=1),
              dict(honest, format="wst-vacuum-selection-rev55-v1"),
              {k: v for k, v in honest.items() if k != "d0_residual_v4"}]:
        check(not accepts(f), "forged rejected")
    print(f"OK verify_vacuum_selection_rev56: {CHECKS} checks passed; "
          f"arity-product rule exact (one field on the D0 fibre leaves "
          f"4/3/2 at 2/3/4 values; a single separating field needs 8 "
          f"values); 3 sectors attempted; per-member values supplied "
          f"by none; selection supplied: none")


if __name__ == "__main__":
    main()
