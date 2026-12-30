import sys
p, a, b = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
d = open(p, "rb").read()
sys.stdout.write(d[a:b].decode("utf-8", "replace"))
