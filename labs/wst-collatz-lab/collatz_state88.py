t = open('/datastore2/xavi-wg/math/wst-collatz-lab/STATE.md').read()
print('LEN', len(t))
print('HEAD074', '074 unified periodic-block fixed-point PROMOTED' in t)
print('TAIL', t[-650:])
