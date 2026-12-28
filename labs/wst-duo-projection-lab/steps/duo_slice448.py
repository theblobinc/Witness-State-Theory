import pathlib, sys
txt = pathlib.Path("/datastore2/xavi-wg/math/wst-duo-projection-lab/results/step448b_errdetail.txt").read_text()
a, b = int(sys.argv[1]), int(sys.argv[2])
print(txt[a:b])
