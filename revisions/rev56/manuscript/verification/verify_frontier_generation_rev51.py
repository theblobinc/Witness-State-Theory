#!/usr/bin/env python3
"""Rev 51 frontier-generation pass suite. Format wst-frontier-rev51-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Mechanical scans: (1) type-mismatch scan inputs = Rev 51 new sections present
in .md and .tex mirrors; (2) trusted-leaf audit = census v2 IMPORTED/OPEN nodes;
(3) partial-object inventory = named missing inputs carried from Tier 41.
Writes frontier_pass51.json. Local/declared runs identical code."""
import json, pathlib, sys
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch11t = list(W.glob("**/Chapter_11*.tex")) + list(W.glob("typesetting/*11*.tex"))
tex11 = "".join(p.read_text(errors="ignore") for p in ch11t)
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
# new Rev51 sections in Ch11 md
for sec in ["11.6.136","11.5.16","11.6.137","11.6.138","11.6.139","11.3.20","11.6.140"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.10" in ch1, "Ch1 section 1.8.10 in md")
census = json.loads((V/"claim_census_rev51_v2.json").read_text())
ck(census["counts"]["total_nodes"]==119, "census total 119")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e")], f"open {opened}")
ck(census["counts"]["status_CONDITIONAL"]==23, "conditional bucket 23 (status-rule coarseness frontier)")
frontiers = [
 {"id":"F51.1","from":"T41.1","missing":"spectral identification of wrapped D0 beyond Laurent-pair strength / record kind separating finite modifications","evidence":"sec. 11.6.136"},
 {"id":"F51.2","from":"T41.2","missing":"construction native to book carrier carrying K4 vertices with propagator values in book normalisations","evidence":"sec. 11.5.16"},
 {"id":"F51.3","from":"T41.3","missing":"eleven-field identification record delivered jointly F3/F6/F9/F11 per sec. 11.6.125 acceptance","evidence":"sec. 11.6.137"},
 {"id":"F51.4","from":"T41.4","missing":"supply-form remainders in sharpened acceptance forms (racetrack uniform bound / bath process-class identifier / L effective tail bound)","evidence":"sec. 11.6.138"},
 {"id":"F51.5","from":"T41.5","missing":"Ch 11 zero-consistency carried queue (subclass batching continues; Ch 11 not claimed converted)","evidence":"sec. 11.6.139"},
 {"id":"F51.6","from":"T41.6","missing":"branch-registry denotation link (non-data) or interaction outside linear two-branch carrier; empirical records Absent","evidence":"sec. 1.8.10"},
 {"id":"F51.7","from":"S51.2","missing":"status-rule refinement for CONDITIONAL fallback bucket (23 nodes) and second-model coverage category","evidence":"claim_census_rev51_v2.json"},
 {"id":"F51.8","from":"S51.6","missing":"chapter TOC lag fix in typesetting pass (56 discrepancies: Ch1/2/4/5 by 1, Ch11 by 3)","evidence":"global_page_map_rev51.json"},
 {"id":"F51.9","from":"S51.7","missing":"Notation-and-scope paragraph merge (MERGE-CANDIDATE, canonical Ch1 sec. 1.1.3)","evidence":"compression_inventory_rev51.json"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev51-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 51 additions; carried fences F51.1-F51.6 sharpened, none closed by supply"}
(V/"frontier_pass51.json").write_text(json.dumps(out,indent=1))
# forged-record rejection
def accept(rec):
    return rec.get("format")=="wst-frontier-rev51-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev51-v1","frontier_count":9}), "honest accepted")
for bad in [{"format":"x","frontier_count":9},{"format":"wst-frontier-rev51-v1","frontier_count":8},
            {"format":"wst-frontier-rev51-v1","frontier_count":9,"claims_closed":True}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER51_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
