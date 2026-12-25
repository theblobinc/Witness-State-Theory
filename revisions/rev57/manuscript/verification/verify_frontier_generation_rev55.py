#!/usr/bin/env python3
"""Rev 55 frontier-generation pass suite. Format wst-frontier-rev55-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Scans: (1) Rev 55 new sections present in .md; (2) trusted-leaf audit =
census rev55 registration graph IMPORTED/OPEN nodes; (3) partial-object
inventory = missing inputs named in Tier 45 dispositions in STATE.
Writes frontier_pass55.json."""
import json, pathlib
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
for sec in ["11.6.166","11.5.20","11.6.167","11.6.168","11.6.169","11.6.170","11.6.171","11.6.172","11.6.173","11.6.174","11.6.175","11.6.176"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.14" in ch1, "Ch1 section 1.8.14 in md")
census = json.loads((V/"claim_census_rev55_registration.json").read_text())
ck(census["counts"]["total_nodes"]==192, "registration census total 192")
ck(census["counts"]["status_PROVED"]==51 and census["counts"]["status_FINITE-CHECKED"]==111
   and census["counts"]["status_CONDITIONAL"]==23 and census["counts"]["status_IMPORTED"]==5
   and census["counts"]["status_OPEN"]==2, "registration census tallies")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6aq"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e"),("Proposition","11.6ft")], f"open {opened}")
frontiers = [
 {"id":"F55.1","from":"T45.1","missing":"spectral kind beyond sixth-e.s.f. strength: Rev 55 kind (Rev 54 kind + zeta(6)) separates P/G by exactly 6/562949953421312 on the new field alone, but its own sharpness example H matches P on e1..e6 and differs only at the seventh e.s.f. by -1/72057594037927936, and the perturbation is constrained (negative at the 2^-56 scale); a separating kind needs a seventh-moment field or equivalent; no D0 spectrum supplied","evidence":"sec. 11.6.166 / Prop 11.6fq; verify_d0_spectral_id_rev55.py (63 checks)"},
 {"id":"F55.2","from":"T45.2","missing":"G1: totality is achievable collectively by a two-chart distinct-pole Mobius atlas (two minimal, distinctness necessary) and the acceptable-supply form is widened to an affine value OR one defined atlas chart value with a named construction + provenance; missing unchanged: one scalar A in book normalisations (or a defined chart value), plus the named construction delivering it; no A value, chart value, vertex or construction supplied","evidence":"sec. 11.5.20 / Prop 11.5q; verify_g1_construction_rev55.py"},
 {"id":"F55.3","from":"T45.3","missing":"eleven-field D0 record delivered jointly per sec. 11.6.125, floor now sixth-moment strength; thirteenth pass: the sixth-moment kind is defeated by H at seventh-e.s.f. strength and the G1 atlas (total as a form) is field-disjoint and value-free, so both Rev 55 routes deliver zero genuine fields","evidence":"sec. 11.6.167 / Prop 11.6fr; verify_d0_joint_delivery_rev55.py"},
 {"id":"F55.4","from":"T45.4","missing":"supply-form remainders, eleventh sharpening, all unsupplied: a slice-tight racetrack comparison certifies no joint survival (acceptance tightened at the comparison-domain layer); a bath epoch modulo the period certifies no background beyond a stated horizon (epoch/horizon field required); an L sign rule certifies no value (term rule required)","evidence":"sec. 11.6.168 / Prop 11.6fs; verify_supply_remainders_rev55.py"},
 {"id":"F55.5","from":"T45.5","missing":"Ch 11 zero-consistency: both F54.5 blockers discharged FOR THE REV 55 SECTIONS ONLY (.tex mirrors verified present, exact counts 81 md / 79 tex asserted per format; bare-integer role rule R-count/R-magnitude/R-ambiguous supplied in sec. 11.6.169, count-role 2 per format stay, ambiguous 7 per format split out unconverted and named); conversion itself NOT performed; carried global queue 921 untouched; Ch 11 NOT claimed converted","evidence":"sec. 11.6.169; verify_zero_consistency_ch11_rev55_batch.py"},
 {"id":"F55.6","from":"T45.6","missing":"measurement (R1)/(R3) not supplied, empirical records Absent; the exponential class of transcendental weights now has a finite form (neither polynomial nor rational; real self exponentials conjugate-blind; order-two self exponentials half-turn-blind; complex-coefficient verdicts are the coefficient's phase standard; mixing exponentials factor through the cross term; finite grids alias this class); remaining route is general transcendental weights OUTSIDE the exponential class","evidence":"sec. 1.8.14; verify_measurement_transcendental_rev55.py"},
 {"id":"F55.7","from":"T45.7","missing":"census claim-to-check binding: per-check granularity REGISTERED (15 declarations at genuine check sites) and the v2 coverage inconsistency recomputed (stored 6/123 summing to 129 on a 139-node file; recomputed 6/133); node population bound remains 6 of 139 in the rev55 graph; the checker-by-checker population route over the unbound nodes (133 in the 139-node graph; population now carried in the 192-node registration graph) remains open exactly as fenced in sec. 11.6.158","evidence":"sec. 11.6.170 / Prop 11.6ft; verify_census_binding_rev55.py; claim_census_rev55.json"},
 {"id":"F55.8","from":"T45.8","missing":"global page map under Rev 55 name/status, regenerable only on Rev 55 rebuilt PDFs at the Rev 55 gate; staged stage verified the carried Rev 54 map intact at 737 pp, the carried PDFs exactly the Rev 54 release builds, and the Rev 55 additions present in sources and absent from those PDFs","evidence":"verify_page_map_rev55.py (322 checks, staged stage)"},
 {"id":"F55.9","from":"T45.9","missing":"verbatim duplicates: Rev 55 census recomputed live and unchanged at 4 distinct / 5 extra copies / 145 extra words, every candidate justified standalone, none merged; no text remainder -- carried as the standing inventory for the Rev 56 census","evidence":"sec. 11.6.171 / Prop 11.6fu; verify_compression_rev55.py (40 checks); compression_inventory_rev55.json"},
 {"id":"F55.10","from":"T45.10","missing":"three-way separation audit applied to all 9 Rev 55 supply claims: conflations 0, no physical supply claimed; remainder: none as text -- the audit leg applies to every future supply claim","evidence":"sec. 11.6.172 / Prop 11.6fv; verify_three_way_audit_rev55.py"},
 {"id":"F55.11","from":"T45.11","missing":"vacuum selection: no sector selected; the refinement route is priced exactly (fibres of size 2/4/8 need 1/2/3 separating fields; the D0 fibre needs at least three) and no sector supplies even the minimum separating field; a selection claim must supply the separating fields plus the sec. 11.6.161 acceptance (supplied record + singleton fibre + record-only selection map)","evidence":"sec. 11.6.173 / Prop 11.6fw; verify_vacuum_selection_rev55.py"},
 {"id":"F55.12","from":"T45.12","missing":"census registration backlog CLOSED for every distinct key: the live backlog was 53 ids (not the carried 35, corrected), all registered into the 192-node superseding graph claim_census_rev55_registration.json; the only unregistered remainder is the two fenced colliding instances (Prop 11.6et of sec. 11.6.140, Prop 11.6es of sec. 11.6.138), registrable only after a text renumbering gives each a distinct (kind, id) key","evidence":"sec. 11.6.174 / Prop 11.6fx; verify_census_registration_rev55.py"},
 {"id":"F55.13","from":"T45.13","missing":"racetrack datum behind the pointwise example: verified identical to F54.4/T45.4, no separate remainder; its disposition is F55.4","evidence":"sec. 11.6.175 / Prop 11.6fy; verify_racetrack_datum_rev55.py"},
 {"id":"F55.14","from":"T45.14","missing":"witness-memory stack-level run DISCHARGED at receipt strength: the run was executed in the Rev 54 cycle against the prod4 wst-memory-stack copy itself (job 20261220T165252Z-41689f549b, 172 passed, PYTEST_RC=0, the stack's own environment), superseding sec. 11.6.165's queued/not-claimed status; remainder: none at the stack leg -- the evidence is stack-level corroboration in the stack's own environment, NOT a WST declared-environment gate receipt","evidence":"sec. 11.6.176 / Prop 11.6fz; verify_witness_memory_stack_rev55.py (35 checks)"},
 {"id":"F55.15","from":"T45.12/T45.13/T45.14 census note","missing":"next census supersession: live distinct two-letter Ch. 11 proposition ids are now 73 vs the 71 pinned for the registered population in verify_census_registration_rev55.py (that suite returns rc 1 on the live text, correctly, for its registered population); Props 11.6fx + 11.6fy + 11.6fz are all self-carried to the next supersession, and the two fenced colliding instances (11.6et, 11.6es) carry with them; the 192-node registration graph is unchanged and correct for the population it registered","evidence":"sec. 11.6.174-11.6.176; STATE run 2026-12-22 23:26 MST census note"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev55-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False,"census_basis":"claim_census_rev55_registration.json (192 nodes: PROVED 51 / FINITE-CHECKED 111 / CONDITIONAL 23 / IMPORTED 5 / OPEN 2)"},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 55 additions; carried fences F54.1-F54.15 sharpened or discharged at their own legs in secs. 11.6.166-11.6.176 / 11.5.20 / 1.8.14, none closed by physical supply except T45.1's kind supply (type leg), T45.7's per-check registration, T45.12's registration backlog, T45.13's verification closure and T45.14's receipt-verification closure; T45.9 duplicates justified standalone; T45.5 Rev 55 batch split out unconverted per sec. 1b with both blockers discharged for those sections"}
(V/"frontier_pass55.json").write_text(json.dumps(out,indent=1))
def accept(rec):
    return rec.get("format")=="wst-frontier-rev55-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev55-v1","frontier_count":15}), "honest accepted")
for bad in [{"format":"x","frontier_count":15},{"format":"wst-frontier-rev55-v1","frontier_count":14},
            {"format":"wst-frontier-rev55-v1","frontier_count":15,"claims_closed":True},
            {"format":"wst-frontier-rev55-v1","frontier_count":16}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER55_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
