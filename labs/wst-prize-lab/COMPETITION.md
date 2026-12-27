# COMPETITION.md — verified facts (2026-12-20 01:09 PCT)

Source: official Kaggle competition page https://www.kaggle.com/competitions/santa-2026 (read 2026-12-20)
plus Hugh's directive 2026-12-20 01:06 PCT. Secondary summaries (breakpoint.games, 1001rss) agree.

- Santa 2026 — The Elf Calculator. Opened 2026-11-18. Prize pool $50,000 USD
  (1st $12,000, 2nd/3rd $10,000, 4th $8,000, Rudolph Prize $10,000 for longest time at #1 — per secondary summary).
- Entry / team-merger deadline: January 21, 2027. Final submissions: January 28, 2027 23:59 UTC.
- Scoring: replay each program for the 1,000 scored puzzles; score = total instruction count; lower better;
  no public/private split; every instruction counts (duplicates, post-coverage); any invalid program rejects the whole submission; no partial credit.
- Format: UTF-8 CSV, columns id,program exactly; ids scored_0001..scored_1000 exactly once; row order irrelevant.
- Instruction: JSON 4-array [op, srcA, srcB, dest]; op in + - * /; registers 0..47; both sources must be defined;
  sources read before dest overwrite; dest may equal a source; both sources may be the same register.
- Limits: 48 registers; max 4,096 instructions/program; max 131,072 UTF-8 bytes per program cell;
  every register value a positive integer <= the puzzle's value_limit (value_limit <= 10^18).
- Sample submission: at most 2,873 instructions for any single puzzle (official page).
- Data files (require joining the competition + accepting rules on Kaggle): puzzles.csv
  (starting_values, targets, value_limit per puzzle), practice_puzzles.csv (200 rows, with lower_bound column),
  sample_submission.csv.
- Prize winners must post a detailed solution write-up in the competition forums within 14 days of close.

## Kaggle access status (2026-12-20, updated run 2 ~01:20 PCT)
RESOLVED by Hugh 2026-12-20 ~01:12-01:16 PCT: he joined the competition himself and uploaded the official
data (santa-2026.zip). Canonical copies staged in the goal workspace at hidden_files/kaggle-data/
(puzzles.csv 1,000 rows; practice_puzzles.csv 200 rows; sample_submission.csv 1,000 rows) — no Kaggle API
access or credentials are needed for the data. Hugh also placed a Kaggle API token on prod4 at
~/.kaggle/access_token (mode 600; value never recorded) for optional API use (metadata/leaderboard);
external submission still requires Hugh's explicit authorization. Nothing is waiting on Hugh.
Public community program banks are NOT used as incumbents (provenance/licence + Hugh's data discipline);
the baseline comes from the official sample_submission.csv — verified VALID, total 1,490,379 (run 2).
