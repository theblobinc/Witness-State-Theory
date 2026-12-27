# Contiguous array-native sparse index support
IndexRows stores immutable bytes-backed contiguous uint8 positive ordinal arrays, with explicit named axes and empty/scalar shape. Input validation checks complete rows, ordinal range, uniqueness and dimensional bounds once. Internal natural joins maintain unique full assignments and canonical lexical row ordering, carrying coefficient pair indices in lockstep. Projection returns unique support and inverse grouping indices; projection is structural and does not imply nonvanishing sums. Common keys use exact six-bit fields for up to ten axes, complete tuples beyond that. Match counts are capped before allocating pair arrays. The sparse functional executor offers an explicit array backend, retaining prepared support across joins within each elimination group; original canonical wire encoding and symbolic coefficient arithmetic remain unchanged. It still converts to tuple-keyed tables at group boundaries. The reference Python replay is unchanged. The automatic backend remains Python pending end-to-end qualification. Prepared-array matching benchmark excludes initial construction, reported separately; it is not an end-to-end contraction timing. No GPU deployment, floating-point approximation, or new physical quantum admissibility is claimed.

## Measured prepared-support performance (production 4, 2026-12-13)
Python 3.12.3, NumPy 2.4.6, seven rotating-order repetitions, seed 713. All timings are milliseconds. Construction is a separate one-shot observation, not included in prepared matching. Python uses the reference dictionary join returning a list; the NumPy APIs return arrays. No end-to-end speedup or universal threshold is implied.

| Rows per operand | Width | Shared | Matches | Python | Tuple NumPy | Prepared array | Initial preparation |
|---:|---:|---:|---:|---:|---:|---:|---:|
|128|4|2|4|0.2378|0.4455|0.1440|8.8589|
|512|8|2|60|1.0979|2.2180|0.2479|3.8412|
|2048|8|4|0|4.1698|7.6332|0.4402|11.6474|
|4096|16|8|0|11.2042|24.6817|0.9730|29.0008|
|4096|16|16|0|26.2844|53.5335|14.3813|29.8374|
|512|8|2|4104|1.2201|1.9816|0.2337|2.7471|
|1024|8|2|16203|3.6594|4.4771|0.7669|6.4534|

Prepared matching was faster in all seven measured configurations; initial construction, materialization, symbolic arithmetic, sorting and group-boundary conversions can erase this benefit. Higher fanout examples are kernel-only stress cases above the executor's intermediate support limit. Reproduce with python3 -m benchmarks.array_sparse_index. Three targeted gates passed in evidence/20261213T145400126134Z/. Auto remains the reference Python backend.
