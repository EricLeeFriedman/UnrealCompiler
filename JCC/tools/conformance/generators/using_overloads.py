# using_overloads.py SEED COUNT: overloads that classes take from their bases with using-declarations (of templates, dependent bases and packs of
# bases too), hide, replace and constrain, and friends of class templates whose constraints differ by an atom. Each function gives a number
# of its own; a call that no function or more than one takes gives -1. (Programs that clang++ on PATH refuses are made again.)
import random, subprocess, sys
seed, count = int(sys.argv[1]), int(sys.argv[2]); R = random.Random(seed)
PRE = '''extern "C" int printf(const char*, ...);
template <class T> concept Small = sizeof(T) <= 4;
template <class T> concept Num = requires(T t) { t + 1; };
template <class T> concept SmallNum = Small<T> && Num<T>;
template <class T> concept Odd = SmallNum<T> && (sizeof(T) != 2);
template <class T> concept Any = true;
struct P { int p = 0; }; struct Q : P { operator int() const { return 1; } }; enum E { e0 };
template <class T> struct Box { T t; };
'''
TY = ['int', 'long long', 'double', 'char', 'P', 'Q', 'E', 'const char*', 'short', 'unsigned']
REQ = ['Small<T>', 'Num<T>', 'SmallNum<T>', 'Odd<T>', 'Small<T> && Num<T>', 'Small<T> || Num<T>', 'Any<T>', 'Any<T> && Small<T>', 'sizeof(T) == 4', 'Small<T> && (sizeof(T) == 4)', '(Num<T> && Any<T>)']
VAL = ['1', '2LL', "'c'", '2.5', 'P{}', 'Q{}', 'e0', '"s"', 'short(1)', '3u', 'nullptr', 'Box<int>{}', 'p', 'q', 'cp', 'cq', 'i', 'ci']
def program():
    n = [0]; ref = [False]
    def num(): n[0] += 1; return n[0]
    def quals(): return R.choice([' &', ' &&', ' const&'] if ref[0] else ['', '', '', ' const', ' const', ' volatile'])
    def param():
        t = R.choice(TY); return R.choice([t, t, f'const {t}&', f'{t}&', f'{t}&&', f'Box<{t}>'])
    def fn(name, static_ok=True, own=''):
        k = R.randint(0, 11); b = f'{{ return {num()}; }}'; q = quals()
        if k < 4: return f'constexpr int {name}({param()}){q} {b}'
        if k == 4: return f'constexpr int {name}({param()}, {R.choice(TY[:4])} = {{}}){q} {b}' if R.random() < .3 else f'constexpr int {name}(){q} {b}'
        if k == 5: return f'constexpr int {name}(...){q} {b}'
        if k == 6 and static_ok: return f'static constexpr int {name}({param()}) {b}'
        head = R.choice([f'template <class T> ', f'template <class T> requires ({R.choice(REQ)}) ', f'template <class T> requires ({R.choice(REQ)}) ', f'template <{R.choice(["Small", "Num", "SmallNum", "Odd"])} T> '])
        p = R.choice(['T', 'T', 'const T&', 'T&&', 'T*', 'Box<T>', 'T&'])
        tail = f' requires ({R.choice(REQ)})' if R.random() < .25 else ''
        return f'{head}constexpr int {name}({p}){q}{tail} {b}'
    def members(names, lo, hi, each=False):
        # (Overloads that differ only by a ref-qualifier or by nothing are errors: a class has ref-qualifiers on all or none, and no parameters twice.)
        ref[0] = R.random() < .25; made = []; seen = set()
        for name in (list(names) if each else []) + [R.choice(names) for _ in range(R.randint(lo, hi))]:
            x = fn(name); key = x.split(' {')[0].split(' = {')[0] if 'template' in x else x[:x.index(')', x.index('operator()') + 11 if 'operator()(' in x else 0) + 1].replace('static ', '').split(' = ')[0]
            if key not in seen: seen.add(key); made.append(x)
        return made
    def fns(names, lo, hi): return ' '.join(members(names, lo, hi, True))
    out = [PRE]; N = ['f', 'g', 'operator()']
    for i in range(3): out.append(f'struct B{i} {{ {fns(N, 1, 4)} }};')
    out.append(f'template <class U> struct T0 {{ {fns(N, 1, 4)} constexpr int f(U){quals()} {{ return {num()}; }} }};')
    out.append(f'template <class U> requires Num<U> struct T0<U> {{ {fns(N, 1, 3)} }};' if R.random() < .4 else '')
    BASES = ['B0', 'B1', 'B2', 'T0<int>', 'T0<char*>', 'T0<P>']
    classes = []
    for i in range(R.randint(2, 4)):
        bs = R.sample(BASES, R.randint(1, 3)); parts = []
        for b in bs:
            for m in N:
                if R.random() < .55: parts.append(('u', f'using {b}::{m};'))
        parts += [('f', x) for x in members(N, 0, 3)]
        R.shuffle(parts)
        out.append(f'struct D{i} : {", ".join(bs)} {{ {" ".join(x for _, x in parts)} }};'); classes.append(f'D{i}')
        if R.random() < .3: BASES.append(f'D{i}')
    bs = R.sample(['B0', 'B1', 'B2'], 1)
    parts = [f'using {b}::{m};' for b in ['T0<U>'] + bs for m in N if R.random() < .6] + members(N, 0, 2)
    R.shuffle(parts); out.append(f'template <class U> struct DT : T0<U>, {bs[0]} {{ {" ".join(parts)} }};'); classes += ['DT<int>', 'DT<P>']
    m = R.choice(N); out.append(f'template <class... X> struct Pk : X... {{ using X::{m}...; {" ".join(members([m], 0, 1))} }};')
    classes.append('Pk<' + ', '.join(R.sample(['B0', 'B1', 'B2', 'T0<int>', 'T0<P>'], R.randint(1, 3))) + '>')
    fr = []
    for _ in range(R.randint(1, 4)):
        k = R.randint(0, 3); b = f'{{ return {num()}; }}'; r = R.choice(REQ); r2 = r.replace('<T>', '<U>').replace('sizeof(T)', 'sizeof(U)')
        if k == 0: fr.append(f'friend constexpr int h(const F&, U) requires ({r2}) {b}')
        if k == 1: fr.append(f'template <class T> requires ({r}) friend constexpr int h(const F&, T) {b}')
        if k == 2: fr.append(f'friend constexpr int h(const F&, {R.choice(["U", "const U&", "int", "..."])}) {b}')
        if k == 3: fr.append(f'template <class T> friend constexpr int h(F, T) requires ({r}) && ({r2}) {b}')
    out.append(f'template <class U> struct F {{ {" ".join(dict.fromkeys(fr))} }};')
    for t in ['int', 'long long', 'P']: classes.append(f'F<{t}>')
    out.append('void say(int k, int v) { printf("%d=%d ", k, v); }')
    calls = []; k = 0
    for name in 'fgch':
        for form in range(2):
            obj = ['static_cast<O&&>(o)', 'o'][form]
            e = {'f': f'{obj}.f(static_cast<A&&>(a)...)', 'g': f'{obj}.g(static_cast<A&&>(a)...)', 'c': f'{obj}(static_cast<A&&>(a)...)', 'h': f'h({obj}, static_cast<A&&>(a)...)'}[name]
            out.append(f'template <class O, class... A> void {name}{form}(int k, O&& o, A&&... a) {{ if constexpr (requires {{ {e}; }}) say(k, {e}); else say(k, -1); }}')
    for _ in range(36):
        c = R.choice(classes); friend = c.startswith('F<'); k += 1
        form = R.choice(['h'] if friend else ['f', 'g', 'c']) + str(R.randint(0, 1))
        o = R.choice([f'{c}{{}}', f'static_cast<const {c}&>({c}{{}})', f'static_cast<{c}&>(obj<{c}>)', f'static_cast<const {c}&&>({c}{{}})'])
        args = [R.choice(VAL) for _ in range(1 if friend else R.choice([0, 1, 1, 1, 1, 1, 2]))]
        calls.append(f'{form}({", ".join([str(k), o] + args)});')
    out.append('template <class T> T obj{};')
    return '\n'.join(x for x in out if x) + '\nint run() { P p; Q q; const P cp; const Q cq; int i = 0; const int ci = 1;\n  ' + '\n  '.join(calls) + '\n  return 0; }'
for case in range(count):
    for _ in range(12):
        text = program()
        try:  # (clang can take hours for constraints that ask for each other)
            if subprocess.run(['clang++', '--target=x86_64-pc-windows-msvc', '-std=c++20', '-fsyntax-only', '-w', '-x', 'c++', '-'], input=text, text=True, capture_output=True, timeout=10).returncode == 0: break
        except subprocess.TimeoutExpired:
            pass
    print(f'%% u{case}\n{text}')
