# constrained_nested.py SEED N: class templates whose members are constrained and have deduced results (a body is read only
# where its requires-clause holds), class templates in class templates, members of both defined outside, and friends defined in them
import random, sys

seed = int(sys.argv[1])
N = int(sys.argv[2])

PRE = '''// C++20
extern "C" int printf(const char*, ...);
struct P { int x; };
struct Q { int y; int size() const { return y + 1; } };
static int cell = 11;
template <class T> concept Int = __is_integral(T);
template <class T> concept HasX = requires(T t) { t.x; };
template <class T> concept HasSize = requires(T t) { t.size(); };
template <class T> concept Ptr = requires(T t) { *t; };
'''

# (the type, a value of it, the concept it meets, an expression of a value "v" of it that only it allows)
KINDS = [('int', '5', 'Int', '{v} + 3'), ('long long', '7', 'Int', '{v} * 2'), ('short', '2', 'Int', '{v} - 1'),
         ('char', '4', 'Int', '{v} + {v}'), ('P', 'P{4}', 'HasX', '{v}.x * 2'), ('Q', 'Q{9}', 'HasSize', '{v}.size()'),
         ('int*', '&cell', 'Ptr', '*{v} + 1')]
CONCEPTS = {c: e for _, _, c, e in KINDS if c != 'Int'}
CONCEPTS['Int'] = '{v} + 3'


def body(R, concept, v):
    e = CONCEPTS[concept].format(v=v)
    k = R.randrange(1, 9)
    return R.choice([f'return {e};', f'return ({e}) * {k};', f'auto t = {e}; return t + {k};',
                     f'if constexpr (sizeof({v}) > 2) return ({e}) + {k}; else return ({e}) - {k};',
                     f'auto lam = [&] {{ return {e}; }}; return lam() + {k};'])


def gen(R, case):
    o = [PRE]
    run = []
    concepts = ['Int', 'HasX', 'HasSize', 'Ptr']
    R.shuffle(concepts)
    result = lambda: R.choice(['auto', 'auto', 'decltype(auto)', 'int'])

    # The outer class: the same name constrained each way, so just one of the bodies can be read.
    members = []
    outside = []
    names = ['get', 'twice', 'peek'][:R.randint(1, 3)]
    for name in names:
        ret = result()
        for c in concepts:
            trailing = R.random() < .5
            head = '' if trailing else f'requires {c}<T> '
            tail = f' requires {c}<T>' if trailing else ''
            if not trailing:
                # A leading requires-clause belongs to a member template.
                members.append(f'template <class V = T> requires {c}<V> auto {name}() const {{ V w = v; {body(R, c, "w")} }}')
                continue
            if R.random() < .35:
                members.append(f'{ret} {name}() const{tail};')
                if ret == 'int':
                    outside.append(f'template <class T> int Outer<T>::{name}() const{tail} {{ {body(R, c, "v")} }}')
                else:
                    outside.append(f'template <class T> {ret} Outer<T>::{name}() const{tail} {{ {body(R, c, "v")} }}')
            else:
                members.append(f'{ret} {name}() const{tail} {{ {body(R, c, "v")} }}')
    # A member template constrained on its own parameter.
    for c in concepts[:R.randint(1, 4)]:
        members.append(f'template <class U> requires {c}<U> {result()} with(U u) const {{ {body(R, c, "u")} }}')

    # A class template in the class template.
    inner = []
    inner.append('U u;')
    for c in concepts:
        inner.append(f'auto own() const requires {c}<U> {{ {body(R, c, "u")} }}')
        inner.append(f'auto outer(const Outer& o) const requires {c}<T> {{ {body(R, c, "o.v")} }}')
    defined_outside = R.random() < .6
    if defined_outside:
        inner.append('auto size_both() const;')
        outside.append('template <class T> template <class U> auto Outer<T>::Inner<U>::size_both() const { return int(sizeof(T) * 100 + sizeof(U)); }')
    else:
        inner.append('auto size_both() const { return int(sizeof(T) * 100 + sizeof(U)); }')
    if R.random() < .5:
        inner.append('template <class W> struct Deep { W w; auto sum() const { return int(sizeof(T) + sizeof(U) + sizeof(W)); }'
                     ' friend int deep(const Deep& d) { return d.sum() * 3; } };')
        deep = True
    else:
        deep = False

    # Friends defined in them, found through their arguments only.
    friends = []
    inner_friends = []
    for c in concepts[:R.randint(1, 4)]:
        friends.append(f'friend auto probe(const Outer& o) requires {c}<T> {{ {body(R, c, "o.v")} }}')
    friends.append(f'friend int tag(const Outer&) {{ return {R.randrange(100)} + int(sizeof(T)); }}')
    if R.random() < .7:
        friends.append('template <class U> friend auto mix(const Outer& o, U u) { return int(sizeof(o) + sizeof(u)); }')
        mix = True
    else:
        mix = False
    for c in concepts[:R.randint(1, 4)]:
        inner_friends.append(f'friend auto join(const Inner& i, const Outer& o) requires {c}<U> {{ {body(R, c, "i.u")[:-1]}; }}')
    plus = R.random() < .6
    if plus:
        inner_friends.append('friend bool operator==(const Inner& a, const Inner& b) { return sizeof(a.u) == sizeof(b.u); }')

    o.append('template <class T> struct Outer {\n    T v;\n    ' + '\n    '.join(members) +
             '\n    template <class U> struct Inner {\n        ' + '\n        '.join(inner + inner_friends) +
             '\n    };\n    ' + '\n    '.join(friends) + '\n};')
    o.extend(outside)

    used = R.sample(range(len(KINDS)), R.randint(2, 4))
    for n, ki in enumerate(used):
        t, val, c, _ = KINDS[ki]
        ot, oval, oc, _ = KINDS[R.choice(used)]
        run.append(f'Outer<{t}> a{n}{{{val}}};')
        for name in names:
            run.append(f'printf("%lld ", (long long)a{n}.{name}());')
        for c2 in [x for x in concepts if any(f'requires {x}<U>' in m and ' with(U u)' in m for m in members)]:
            at = R.choice([k for k in KINDS if k[2] == c2])
            run.append(f'printf("%lld ", (long long)a{n}.with<{at[0]}>({at[1]}));')
        run.append(f'Outer<{t}>::Inner<{ot}> i{n}{{{oval}}};')
        run.append(f'printf("%lld %lld %d ", (long long)i{n}.own(), (long long)i{n}.outer(a{n}), i{n}.size_both());')
        if any(f'requires {c}<T>' in f for f in friends):
            run.append(f'printf("%lld ", (long long)probe(a{n}));')
        run.append(f'printf("%d ", tag(a{n}));')
        if mix:
            run.append(f'printf("%d ", (int)mix(a{n}, {oval}));')
        if any(f'requires {oc}<U>' in f for f in inner_friends):
            run.append(f'printf("%lld ", (long long)join(i{n}, a{n}));')
        if plus:
            run.append(f'printf("%d ", (int)(i{n} == i{n}));')
        if deep:
            run.append(f'{{ typename Outer<{t}>::template Inner<{ot}>::template Deep<char> d{{1}}; printf("%d %d ", d.sum(), deep(d)); }}')
    return '\n'.join(o) + '\nint run() {\n    ' + '\n    '.join(run) + '\n    printf("\\n");\n    return 0;\n}'


for i in range(N):
    print(f'%% {seed}_{i}\n' + gen(random.Random(seed * 7919 + i), i))
