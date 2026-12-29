# rtti.py SEED N: dynamic_cast down, across and to void*, by pointers and by references whose std::bad_cast is caught, and objects thrown and
# caught as their bases, over random classes with virtual, private and repeated bases; also from constructors and destructors, where an
# object is not of its whole class. run() prints which subobject each finds.
import random, sys
def case(r):
    n = r.randint(4, 8); bases = []; poly = []; out = []
    for i in range(n):
        b = [] if i == 0 else [(j, r.random() < .4, r.choice(['public', 'public', 'public', 'private', 'protected'])) for j in sorted(r.sample(range(i), min(i, r.choice([0, 1, 1, 2, 2, 3]))), key=lambda _: r.random())]
        bases.append(b); poly.append(i == 0 or r.random() < .8 or any(poly[j] for j, _, _ in b))
    # The subobjects of class `i`: (class, public all the way), a virtual one once.
    def subs(i):
        found = {}
        def walk(c, path, open_):
            found[path] = (c, found.get(path, (c, False))[1] or open_)
            for j, v, a in bases[c]: walk(j, ('v', j) if v else path + (c, j), open_ and a == 'public')
        walk(i, ('top',), True)
        return list(found.values())
    all_ = [subs(i) for i in range(n)]
    many = lambda i, j: sum(c == j for c, _ in all_[i])
    up = lambda i, j: i == j or (many(i, j) == 1 and any(c == j and o for c, o in all_[i]))
    # (A class with a direct base that it also has another way: no name for it, a warning at least.)
    if any(many(i, j) > 1 for i in range(n) for j, _, _ in bases[i]) or any(len(s) > 24 for s in all_): return case(r)
    out.append('static int made; static int gone; struct G { int k; ~G() { gone = gone * 3 + k; } };')
    out.append('struct Base; ' + ' '.join(f'struct C{i};' for i in range(n)))
    probes = []
    for i in range(n):
        for j in range(n):
            if poly[i] and (up(i, j) or many(i, j) == 0): probes.append((i, j))
    out.append('template <class T, class S> int at(S* s); template <class T, class S> int ref(S& s); template <class S> bool whole(S* s, const void* w) { return dynamic_cast<const void*>(s) == w; }')
    def ask(i, me, few):   # from inside C{i}
        c = [j for a, j in probes if a == i]
        return ' '.join(f'printf("{r.choice("abcd")}%d ", {r.choice(["at", "ref"])}<C{j}>({me}));'.replace(f'ref<C{j}>({me})', f'ref<C{j}>(*{me})') for j in r.sample(c, min(few, len(c)))) if poly[i] else ''
    for i in range(n):
        b = ', '.join(f'{r.choice([a + " virtual", "virtual " + a]) if v else a} C{j}' for j, v, a in bases[i])
        mem = r.choice(['int t = ++made;', 'char pad = 1; int t = ++made;', 'int t = ++made; double d = 2;', 'int t = ++made; char tail = 4;'])
        fn = ''
        if poly[i]: fn = r.choice([f'virtual ~C{i}();', f'virtual ~C{i}() {{}} virtual int f{i}() {{ return {i}; }}', f'virtual int f{i}() {{ return {i}; }}', f'virtual int f() {{ return {i}; }}'])
        ctor = r.random() < .5
        out.append(f'struct C{i}{" final" if i == n - 1 and r.random() < .3 else ""}{" : " + b if b else ""} {{ {mem} {fn} {f"C{i}();" if ctor else ""} }};')
        if f'virtual ~C{i}();' in fn: probes.append(('d', i))
        if ctor: probes.append(('c', i))
    out.append('template <class T, class S> int at(S* s) { T* t = dynamic_cast<T*>(s); return t ? t->t : 0; }')
    k = r.randint(0, 3)
    out.append(['template <class T, class S> int ref(S& s) { try { G g{1}; return dynamic_cast<T&>(s).t; } catch (...) { return -1; } }',
                'template <class T, class S> int ref(S& s) { G g{2}; try { T& t = dynamic_cast<T&>(s); return t.t; } catch (...) { return -gone % 7 - 1; } }',
                'template <class T, class S> int inner(S& s) { G g{2}; return static_cast<T&&>(dynamic_cast<T&&>(s)).t; } template <class T, class S> int ref(S& s) { try { try { return inner<T>(s); } catch (int) { return -2; } } catch (...) { return -3; } }',
                'template <class T> struct H { G g; const T& t; template <class S> H(S& s) : g{1}, t(dynamic_cast<const T&>(s)) {} }; template <class T, class S> int ref(S& s) { try { H<T> h(s); return h.t.t; } catch (...) { return -4; } }'][k])
    for kind, i in [x for x in probes if x[0] in ('c', 'd')]:
        out.append(f'C{i}::{"~" if kind == "d" else ""}C{i}() {{ {ask(i, "this", 3)} }}')
    probes = [x for x in probes if x[0] not in ('c', 'd')]
    out.append('template <class T> void look(T& o) {')
    out.append(' }')
    body = []
    fns = []
    for i in range(n):
        lines = [f'C{i} o{{}};'] if r.random() < .5 else [f'C{i}* q = new C{i}(); C{i}& o = *q;']
        ups = [j for j in range(n) if up(i, j) and poly[j]]
        for j in r.sample(ups, min(3, len(ups))):
            c = [b for a, b in probes if a == j]
            lines.append(f'{{ C{j}& s = o; ' + ' '.join(r.choice([f'printf("%d ", at<C{b}>(&s));', f'printf("%d ", ref<C{b}>(s));', f'printf("%d%d ", noexcept(dynamic_cast<C{b}&>(s)), noexcept(dynamic_cast<const C{b}*>(&s)));', f'{{ C{j}* z = nullptr; printf("%d ", at<C{b}>(z)); }}']) for b in r.sample(c, min(5, len(c)))) + ' printf("w%d ", whole(&s, &o)); }')
        # Thrown, by value or by address, and caught as whatever takes it first.
        order = r.sample(range(n), min(n, 4)); star = r.random() < .4
        # (One after its base is never reached, a warning; a private or repeated base does not take it.)
        lines.append(f'try {{ G g{{3}}; throw {"&o" if star else "o"}; }} ' + ' '.join(f'catch ({r.choice(["", "const "])}C{j}{"*" if star else "&"} e) {{ printf("t{j}.%d ", {"e->t" if star else "e.t" if False else "int(sizeof(e))"}); }}' for j in order) + ' catch (...) { printf("other "); }')
        fns.append(f'void go{i}() {{ made = 0; ' + '\n '.join(lines) + ' printf("| "); }')
    out = [x for x in out if not x.startswith('template <class T> void look') and x != ' }']
    return 'extern "C" int printf(const char*, ...);\n' + '\n'.join(out + fns) + '\nint run() { ' + ' '.join(f'go{i}();' for i in range(n)) + ' printf("%d", gone); return 0; }\n'
seed = int(sys.argv[1])
for i in range(int(sys.argv[2])):
    print(f'%% {seed}_{i}'); print(case(random.Random(seed * 100003 + i)))
