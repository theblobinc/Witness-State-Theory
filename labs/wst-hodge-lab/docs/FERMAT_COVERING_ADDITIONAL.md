# Further explicit covering certificates at degrees 45 and 50

The generalized chain construction in FERMAT_CHAIN_COVERING_GENERALIZATION.md
now has two additional connected rational-polynomial covering configurations.
Both target primitive six-entry Hodge words with no complementary pairs;
neither has a shadow obstruction. Exact integer balancing and modular
squarefreeness/coprimality are checked by the existing verifier.

| Fermat degree | Ordered character | Multidegrees | D | gcd reward | canonical upper bound | curve genus |
|---|---|---|---:|---:|---:|---:|
| 45 | (1,18,39,31,16,30) | (2,7,10,3) | 22 | 1083 | -93 | 292 |
| 50 | (4,48,26,1,23,48) | (4,1,4,4) | 13 | 714 | -64 | 169 |

For each, the chain chart is explicitly matched by Möbius transformations.
The polynomial construction chooses distinct rational free roots, then one
block of simple one-points per factor, in acyclic build order. The script
selects small rational scalars ensuring coprimality and simple roots via
reduction at the good prime 1000003. The evaluation determinants are
914799 and 395834 respectively, nonzero modulo that prime. These are
dominant covering configurations; their negative canonical bound yields
uniruledness via the theorem application in the preceding note. This does
not produce a middle-dimensional cycle or certify the general Hodge
conjecture, and the examples are not claimed as previously unresolved
cases.

Replay from the lab root:

    python3 src/fermat_covering_additional.py > /tmp/fermat-covering-additional.json
    cmp /tmp/fermat-covering-additional.json witnesses/fermat-covering-additional.json

The LP search was only a discovery step; the committed verifier uses
exact rational/integer polynomial arithmetic. A bounded scan of the
degree-210 primitive seed (2,9,129,142,168,180), including 2500 sampled
chains and multiplicities up to five, found no reported positive result.
This is not a nonexistence theorem; no closure is claimed for that seed.
