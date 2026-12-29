# new.py SEED COUNT: random "new" and "delete" expressions (arrays, arrays of arrays, names for array types, memory given,
# a class's own operator new) over random classes: run() hashes the values, the constructor and destructor calls and the
# sizes asked for. Lines clang refuses are left out.
import random, subprocess, sys, concurrent.futures as cf
PRE = '''typedef unsigned long long u64; unsigned hash = 2166136261u; void note(int x) { hash = (hash ^ unsigned(x)) * 16777619u; }
int alive = 0, serial = 0; inline void* operator new(u64, void* p) noexcept { return p; } inline void* operator new[](u64, void* p) noexcept { return p; }
struct Arena { alignas(64) char mem[32768]; u64 used = 0; void* take(u64 n) { void* p = mem + used; used = (used + n + 63) & ~63ull; for (u64 i = 0; i < n; ++i) ((char*)p)[i] = 3; note(int(n)); return p; } };
inline void* operator new(u64 n, Arena& a) { return a.take(n); } inline void* operator new[](u64 n, Arena& a) { return a.take(n); }
'''
def make(seed):
    r = random.Random(seed); o = ''; types = []; loose = False
    over, newed = set(), set()  # classes aligned to more than 16, and those with an operator new of their own or their base's
    prims = ['int', 'char', 'short', 'long long', 'double', 'float', 'bool', 'unsigned char', 'int*']
    for i in range(r.randint(2, 4)):
        n = f'T{i}'; b = ''; fields = []
        kind = r.choice(['agg', 'agg', 'dflt', 'ctor', 'ctor', 'dtor', 'explicit'])
        base = r.choice(types) if types and r.random() < .3 else None
        loose = loose or (kind == 'agg' and not types)  # (T0's members may be left without a value: no base)
        if base == 'T0' and loose: base = None
        for f in range(r.randint(1, 4)):
            t = r.choice(prims + [u for u in types if base not in newed or u not in over] * 2); dims = r.choice(['', '', '', '[2]', '[3]', '[2][2]'])
            init = f' = {r.randint(1, 99)}' if kind != 'agg' and not dims and t in prims[:8] and r.random() < .5 else ''
            if (kind != 'agg' or types) and not init and (f or kind != 'ctor'): init = '{}'  # (none left without a value: clang 18 forgets the zeros of an array's later elements)
            b += f' {t} m{f}{dims}{init};'; fields.append((t, f'm{f}', dims))
        own = ''
        if kind == 'ctor': b += f' {n}() : m0() {{ note(++serial); ++alive; }} {n}(int x) : m0() {{ note(x); ++alive; }} {n}(int x, int y) : m0() {{ note(x * y); ++alive; }}'
        if kind == 'explicit': b += f' {n}() = default; explicit {n}(int x) : m0() {{ note(x + 1); }}'
        if kind in ('dtor', 'ctor'): b += f' ~{n}() {{ note(--serial); --alive; }}'
        wide = base in over or any(t in over for t, _, _ in fields)
        if r.random() < .25 and not wide: b += ' static void* operator new(u64 n) { note(int(n) + 1000); return ::operator new(n); } static void* operator new[](u64 n) { note(int(n) + 2000); return ::operator new[](n); } static void operator delete(void* p) { note(77); ::operator delete(p); } static void operator delete[](void* p, u64 n) { note(int(n) + 78); ::operator delete[](p); }'
        if r.random() < .12 and 'operator new' not in b and base not in newed: n2 = 'alignas(32) '  # (such an operator new gives memory aligned to 16)
        else: n2 = ''
        if n2 or wide: over.add(n)
        if 'operator new' in b or base in newed: newed.add(n)
        o += f'struct {n2}{n}{" : " + base if base else ""} {{{b} }};\n'; types.append(n)
        o += f'void look(const {n}& v) {{' + (f' look(static_cast<const {base}&>(v));' if base else '')
        for t, f, d in fields:
            if d == '': o += f' see(v.{f});'
            elif d == '[2][2]': o += f' for (auto& a : v.{f}) for (auto& e : a) see(e);'
            else: o += f' for (auto& e : v.{f}) see(e);'
        o += ' }\n'; o += f'inline void see(const {n}& v) {{ look(v); }}\n'
    def item(t, deep=0):
        if t in types: return r.choice(['{}', '{}', f'{t}()', f'{t}{{}}', f'{{{r.randint(1, 9)}}}', f'{{{r.randint(1, 9)}, {r.randint(1, 9)}}}', str(r.randint(1, 9)), f'{t}({r.randint(1, 9)})'])
        return 'nullptr' if t == 'int*' else r.choice([str(r.randint(0, 9)), str(r.randint(0, 9)), '{}', '{4}'])
    lines = []
    for k in range(14):
        t = r.choice(prims + types * 5); d1 = r.randint(1, 4); d2 = r.randint(1, 3); shape = r.choice(['one', 'n', 'n', 'nm', 'alias', 'alias2', 'aliasn'])
        def lst(n): return ', '.join(item(t) for _ in range(r.randint(0, n)))
        # (All rows given, and no "{}": clang 18 makes only the first object of each row that is not given.)
        rows = lambda n: ', '.join('{' + lst(d2) + '}' for _ in range(n))
        run = r.random() < .3; bound = f'(d + {d1})' if run else str(d1); pre = ''
        if shape == 'one': ty, args, total = t, r.choice(['', '()', '{}', f'({item(t)})', f'{{{lst(4)}}}']), 1
        elif shape == 'n': ty, args, total = f'{t}[{bound}]', r.choice(['', '()', '{}', f'{{{lst(d1)}}}']), d1
        elif shape == 'nm': ty, args, total = f'{t}[{bound}][{d2}]', r.choice(['', '()'] + [f'{{{rows(d1)}}}'] * (2 if not run else 0)), d1 * d2
        elif shape == 'alias': pre, ty, args, total = f'using A = {t}[{d1}]; ', 'A', r.choice(['', '()', '{}', f'{{{lst(d1)}}}']), d1
        elif shape == 'alias2': pre, ty, args, total = f'using A = {t}[{d1}][{d2}]; ', 'A', r.choice(['', '()'] + [f'{{{rows(d1)}}}'] * (2 if not run else 0)), d1 * d2
        else: pre, ty, args, total = f'using A = {t}[{d2}]; ', f'A[{bound}]', r.choice(['', '()'] + [f'{{{rows(d1)}}}'] * (2 if not run else 0)), d1 * d2
        place = r.choice(['', '', '', '(arena) ', '(room) ', '::']); arr = shape != 'one'
        if place == '::': new = f'::new {ty}{args}'
        else: new = f'new {place}{ty}{args}'
        # (nothing given: numbers are not set, so only a class's are not looked at)
        zero = args != ''
        s = f'{{ {pre}static Arena arena; alignas(64) static char room[32768]; for (char& c : room) c = 5; auto p = {new}; {t}* q = ({t}*)p; note(alive);'
        if zero: s += f' for (int i = 0; i < {total}; ++i) see(q[i]);'
        if place in ('', '::'): s += f' {"::" if place else ""}delete{"[]" if arr else ""} p;'
        s += ' note(alive); (void)q; }'
        lines.append(s)
    see = 'template <class T> void see(const T& v) { note(int(v)); }\nvoid see(int* const& v) { note(v == nullptr); }\nvoid see(const char& v) { note(v); }\n'
    see += ''.join(f'struct T{i}; void see(const T{i}&);\n' for i in range(len(types)))
    head = PRE + see + o
    # (Each in a function of its own: what is not generated is named by its line.)
    def text(ls): return head + 'volatile int same = 0;\n' + '\n'.join(f'void f{i}() {{ int d = same; {l} }}' for i, l in enumerate(ls)) + '\nint run() { ' + ' '.join(f'f{i}();' for i in range(len(ls))) + ' return int(hash); }\n'
    for _ in range(30):
        c = subprocess.run(['clang++', '--target=x86_64-pc-windows-msvc', '-std=c++20', '-w', '-ferror-limit=0', '-fsyntax-only', '-x', 'c++', '-'], input=text(lines), capture_output=True, text=True)
        if c.returncode == 0: return text(lines)
        first = head.count('\n') + 2
        bad = {int(l.split(':')[1]) - first for l in c.stderr.splitlines() if l.startswith('<stdin>') and ' error' in l}
        keep = [l for i, l in enumerate(lines) if i not in bad]
        if len(keep) == len(lines): return None
        lines = keep
    return None
if __name__ == '__main__':
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    with cf.ThreadPoolExecutor(4) as ex:
        for i, t in enumerate(ex.map(make, range(seed * 100000, seed * 100000 + n))):
            if t: print(f'%% {seed}_{i}\n{t}', end='')
