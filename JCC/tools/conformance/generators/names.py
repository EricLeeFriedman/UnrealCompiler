# names.py SEED COUNT: which function a name means: calls in templates to functions declared before and after them, default
# arguments added later, using declarations and directives in blocks, using enum, and operators for literals.
import random, sys
seed, count = int(sys.argv[1]), int(sys.argv[2]); R = random.Random(seed)
TY = ['int', 'long', 'double', 'char', 'unsigned', 'long long', 'const char*', 'bool', 'E', 'N1::P', 'N2::Q', 'short', 'float']
VAL = {'int': '1', 'long': '2L', 'double': '2.5', 'char': "'c'", 'unsigned': '3u', 'long long': '4LL', 'const char*': '"s"', 'bool': 'true', 'E': 'e1', 'N1::P': 'N1::P{}', 'N2::Q': 'N2::Q{}', 'short': 'short(3)', 'float': '1.5f'}
LIT = {'int': ['5%s', '0x1f%s', "1'000%s", '0b11%s'], 'flt': ['1.5%s', '2e3%s', '.5%s'], 'str': ['"ab"%s', 'L"ab"%s', 'u8"abc"%s', 'u"a"%s', 'R"(x\ny)"%s'], 'chr': ["'a'%s", "L'a'%s", "u8'a'%s", "u'a'%s"]}
PRE = '''extern "C" int printf(const char*, ...);
enum E { e0, e1 };
namespace N1 { struct P { int p = 1; }; enum class C { a = 11, b, c }; }
namespace N2 { struct Q : N1::P { operator int() const { return 7; } }; enum class C { a = 21, b, d }; }
template <int N> struct Str { char s[N]; constexpr Str(const char (&t)[N]) { for (int i = 0; i < N; ++i) s[i] = t[i]; } static constexpr int size = N; };
'''
for case in range(count):
    out = [PRE]; run = []; n = [0]; k = [0]
    def num(): n[0] += 1; return n[0]
    def func(names):
        f = R.choice(names); t = R.choice(TY); r = R.random()
        if r < .12: return f'template <class T> int {f}(T) {{ return {num()}; }}'
        if r < .2: return f'template <class T> int {f}(T*) {{ return {num()}; }}'
        if r < .27: return f'int {f}(...) {{ return {num()}; }}'
        if r < .4: return f'int {f}({t}, int d = {R.randint(1, 9)}) {{ return {num()} * 10 + d; }}'
        return f'int {f}({t}) {{ return {num()}; }}'
    NAMES = ['f', 'g']; seen = set()
    def add(where=''):
        s = func(NAMES); key = (where, s.split(' {')[0].split(', int d')[0].rstrip(')'))
        if key in seen: return
        seen.add(key); out.append(f'namespace {where} {{ {s} }}' if where else s)
    def show(e): k[0] += 1; run.append(f'  printf("a{k[0]}=%d ", int({e}));')
    for f in NAMES: out.append(f'int {f}(...) {{ return {num()}; }}'); seen.add(('', f'int {f}(...'))
    temps = []
    for i in range(R.randint(2, 4)):
        for _ in range(R.randint(1, 3)): add(R.choice(['', '', 'N1', 'N2']))
        t = R.choice(TY); f = R.choice(NAMES); m = R.randint(0, 5)
        local = R.choice(['', '', f'using namespace {R.choice(["N1", "N2"])}; ', f'int {f}({R.choice(TY)}); ' if 0 else ''])
        body = [f'{f}({VAL[t]})', f'{f}(t)', f'({f})(t)', f'{f}(T())', f'{f}(t) * 100 + {f}({VAL[t]})', f'::{f}(t)'][m]
        form = R.randint(0, 3)
        if form == 0: out.append(f'template <class T> int c{i}(T t) {{ {local}return {body}; }}')
        elif form == 1: out.append(f'template <class T> struct S{i} {{ static int go(T t) {{ {local}return {body}; }} }}; template <class T> int c{i}(T t) {{ return S{i}<T>::go(t); }}')
        elif form == 2: out.append(f'template <class T> auto c{i}(T t) -> decltype({body}) {{ {local}return {body}; }}')
        else: out.append(f'template <class T> int c{i}(T t) {{ {local}return [&](auto u) {{ return {body.replace("(t)", "(u)")}; }}(t); }}')
        temps.append(i)
    for _ in range(R.randint(1, 3)): add(R.choice(['', '', 'N1', 'N2']))
    # literals
    suf = ['_a', '_b']; lits = []
    for s in suf:
        opts = {'ull': f'constexpr int operator""{s}(unsigned long long v) {{ return {num()} + int(v) * 100; }}',
                'ld': f'constexpr int operator""{s}(long double v) {{ return {num()} + int(v * 100) * 100; }}',
                'raw': f'constexpr int operator""{s}(const char* p) {{ int h = {num()}; while (*p) h = h * 31 + *p++; return h % 100000; }}',
                'tpl': f'template <char... c> constexpr int operator""{s}() {{ int h = {num()}; ((h = h * 7 + c), ...); return h % 100000; }}',
                'chr': f'constexpr int operator""{s}(char c) {{ return {num()} + c * 100; }}',
                'wchr': f'constexpr int operator""{s}(wchar_t c) {{ return {num()} + c * 100; }}',
                'c8': f'constexpr int operator""{s}(char8_t c) {{ return {num()} + c * 100; }}',
                'c16': f'constexpr int operator""{s}(char16_t c) {{ return {num()} + c * 100; }}',
                'str': f'constexpr int operator""{s}(const char* p, decltype(sizeof 0) n) {{ return {num()} + int(n) * 100 + p[0]; }}',
                'wstr': f'constexpr int operator""{s}(const wchar_t* p, decltype(sizeof 0) n) {{ return {num()} + int(n) * 100 + p[0]; }}',
                'str8': f'constexpr int operator""{s}(const char8_t* p, decltype(sizeof 0) n) {{ return {num()} + int(n) * 100 + p[0]; }}',
                'str16': f'constexpr int operator""{s}(const char16_t* p, decltype(sizeof 0) n) {{ return {num()} + int(n) * 100 + p[0]; }}',
                'cls': f'template <Str S> constexpr int operator""{s}() {{ return {num()} + S.size * 100 + S.s[0]; }}'}
        if R.random() < .5: del opts['tpl']
        else: del opts['raw']
        have = [o for o in opts if R.random() < .6]
        for o in have: out.append(opts[o])
        num_any = 'raw' in have or 'tpl' in have
        if 'ull' in have or num_any: lits += [x % s for x in LIT['int']]
        if 'ld' in have or num_any: lits += [x % s for x in LIT['flt']]
        for o, l in [('chr', 0), ('wchr', 1), ('c8', 2), ('c16', 3)]:
            if o in have: lits.append(LIT['chr'][l] % s)
        for o, ls in [('str', [0, 4]), ('wstr', [1]), ('str8', [2]), ('str16', [3])]:
            if o in have or (o == 'str' and 'cls' in have): lits += [LIT['str'][l] % s for l in ls]
    for l in R.sample(lits, min(len(lits), 7)): show(l)
    if lits:
        l = R.choice(lits); out.append(f'template <class T> int lit(T t) {{ return {l} + int(sizeof(t)); }}'); show('lit(1)')
        out.append(f'constexpr int klit = {R.choice(lits)};'); show('klit')
    for i in temps:
        for t in R.sample(TY, 4): show(f'c{i}({VAL[t]})')
    # blocks
    for b in range(3):
        a = R.choice(['N1', 'N2']); t = R.choice(TY); f = R.choice(NAMES)
        kind = R.randint(0, 3)
        if kind == 0: s = f'{{ using namespace {a}; r = {f}({VAL[t]}); }}'
        elif kind == 1: s = f'{{ using enum {a}::C; r = int(b) + {f}({VAL[t]}); }}'
        elif kind == 2: s = f'{{ int f({t}); extern int gv; int b = 3; {{ using enum {a}::C; r = int(b); }} r = r * 100 + b; }}' if 0 else f'{{ int b = 3; {{ using enum {a}::C; r = int(b); }} r = r * 100 + b; }}'
        else: s = f'{{ using {R.choice(["::"])}{f}; using namespace {a}; r = {f}({VAL[t]}); }}'
        run.append('  { int r = 0; ' + s + f' printf("b{b}=%d ", r); }}')
    print(f'%% n{case}'); print('\n'.join(out)); print('int run() {\n' + '\n'.join(run) + '\n  return 0;\n}')
