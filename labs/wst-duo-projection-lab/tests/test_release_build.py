import json, pathlib, sys, tempfile, zipfile
sys.path.insert(0, "src")
from release_build import build_release_zip, iter_release_files, nested_zip_entries

fails = 0
with tempfile.TemporaryDirectory() as td:
    lab = pathlib.Path(td)
    (lab / "src").mkdir(); (lab / "src" / "a.py").write_text("x=1\n")
    (lab / "releases").mkdir()
    with zipfile.ZipFile(lab / "releases" / "old.zip", "w") as z:
        z.writestr("inner.txt", "old")
    (lab / "lean").mkdir(); (lab / "lean" / "b.olean").write_bytes(b"\x00")
    out = lab / "releases" / "new.zip"
    n = build_release_zip(lab, out)
    names = zipfile.ZipFile(out).namelist()
    if names != ["src/a.py"]:
        fails += 1; print("BAD NAMES", names)
    if nested_zip_entries(out):
        fails += 1; print("NESTED", nested_zip_entries(out))
    if n != 1:
        fails += 1; print("BAD COUNT", n)
outj = {"failures": fails, "cases": 3}
print(json.dumps(outj))
assert fails == 0, outj
