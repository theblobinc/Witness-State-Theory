import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz808"
os.makedirs(LAB+"/staging808", exist_ok=True)
shas={}; res={}
for f in ("result_step76.json","result_probe808.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging808/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging808/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging808/"+f).read())
s76=json.loads(res["result_step76.json"]["stdout"]); p8=json.loads(res["result_probe808.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 809 - 2026-12-27 11:13 PM America/Whitehorse
- Watchdog tick (async multi-lane): collected run-808 receipts both lanes; relaunched both lanes in parallel. Fleet receipt glob on prod4: 6592 receipt files (6590 at run 807; increment not attributable to a verified healthy dispatch for this lab) - fleet recovery NOT confirmed; carrier pattern continues, held fleet ids NOT resubmitted. No prod4 compute.
- P2 lane (vm1, carrier808, launch pid 2275176): DONE {{step76:0, probe808:0}}, node vm1.theblobinc.com. step76 (payload sha256 {res['result_step76.json']['payload_sha256']}; result staging808/result_step76.json sha256 {shas['result_step76.json']}): qualifying {s76['qualifying']}, closed_form_failures {s76['closed_form_failures']}, word_count {s76['word_count']}, global max A76 nondesc {s76['global_max_A76_nondesc']} / min A76 desc {s76['global_min_A76_desc']}, nonuniform {s76['nonuniform_count']} - A_76 threshold UNDETERMINED in range; thresholds stand A_4>=7 ... A_48>=77, steps 49-76 undetermined.
- probe808 Q2/Q4 detail (payload sha256 {res['result_probe808.json']['payload_sha256']}; result staging808/result_probe808.json sha256 {shas['result_probe808.json']}): classes {p8['classes']}; Q=2 classes: (Rg 3, A 5, k 2, word [1,4], last 4); (Rg 7, A 7, k 4, word [1,1,2,3], last 3); (Rg 63, A 54, k 34, last 4, 22 ones). Q=4 classes: (Rg 5, A 4, k 1, word [4], last 4); (Rg 27, A 59, k 37, last 3); (Rg 95, A 8, k 5, word [1,1,1,1,4], last 4). ALL six small-Q (Q<=4) classes end in a_i>=3 - the last-jump shape constraint survives Q=4 as well as Q=2, in-range evidence only, candidate for the Q>=2 proof skeleton. P2 OPEN.
- P1 lane (prod3, carrier808p1, launch pid 467274): p1attain rc 0, node tbi-production-3, payload sha256 8ab9be269895b8595fb3e86c787632599d06b29bfc640556a06b3ae3e9e40dd5. ENVELOPE ATTAINMENT EXTENDED k=59..73: targets t_k = 94,96,97,99,100,102,104,105,107,108,110,111,113,115,116 for k=59..73; Amin(k) in range (odd n0 <= 1,000,001) equals t_k at EVERY k, every k attained (unattained []): minimal attaining starts k=59:138751, 60:99007, 61:106239, 62:236991, 63:69375, 64:226767, 65:104303, 66:69535, 67:256511, 68:67583, 69:90111, 70:431899, 71:126575, 72:299259, 73:96383. Attainment now through k=73 (was 58). Computational evidence at range, not a proof; P1 OPEN.
- Relaunched in parallel this run: vm1 run 809 (step77 + probe809 falsification sweep: any class Q<=16 with last a_i<=2 refutes the last-jump candidate; also min Q by last in {{1,2}}; carrier809 all payloads sha_match True, launch pid 2297228 on vm1) and prod3 P1 run 809 (attainment k=74..88, same range; carrier809p1 sha_match True, launch pid 556617 on tbi-production-3). Receipts collect next tick under recorded identities - never re-launched blind.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdicts: P2 lane CONDITIONAL - step76 is threshold volume; probe808 sharpens a candidate shape constraint (small-Q => last jump >=3) but discharges no hypothesis, stack level; next run's probe809 is the falsification test of that candidate. P1 lane CONDITIONAL - 15 more word lengths settled (attained, with range; attainment through k=73), but finite-range attainment does not discharge universal crossing existence. Lean steps 4-48 + J1/J2 QUEUED pending lean fleet smoke.
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE809 appended", len(entry), shas, "diskMB", du)
