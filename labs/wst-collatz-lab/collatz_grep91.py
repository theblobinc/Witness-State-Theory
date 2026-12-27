lines = open('/datastore2/xavi-wg/math/wst-collatz-lab/data/lean_077_compile.log').read().split('\n')
print('TOTAL', len(lines))
for i, ln in enumerate(lines):
    if 'error' in ln:
        print('ERR', ln[:250])
        for e in lines[i+1:i+4]:
            print('   ', e[:180])
