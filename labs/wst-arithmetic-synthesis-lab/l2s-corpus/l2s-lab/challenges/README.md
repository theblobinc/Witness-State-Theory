# Challenge tracks

Independent answer-preparation tracks, not computational research labs. Each has its own configuration, historical source copies, upstream brief snapshots, proof staging and private retrieved-evidence dossier. Both use the lab's shared local reservation registry and checker; no automatic external lease, upload or upstream submission.

    python3 src/challenge_tracks.py list
    python3 src/challenge_tracks.py queue   # one unseen candidate from the general catalogue
    python3 src/challenge_tracks.py collatz intake
    python3 src/challenge_tracks.py hodge retrieve
    python3 src/challenge_tracks.py collatz stage --proof /reviewed/answer.lean

After staging, place the reviewed candidate in the dedicated upstream checkout at proofs/<id>.lean, and use src/run.py check and prepare-submission with a reviewed client and the exact proof hash. Do not send private corpus contents or copied local data automatically. The same retrieval adapter accepts a different specific catalogue problem via --problem for reuse within either subject track; the exact brief still gates staging.

The shared corpus query script is the existing WG-FAISS sketch index retrieval interface (neural mode is deliberately disabled pending safe query transport review). It searches locally, with bounded top-k and timeout. No index rebuild, embedding migration, corpus copy or arbitrary remote script execution is performed. Search results are references, not theorem equivalence or proof acceptance.
