# Sparse index backend qualification — 2026-12-13
Production 4, Python 3.12.3, NumPy 2.4.6. Seed 713, seven interleaved timings per backend per shape. The benchmark validates exact pair-order parity first. Python uses a dictionary-based reference join and returns a list; NumPy validates positive ordinals and uniqueness and returns an integer array. These are practical API timings with different validation and return-format overhead, not a controlled primitive-only comparison. Neither timing includes symbolic contraction or planner execution. The optimized NumPy path uses exact 6-bit fields for at most ten common axes, full tuple comparison otherwise. The first eight-shape run of the original implementation favored Python in every case. The revised twelve-shape run, including higher fanout, also favored Python in every case. Representative medians in milliseconds:
| Rows per operand | Width | Shared | Alphabet | Matches | Python | NumPy |
|---:|---:|---:|---:|---:|---:|---:|
|16|4|2|64|0|0.0338|0.1461|
|128|4|2|64|4|0.2575|0.4806|
|512|8|2|64|60|0.9685|2.1388|
|2048|8|4|64|0|4.3522|7.7655|
|4096|8|4|64|0|10.128|16.4037|
|4096|16|8|64|0|21.1462|26.8446|
|4096|16|16|64|0|18.3741|37.5613|
|512|16|16|64|0|1.9543|4.2962|
|512|8|2|8|4104|1.3195|2.2193|
|1024|8|2|8|16203|4.0236|4.5231|
|2048|8|2|16|16458|7.1207|8.6751|
|4096|8|2|32|16465|9.9491|17.0014|

Reproduce with python3 -m benchmarks.sparse_index_backends. Measurements on a shared busy host are not universal crossover thresholds. Higher fanout benchmark cases exceed the current contraction intermediate support cap and are kernel-only stress cases. Auto mode conservatively selects Python; explicit NumPy remains available and is required to produce identical canonical mathematical bytes. No speculative speedup claim, worker deployment or GPU changes. Future calibration should measure contiguous typed arrays without tuple reconstruction, valid end-to-end workload parity, and actual GPU transfer cost before changing automatic selection.
