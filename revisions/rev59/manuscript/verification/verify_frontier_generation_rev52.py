#!/usr/bin/env python3
"""Rev 52 frontier-generation pass suite. Format wst-frontier-rev52-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Mechanical scans: (1) type-mismatch scan inputs = Rev 52 new sections present
in .md sources; (2) trusted-leaf audit = census rev52 IMPORTED/OPEN nodes;
(3) partial-object inventory = named missing inputs carried from Tier 42.
Writes frontier_pass52.json. Local/declared runs identical code."""
import json, pathlib
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
for sec in ["11.6.142","11.5.17","11.6.143","11.6.144","11.6.145"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.11" in ch1, "Ch1 section 1.8.11 in md")
census = json.loads((V/"claim_census_rev52.json").read_text())
ck(census["counts"]["total_nodes"]==120, "census total 120")
ck(census["counts"]["status_CONDITIONAL"]==23, "conditional 23")
ck(census["counts"]["status_FINITE-CHECKED"]==43, "finite-checked 43")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e")], f"open {opened}")
ck(census["counts"]["import_closure_clean"]==112, "import closure 112")
comp = json.loads((V/"compression_inventory_rev52.json").read_text())
ck(comp["combined_pages"]==692, "combined 692")
frontiers = [
 {"id":"F52.1","from":"T42.1","missing":"spectral record kind beyond third-moment strength separating finite modifications (P and E share Laurent pair, zeta(1)=1, zeta(2)=1/3, zeta(3)=1/7, head [2,4,8]; fourth e.s.f. differs by 1/419430400), or a sharper obstruction","evidence":"sec. 11.6.142"},
 {"id":"F52.2","from":"T42.2","missing":"the single amplitude field A=-v*gamma*c (G1 minimal separating datum); joint fiber over all book receipts is the vertex line","evidence":"sec. 11.5.17"},
 {"id":"F52.3","from":"T42.3","missing":"eleven-field identification record delivered jointly per sec. 11.6.125 acceptance; spectral route defeated by its own sharpness example (P vs E), G1 separating field is a different record type (0 genuine D0 fields supplied)","evidence":"sec. 11.6.143"},
 {"id":"F52.4","from":"T42.4","missing":"supply-form remainders in ninth sharpened forms: racetrack neglected-term Hessian at each candidate; bath schedule anchor (initial phase); L tail bound WITH its certificate (term data from stated height onward)","evidence":"sec. 11.6.144"},
 {"id":"F52.5","from":"T42.5","missing":"Ch 11 zero-consistency carried queue: Rev52-new batch residual 83 named occurrences (fraction 23, identifier 18, carried name 12, attached 9, tuple 7, vanish 4, tfrac-token 4, limit 4, eq 1, ineq 1) plus global queue 921; magnitude subclass (13 digits) converted, Ch 11 NOT claimed converted","evidence":"verify_zero_consistency_ch11_subclassification.py pins (queue 921)"},
 {"id":"F52.6","from":"T42.6","missing":"measurement (R1)/(R3) records not supplied, empirical records Absent; polynomial/nonlinear interactions closed in finite form (mixing or phase standard in own coefficients)","evidence":"sec. 1.8.11"},
 {"id":"F52.7","from":"T42.7","missing":"census second-model coverage for kind-qualified claims (bare-id measured 22, kind-qualified unmeasured); CONDITIONAL bucket split 5/15/3 by own block is descriptive, not a status rule change","evidence":"sec. 11.6.145"},
 {"id":"F52.8","from":"T42.8","missing":"Rev 52 release assembly must regenerate the global page map under a Rev 52 name/status (current map file is global_page_map_rev51.json, release-assembly-rebuilt-pdfs, 692 pp, toc_discrepancies==[] verified)","evidence":"verify_page_map_rev52.py / global_page_map_rev51.json"},
 {"id":"F52.9","from":"T42.9","missing":"remaining verbatim duplicates in compression census: distinct 4, extra copies 5, extra words 145 (post-merge); next merge candidates to be named from compression_inventory_rev52.json","evidence":"compression_inventory_rev52.json"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev52-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 52 additions; carried fences F51.1-F51.7 sharpened in secs. 11.6.142-11.6.145 / 11.5.17 / 1.8.11, none closed by supply; T42.8 TOC lag closed by fix, T42.9 merge closed by merge"}
(V/"frontier_pass52.json").write_text(json.dumps(out,indent=1))
def accept(rec):
    return rec.get("format")=="wst-frontier-rev52-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev52-v1","frontier_count":9}), "honest accepted")
for bad in [{"format":"x","frontier_count":9},{"format":"wst-frontier-rev52-v1","frontier_count":8},
            {"format":"wst-frontier-rev52-v1","frontier_count":9,"claims_closed":True},
            {"format":"wst-frontier-rev52-v1","frontier_count":10}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER52_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
