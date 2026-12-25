# Structural preservation and verification report

All inherited numbered equations, displayed mathematics, executable code blocks and propositions were compared with the checksum-verified parent archive. Historical records are external to the scientific manuscript.

| Chapter | Parent equations | Current equations | Parent propositions | Current propositions | Display blocks retained |
|---|---:|---:|---:|---:|---|
| 1 | 48 | 48 | 5 | 5 | All 62 |
| 2 | 68 | 68 | 5 | 5 | All 77 |
| 3 | 68 | 68 | 4 | 4 | All 68 |
| 4 | 64 | 64 | 5 | 6 | All 66 |
| 5 | 61 | 61 | 6 | 6 | All 66 |
| 6 | 56 | 56 | 6 | 6 | All 56 |
| 7 | 52 | 52 | 7 | 7 | All 53 |
| 8 | 24 | 24 | 4 | 4 | All 29 |
| 9 | 5 | 5 | 3 | 3 | All 5 |
| 10 | — | 23 | — | 4 | New chapter |

The eleven illustration assets remain byte-identical. Chapters 2, 6 and 7 are byte-identical in Markdown, TeX and PDF; the other inherited chapters were rebuilt after targeted changes.
All thirteen Python suites returned exit status zero. The new chapter contains 23 numbered equations and four numbered propositions; Chapter 4 adds one proposition label to an existing proof.
All parent code blocks and display math blocks are preserved. The new source is additive; the old mathematical content was not shortened.
The build uses XeLaTeX for seven chapter PDFs, and retains three unchanged chapter PDFs. The combined PDF is regenerated with a new contents page and bookmarks. Visual checks included the new chapter pages, selected rebuilt pages, and the combined contents. This is not an independent scientific proof audit.
