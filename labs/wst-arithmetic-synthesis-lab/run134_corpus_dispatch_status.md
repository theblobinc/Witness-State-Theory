# WCAS run 134 (2026-12-27)

- Fresh-id census/synthesis dispatch (invocation 2c6802301237390bdae5016c080825ce, job wst-python-2c6802301237390bdae5, launched run 133 on vm1): receipt read-back run 134 still status=submitted ONLY (at=1798392199, spec_sha256 d733b8620d9def2c764a7b74e95fa12abbb27cd3ecee03fc58ada8f7f27c3735) - no node, no exit_code, no terminal receipt. Same submitted-never-executed pattern as the superseded id 1201325b8b822e4a439879f5a3f3a096 (run 132 determination). NOT resubmitted (invocation discipline); terminal check continues next run; if still submitted-only after a full cycle, record second stuck determination.
- Prize prod4 live: 228,310, valid 1,000, stamp 1798392541, source xavi-wg-fleet (flat). Attempts node1 422,720 / node3 497,358 / node4 79,794 (node4 2 err unchanged). Disk 52,097 MB (under 100 GB cap).
- Corpus query syntax corrected run 134: query_index.py takes ONE positional query string plus --corpus flag; runs 133-134 first attempts passed split args and rc 2 usage - defect in probe code, not the index.
- Blank B-HODGE-MOD3-REPLAY still OPEN (mod-3 rank replay vs matrix e6fdcac3 owed). Collatz thresholds pattern A4>=7,A5>=8,A6>=10,A7>=12,A8>=13 stands as last verified.
Provenance: WCAS run 134, host_command PROBE134/134B/134C.
