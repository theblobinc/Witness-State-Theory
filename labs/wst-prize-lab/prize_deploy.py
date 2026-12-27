"""WST Prize Lab deploy orchestrator (runs on prod4 via bounded job).
Downloads official Kaggle data with the on-host token, waits for the lab
source files (placed by dev_rpc), verifies the sample submission with the
lab verifier, and writes a baseline receipt into the lab tree.
"""
import csv, hashlib, json, os, subprocess, sys, time, zipfile

LAB = "/datastore2/xavi-wg/math/wst-prize-lab"
DATA = os.path.join(LAB, "data")
CSV_SHA = {
    "puzzles.csv": "b0c70d849eca078a0e1cf9a4f7b47fd40b7435663f6f84de6725f84724500428",
    "practice_puzzles.csv": "a87e4e0ad263f31af1a9e51459117212b03404339c5940be3aa6afd1596ff6d9",
    "sample_submission.csv": "5b9d3ba58b58c6b3c158ba2e7cc98ae66994a0f21168c95e65297214e274ab5d",
}
SRC_SHA = {
    "src/verifier.py": "d37f103bbe266049ad516ba9973418d7ffd01119e37901b5eb003860c49e251f",
    "src/solver.py": "d7db87155586c6dc28b99109259c08dd0543d28d1b52aa162748cfd614aad733",
    "COMPETITION.md": "687f3d2f49a7759d87145ed915d1ad59a0f903ad4f59f229488cefa59442147c",
}

def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def have_csvs():
    return all(os.path.exists(os.path.join(DATA, n)) and sha(os.path.join(DATA, n)) == s
               for n, s in CSV_SHA.items())

def download():
    if have_csvs():
        print("DATA already present, sha ok")
        return True
    zpath = os.path.join(DATA, "santa-2026.zip")
    tok = os.path.expanduser("~/.kaggle/access_token")
    ok = False
    if os.path.exists(tok):
        token = open(tok).read().strip()
        r = subprocess.run(["curl", "-sL", "-H", "Authorization: Bearer " + token,
                            "-o", zpath,
                            "https://www.kaggle.com/api/v1/competitions/data/download-all/santa-2026"],
                           capture_output=True, text=True, timeout=600)
        ok = os.path.exists(zpath) and os.path.getsize(zpath) > 100000
        print("curl download rc", r.returncode, "zip bytes", os.path.getsize(zpath) if os.path.exists(zpath) else -1)
    if not ok:
        r = subprocess.run(["kaggle", "competitions", "download", "-c", "santa-2026", "-p", DATA],
                           capture_output=True, text=True, timeout=600)
        print("kaggle cli rc", r.returncode, (r.stdout or "")[-200:], (r.stderr or "")[-200:])
    if os.path.exists(zpath):
        with zipfile.ZipFile(zpath) as z:
            z.extractall(DATA)
    return have_csvs()

def main():
    os.makedirs(DATA, exist_ok=True)
    if not download():
        print("DEPLOY_FAIL data download or sha mismatch")
        return 1
    print("DATA_OK sha256 verified for all 3 official files")
    deadline = time.time() + 900
    while time.time() < deadline:
        if all(os.path.exists(os.path.join(LAB, p)) and sha(os.path.join(LAB, p)) == s
               for p, s in SRC_SHA.items()):
            break
        time.sleep(5)
    else:
        print("DEPLOY_FAIL source files did not arrive in time")
        return 1
    print("SRC_OK lab source files present, sha verified")
    sys.path.insert(0, os.path.join(LAB, "src"))
    from verifier import verify_submission
    puzzles = {}
    with open(os.path.join(DATA, "puzzles.csv")) as f:
        for row in csv.DictReader(f):
            puzzles[row["id"]] = (json.loads(row["starting_values"]), json.loads(row["targets"]),
                                  int(row["value_limit"]))
    rows = {}
    with open(os.path.join(DATA, "sample_submission.csv")) as f:
        for row in csv.DictReader(f):
            rows[row["id"]] = json.loads(row["program"])
    res = verify_submission(puzzles, rows)
    if not res["valid"]:
        print("DEPLOY_FAIL sample invalid:", res["reason"])
        return 1
    receipt = {"total_instructions": res["total_instructions"], "valid_puzzles": 1000,
               "verified_on": "prod4", "verifier": "src/verifier.py"}
    with open(os.path.join(LAB, "results", "baseline-receipt.json"), "w") as f:
        json.dump(receipt, f, indent=1)
    print("BASELINE_OK total_instructions", res["total_instructions"])
    print("PRIZE_DEPLOY_DONE")
    return 0

if __name__ == "__main__":
    sys.exit(main())
