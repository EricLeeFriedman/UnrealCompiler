"""broken_source.py FE SECONDS SEED OUT FILE...

Sources with a few tokens taken out, doubled, swapped or put in, or cut off after a token, as a file is while somebody types it. The
frontend (best one built with --sanitize address) must report errors on each, never crash or hang: what it fails on stays in OUT, and
the exit code is 1. FILE: valid sources, e.g. tests/sema/diag_cases/* and tests/ir/cases/*. The same SEED gives the same programs."""
import random, re, subprocess, sys, os, time
from concurrent.futures import ThreadPoolExecutor
fe, seconds, seed, out = sys.argv[1], float(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
files = [f for f in sys.argv[5:] if os.path.getsize(f) < 20000]
token = re.compile(r'\s+|//[^\n]*|/\*.*?\*/|#[^\n]*|"(?:\\.|[^"\\\n])*"|\'(?:\\.|[^\'\\\n])*\'|\w+|::|->|<<|&&|\|\||\.\.\.|.', re.S)
bits = ['{', '}', '(', ')', ';', '<', '>', '=', ',', '::', 'class', 'template', '[', ']', ':', '~', 'operator', 'namespace N {', 'struct {', 'enum', '#pragma pack(push,1)\n', 'friend', 'extern "C" {', 'int', 'requires', 'using']
def one(i):
    r = random.Random(seed * 1000003 + i)
    t = token.findall(open(r.choice(files), errors='replace').read())
    real = [k for k, x in enumerate(t) if x.strip() and not x.startswith(('//', '/*', '#'))]
    if len(real) < 5: return None
    if r.randint(0, 3) == 0:
        del t[r.choice(real):]
        real = []
    for _ in range(r.randint(1, 4) if real else 0):
        k = r.choice(real)
        w = r.randint(0, 4)
        if w == 0: t[k] = ' '
        elif w == 1: t[k] += ' ' + t[k]
        elif w == 2: t[k] = r.choice(bits)
        elif w == 3: t[k] += ' ' + r.choice(bits) + ' '
        else:
            j = r.choice(real); t[k], t[j] = t[j], t[k]
    path = os.path.join(out, 'b%d_%d.cpp' % (seed, i))
    open(path, 'w').write(''.join(t))
    pre = os.path.join(out, 'predefines.h')
    open(path + '.job', 'w').write('cwd %s\nmain %s\npredefines %s\ndate Jan  1 2026\ntime 00:00:00\n' % (out, path, pre))
    open(path + '.list', 'w').write('%s.job\t%s.out\n' % (path, path))
    try:
        p = subprocess.run([fe, '--jobs', path + '.list', '--check'], capture_output=True, text=True, errors='replace', timeout=20)
        why = 'crash %d %s' % (p.returncode, re.sub(r'==\d+==', '', next((l for l in p.stderr.split('\n') if 'ERROR' in l or 'SUMMARY' in l), ''))) if p.returncode < 0 or 'Sanitizer' in p.stderr else ''
    except subprocess.TimeoutExpired: why = 'hang'
    said = os.path.exists(path + '.out') and 'error' in open(path + '.out', errors='replace').read() or 'errors 0' not in p.stdout + p.stderr if why != 'hang' else True
    for x in ['.job', '.list', '.out'] + ([''] if not why else []):
        if os.path.exists(path + x): os.unlink(path + x)
    return (path, why, said)
os.makedirs(out, exist_ok=True)
open(os.path.join(out, 'predefines.h'), 'w').close()
end = time.time() + seconds; n = 0; bad = []; said = 0
with ThreadPoolExecutor(4) as pool:
    while time.time() < end:
        for r in pool.map(one, range(n, n + 200)):
            said += bool(r and r[2])
            if r and r[1]: bad.append(r)
        n += 200
print(n, 'broken programs,', said, 'with errors reported,', len(bad), 'crashed or hung')
for b in bad[:20]: print(*b)
sys.exit(1 if bad else 0)
