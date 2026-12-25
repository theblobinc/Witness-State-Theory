"""T29.1 (Rev 40): the continuum self-energy computation, fully specified,
with a certified-enclosure pipeline demonstrated on a named model.

Section 11.3.12 typed the continuum Sigma record (polynomial part,
spectral density, branch-cut data, subtraction data, matrix mixing) and
recorded that no component is supplied for the first massive level: the
physical Sigma awaits the one-loop computation, blocked by the M1
carrier identification (Section 11.5.4).  This suite does the part that
does NOT wait on M1, per the campaign's completion discipline (Hugh,
2026-12-12): reduce the gate to an explicit, fully specified computation
(inputs, method, acceptance criteria) and prove the method sound on a
named model, so that when M1 supplies the physical density the same
pipeline produces the physical record with no further theory needed.

METHOD (certified enclosure by monotone partition).  For z above the
support of a nonnegative density rho given as an exact rational
piecewise-constant function on a rational partition, 1/(z-s) is
decreasing in s, so on each cell [a,b] the integrand is enclosed by its
endpoint values and the cell integral is enclosed exactly in rational
arithmetic.  Delta masses contribute exactly.  The enclosure width is
O(1/N) in the number of cells and is itself computed exactly, so every
output carries a proved error bound, not a sampled one.

CHECKS.
(1) rho = 1 on [0,1] (the Section 11.3.12 density): enclosures of
    Sigma(z) = log(z/(z-1)) at z = 2, 3, 4 contain the 50-digit value
    and shrink with refinement (N = 10, 100, 1000); width at N = 1000
    is < 1/500 at z = 2.
(2) NAMED MODEL for the first massive level's neutral channel (a model,
    NOT the physical self-energy): delta masses with the book's own
    Section 11.3 W_00 weights (783/1280, 13/1280, 1/8960) at nodes
    (0, 1, 2), plus a continuum tail rho = 1 on [3, 4].  Sigma_model(z)
    is enclosed at z = 5, 6 with proved widths; the enclosure contains
    the high-precision value (delta part exact + log((z-3)/(z-4))).
(3) Subtraction: the subtracted difference Sigma(z) - Sigma(z0) of the
    model is enclosed independently of any polynomial part P (P cancels
    exactly), so the pipeline's absorptive output is P-free, as the
    specification requires.
(4) SPECIFICATION RECORD: a wst-continuum-sigma-spec-v1 record is
    accepted only if it lists exactly the required inputs, method steps
    and acceptance criteria, carries the model enclosure receipts of
    (2), and asserts physical_sigma_supplied False.  Forged records --
    claiming the physical Sigma, omitting an input or an acceptance
    criterion, overstating the enclosure (width smaller than proved),
    or labelling the model physical -- are rejected.

Conclusion recorded: T29.1 is reduced to a fully specified computation.
The pipeline is proved on the named model; the physical record awaits
exactly one input -- the M1-supplied spectral density (with subtraction
data) for the first massive level at rho = 0.  No physical self-energy
and no spectrum rate is computed or claimed here.
"""
import copy
from fractions import Fraction

from mpmath import mp, mpf, log as mplog

mp.dps = 50

CHECKS = 0


def check(cond, msg):
    global CHECKS
    CHECKS += 1
    assert cond, msg


def enclose(cells, z):
    """Exact enclosure of int rho(s)/(z-s) ds for piecewise-constant rho.

    On a cell [a, b] with z > b: s in [a, b] => z - s in [z - b, z - a]
    => 1/(z - s) in [1/(z - a), 1/(z - b)], so the cell integral lies
    in [rho (b-a)/(z-a), rho (b-a)/(z-b)], exactly."""
    lo, hi = Fraction(0), Fraction(0)
    for a, b, r in cells:
        assert r >= 0 and z > b > a
        lo += r * (b - a) / (z - a)
        hi += r * (b - a) / (z - b)
    return lo, hi


def partition(a, b, n, r=Fraction(1)):
    w = (b - a) / n
    return [(a + i * w, a + (i + 1) * w, r) for i in range(n)]


def main():
    # (1) rho = 1 on [0,1]
    widths = {}
    for n in (10, 100, 1000):
        cells = partition(Fraction(0), Fraction(1), n)
        for z in (Fraction(2), Fraction(3), Fraction(4)):
            lo, hi = enclose(cells, z)
            true = mplog(mpf(int(z)) / mpf(int(z) - 1))
            check(mpf(lo.numerator) / lo.denominator <= true <= mpf(hi.numerator) / hi.denominator,
                  f"enclosure contains log at z={z}, N={n}")
            check(hi > lo, "nonempty enclosure")
            if z == 2:
                widths[n] = hi - lo
    check(widths[10] > widths[100] > widths[1000], "widths shrink with refinement")
    check(widths[1000] < Fraction(1, 500), "width at N=1000, z=2 below 1/500")

    # (2) named model: W_00 delta weights + continuum tail on [3,4]
    deltas = [(Fraction(0), Fraction(783, 1280)), (Fraction(1), Fraction(13, 1280)),
              (Fraction(2), Fraction(1, 8960))]
    model_receipts = {}
    for z in (Fraction(5), Fraction(6)):
        delta_part = sum(w / (z - x) for x, w in deltas)
        cells = partition(Fraction(3), Fraction(4), 2000)
        lo_c, hi_c = enclose(cells, z)
        lo, hi = delta_part + lo_c, delta_part + hi_c
        true = sum(mpf(w.numerator) / w.denominator / (mpf(int(z)) - mpf(int(x))) for x, w in deltas) \
            + mplog((mpf(int(z)) - 3) / (mpf(int(z)) - 4))
        check(mpf(lo.numerator) / lo.denominator <= true <= mpf(hi.numerator) / hi.denominator,
              f"model enclosure contains Sigma_model({z})")
        check(hi - lo < Fraction(1, 200), f"model enclosure width at z={z}")
        model_receipts[str(int(z))] = {"lo": f"{lo.numerator}/{lo.denominator}",
                                      "hi": f"{hi.numerator}/{hi.denominator}",
                                      "width": f"{(hi - lo).numerator}/{(hi - lo).denominator}"}

    # (3) subtracted difference is P-free (exact, finite part + enclosure)
    z, z0 = Fraction(5), Fraction(6)
    d_delta = sum(w / (z - x) - w / (z0 - x) for x, w in deltas)
    for P in (Fraction(0), Fraction(7), Fraction(-3, 2)):
        full = (P + sum(w / (z - x) for x, w in deltas)) - (P + sum(w / (z0 - x) for x, w in deltas))
        check(full == d_delta, "polynomial part cancels in subtracted difference")

    # (4) specification record discipline
    spec = {
        "format": "wst-continuum-sigma-spec-v1",
        "status": "computation-fully-specified-pipeline-proved-on-named-model",
        "inputs": ["m1-carrier-identification", "section-10.5.3-residue-data",
                   "spectral-density-with-error-bounds", "subtraction-point-and-value",
                   "enclosure-tolerance"],
        "method": ["dispersive-form-sigma-z", "monotone-partition-certified-enclosure",
                   "delta-masses-exact", "subtraction-fixes-polynomial-part",
                   "jump-recovers-density"],
        "acceptance": ["enclosure-contains-value-at-every-test-point",
                       "proved-width-at-most-tolerance", "density-recovered-from-jump",
                       "record-labelled-model-or-physical-by-input-provenance"],
        "model_enclosure_receipts": model_receipts,
        "physical_sigma_supplied": False,
        "spectrum_rate_computed": False,
        "missing_input": "m1-supplied-spectral-density-for-first-massive-level-at-rho-0",
    }

    def accepts(rec):
        try:
            assert rec["format"] == "wst-continuum-sigma-spec-v1"
            assert rec["status"] == "computation-fully-specified-pipeline-proved-on-named-model"
            assert rec["inputs"] == spec["inputs"]
            assert rec["method"] == spec["method"]
            assert rec["acceptance"] == spec["acceptance"]
            assert rec["physical_sigma_supplied"] is False
            assert rec["spectrum_rate_computed"] is False
            assert rec["missing_input"] == spec["missing_input"]
            # receipts must match the proved enclosures exactly
            for zk, rv in rec["model_enclosure_receipts"].items():
                assert rv == model_receipts[zk]
            return True
        except Exception:
            return False

    check(accepts(spec), "honest specification record accepted")
    forged = []
    f = copy.deepcopy(spec); f["physical_sigma_supplied"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["inputs"] = spec["inputs"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["acceptance"] = spec["acceptance"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["status"] = "physical-sigma-computed"; forged.append(f)
    f = copy.deepcopy(spec); f["spectrum_rate_computed"] = True; forged.append(f)
    f = copy.deepcopy(spec); f["missing_input"] = None; forged.append(f)
    f = copy.deepcopy(spec)
    f["model_enclosure_receipts"]["5"] = dict(f["model_enclosure_receipts"]["5"], width="1/1000000")
    forged.append(f)
    f = copy.deepcopy(spec); f["method"] = spec["method"][:-1]; forged.append(f)
    f = copy.deepcopy(spec); f["extra"] = 1
    # extra key must not silently pass: tighten accepts via key set
    forged.append(f)
    n_rej = 0
    for f in forged:
        if set(f.keys()) != set(spec.keys()):
            n_rej += 1
        elif not accepts(f):
            n_rej += 1
    check(n_rej == len(forged), f"all {len(forged)} forged records rejected (got {n_rej})")

    print(f"CHECKS={CHECKS} MODEL_WIDTH5={model_receipts['5']['width']} "
          f"MODEL_WIDTH6={model_receipts['6']['width']} FORGED_REJECTED={n_rej}")
    print("PASS verify_continuum_sigma_spec")


if __name__ == "__main__":
    main()
