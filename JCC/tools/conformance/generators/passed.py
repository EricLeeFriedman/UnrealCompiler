# passed.py SEED COUNT: classes passed and returned by value between two files: whether one goes in a register or by its address rests on its
# copy and move members, its own and those of its bases and members: defaulted, deleted, private, constrained, written out, taken from a "C&",
# with a second parameter that has a default, or none declared at all.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
'''


def special(r, c, parts, tmpl):
    """A copy or move member of class c, whose bases and members `parts` are each made of an int."""
    ctor = r.random() < .7
    ref = r.choice([f'const {c}&', f'const {c}&', f'{c}&&', f'{c}&&', f'{c}&', f'{c}&'])
    more = ', int more = 1' if ctor and r.random() < .12 else ''
    req = r.choice([' requires (sizeof(V) == 4)', ' requires (sizeof(V) != 4)']) if tmpl and r.random() < .3 else ''
    k = r.random()
    head = f'{c}({ref} o{more})' if ctor else f'{c}& operator=({ref} o)'
    if k < .5 and not more: return f'{head}{req} = default;', (ctor, ref, req)
    if k < .68: return f'{head}{req} = delete;', (ctor, ref, req)
    if ctor: return f'{head}{req}' + ''.join(f'{", " if i else " : "}{p}({i + 2})' for i, p in enumerate(parts)) + ' { v = o.v + 100; }', (ctor, ref, req)
    return f'{head}{req} {{ v = o.v + 200; return *this; }}', (ctor, ref, req)


def one(r, i, have, kinds):
    c, tmpl, union = f'C{i}', kinds[i] == 'template', kinds[i] == 'union'
    bases = [] if union else r.sample(have, min(len(have), r.choice([0, 0, 0, 1, 1, 2])))
    bases = [b for b in bases if kinds[int(b[3:])] != 'union']  # ("::C0": C0 alone may name a private base)
    members = [] if union else [r.choice(have) for _ in range(r.choice([0, 0, 1, 1, 2]))] if have else []
    parts = bases + [f'm{k}' for k in range(len(members))]
    o = ['public:', r.choice(['int', 'int', 'short', 'long long', 'char', 'int']) + ' v;']
    o += [f'{r.choice(["", "", "", "const ", "mutable "])}{m} m{k}{r.choice(["", "", "", "{1}"])};' for k, m in enumerate(members)]
    init = ', '.join(f'{p}(n + {k + 1})' for k, p in enumerate(parts))
    o.append(f'explicit {c}(int n)' + (f' : {init}' if init else '') + ' { v = n; }')
    o.append('int get() const { return v' + ''.join(f' * 3 + {b}::get()' for b in bases) + ''.join(f' * 5 + m{k}.get()' for k in range(len(members))) + '; }')
    seen = set()
    for _ in range(r.choice([0, 0, 1, 1, 2, 3, 4])):
        text, key = special(r, c, parts, tmpl)
        if key in seen: continue
        seen.add(key)
        o.append(r.choice(['public: ', 'public: ', 'private: ', 'protected: ']) + text)
    if r.random() < .15: o.append(f'public: ~{c}() ' + r.choice(['= default;', '{ v = 0; }']))
    if not union and r.random() < .06: o.append('public: virtual void w() {}')
    if r.random() < .1: o.append(f'friend class C{i + 1};' if parts and kinds[i + 1] == 'class' else '' if parts else f'public: template <class... X> {c}(X&&...) {{ v = 77; }}')
    head = 'union' if union else r.choice(['struct', 'struct', 'class'])
    below = ' : ' + ', '.join(r.choice(['', 'public ', 'protected ', 'private ']) + b for b in bases) if bases else ''
    if tmpl: return f'template <class V> {head} T{i}{below} {{ {" ".join(o)} }}; using {c} = T{i}<{r.choice(["int", "char"])}>;'.replace(f' {c}(', f' T{i}(').replace(f'~{c}(', f'~T{i}(').replace(f'{c}&', f'T{i}&')
    return f'{head} {c}{below} {{ {" ".join(o)} }};'


def program(seed):
    r = random.Random(seed)
    have, classes, decls, a, b = [], [], [], [], []
    kinds = [r.choice(['class'] * 8 + ['template'] * 3 + ['union']) for _ in range(8)]
    for i in range(7):
        classes.append(one(r, i, have, kinds))
        c = f'C{i}'
        have.append('::' + c)
        decls.append(f'int take{i}(int a, {c} x, int b); {c} make{i}(int n); struct H{i} {{ int k; int take(int a, {c} x); {c} make(int n); }};')
        a.append(f'int take{i}(int a, {c} x, int b) {{ return a * 1000 + x.get() * 7 + b; }} {c} make{i}(int n) {{ return {c}(n); }}')
        a.append(f'int H{i}::take(int a, {c} x) {{ return k + a + x.get(); }} {c} H{i}::make(int n) {{ return {c}(n + k); }}')
        b.append(f'  printf("{i}: %d %d\\n", take{i}(1, {c}({i + 3}), 2), make{i}({i + 4}).get());')
        b.append(f'  {{ H{i} h = {{{i}}}; printf("{i}: %d %d %d\\n", h.take(1, {c}(5)), h.make(6).get(), take{i}(3, make{i}(9), 4)); }}')
    return f'%% s{seed}\n{PRE}' + '\n'.join(classes + decls) + '\n%%A\n' + '\n'.join(a) + '\n%%B\nint main() {\n' + '\n'.join(b) + '\n  return 0;\n}\n'


first, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(first, first + count): print(program(s), end='')
