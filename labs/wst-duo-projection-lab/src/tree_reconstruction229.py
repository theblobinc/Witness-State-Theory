import pathlib, json
from fractions import Fraction
H = pathlib.Path(__file__).parent
# Step 522 gen: openai/math family 229 consumption -- exact reconstruction
# thresholds on trees. Provenance: family 229, "The Reconstruction Threshold
# for the Ferromagnetic Four-State Potts Model" (theory only; no corpus
# code/Lean used). Lab analogue: broadcasting on a regular d-ary tree,
# binary root state, each edge a binary symmetric channel with flip
# probability eps, lambda = 1-2*eps. Kesten-Stigum: reconstruction of the
# root from depth-L leaves is possible iff d*lambda^2 > 1, and family 229's
# sharpness gives NONreconstruction at equality. All quantities exact
# Fractions. Second exact computation: the single-path signal -- a leaf at
# depth L seen along one path has flip probability
# eps_L = (1 - lambda^L)/2, which tends to 1/2 (no signal) for EVERY
# eps > 0, while collective reconstruction over all d^L leaves persists
# exactly on the KS side. The contrast is the family-229 point, recorded
# exactly. (A naive recursive-majority estimator was tested first and
# rejected: its iterates drift toward 1/2 on BOTH sides of the threshold,
# so it is not threshold-faithful -- recorded in the step notes.)
DS = (2, 3, 4, 9)
EPSS = (Fraction(1,10), Fraction(1,5), Fraction(1,4), Fraction(1,3))
LMAX = 4

def ks(d, eps):
    lam = 1 - 2*eps
    v = d * lam * lam
    verdict = "reconstructible" if v > 1 else ("boundary_nonreconstructible" if v == 1 else "nonreconstructible")
    return str(lam), str(v), verdict

def analyse():
    records = {}
    counts = {"reconstructible": 0, "boundary_nonreconstructible": 0, "nonreconstructible": 0}
    for d in DS:
        records[str(d)] = {}
        for eps in EPSS:
            lam, v, verdict = ks(d, eps)
            counts[verdict] += 1
            records[str(d)][str(eps)] = {"lambda": lam, "d_lambda_sq": v, "verdict": verdict}
    path = {}
    for eps in EPSS:
        lam = 1 - 2*eps
        path[str(eps)] = [str((1 - lam**L) / 2) for L in range(LMAX+1)]
    summary = {
        "records": 16,
        "reconstructible": counts["reconstructible"],
        "boundary_nonreconstructible": counts["boundary_nonreconstructible"],
        "nonreconstructible": counts["nonreconstructible"],
        "boundary_cases": [[d, str(e)] for d in DS for e in EPSS if records[str(d)][str(e)]["verdict"] == "boundary_nonreconstructible"],
        "path_signal_at_L4_all_below_half": all(Fraction(path[str(e)][-1]) < Fraction(1,2) for e in EPSS),
        "leaf_counts_d3": [3**L for L in range(LMAX+1)],
    }
    return {"records": records, "path_flip": path, "summary": summary}

def analyse522():
    return analyse()
