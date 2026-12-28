import hashlib, os, shutil, json, subprocess
LAB="/datastore2/xavi-wg/math/Witness-State-Theory/labs/wst-collatz-lab"
SHARE="/srv/xavi-recurrence-vm1-prepare/collatz806"
os.makedirs(LAB+"/staging806", exist_ok=True)
shas={}; res={}
for f in ("result_step75.json","result_probe807.json"):
    shutil.copyfile(os.path.join(SHARE,f), LAB+"/staging806/"+f)
    shas[f]=hashlib.sha256(open(LAB+"/staging806/"+f,"rb").read()).hexdigest()
    res[f]=json.loads(open(LAB+"/staging806/"+f).read())
s75=json.loads(res["result_step75.json"]["stdout"]); p7=json.loads(res["result_probe807.json"]["stdout"])
du=subprocess.run(["du","-sm","/datastore2/xavi-wg/math"],capture_output=True,text=True).stdout.split()[0]
entry=f"""
## Run 807 - 2026-12-27 11:03 PM America/Whitehorse
- Watchdog tick (async multi-lane): collected run-806 vm1 receipts and run-805 P1 prod3 receipt; relaunched both lanes in parallel. coordination.sync healthy, no lab-specific peer handoff requiring action. Fleet receipt glob on prod4: 6590 receipt files present, no fresh healthy fleet dispatch receipt verified this run - fleet recovery NOT confirmed; carrier pattern continues, held fleet ids NOT resubmitted. No prod4 compute.
- P2 lane (vm1, carrier806, launch pid 2235116): DONE {{step75:0, probe807:0}}, node vm1.theblobinc.com. step75 (payload sha256 {res['result_step75.json']['payload_sha256']}; result staging806/result_step75.json sha256 {shas['result_step75.json']}): qualifying {s75['qualifying']}, closed_form_failures {s75['closed_form_failures']}, word_count {s75['word_count']}, global max A75 nondesc {s75['global_max_A75_nondesc']} / min A75 desc {s75['global_min_A75_desc']}, nonuniform {s75['nonuniform_count']} - A_75 threshold UNDETERMINED in range; thresholds stand A_4>=7 ... A_48>=77, steps 49-75 undetermined.
- probe807 Q-structure (payload sha256 {res['result_probe807.json']['payload_sha256']}; result staging806/result_probe807.json sha256 {shas['result_probe807.json']}): classes {p7['classes']}, Q=2 count {p7['Q2_count']} - classes (Rg 3, A 5, k 2, word [1,4]); (Rg 7, A 7, k 4, word [1,1,2,3]); (Rg 63, A 54, k 34, long word ending in 4, 22 ones). Q=4 count {p7['Q4_count']}. Q=2 does NOT force a short word: the Rg 63 class has k=34 - small Q occurs at both tiny and large scale; all three Q=2 words end in a_i>=3 (last-step jump), a candidate shape constraint for the Q>=2 lemma, in-range evidence only. P2 OPEN.
- P1 lane (prod3, carrier805p1c, launch pid 392950): p1attain rc 0, node tbi-production-3, payload sha256 ba54bbc1a02ee5860d279e7b213e72b50c1a17911d9e89a4fe81c5156f3c7a5b. ENVELOPE ATTAINMENT EXTENDED k=44..58: targets t_k = min{{A: 2^A > 3^k}} = 70,72,73,75,77,78,80,81,83,85,86,88,89,91,92 for k=44..58; Amin(k) in range (odd n0 <= 1,000,001) equals t_k at EVERY k, and every k is attained (unattained []): minimal attaining starts k=44:4255, 45:20895, 46:17023, 47:12399, 48:77039, 49:15131, 50:14695, 51:73755, 52:15039, 53:111259, 54:41407, 55:116551, 56:110363, 57:147151, 58:104063. WCAS predictions t_49=78 ... t_58=92 CONFIRMED exactly (checked input, attributed to WCAS cross-feed). Attainment previously verified through k=43; now through k=58. Computational evidence at range, not a proof; P1 OPEN.
- Relaunched in parallel this run: vm1 run 808 (step76 + probe808 Q=2/Q=4 structural detail; carrier808 all payloads sha_match True, launch pid 2275176 on vm1) and prod3 P1 run 808 (attainment k=59..73, same range; carrier808p1 sha_match True, launch pid 467274 on tbi-production-3). Receipts collect next tick from the recurrence share / prod3 result files under their recorded identities - never re-launched blind.
- Disk /datastore2/xavi-wg/math = {du} MB (under 100 GB cap).
- Verdicts: P2 lane CONDITIONAL - step75 is threshold volume and probe807 is descriptive Q-structure; no hypothesis discharged, stack level. P1 lane CONDITIONAL - 15 word lengths settled (attained, with range), WCAS envelope predictions verified, but attainment in a finite range does not discharge universal crossing existence. Next: collect run-808 receipts both lanes; Q=2 last-jump shape as candidate lemma; Lean steps 4-48 + J1/J2 QUEUED pending lean fleet smoke.
"""
open(LAB+"/STATE.md","a").write(entry)
print("STATE807 appended", len(entry), shas, "diskMB", du)
