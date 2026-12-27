lines = open('/datastore2/xavi-wg/math/wst-collatz-lab/lean/Work077.lean').read().split('\n')
print('TOTAL', len(lines))
for i in range(7700, 7725):
    if i < len(lines):
        print(i + 1, repr(lines[i][:120]))
