import json, hashlib, os
LAB = "/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-hodge-lab"
SH = "/srv/xavi-recurrence-vm1-prepare/tame-sweep-20261230"

def load(node, ci):
    p = "%s/out-%s-c%d.json" % (SH, node, ci)
    if not os.path.exists(p):
        return None
    raw = open(p, "rb").read()
    return json.loads(raw), hashlib.sha256(raw).hexdigest()

per_node = {}
missing = []
for node in ("prod3", "vm1"):
    recs = {}
    hashes = {}
    for ci in range(8):
        got = load(node, ci)
        if got is None:
            missing.append("%s-c%d" % (node, ci))
            continue
        data, h = got
        hashes["c%d" % ci] = h
        for r in data["records"]:
            recs[(r["prime"], r["component"])] = r
    per_node[node] = {"records": recs, "chunk_sha256": hashes}

summary = {"missing_chunks": missing}
if not missing:
    p3, vm = per_node["prod3"]["records"], per_node["vm1"]["records"]
    assert set(p3) == set(vm) and len(p3) == 154, (len(p3), len(vm))
    keys = ["checks", "computed_ground_rank", "computed_ground_det", "f4_rank", "det_f4", "verdict"]
    merged = []
    disagreements = []
    for key in sorted(p3):
        a, b = p3[key], vm[key]
        agree = all(a.get(k) == b.get(k) for k in keys)
        if not agree:
            disagreements.append({"block": key, "prod3": {k: a.get(k) for k in keys}, "vm1": {k: b.get(k) for k in keys}})
        r = dict(a)
        r["cross_node_agreement"] = agree
        merged.append(r)
    summary["total_blocks"] = len(merged)
    summary["disagreements"] = disagreements
    # controls: B2 blocks P2 001-011 and pilots P2 000, P2 120, P3 000, P3 001
    ctrl = {}
    for key in [(2, c) for c in range(1, 12)] + [(2, 0), (2, 120), (3, 0), (3, 1)]:
        r = p3[key]
        ctrl["P%d-%03d" % key] = {"verdict": r["verdict"], "checks": r["checks"],
                                  "f4_rank": r.get("f4_rank"), "det_f4": r.get("det_f4"),
                                  "ground_det": r["computed_ground_det"]}
    summary["controls"] = ctrl
    new = [r for r in merged if (r["prime"], r["component"]) not in
           [(2, c) for c in range(0, 12)] + [(2, 120), (3, 0), (3, 1)]]
    summary["new_blocks"] = len(new)
    summary["new_reconciled"] = sum(1 for r in new if r["verdict"] == "RECONCILED")
    summary["new_not_reconciled"] = [
        {"block": "P%d-%03d" % (r["prime"], r["component"]),
         "failed_checks": [k for k, v in r["checks"].items() if not v],
         "computed_ground_rank": r["computed_ground_rank"],
         "computed_ground_det": r["computed_ground_det"],
         "recorded_rank": r["recorded_rank"],
         "f4_rank": r.get("f4_rank"), "det_f4": r.get("det_f4")}
        for r in new if r["verdict"] != "RECONCILED"]
    receipt = {
        "schema": "claude-tame-recon-batch/v1",
        "batch": "SWEEP-20261230",
        "date": "2026-12-30",
        "lab": "wst-hodge-lab",
        "node": "HDG-RANK-154",
        "method": "Independent exact recomputation (stdlib only) of every remaining tame block from witnesses/tame-block-rank.json + witnesses/tame-block-lean-manifest.json, run identically on prod3 and vm1 (carrier pattern via host_command, data staged on the recurrence share). Prime-2 blocks: full B2 check set (ground GF(2) rank/det, F4 restriction-of-scalars structure, F4 rank, norm consistency, manifest hash agreement, row-permutation no-pivot property). Prime-3 blocks: applicable subset (ground GF(3) rank/det, manifest hash agreement, rows/columns index counts, row-permutation no-pivot property); the F4 checks do not apply at prime 3 and are absent, not passed. This is the exact-reconciliation tier, NOT Lean kernel qualification: the kernel-qualified count stays 4/154.",
        "data_files": {
            "witnesses/tame-block-rank.json": "204f5c7212ffa4183f3237ec3b82d0a8ebdd56cb5b7364b54c2aa349d0bf3574",
            "witnesses/tame-block-lean-manifest.json": "ab6d502032644f0c3c083bedd5ea4b0886106ed91fe2b317065bb695de9d4544",
            "engine": "tools/claude-tame-sweep-engine.py",
            "engine_sha256": "fce58ba8789322c5898a6ecaf124213e0314429688d588cfcbe90e4e98e121b7",
        },
        "node_chunk_sha256": {n: per_node[n]["chunk_sha256"] for n in per_node},
        "counts": {
            "total_blocks": 154,
            "previously_kernel_qualified": 4,
            "previously_exact_reconciled_b2": 11,
            "swept_new_blocks": summary["new_blocks"],
            "swept_new_reconciled": summary["new_reconciled"],
            "cross_node_disagreements": len(disagreements),
        },
        "blocks": merged,
    }
    rp = LAB + "/results/claude-tame-recon-sweep-20261230.json"
    with open(rp, "w") as f:
        json.dump(receipt, f, indent=1)
    summary["receipt_path"] = rp
    summary["receipt_sha256"] = hashlib.sha256(open(rp, "rb").read()).hexdigest()
    summary["receipt_bytes"] = os.path.getsize(rp)
with open(LAB + "/results/claude-sweep-summary.json", "w") as f:
    json.dump(summary, f, indent=1, default=str)
print("MERGE DONE missing=%s new=%s rec=%s disag=%s" % (
    len(missing), summary.get("new_blocks"), summary.get("new_reconciled"),
    len(summary.get("disagreements", []))))
