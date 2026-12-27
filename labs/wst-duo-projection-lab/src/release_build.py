"""Permanent release-zip builder (step 459 fix).

Defect (step 458): each release zip recursively included all previous
release zips under releases/, so sizes grew exponentially (Rev 186 zip
reached 7,785,242,375 bytes and pushed /datastore2/xavi-wg/math to
41,496 MB of its 50 GB cap; the zip step also pushed the step-458 job
past its 600 s wrapper timeout).

Fix: a release zip NEVER contains anything under releases/, never
contains another .zip, and never contains .olean build artefacts or
.git internals. All future step drivers must build releases through
build_release_zip here instead of an inline rglob loop.
"""
import pathlib, zipfile

EXCLUDED_TOP = {"releases"}
EXCLUDED_SUFFIXES = {".olean", ".zip"}


def iter_release_files(lab):
    lab = pathlib.Path(lab)
    for p in sorted(lab.rglob("*")):
        if not p.is_file():
            continue
        rel = p.relative_to(lab)
        if rel.parts and rel.parts[0] in EXCLUDED_TOP:
            continue
        if ".git" in rel.parts:
            continue
        if p.suffix in EXCLUDED_SUFFIXES:
            continue
        yield p, rel


def build_release_zip(lab, out_path):
    lab = pathlib.Path(lab)
    out_path = pathlib.Path(out_path)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    n = 0
    with zipfile.ZipFile(out_path, "w", zipfile.ZIP_DEFLATED) as z:
        for p, rel in iter_release_files(lab):
            if p.resolve() == out_path.resolve():
                continue
            z.write(p, rel)
            n += 1
    return n


def nested_zip_entries(zip_path):
    """Names inside a zip that are themselves .zip or under releases/."""
    with zipfile.ZipFile(zip_path) as z:
        return [n for n in z.namelist()
                if n.endswith(".zip") or n.startswith("releases/")]
