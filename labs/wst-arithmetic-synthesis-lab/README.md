# Witness-Constrained Arithmetic Synthesis (WCAS)
Independent MIT research lab, established 2026-12-24. Prize-first; no writes to sibling labs or external submissions. C*(S,T,L,R) is the minimum instruction count among valid programs. Targets count when ever produced; initial targets count; register overwrites permitted. Use the existing prize verifier read-only (python -B). All candidate gains are quarantined locally until replayed against current incumbent, strictly shorter and independently validated. Never claim global optimum from heuristic search.

Run `python3 -B pilot.py` from the lab root. Two local worker processes test 2-to-1 and 3-to-1 window synthesis on the same 20 expensive puzzles; results include source hash and exact verifier hash. Pilot is not global optimization.
