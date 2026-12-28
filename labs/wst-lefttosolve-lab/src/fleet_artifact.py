"""Private OCI archive transfer boundary for a qualified rootless checker.

The WG transport is a separate authorized operation. Import always requires a
new local qualification; an archive hash is not proof of sandbox capability.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

from image_qualification import IMAGE_ID, validate_qualification
from lease_manager import write_json

def digest(path):
    h=hashlib.sha256()
    with Path(path).open("rb") as f:
        for data in iter(lambda:f.read(1024*1024),b""):
            h.update(data)
    return h.hexdigest()

def inspect(image):
    if not isinstance(image,str) or not IMAGE_ID.fullmatch(image):
        raise ValueError("exact image ID required")
    if subprocess.check_output(["podman","info","--format","{{.Host.Security.Rootless}}"],text=True,timeout=30).strip()!="true":
        raise ValueError("rootless Podman required")
    actual=subprocess.check_output(["podman","image","inspect",image,"--format","{{.Id}}"],text=True,timeout=30).strip()
    if actual.removeprefix("sha256:")!=image.removeprefix("sha256:"):
        raise ValueError("image ID mismatch")

def export(image,qualification,archive,manifest):
    q=json.loads(Path(qualification).read_text())
    if not validate_qualification(q,image):
        raise ValueError("local qualification required before export")
    inspect(image)
    archive,manifest=Path(archive),Path(manifest)
    if archive.exists() or manifest.exists() or archive.is_symlink() or manifest.is_symlink():
        raise ValueError("refuse to overwrite artifact")
    if not archive.parent.is_dir():
        raise ValueError("approved artifact directory must already exist")
    with tempfile.TemporaryDirectory(dir=archive.parent,prefix=".lts-export-") as d:
        tmp=Path(d)/"image.oci"
        subprocess.run(["podman","save","--format","oci-archive","--output",str(tmp),image],check=True,timeout=1800)
        tmp.chmod(0o600)
        info={"schema":"wst-lts-fleet-artifact-v1","image_id":image,
              "archive_sha256":digest(tmp),"bytes":tmp.stat().st_size,
              "source_qualification_sha256":digest(qualification),
              "source_host":q["host"],"scope":"private OCI transfer; requalify after load"}
        os.link(tmp,archive)
        write_json(manifest,info)
        return info

def load(archive,manifest,approved_sha):
    archive=Path(archive)
    m=json.loads(Path(manifest).read_text())
    if m.get("schema")!="wst-lts-fleet-artifact-v1" or not isinstance(m.get("image_id"),str) or not IMAGE_ID.fullmatch(m["image_id"]):
        raise ValueError("invalid image transfer manifest")
    if archive.is_symlink() or not archive.is_file() or archive.stat().st_size!=m.get("bytes") or digest(archive)!=m.get("archive_sha256") or approved_sha!=m["archive_sha256"]:
        raise ValueError("archive does not match independently approved hash")
    if subprocess.check_output(["podman","info","--format","{{.Host.Security.Rootless}}"],text=True,timeout=30).strip()!="true":
        raise ValueError("rootless Podman required")
    subprocess.run(["podman","load","--input",str(archive)],check=True,timeout=1800)
    inspect(m["image_id"])
    if digest(archive)!=approved_sha:
        raise ValueError("archive changed during load; reconcile imported image")
    return {"image_id":m["image_id"],"archive_sha256":approved_sha,"loaded":True,"qualified":False,
            "next":"run image_qualification.py on this worker; do not dispatch candidates yet"}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    s=p.add_subparsers(dest="action",required=True)
    x=s.add_parser("export")
    x.add_argument("--image-id",required=True);x.add_argument("--qualification",required=True)
    y=s.add_parser("load");y.add_argument("--approved-sha",required=True)
    for a in (x,y):
        a.add_argument("--archive",required=True);a.add_argument("--manifest",required=True)
    a=p.parse_args()
    out=export(a.image_id,a.qualification,a.archive,a.manifest) if a.action=="export" else load(a.archive,a.manifest,a.approved_sha)
    print(json.dumps(out,indent=2))
if __name__=="__main__":main()
