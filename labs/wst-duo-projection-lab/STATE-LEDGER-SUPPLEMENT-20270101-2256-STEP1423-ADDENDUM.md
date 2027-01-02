# STATE LEDGER SUPPLEMENT — 2027-01-01 10:56 PM America/Whitehorse — STEP 1423 ADDENDUM — ALIVE-CHECK CORRECTION

Work_id: proj-step1423-advance-20270101 (addendum). Receipt-verified only.

- The step-1423 supplement's alive counts of -1 for (1200,vm1), (1201,prod3), (1201,vm1) were MCP transport failures ('request did not complete'), NOT evidence the carriers died. Re-probe under fresh read-only hostcmd ids (duo1423b) returned REALMATCH 7 on all three legs — full Pool signature, carriers ALIVE and running. (1200,prod3) outfile already carries OBJAD1200 OK; its count 2 stands as the finished-leg signature. State unchanged: 1200/1201 not yet cross-node Realized; original detached ids stand, nothing resubmitted.
- CE r3 vm1 legs re-globbed by 20-hex prefix this run: r3(82) 62bacb0e109791bea729 ABSENT; r3(83) 511bb1522e376f4091d1 receipt file present but status 'submitted' only (job wst-python-511bb1522e376f4091d1, spec sha 66360d28e79cdf6747a8e0cdf395acb886fdaf2e6f39dbe5e5c5fe09b2a6f123) — unchanged from step 1416; r3(84) be2ecdfb2b048276f7256 ABSENT. PROJ-CE-R3-82/83/84 stay Unresolved; PROJ-CE-R3-85P prerequisites not met.

Verdict: EXTENDING (M(P,X,C) / B.8 OBJAD ladder + CE r3 ladder) — correction of a transport artefact; no discharge.
