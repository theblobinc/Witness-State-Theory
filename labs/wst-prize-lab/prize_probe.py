import hashlib, os
LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
for rel in ("src/verifier.py","src/verifier.cpp","src/solver.py","src/test_lab.py","src/baseline.py",
            "COMPETITION.md","ROADMAP.md","baseline-v1.json",
            "data/puzzles.csv","data/practice_puzzles.csv","data/sample_submission.csv",
            "results/baseline-receipt.json"):
    p = os.path.join(LAB, rel)
    if os.path.exists(p):
        h = hashlib.sha256(open(p,"rb").read()).hexdigest()[:12]
        print(rel, os.path.getsize(p), h)
    else:
        print(rel, "ABSENT")
