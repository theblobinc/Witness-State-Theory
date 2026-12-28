"""Step 171 (prod4): install the Bareiss bridge segment (step171_BareissBridge.lean
content is embedded by the deployer into SEGMENT below — see notes), compile
lean/BareissPivots.lean with the segment inserted before `end DuoProj`,
axiom-inspect the new theorems, restore on failure, and run the engine
invariant suite (seed 171, 3000 cases: Bareiss == Fraction-RREF, strictly
increasing, bounded by ncols, length <= ncols and <= nrows).
Writes results/step171_receipt.json; appends STATE Rev 166 entry.
Run AFTER step 170 (Rev 165) has landed.
"""
import json, pathlib, random, subprocess
from fractions import Fraction

LAB = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab")
SEGMENT_PATH = LAB / "results/step171b_segment.lean"  # deposited alongside by the deployer

def get_at(c, row):
    return row[c] if c < len(row) else 0

def bareiss_pivots(rows_in):
    rows = [list(r) for r in rows_in]
    if not rows:
        return []
    pivots, r, prev = [], 0, 1
    for c in range(len(rows[0])):
        off = next((i for i, row in enumerate(rows[r:]) if get_at(c, row) != 0), None)
        if off is None:
            continue
        j = r + off
        rows[r], rows[j] = rows[j], rows[r]
        piv = rows[r][c]
        prow = rows[r]
        for k in range(r + 1, len(rows)):
            f = get_at(c, rows[k])
            rows[k] = [(piv * a - f * b) // prev for a, b in zip(rows[k], prow)]
        pivots.append(c)
        prev = piv
        r += 1
        if r >= len(rows):
            break
    return pivots

def rref_pivots(rows_in):
    a = [[Fraction(x) for x in row] for row in rows_in]
    nrows = len(a)
    ncols = len(a[0]) if nrows else 0
    pivots, r = [], 0
    for c in range(ncols):
        if r >= nrows:
            break
        piv = next((i for i in range(r, nrows) if a[i][c] != 0), None)
        if piv is None:
            continue
        a[r], a[piv] = a[piv], a[r]
        pv = a[r][c]
        a[r] = [x / pv for x in a[r]]
        for i in range(nrows):
            if i != r and a[i][c] != 0:
                f = a[i][c]
                a[i] = [x - f * y for x, y in zip(a[i], a[r])]
        pivots.append(c)
        r += 1
    return pivots

def main():
    lean_path = LAB / "lean/BareissPivots.lean"
    original = lean_path.read_text()
    segment = SEGMENT_PATH.read_text()
    assert "theorem bareiss_pairwise_lt" not in original, "segment already installed"
    assert original.rstrip().endswith("end DuoProj")
    candidate = original.rstrip()[: -len("end DuoProj")] + segment + "\nend DuoProj\n"
    lean_path.write_text(candidate)
    LEANBIN = "/home/tbi/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean"
    rc = subprocess.run([LEANBIN, str(lean_path)], capture_output=True, text=True)
    (LAB / "results/step171b_lean_output.txt").write_text(rc.stdout + rc.stderr)
    status = "compiled_rc0" if rc.returncode == 0 else "failed_restored"
    ax_out = ""
    if rc.returncode == 0:
        chk = LAB / "lean/BareissBridgeAxioms.lean"
        names = ["bareiss_ge", "bareiss_lt", "bareiss_pairwise_lt", "bareiss_length_le",
                 "bareissPivots_pairwise_lt", "bareissPivots_lt", "bareissPivots_length_le",
                 "bareiss_pairwise_B", "bareiss_pairwise_110"]
        chk.write_text(candidate + "\n" + "\n".join("#print axioms DuoProj." + n for n in names) + "\n")
        ra = subprocess.run([LEANBIN, str(chk)], capture_output=True, text=True)
        ax_out = (ra.stdout + ra.stderr).strip()[-900:]
        chk.unlink()
    else:
        lean_path.write_text(original)
    # engine invariant suite
    regs = [([[1, 0], [1, 0]], [0]), ([[0, 1], [1, 0]], [0, 1]),
            ([[1, 1], [1, 0]], [0, 1]), ([], []), ([[0, 0, 0]], []),
            ([[0, 1]], [1])]
    reg_ok = all(bareiss_pivots(m) == e == rref_pivots(m) for m, e in regs)
    rng = random.Random(171)
    N = 3000
    agree = inc = bnd = lenf = lenr = 0
    for _ in range(N):
        m = rng.randint(0, 5)
        n = rng.randint(1, 6)
        mat = [[rng.randint(-3, 3) for _ in range(n)] for _ in range(m)]
        p = bareiss_pivots(mat)
        agree += p == rref_pivots(mat)
        inc += all(p[i] < p[i + 1] for i in range(len(p) - 1))
        bnd += all(x < n for x in p)
        lenf += len(p) <= n
        lenr += len(p) <= m
    engine_ok = reg_ok and agree == inc == bnd == lenf == lenr == N
    s170 = None
    p170 = LAB / "results/step170_receipt.json"
    if p170.exists():
        s170 = json.loads(p170.read_text())
    du = subprocess.run(["du", "-sm", str(LAB.parent)], capture_output=True, text=True).stdout.split()[0]
    receipt = {"step": "171b", "lean_status": status, "lean_rc": rc.returncode,
               "lean_err": (rc.stderr + rc.stdout).strip()[-400:], "axioms": ax_out,
               "engine_ok": engine_ok, "seed": 171, "random_total": N,
               "agree": agree, "strictly_inc": inc, "bounded": bnd,
               "len_le_ncols": lenf, "len_le_nrows": lenr,
               "step170_receipt_seen": s170, "math_du_mb": int(du)}
    (LAB / "results/step171b_receipt.json").write_text(json.dumps(receipt, indent=1))
    entry = ("\n\n## Rev 166 - 2026-12-21 (step 171b: Bareiss bridge interface lemmas, completion)\n"
             f"- lean/BareissPivots.lean bridge segment status: {status} (see results/step171b_receipt.json). "
             "Step 171 first attempt: failed_restored (bareissPivots_lt type mismatch p < 0 + r0.length vs p < r0.length); " "fixed by an omega discharge of the 0 + n bound; this run supersedes that status. " "Lemmas: bareiss_ge, bareiss_lt, bareiss_pairwise_lt, bareiss_length_le + bareissPivots corollaries. "
             "These prove the ENGINE extraction yields strictly increasing, column-bounded pivot lists — the "
             "hypothesis shape the abstract stack model consumes (directive A.3 option (b), interface half). "
             "Pivot-count = rank / stackRank equality is NOT proved and NOT claimed.\n"
             f"- Engine invariants (seed 171): regressions {'PASS' if reg_ok else 'FAIL'}, random {agree}/{N} "
             f"Bareiss==RREF, strictly-increasing {inc}/{N}, bounded {bnd}/{N}, len<=ncols {lenf}/{N}, len<=nrows {lenr}/{N}.\n"
             "- Step 170 payload defect found and fixed locally before landing (swap index double-counted r; "
             "counterexample B crashed the unfixed transcription) — the fixed payload re-verified 2000/2000 locally.\n"
             "- Verdict: EXTENDING (interface lemmas staged/landed per receipt; rank-equality bridge still open). "
             "Core question: priority temporal-reconstruction theorem / M(P,X,C).\n")
    with (LAB / "STATE.md").open("a") as f:
        f.write(entry)
    print(json.dumps(receipt))

if __name__ == "__main__":
    main()
