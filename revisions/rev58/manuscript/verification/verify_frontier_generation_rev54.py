#!/usr/bin/env python3
"""Rev 54 frontier-generation pass suite. Format wst-frontier-rev54-v1.
Code layer: plain 0 exemption declared (layer-tagged notation, Rev 51).
Scans: (1) Rev 54 new sections present in .md; (2) trusted-leaf audit =
census rev54 v2 IMPORTED/OPEN nodes; (3) partial-object inventory =
missing inputs named in Tier 44 / S54 dispositions in STATE.
Writes frontier_pass54.json."""
import json, pathlib
W = pathlib.Path(__file__).resolve().parent.parent
V = W / "verification"
checks = 0
def ck(cond, msg):
    global checks; checks += 1
    assert cond, msg
ch11 = (W/"Witness_State_Theory_Chapter_11.md").read_text()
ch1 = (W/"Witness_State_Theory_Chapter_1.md").read_text()
for sec in ["11.6.155","11.5.19","11.6.156","11.6.157","11.6.158","11.6.159","11.6.160","11.6.161","11.6.162","11.6.163","11.6.164","11.6.165"]:
    ck(sec in ch11, f"Ch11 section {sec} in md")
ck("1.8.13" in ch1, "Ch1 section 1.8.13 in md")
census = json.loads((V/"claim_census_rev54_v2.json").read_text())
ck(census["counts"]["total_nodes"]==139, "census v2 total 139")
imported = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="IMPORTED")
opened = sorted((n["kind"],n["id"]) for n in census["nodes"] if n["status"]=="OPEN")
ck(imported==[("Definition","11.10"),("Definition","11.5"),("Proposition","11.1"),("Proposition","11.6z")], f"imported {imported}")
ck(opened==[("Proposition","11.6e")], f"open {opened}")
frontiers = [
 {"id":"F54.1","from":"T44.1","missing":"spectral kind beyond fifth-e.s.f. strength: Rev 54 kind (with zeta(5)) separates P/F by 5/1099511627776 but its own sharpness example G matches P on zeta(1..5), differing only at the sixth e.s.f. by +1/562949953421312; a separating kind needs a sixth-moment field or equivalent; no D0 spectrum supplied","evidence":"sec. 11.6.155"},
 {"id":"F54.2","from":"T44.2","missing":"G1 amplitude field A=-v*gamma*c value in book normalisations PLUS a named construction delivering the vertex-free affine field; rational-field classification complete: totality on the whole fibre forces affine again (Mobius fields separate only where defined)","evidence":"sec. 11.5.19"},
 {"id":"F54.3","from":"T44.3","missing":"eleven-field D0 record delivered jointly per sec. 11.6.125; twelfth pass: both Rev 54 routes deliver zero genuine fields (fifth-moment kind defeated by G; G1 total separating fields are affine, a different record type)","evidence":"sec. 11.6.156 / Prop 11.6fg"},
 {"id":"F54.4","from":"T44.4","missing":"supply-form remainders, tenth sharpening, all unsupplied: racetrack comparison must be TIGHT (domain infimum + attaining point, or certified lower bound EQUAL to candidate value); bath identifier must also carry the anchor EPOCH; L certificate must carry a SIGN RULE deciding the sign at every index from the stated height onward","evidence":"sec. 11.6.157 / Prop 11.6fh"},
 {"id":"F54.5","from":"T44.5","missing":"Ch 11 zero-consistency: ambiguous classes deterministically sub-subclassified per pattern (Rev 53 batch residual 102; Rev 54 batch residual 86) and split out UNCONVERTED; conversion blocked on (a) .tex mirrors of the Rev 54 sections (gate assembly) so exact counts are assertable in both formats, and (b) a role rule for bare-integer magnitudes; carried global queue 921 unchanged; Ch 11 NOT claimed converted","evidence":"verify_zero_consistency_rev54_new_batch.py (142 checks)"},
 {"id":"F54.6","from":"T44.6","missing":"measurement (R1)/(R3) not supplied, empirical records Absent; rational half of the non-polynomial route closed in the polynomial senses (geometric weight, grid aliasing, conjugate-blind self weight, amplitude-factored mixing); remaining route is TRANSCENDENTAL weights (e.g. exponential of a self monomial)","evidence":"sec. 1.8.13"},
 {"id":"F54.7","from":"T44.7","missing":"census claim-to-check binding field registered and populated checker-declared only: bound 6 of 139 (v2 census); remaining nodes bind only by per-checker authorial declaration in a later pass, never by mention; per-check granularity (which declaration checks which part of a multi-part claim) unregistered","evidence":"sec. 11.6.158 / Prop 11.6fi; claim_census_rev54_v2.json"},
 {"id":"F54.8","from":"T44.8","missing":"global_page_map_rev54.json under Rev 54 name/status, regenerable only on Rev 54 rebuilt PDFs at gate assembly; staged stage verified the carried Rev 53 map intact at 719 pp and Rev 54 sections present in sources only","evidence":"verify_page_map_rev54.py (staged stage, 321 checks)"},
 {"id":"F54.9","from":"T44.9","missing":"verbatim duplicates: Rev 54 census unchanged 4 distinct / 5 extra copies / 145 extra words, all justified standalone (chapter References), none merged; no text remainder -- carried as the standing inventory for the Rev 55 census","evidence":"sec. 11.6.159 / Prop 11.6fj; compression_inventory_rev54.json"},
 {"id":"F54.10","from":"T44.10","missing":"three-way separation audit applied to all 9 Rev 54 claims: conflations 0, no physical supply claimed; remainder: none as text -- the audit leg applies to every future supply claim","evidence":"sec. 11.6.160 / Prop 11.6fk"},
 {"id":"F54.11","from":"T44.11","missing":"vacuum selection: no sector selected (circle, D0 eight-candidate, joint-record attempts); preference on a non-singleton fibre ties or disagrees, so a selection claim must carry the supplied record + a fibre computation proving singleton on its stated class + a selection map factoring through the record alone; preference-assisted choices must be labelled preference-relative","evidence":"sec. 11.6.161 / Prop 11.6fl"},
 {"id":"F54.12","from":"T44.12","missing":"census fibre fields: v2 census at 139 nodes, 11 computed-fibre nodes; remainder is a registration backlog of 35 two-letter Ch. 11 ids plus the 11.6et colliding instance, named with no missed fibre (per the text audit)","evidence":"sec. 11.6.162 / Prop 11.6fm; claim_census_rev54_v2.json"},
 {"id":"F54.13","from":"T44.13","missing":"racetrack datum behind the pointwise example: verified identical to F53.4/T44.4, no separate remainder; its disposition is F54.4","evidence":"sec. 11.6.163 / Prop 11.6fn"},
 {"id":"F54.14","from":"S54.1","missing":"DUO label semantics settled: five labels are SEPARATE AXES (324-state product, per-axis meet, projections homomorphisms); tagged union FALSE and ordered cascade not a semantics; remainder: none as theory -- application of the semantics inside the live wst-memory stack is F54.15","evidence":"sec. 11.6.164 / Prop 11.6fo"},
 {"id":"F54.15","from":"S54.2","missing":"witness-memory experiments DONE at protocol level (receipt consistency atomic over 36 interruption cases; DUO claim NARROWED to compositional locality only -- no information advantage); remainder: the stack-level run against the prod4 wst-memory-stack copy, queued with the Rev 54 gate","evidence":"sec. 11.6.165 / Prop 11.6fp"},
]
for f in frontiers: ck(f["missing"] and f["evidence"], "frontier fields")
out = {"format":"wst-frontier-rev54-v1","status":"staged-unverified","frontiers":frontiers,
       "trusted_leaf_audit":{"imported":imported,"open":opened,"new_leaf_admitted":False,"census_basis":"claim_census_rev54_v2.json (139 nodes)"},
       "type_mismatch_scan":"no new unflagged class-F step in Rev 54 additions; carried fences F53.1-F53.13 sharpened in secs. 11.6.155-11.6.165 / 11.5.19 / 1.8.13, none closed by supply except T44.1's kind supply (type leg) and T44.7's registration; T44.9 duplicates justified standalone; T44.5 batches split out unconverted per sec. 1b"}
(V/"frontier_pass54.json").write_text(json.dumps(out,indent=1))
def accept(rec):
    return rec.get("format")=="wst-frontier-rev54-v1" and rec.get("frontier_count")==len(frontiers) and not rec.get("claims_closed")
ck(accept({"format":"wst-frontier-rev54-v1","frontier_count":15}), "honest accepted")
for bad in [{"format":"x","frontier_count":15},{"format":"wst-frontier-rev54-v1","frontier_count":14},
            {"format":"wst-frontier-rev54-v1","frontier_count":15,"claims_closed":True},
            {"format":"wst-frontier-rev54-v1","frontier_count":16}]:
    ck(not accept(bad), "forged rejected")
print(f"FRONTIER54_OK checks={checks} frontiers={len(frontiers)} imported={len(imported)} open={len(opened)}")
