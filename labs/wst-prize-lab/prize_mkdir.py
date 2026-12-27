import os, sys, shutil, subprocess
b = "/datastore2/xavi-wg/math/wst-prize-lab"
for d in ("src", "data", "results", "entry"):
    os.makedirs(os.path.join(b, d), exist_ok=True)
print("MKDIR_OK", os.path.isdir(b))
print("PY", sys.version.split()[0])
print("KAGGLE_CLI", shutil.which("kaggle"))
print("TOKEN_FILE", os.path.exists(os.path.expanduser("~/.kaggle/access_token")))
print("DU_MATH_MB", subprocess.run(["du", "-sm", "/datastore2/xavi-wg/math"], capture_output=True, text=True).stdout.split()[0])
