# WCAS live feed — Prize lab (wst-prize-lab), incumbent of record

First live batch of the WCAS live data feed (Hugh's directive, Dec 30, 2026, 9:03 PM: the labs' live data is fed into WCAS as typed records so WCAS can train off it live and help solve things). Captured Dec 30, 2026, 9:10 PM America/Whitehorse (2026-12-31T04:10:18Z) from the producing lab's own tree records on prod4. The machine-readable record is `wcas-livefeed-20261230-prize.json` beside this note; every datum there carries its type (domain, codomain, typed-zero behaviour, what it is a witness of) and its status. Provenance for every record: the source files below, with the sha256 each carried at capture time.

## Records

1. **prize_incumbent** — the incumbent total stands unchanged at 228,310 instructions over 1,000 of 1,000 valid puzzles, with raw sha256 aa3cde6b955cbcb62be3f571f124d222dfbb745d7aa3b29b970a9bdf82672cfa, produced by the xavi-wg fleet and verified on prod4; the sync receipt carries source stamp (epoch) 1798690057. No import happened this cycle. The relayed 226,102 candidate remains not located anywhere on the cluster and is deliberately not part of this record: it is narrative only until a file lands in the lab's results or workers folders and can be totalled, verified, and diffed against this incumbent.

## Provenance

- `labs/wst-prize-lab/results/incumbent.json` — sha256 `da27d73c5a34c220ef2011b681267381a30969bd343e96ef3197a390894fea56`.
- `labs/wst-prize-lab/results/sync_receipt.json` — sha256 `507b0343dd8167c99746caa63050fd58af045642f1104371e0f2d8aa3fde1ece`.
