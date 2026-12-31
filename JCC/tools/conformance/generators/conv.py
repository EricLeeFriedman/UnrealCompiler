# Random classes of converting constructors, conversion functions, initializer_list constructors, qualified overloads, defaults,
# inherited constructors, "using" of base members and comparisons, used in calls, returns, conditionals and range-for. A
# statement clang refuses is left out.
import random, re, subprocess, sys
seed, count = int(sys.argv[1]), int(sys.argv[2])
CLANG = ['clang++', '-std=c++20', '--target=x86_64-pc-windows-msvc', '-fms-compatibility', '-fms-extensions', '-fsyntax-only', '-ferror-limit=0', '-x', 'c++', '-']
ILIST = '''namespace std { template <class E> struct initializer_list { const E* a; const E* b; const E* begin() const { return a; } const E* end() const { return b; } unsigned long long size() const { return b - a; } }; }
static unsigned h = 0;
static void note(int x) { h = h * 131 + static_cast<unsigned>(x) + 1; }
'''

def make(r):
    n = r.randint(2, 4)
    out = []
    bases = [None] * n
    templates = set()
    for i in range(n):
        out.append('struct C%d;' % i)
    later = []
    for i in range(n):
        c = 'C%d' % i
        base = None
        if i and r.random() < 0.3:
            base = 'C%d' % r.randrange(i)
        bases[i] = base
        out.append('struct %s%s {' % (c, ' : %s' % base if base else ''))
        out.append('    int v%d = %d;' % (i, r.randint(1, 9)))
        # (Not of a class with a constructor template: clang gives an inherited one the symbol of the class's own of the same parameters.)
        inherit = base and r.random() < 0.6 and base not in templates
        if inherit:
            out.append('    using %s::%s;' % (base, base))
        if base and r.random() < 0.4:
            out.append('    using %s::f;' % base)
        out.append('    %s() { note(%d); }' % (c, i * 100 + 1))
        out.append('    %s(const %s& o) : %sv%d(o.v%d) { note(%d); }' % (c, c, ('%s(o), ' % base) if base else '', i, i, i * 100 + 2))
        if r.random() < 0.3:
            out.append('    %s(%s&& o) : v%d(o.v%d + 1) { note(%d); }' % (c, c, i, i, i * 100 + 3))
        ex = lambda: 'explicit ' if r.random() < 0.3 else ''
        if r.random() < 0.6:
            out.append('    %s%s(int a) : v%d(a) { note(%d); }' % (ex(), c, i, i * 100 + 4))
        if r.random() < 0.3:
            out.append('    %s%s(double a) : v%d(static_cast<int>(a) + 2) { note(%d); }' % (ex(), c, i, i * 100 + 5))
        if r.random() < 0.3:
            out.append('    %s%s(int a, int b = %d) : v%d(a * 10 + b) { note(%d); }' % (ex(), c, r.randint(1, 5), i, i * 100 + 6))
        if r.random() < 0.3:
            out.append('    %s%s(std::initializer_list<int> l) : v%d(static_cast<int>(l.size()) * 7) { note(%d); }' % (ex(), c, i, i * 100 + 7))
        if r.random() < 0.15:
            templates.add(c)
            out.append('    template <class T> %s%s(T t) : v%d(static_cast<int>(sizeof(t)) + 40) { note(%d); }' % (ex(), c, i, i * 100 + 8))
        if i and r.random() < 0.3:
            j = r.randrange(i)
            out.append('    %s%s(const C%d& o) : v%d(o.v%d + 3) { note(%d); }' % (ex(), c, j, i, j, i * 100 + 9))
        # conversion functions
        if r.random() < 0.4:
            q = r.choice(['', ' const', ' &', ' const&', ' &&'])
            out.append('    %soperator int()%s { note(%d); return v%d + 1; }' % (ex(), q, i * 100 + 20, i))
        if r.random() < 0.15:
            out.append('    %soperator int()%s { note(%d); return v%d + 2; }' % (ex(), r.choice([' const&&', ' volatile', ' const volatile']), i * 100 + 21, i))
        if r.random() < 0.2:
            out.append('    %soperator double() const { note(%d); return v%d + 0.5; }' % (ex(), i * 100 + 22, i))
        if r.random() < 0.2:
            out.append('    explicit operator bool() const { note(%d); return v%d %% 2 != 0; }' % (i * 100 + 23, i))
        if r.random() < 0.1:
            out.append('    template <class T> operator T() const { note(%d); return T(); }' % (i * 100 + 24))
        if r.random() < 0.15:
            out.append('    template <class T> operator T*() const { note(%d); return nullptr; }' % (i * 100 + 25))
        if i and r.random() < 0.3:
            j = r.randrange(i)
            kind = r.choice(['', '&', 'const&'])
            if kind:
                out.append('    C%d* p%d = nullptr;' % (j, j))
                later.append('%s::operator %sC%d&() const { note(%d); static C%d s; return %s; }' % (c, 'const ' if kind == 'const&' else '', j, i * 100 + 26, j, 's'))
                out.append('    %soperator %sC%d&() const;' % (ex(), 'const ' if kind == 'const&' else '', j))
            else:
                later.append('%s::operator C%d() const { note(%d); return C%d(); }' % (c, j, i * 100 + 27, j))
                out.append('    %soperator C%d() const;' % (ex(), j))
        # members
        kinds = r.sample(['&', 'const&', '&&', 'const&&'], r.randint(0, 3))
        for k in kinds:
            out.append('    int f() %s { note(%d); return %d; }' % (k, i * 100 + 30 + len(k), i * 10 + len(k)))
        if not kinds and r.random() < 0.5:
            out.append('    int f() { note(%d); return 1; }\n    int f() const { note(%d); return 2; }' % (i * 100 + 40, i * 100 + 41))
        if r.random() < 0.4:
            out.append('    int g(int a = %d, int b = %d) const { note(%d); return a * 3 + b; }' % (r.randint(1, 9), r.randint(1, 9), i * 100 + 42))
        # comparisons
        if r.random() < 0.3:
            out.append('    bool operator==(const %s& o) const { note(%d); return v%d == o.v%d; }' % (c, i * 100 + 50, i, i))
        if r.random() < 0.2:
            out.append('    friend bool operator==(const %s& a, int b) { note(%d); return a.v%d == b; }' % (c, i * 100 + 51, i))
        if r.random() < 0.25:
            out.append('    int operator<=>(const %s& o) const { note(%d); return v%d - o.v%d; }' % (c, i * 100 + 52, i, i))
        if r.random() < 0.15:
            out.append('    int operator<=>(int o) const { note(%d); return v%d - o; }' % (i * 100 + 53, i))
        # range
        if r.random() < 0.3:
            out.append('    int d%d[3] = {%d, 2, 3};' % (i, i + 1))
            out.append('    int* begin() { note(%d); return d%d; }\n    int* end() { return d%d + 3; }' % (i * 100 + 60, i, i))
            if r.random() < 0.6:
                out.append('    const int* begin() const { note(%d); return d%d + 1; }\n    const int* end() const { return d%d + 3; }' % (i * 100 + 61, i, i))
        out.append('};')
    out += later
    params = ['int', 'double', 'bool', 'long', 'float', 'void*', 'std::initializer_list<int>'] + ['const C%d&' % i for i in range(n)] + ['C%d&&' % i for i in range(n)] + ['C%d&' % i for i in range(n)] + ['C%d' % i for i in range(n)]
    funcs = []
    for name in ['q', 'w']:
        chosen = r.sample(params, r.randint(2, 4))
        for k, p in enumerate(chosen):
            funcs.append('int %s(%s) { note(%d); return %d; }' % (name, p, 700 + k, k + 1))
    if r.random() < 0.3:
        funcs.append('template <class T> int q(T*) { note(720); return 8; }')
    if r.random() < 0.3:
        funcs.append('int q(int, int b = %d) { note(721); return b; }' % r.randint(1, 9))
    out += funcs

    def value(i=None):
        return r.choice(['a%d' % (r.randrange(n) if i is None else i), 'b%d' % (r.randrange(n) if i is None else i), 'k%d' % (r.randrange(n) if i is None else i),
                         'static_cast<C%d&&>(a%d)' % ((lambda x: (x, x))(r.randrange(n))), 'C%d()' % r.randrange(n)])

    def source():
        return r.choice(['1', '2.5', 'true', '{}', '{1}', '{1, 2}', '{1, 2, 3}', value(), value(), '{a%d}' % r.randrange(n), 'nullptr', '7L', "'a'"])

    stmts = []
    for s in range(60):
        i = r.randrange(n)
        j = r.randrange(n)
        k = r.choice(['copy', 'direct', 'brace', 'call', 'call', 'call', 'cast', 'cond', 'cmp', 'cmp', 'member', 'range', 'ret', 'assign', 'arith', 'ref'])
        c = 'C%d' % i
        if k == 'copy':
            st = '{ %s x = %s; note(x.v%d); }' % (c, source(), i)
        elif k == 'direct':
            st = '{ %s x(%s); note(x.v%d); }' % (c, r.choice([source(), '%s, %s' % (source(), source())]), i)
        elif k == 'brace':
            st = '{ %s x{%s}; note(x.v%d); }' % (c, r.choice([value(), '1', '2.5', '1, 2', '1, 2, 3', '']), i)
        elif k == 'call':
            st = 'note(%s(%s));' % (r.choice(['q', 'w']), r.choice([source(), source(), '%s, %s' % (source(), source())]))
        elif k == 'cast':
            st = 'note(static_cast<int>(static_cast<%s>(%s)));' % (r.choice(['int', 'bool', 'double', 'long', c]) if True else 'int', value())
        elif k == 'cond':
            a, b = source(), source()
            st = 'note(%s(%s ? %s : %s));' % (r.choice(['q', 'w']), r.choice(['h & 1', 'true', 'false', value()]), r.choice([a, value()]), r.choice([b, value()]))
        elif k == 'cmp':
            op = r.choice(['==', '!=', '<', '>', '<=', '>='])
            left = r.choice([value(i), value(), '3'])
            right = r.choice([value(i), value(), '3', '2.5'])
            st = 'note(%s %s %s);' % (left, op, right)
        elif k == 'member':
            call = r.choice(['f()', 'f()', 'g()', 'g(2)', 'g(2.5)'])
            st = 'note(%s.%s);' % (value(), call)
        elif k == 'range':
            st = 'for (%s e : %s) note(e);' % (r.choice(['int', 'auto&&', 'const int&', 'auto']), value())
        elif k == 'ret':
            st = 'note([](%s x) -> C%d { return x; }(%s).v%d);' % (r.choice([c, 'C%d&' % j, 'const C%d&' % j, 'int']), j, source(), j)
        elif k == 'assign':
            st = '{ a%d = %s; note(a%d.v%d); }' % (i, source(), i, i)
        elif k == 'arith':
            st = 'note(static_cast<int>(%s %s %s));' % (value(), r.choice(['+', '-', '*', '&&', '||']), r.choice(['1', '2.5', value()]))
        else:
            st = '{ %s x = %s; note(x.v%d); }' % (r.choice(['const %s&' % c, '%s&&' % c, '%s&' % c, 'auto&&']), source(), i)
        stmts.append(st)
    head = ['int run() {', '    h = 0;']
    for i in range(n):
        head.append('    C%d a%d; C%d b%d; const C%d k%d;' % (i, i, i, i, i, i))
    return out, head, stmts

# A known difference from clang 18: it copies one object in braces of a class's own type, where clang 20 (CWG 2137, our
# rule) tries the initializer_list constructors of a class that is not an aggregate first. Such statements are left out.
def cwg2137(out, st):
    lists, bases = set(), {}
    for line in out:
        for m in re.finditer(r'^struct (C\d+) : (C\d+) \{', line):
            bases[m.group(1)] = m.group(2)
        for m in re.finditer(r'(C\d+)\(std::initializer_list<int>', line):
            lists.add(m.group(1))
    for m in re.finditer(r'\{(?:[abk](\d+)|static_cast<C(\d+)&&>\(a\d+\)|C(\d+)\(\))\}', st):
        c = 'C' + next(g for g in m.groups() if g is not None)
        while c:
            if c in lists:
                return True
            c = bases.get(c)
    return False

def errors(out, head, stmts):
    text = ILIST + '\n'.join(out + head + ['    ' + s for s in stmts] + ['    return static_cast<int>(h % 100000007);', '}']) + '\n'
    p = subprocess.run(CLANG, input=text, capture_output=True, text=True)
    return text, p

for case in range(count):
    for attempt in range(20):
        r = random.Random(seed * 1000003 + case * 31 + attempt)
        out, head, stmts = make(r)
        stmts = [s for s in stmts if not cwg2137(out, s)]
        ok = False
        for round_ in range(12):
            text, p = errors(out, head, stmts)
            if p.returncode == 0:
                ok = True
                break
            first = ILIST.count('\n') + len(out) and None
            lines = text.split('\n')
            bad = set()
            for m in re.finditer(r'^<stdin>:(\d+):\d+: error', p.stderr, re.M):
                bad.add(int(m.group(1)) - 1)
            keep = [s for s in stmts if not any(lines[b].strip() == s for b in bad)]
            if len(keep) == len(stmts):
                break
            stmts = keep
        if ok and len(stmts) > 6:
            print('%%%% s%d_%d' % (seed, case))
            print(text, end='')
            break
