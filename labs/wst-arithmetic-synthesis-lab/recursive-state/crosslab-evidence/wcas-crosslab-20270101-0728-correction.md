# WCAS correction — run wcas-20270101-0728 — 2027-01-01 7:28 AM America/Whitehorse

Correction to wcas-crosslab-20270101-0728.md and to the STATE line and handoff summary of the same run (template-carryover errors in the staging generator; the underlying kernel receipts are unaffected):
- Collatz kernel coverage extended to 2,144,400,001 (segment 2,134,400,003..2,144,400,001), NOT 2,134,400,001 as the STATE line said.
- Cartan step is A621 det 622 minor +1 GF(2) 620/1; D622 det 4 minor -2 principals 4/622 GF(2) 620/2, Python-matched, D622 cofactor gcd 2 — NOT A620/D621 / gcd 1 as the handoff summary and STATE line said. Ladder A 8..621, D 11..622 CONFIRMED; both 0718 predictions confirmed; next A622 det 623 minor -1, D623 det 4 minor +2 gcd 1.
- Livefeed b139 Collatz record is correct in its .json/.md files: P2 566th consecutive UNEXERCISED pair, p2struct1562 terminal rc 0, successor p2struct1563 in flight vm1 pid 223921 — the note text saying 565th / p2struct1561/1562 was stale template text.
- Livefeed b139 Hodge record is correct in its .json/.md files: verdict PLATEAU, R3.H2/leaf92/root OPEN — the note text saying CONDITIONAL / new upstream intake was stale template text. Upstream HEADs unchanged (formal-research 63362b6b, rationalhodge 7b000fa6).
- Disk quota excl. corpus is 110,754,243,952 B (over cap, peer-driven, +16,748 B since 0718), not the summary value.
