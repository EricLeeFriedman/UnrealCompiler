# unique_address.py SEED COUNT: classes with [[msvc::no_unique_address]] members (empty classes, classes with room at their end, unions, bit-fields,
# templates), beside bases of the same types, final classes, alignas and #pragma pack: sizes, offsets, and what copies and assignments leave alone.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
#define NUA [[msvc::no_unique_address]]
struct E0 {}; struct E1 {}; struct E2 : E0 {}; struct E3 final {}; struct alignas(8) E4 {}; struct E5 { E5() {} ~E5() {} int f() const { return 5; } }; struct E6 : E0, E1 {}; struct E7 { NUA E0 e; }; struct E8 { E0 a; };
struct P0 { int a; char b; }; struct P1 { P1() : a(1), b(2) {} P1(const P1& o) : a(o.a), b(o.b) {} P1& operator=(const P1& o) { a = o.a; b = o.b; return *this; } int a; char b; };
struct P2 : P0 { char c; }; struct P3 { private: long long a = 3; public: short b = 4; }; struct P4 { virtual ~P4() {} char c = 1; }; struct P5 { int a : 5; int b : 9; }; union U0 { char c; int i; }; union U1 { NUA E0 e; char c; };
struct P6 final { int a; char b; }; struct P7 { char c[3]; }; struct P8 { int i; NUA E0 e; char c; };
template <class T, class A> struct Pair { NUA A a; T t; }; template <class T, class A> struct Riap { T t; NUA A a; }; template <class... T> struct All; template <> struct All<> {}; template <class H, class... T> struct All<H, T...> { NUA H h; NUA All<T...> t; };
template <class T> void bytes(const char* n, const T& v) { const unsigned char* p = reinterpret_cast<const unsigned char*>(&v); unsigned h = 7; for (unsigned long long i = 0; i < sizeof(T); ++i) h = h * 31 + p[i]; printf("%s %u\\n", n, h); }
template <class T> void fill(T& v, int x) { unsigned char* p = reinterpret_cast<unsigned char*>(&v); for (unsigned long long i = 0; i < sizeof(T); ++i) p[i] = static_cast<unsigned char>(x + i); }
'''
EMPTY = ['E0', 'E1', 'E2', 'E3', 'E4', 'E5', 'E6', 'E7', 'E8', 'All<>', 'All<E0, E1>']
PLAIN = ['P0', 'P1', 'P2', 'P3', 'P5', 'P6', 'P7', 'P8', 'U0', 'U1', 'int', 'char', 'short', 'double', 'char*', 'Pair<int, E0>', 'Riap<char, E1>', 'Pair<P0, E0>', 'All<int, E0, char>', 'P4', 'Riap<P1, E5>']


def program(seed):
    r = random.Random(seed)
    out, run, names = [], [], []
    for i in range(7):
        n = f'T{i}'
        kind = 'union' if r.random() < .08 else 'struct'
        bases = r.sample([e for e in EMPTY if e != 'E3'] + [p for p in PLAIN[:3] + ['P8']] + names, r.choice([0, 0, 1, 1, 2, 3])) if kind == 'struct' else []
        members, show = [], []
        for k in range(r.randint(1, 6)):
            t = r.choice(EMPTY if r.random() < .5 else PLAIN + names)
            nua = r.random() < .7
            bits = f' : {r.randint(1, 20)}' if t == 'int' and not nua and r.random() < .3 else ''
            arr = '[2]' if not bits and r.random() < .1 else ''
            al = f'alignas({r.choice([8, 16])}) ' if not bits and r.random() < .06 else ''
            members.append(f'{"NUA " if nua else ""}{al}{t} m{k}{bits}{arr};')
            if not bits: show.append(f'printf(" m{k} %d", int(reinterpret_cast<const char*>(&t.m{k}) - reinterpret_cast<const char*>(&t)));')
        pack = r.choice(['', '', '', '', '1', '2', '4'])
        tmpl = r.random() < .25
        body = f'{kind} {"alignas(16) " if r.random() < .05 else ""}{n}{"T" if tmpl else ""}{" final" if r.random() < .08 else ""}{" : " if bases else ""}{", ".join(("virtual " if r.random() < .08 else "") + b for b in bases)} {{ {" ".join(members)} }};'
        if tmpl: body = f'template <class X> {body} using {n} = {n}T<int>;'
        if pack: body = f'#pragma pack(push, {pack})\n{body}\n#pragma pack(pop)'
        if kind == 'union' : body = body.replace('P1 m', 'P0 m').replace('P3 m', 'P0 m').replace('P4 m', 'P0 m').replace('E5 m', 'E0 m')
        out.append(body)
        if 'final' not in body and kind == 'struct': names.append(n)
        out.append(f'template <class T> concept Can{i} = requires(T t) {{ T(); T(t); t = t; }};\ntemplate <class T> void see{i}() {{ printf("{n} %d %d %d", int(sizeof(T)), int(alignof(T)), int(__is_empty(T)) + 2 * int(__is_standard_layout(T)) + 4 * int(__is_aggregate(T)) + 8 * int(__is_trivially_copyable(T)));\n'
                   f'  alignas(64) char room[sizeof(T)]; T& t = reinterpret_cast<T&>(room); {" ".join(show) if "virtual " not in body else ""} struct D : T {{ char z; }}; printf(" D %d\\n", int(sizeof(D)));\n'
                   f'  if constexpr (Can{i}<T>) {{ T a = T(); T b(a); struct W {{ NUA T t; char last; }}; printf("%d %d\\n", int(sizeof(W)), int(__builtin_offsetof(W, last))); W w{{}}; w.last = 77; w.t = a; printf("%d\\n", w.last); }} }}'.replace('struct D : T { char z; }; printf(" D %d\\n", int(sizeof(D)));', 'printf("\\n");' if 'final' in body or kind == 'union' else 'struct D : T { char z; }; printf(" D %d\\n", int(sizeof(D)));'))
        run.append(f'see{i}<{n}>();')
    for _ in range(4):
        a, b, c = (r.choice(EMPTY + PLAIN) for _ in range(3))
        x = r.choice([f'Pair<{a}, {b}>', f'Riap<{a}, {b}>', f'All<{a}, {b}, {c}>', f'All<{a}, {a}>', f'Pair<Pair<{a}, {b}>, {b}>'])
        run.append(f'printf("%d %d\\n", int(sizeof({x})), int(alignof({x})));')
    run.append('{ Riap<P0, E0> t{}; P8 a{1, {}, 2}; P8 b = a; b.c = 9; a = b; printf("%d %d %d\\n", a.i, a.c, int(sizeof(t))); Pair<int, E5> c{{}, 4}; Pair<int, E5> d = c; printf("%d %d\\n", d.t, d.a.f()); auto [e, f] = c; printf("%d %d\\n", f, e.f()); All<int, E0, char> g{1, {{}, {2, {}}}}; auto h = g; printf("%d %d\\n", h.h, h.t.t.h); constexpr P8 k{3, {}, 4}; static_assert(k.i + k.c == 7); }')
    return f'%% s{seed}\n{PRE}' + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(run) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
