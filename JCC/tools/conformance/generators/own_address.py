# own_address.py SEED COUNT: objects whose constructors keep addresses in themselves: `this`, a member's, an element's, a base's or a sibling's,
# and lists that members enter themselves in; and variables that name themselves in their initializer. Each is made as a constant, as a
# constinit or a plain variable that is read before the program's own initializers run, as a static local, thread_local, a template's static
# member and a local. What is printed: which offset of its object each pointer is at, and the numbers in it.
# (Programs that clang++ on PATH refuses are made again.)
import random, subprocess, sys
seed, count = int(sys.argv[1]), int(sys.argv[2]); R = random.Random(seed)
PRE = '''extern "C" int printf(const char*, ...);
struct Link { const Link* next; const void* owner; int tag; constexpr Link() : next(this), owner(nullptr), tag(0) {}
  constexpr Link(Link& l, const void* o, int t) : next(l.next), owner(o), tag(t) { l.next = this; } };
template <class T> int off(const T& o, const void* p) { long long d = (const char*)p - (const char*)&o; return p == nullptr ? -1 : d >= 0 && d <= (long long)sizeof(T) ? (int)d : -2; }
'''
def program():
    kinds = []; out = [PRE]
    # A class: its members in order (name, type, class index or None), what each constructor does.
    def cls(i):
        name = f'C{i}'; bases = R.sample(range(i), min(i, R.choice([0, 0, 1, 1, 2]))) if i else []
        poly = R.random() < .15; mem = []; body = []; show = []
        ini = [f'C{b}({R.randint(1, 9)})' for b in bases if R.random() < .5]
        if poly: mem.append(f'constexpr virtual int who() const {{ return {i + 1}; }}'); 
        n = R.randint(2, 6); names = []; ints = ['a']; arrs = []; objs = []; ptrs = []; links = []
        ini.append('a(x)'); mem.append('int a;')
        if R.random() < .3: mem.append('Link list;'); links.append('list')
        for j in range(n):
            m = f'm{j}'; k = R.randint(0, 11); z = R.choice(['a', 'x', 'this->a', str(R.randint(0, 9))])
            if k == 0: mem.append(f'int {m};'); ini.append(f'{m}({z} + {R.randint(0, 5)})'); ints.append(m)
            elif k == 1: mem.append(f'int {m}[3];'); ini.append(f'{m}{{{z}, 2}}'); arrs.append(m); ints.append(f'{m}[1]')
            elif k == 2: mem.append(f'const {name}* {m};'); ini.append(f'{m}(this)'); ptrs.append(m)
            elif k == 3: mem.append(f'const int* {m};'); ini.append(f'{m}({R.choice([f"&{R.choice(ints)}"] + [f"{a} + {R.randint(0, 3)}" for a in arrs])})'); ptrs.append(m)
            elif k == 4: mem.append(f'const void* {m} = {R.choice(["this", f"&{R.choice(ints)}"] + [f"&{o}" for o in objs + arrs])};'); ptrs.append(m)
            elif k == 5 and i:
                c = R.randrange(i); w = R.randint(0, 3)
                if w == 0: mem.append(f'C{c} {m};'); ini.append(f'{m}({z})')
                if w == 1: mem.append(f'C{c} {m} = C{c}({R.randint(1, 9)});')
                if w == 2: mem.append(f'C{c} {m}{{{R.randint(1, 9)}}};')
                if w == 3: mem.append(f'C{c} {m}[2] = {{C{c}(3), {R.randint(1, 9)}}};'); objs.append(f'{m}[1]')
                else: objs.append(m)
                show += [f's.{o}.show();' for o in objs[-1:]]
            elif k == 6: mem.append(f'const int& {m};'); ini.append(f'{m}({R.choice(ints)})'); ptrs.append('&' + m)
            elif k == 7: mem.append(f'char {m}[{R.randint(1, 9)}];'); ini.append(f'{m}{{}}'); arrs.append('(int*)0 + 0 * !!' + m) if 0 else None
            elif k == 8 and links: mem.append(f'Link {m};'); ini.append(f'{m}(list, {R.choice(["this", f"&{m}", "&a"])}, {j + 1})'); links.append(m)
            elif k == 9: mem.append(f'union {{ int {m}; float {m}f; }};'); ini.append(f'{m}({z})'); ints.append(m)
            elif k == 10: mem.append(f'short {m} = {R.randint(1, 9)}; const short* {m}p = &{m};'); ptrs.append(m + 'p')
            else: mem.append(f'int {m} = {R.choice(ints)} * 2;'); ints.append(m)
        if ptrs and R.random() < .3:
            p = R.choice([q for q in ptrs if not q.startswith('&')] or [None])
            if p and p.startswith('m') and p.endswith('p'): body.append(f'{p} = &{p[:-1]};')
        if R.random() < .3: body.append(f'a += {R.choice(ints)};')
        sayp = [f'printf("%d ", off(s, {("&s." + p[1:]) if p[0] == "&" else "s." + p}));' for p in ptrs]
        if poly: sayp.append('printf("w%d ", s.who());')
        sayi = [f'printf("%d,", (int)s.{v});' for v in ints] + [f'printf("v%d ", s.{p} ? 1 : 0);' for p in ptrs if p[0] != '&'][:1]
        sayl = ['{ int k = 0; for (const Link* l = s.list.next; l != &s.list && k < 9; l = l->next, ++k) printf("<%d %d %d>", l->tag, off(s, l), off(s, l->owner)); }'] if links else []
        dtor = R.choice(['', '', '', f'constexpr ~{name}() {{}}'])
        extra = R.choice(['', '', f'constexpr {name}() : {name}({R.randint(1, 9)}) {{}} '])
        order = ini
        out.append(f'struct {name}{" : " + ", ".join(f"C{b}" for b in bases) if bases else ""} {{ {" ".join(mem)}\n  {extra}constexpr {name}(int x) : {", ".join(order)} {{ {" ".join(body)} }} {dtor}\n'
                   f'  void show() const {{ const {name}& s = *this; {" ".join(f"C{b}::show();" for b in bases)} {" ".join(sayp + sayi + sayl)} {" ".join(show)} printf("| "); }} }};')
        kinds.append((name, bool(extra), bool(dtor)))
    # (A base with no constructor of nothing is made by number.)
    for i in range(R.randint(2, 4)): cls(i)
    k = [0]; decl = []; early = []; late = []; local = []
    def make(name): return R.choice([f'({R.randint(1, 9)})', f'{{{R.randint(1, 9)}}}', f' = {R.randint(1, 9)}', f' = {name}({R.randint(1, 9)})', f' = {name}{{{R.randint(1, 9)}}}'])
    for name, plain, dtor in kinds:
        for _ in range(2):
            v = f'v{k[0]}'; k[0] += 1; w = R.randint(0, 9); m = make(name)
            if w <= 1: decl.append(f'constexpr {name} {v}{m};'); early.append(f'{v}.show();')
            elif w == 2: early.append(f'{v}.show();'); decl.append(f'extern {name} {v}; constinit {name} {v}{m};')
            elif w == 3: early.append(f'{v}.show();'); decl.append(f'static {name} {v}{m};')
            elif w == 4: decl.append(f'template <class T> struct H{v} {{ static const {name} s; static inline {name} i{m if m[0] != "(" else "{2}"}; }}; template <class T> const {name} H{v}<T>::s{m};'); late += [f'H{v}<int>::s.show();', f'H{v}<char>::i.show();']
            elif w == 5: decl.append(f'thread_local {name} {v}{m};'); late.append(f'{v}.show();')
            elif w == 6: local.append(f'static {name} {v}{m}; {v}.show();')
            elif w == 7: local.append(f'static constexpr {name} {v}{m}; {v}.show();')
            elif w == 8: local.append(f'{name} {v}{m}; {v}.show(); {name} {v}a[2]{{1, {name}(2)}}; {v}a[1].show();')
            else: decl.append(f'inline constexpr {name} {v}[2]{{{R.randint(1, 9)}, {R.randint(1, 9)}}};'); early.append(f'{v}[1].show();')
    # Aggregates and classes that take their own variable.
    out.append('struct Ag { const Ag* me; int n; const int* p; int m; void show() const { printf("%d %d %d %d | ", off(*this, me), n, off(*this, p), m); } };\n'
               'struct Tk { const void* p; int n; int k; constexpr Tk(const Tk* t, int n) : p(t), n(n), k(t->n + 1) {} constexpr Tk(const int& r) : p(&r), n(4), k(n) {} void show() const { printf("%d %d %d | ", off(*this, p), n, k); } };')
    for _ in range(R.randint(2, 5)):
        v = f'v{k[0]}'; k[0] += 1; w = R.randint(0, 5); q = R.choice(['constexpr', 'const', 'static', 'constinit', 'inline constexpr', 'extern const']); t = R.choice(['Ag', 'Tk'])
        a = (R.choice([f'{{&{v}, 3, &{v}.m, 4}}', f' = {{&{v}, 3, &{v}.n, {v}.n + 2}}', f'{{.me = &{v}, .p = &{v}.n}}', f'{{nullptr, 1, &{v}.m, (int)sizeof {v}}}']) if t == 'Ag'
             else R.choice([f'(&{v}, 5)', f'{{&{v}, 6}}', f' = {{&{v}, 7}}', f'({v}.n)', f' = Tk(&{v}, 8)', f' = Tk({v}.k)']))
        if w <= 3: decl.append(f'{q} {t} {v}{a};'); early.append(f'{v}.show();')
        elif w == 4: local.append(f'static {R.choice(["", "const ", "constexpr "])}{t} {v}{a}; {v}.show();')
        else: local.append(f'{t} {v}{a}; {v}.show();')
    fwd = 'void early();\nstruct First { First() { early(); } } first;'
    return '\n'.join(out) + f'\n{fwd}\n' + '\n'.join(decl) + '\nvoid early() { ' + ' '.join(early) + ' }\nint run() { printf("\\n"); ' + ' '.join(early[::2]) + ' ' + ' '.join(late) + '\n  ' + '\n  '.join(local) + '\n  return 0; }'
for case in range(count):
    for _ in range(12):
        text = program()
        if subprocess.run(['clang++', '--target=x86_64-pc-windows-msvc', '-std=c++20', '-fsyntax-only', '-w', '-x', 'c++', '-'], input=text, text=True, capture_output=True).returncode == 0: break
    else: continue
    print(f'%% o{case}\n{text}')
