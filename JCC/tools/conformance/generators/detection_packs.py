# detection_packs.py SEED COUNT: which expressions over a pack of no to three arguments are valid for a type: objects made of them in every form, calls of
# functions, members, templates and lambdas, folds and nested expansions, templates named with the pack: asked by requires-expressions,
# concepts, variable templates, std::void_t-like specializations and return types, in functions, members and generic lambdas.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> T&& dv() noexcept; template <class T, class U> constexpr bool same = false; template <class T> constexpr bool same<T, T> = true; template <class T, class U> concept Same = same<T, U>;
template <class...> using V = void; template <class T> struct Id { using type = T; }; template <class T> T&& fwd(typename Id<T>::type& t) { return static_cast<T&&>(t); } template <class T, class... R> concept In = (same<T, R> || ...);
template <class... T> struct Tup { static constexpr int n = sizeof...(T); }; template <class A, class B> struct Two { using type = A; }; template <class A, int N = 3> requires requires { (A(*)[2])0; } struct Arr { A a[N]; }; template <class T> struct Only; template <> struct Only<int> { using type = int; };
template <class T> requires (sizeof(T) <= 4) struct Little {}; template <class T, class... R> struct First { using type = T; };
enum E { e1, e2 }; enum class K { a, b }; struct Empty {}; struct Base { int b; }; struct Der : Base { int d; }; struct ToInt { operator int() const { return 7; } }; struct ExInt { explicit operator int() const { return 8; } };
struct FromInt { FromInt(int) {} }; struct MoveOnly { MoveOnly() = default; MoveOnly(MoveOnly&&) = default; }; struct NoDef { NoDef(int, int) {} }; struct Abstract { virtual void f() = 0; }; struct NoDtor { ~NoDtor() = delete; };
'''
ARGS = ['1', "'c'", '2.5', 'true', 'e2', 'K::a', 'Empty{}', 'ToInt{}', 'ExInt{}', 'FromInt{2}', 'MoveOnly{}', 'Der{}', '(const char*)"s"', 'nullptr', '5u', 'n', 'cn', 'der', 'em', 'mo', '&n']
TYPES = ['int', 'char', 'double', 'bool', 'E', 'K', 'Empty', 'ToInt', 'ExInt', 'FromInt', 'MoveOnly', 'Base', 'Der', 'const char*', 'int*', 'unsigned', 'int&', 'const int&', 'int&&', 'Base&', 'const Base&', 'const Empty&', 'MoveOnly&&', 'long long']
TARGETS = ['int', 'double', 'E', 'K', 'Empty', 'FromInt', 'MoveOnly', 'NoDef', 'Base', 'Der', 'int*', 'const char*', 'Abstract', 'NoDtor', 'int&', 'const int&', 'int[2]', 'void', 'bool', 'Arr<int>', 'Arr<FromInt, 2>']


def params(r, count=None):
    return ', '.join(r.choice(TYPES) for _ in range(r.randint(0, 3) if count is None else count))


def klass(r, i):
    c, body, seen = f'C{i}', [], set()
    for k in range(r.randint(1, 4)):
        p = params(r)
        if p in seen: continue
        seen.add(p)
        body.append(f'{r.choice(["", "", "", "explicit "])}{c}({p}){r.choice([" {}", " {}", " {}", " noexcept {}", " = delete;"])}')
    x = r.random()
    if x < .2: body.append(f'template <class... T> requires (sizeof...(T) {r.choice(["> 1", "== 2", "!= 1", "< 3"])}) {r.choice(["", "explicit "])}{c}(T&&...) {{}}')
    elif x < .35: body.append(f'template <class T> {c}(T, {r.choice(TYPES)}) {{}}')
    elif x < .45: body.append(f'{c}({r.choice(TYPES)}, ...) {{}}')
    for m in ('m', 's', 'operator()', 'operator[]'):
        for k in range(r.choice([0, 1, 1, 2])):
            p = params(r, 1 if m == 'operator[]' else None)
            if (m, p) in seen: continue
            seen.add((m, p))
            st = 'static ' if m == 's' else ''
            q = '' if st else r.choice(['', ' const', ' const', ' &', ' &&'])
            if q in (' &', ' &&') and any(a == m for a, *_ in (s for s in seen if isinstance(s, tuple))): q = '' if not any(isinstance(s, tuple) and s[0] == m + 'q' for s in seen) else q
            body.append(f'{st}{r.choice(["int", "void", "E", "const int&"]) if False else r.choice(["int", "void", "char"])} {m}({p}){q}{r.choice(["", " noexcept", ""])};')
    if r.random() < .4: body.append(f'template <class T, class... R> auto m2(T t, R... rest) -> decltype({r.choice(["t + 1", "(t + ... + rest)", "T(rest...)", "sizeof...(R) == 1 ? t : t", "dv<FromInt>() = t"])});')
    if r.random() < .3: body.append('private: int hidden; void p(int); public:')
    return f'struct {c} {{ {" ".join(body)} {"int data;" if r.random() < .5 else ""} {"static int sd;" if r.random() < .3 else ""} template <class... T> using pack = Tup<T...>; using type = {r.choice(TYPES[:10])}; }};'


def program(seed):
    r = random.Random(seed)
    out = [klass(r, i) for i in range(3)]
    for k in range(r.randint(2, 5)): out.append(f'{"int" if k % 2 else "void"} fn({params(r)});')
    out.append(f'template <class T> T fn(T, {r.choice(["T", "const T*", "int", "Tup<T>"])}); template <class T, class... R> requires (In<T, R...>{r.choice(["", " || sizeof...(R) == 2"])}) int fn2(T, R...); int fn2({params(r, 1)}); template <class... T> void any(T&&...); template <class T> T one(T); template <class T> auto inc(T t) -> decltype(t + 1); template <class T> requires (sizeof(T) > 3) T big(T);')
    kept = {}
    for line in out: kept.setdefault(line.split(' ', 1)[1] if ' fn(' in line[:12] else line, line)
    out = list(kept.values())
    ex = ['C(a...)', 'C{a...}', 'new C(a...)', 'new C{a...}', 'static_cast<C>((a, ...))', '(C)(a, ...)', 'C((a, ...))', 'C(a..., 1)', 'C(1, a...)', 'C(one(a)...)', 'C(inc(a)...)', 'C{one(a)...}', 'C(big(a)...)', 'C(fwd<A>(a)...)', 'C{fwd<A>(a)...}', 'C(static_cast<A&&>(a)...)', 'C(static_cast<int>(a)...)', 'C({a...})', 'C{{a...}}', 'C(C(a...))',
          'fn(a...)', 'fn(fwd<A>(a)...)', 'fn(a..., a...)', 'fn(1, a...)', 'fn(inc(a)...)', 'fn2(a...)', 'fn2(one(a)...)', 'any(inc(a)...)', 'any(a.b...)', 'any(a++...)', 'any(*a...)', 'any(C(a)...)', 'any(C{a}...)', 'any(static_cast<A>(a)...)', 'any(new A(a)...)', 'any(A(a...)...)', 'any(fn(a)...)', 'any(fn(a, 1)...)', 'any(fn(a, a...)...)', 'any(dv<A&>() = a...)', 'any(a == a...)',
          'dv<C&>()(a...)', 'dv<const C&>()(a...)', 'dv<C>()(fwd<A>(a)...)', 'dv<C&>().m(a...)', 'dv<const C&>().m(a...)', 'dv<C>().m(a...)', 'C::s(a...)', 'dv<C&>().s(a...)', 'dv<C&>().m2(a...)', 'dv<C&>()[(a, ...)]', 'dv<C&>().m(one(a)...)', 'dv<C&>().hidden', 'dv<C&>().data + (a + ... + 0)', 'C::sd', 'dv<C&>().p(a...)', 'any(dv<C&>().m(a)...)', 'any(dv<C&>()[a]...)', 'any(C::s(a, 1)...)',
          '(a + ...)', '(a + ... + 1)', '(... && a)', '(a == ...)', '(a = ...)', '(... , a)', '((a < 3) || ...)', '(fn(a) , ...)', '(C(a) , ...)', '(!a && ...)', '(-a + ...)', '(1 + ... + a)', '(dv<C&>().m(a), ...)', '(a += ...)', '((a ? 1 : 2) + ...)',
          '[](A...) {}(a...)', '[](int, auto...) {}(a...)', '[](auto x) { return 1; }(a...)', '[](auto... x) requires (sizeof...(x) < 2) { return 1; }(a...)', '[](C) {}(a...)', '[](const C&) {}({a...})', 'dv<void (*)(A...)>()(1, 2)', 'dv<int (*)(C, A...)>()(C(1), a...)', 'dv<int (&)(int, A&...)>()(1, a...)',
          'Tup<A...>{}', 'Two<A...>{}', 'Two<C, A...>{}', 'Arr<A...>{a...}', 'Arr<C>{a...}', 'Arr<C, sizeof...(a)>{a...}', 'Arr<A...>{}', 'sizeof(C(a...))', 'noexcept(C(a...))', 'decltype(C(a...))(a...)', '(delete new C(a...), 1)', 'throw C(a...)', 'typeid(C)' if False else 'sizeof(C)', 'true ? C(a...) : C(a...)', 'C(a...), 1', 'C(a...) = C(a...)', '&C::m', 'alignof(C)']
    ty = ['typename Two<A...>::type', 'typename Two<C, A...>::type', 'typename Only<A...>::type', 'typename First<A...>::type', 'typename C::type', 'typename C::template pack<A...>', 'typename Tup<typename A::type...>', 'typename Tup<typename Only<A>::type...>', 'typename Little<A...>', 'typename Tup<Little<A>...>', 'typename Id<C(A...)>::type', 'typename Id<C[sizeof...(A)]>::type', 'typename Tup<A&...>', 'typename Id<A...>::type', 'typename Tup<Arr<A>...>', 'typename Id<decltype(C(dv<A>()...))>::type']
    forms = []
    for j, e in enumerate(r.sample(ex, 26) + [None] * 4):
        q = e if e else r.choice(ty)
        cx = r.randrange(10)
        # (clang 20 cannot mangle these in a template's head, gives a lambda's call 0 inside two generic lambdas, and reads a member of C once for no argument there.)
        if e and (e.startswith('[](int, auto') or e.startswith('[](auto...') or 'C::s(a, 1)' in e): cx = 9
        if cx in (3, 5) and e and (e.startswith('[](') or 'C&>().m(a)' in e or 'C&>()[a]' in e or 'new C(' in e): cx = 9
        if e and not e.startswith(('[](auto...', 'throw')) and r.random() < .25: q = r.choice([f'{{ {q} }} noexcept', f'{{ {q} }} -> Same<{r.choice(["C", "C&", "C*", "int", "void", "char"])}>', f'requires sizeof({q}) < 9', f'{q}; typename Two<A...>::type', f'requires requires {{ {q}; }}'])
        if cx == 5 and q.startswith('requires sizeof'): q = e
        bound = '(A... a)'
        plain = e and q == e and e not in ('C(a...), 1',) and not e.startswith('[') and '[](' not in e and not e.startswith('throw') and not e.startswith('delete')
        v = ''.join(c for c in q) if not plain else None
        if cx == 0: f = f'template <class C, class... A> concept Q{j} = requires {bound} {{ {q}; }}; template <class C, class... A> int q{j}(A&&...) {{ return Q{j}<C, A...>; }}'
        elif cx == 1: f = f'template <class C, class... A> constexpr bool v{j} = requires {bound} {{ {q}; }}; template <class C, class... A> int q{j}(A&&...) {{ return v{j}<C, A...> + 0; }}'
        elif cx == 2: f = f'template <class C, class... A> int q{j}(A&&... a) {{ if constexpr (requires {{ {q}; }}) return 1; else return 0; }}'
        elif cx == 3 and plain: f = f'template <class C, class... A> auto h{j}(int, A&&... a) -> decltype((void)({q}), 1) {{ return 1; }} template <class C, class... A> int h{j}(long, A&&...) {{ return 0; }} template <class C, class... A> int q{j}(A&&... a) {{ return h{j}<C>(1, static_cast<A&&>(a)...); }}'
        elif cx == 4: f = f'template <class C, class... A> int h{j}(A...) {{ return 0; }} template <class C, class... A> requires requires {bound} {{ {q}; }} int h{j}(A...) {{ return 1; }} template <class C, class... A> int q{j}(A&&... a) {{ return h{j}<C, A...>(static_cast<A&&>(a)...); }}'
        elif cx == 5: f = f'template <class C> int q{j}(auto&&... z) {{ return [](auto&&... a) {{ return [&]<class... A>(Tup<A...>*) {{ if constexpr (requires {{ {q}; }}) return 1; else return 0; }}(static_cast<Tup<decltype(a)...>*>(nullptr)); }}(static_cast<decltype(z)>(z)...); }}'
        elif cx == 6: f = f'template <class C, class... A> struct H{j} {{ int go(A... a) {{ return requires {{ {q}; }}; }} static constexpr bool all = (requires {bound} {{ {q}; }}); }}; template <class C, class... A> int q{j}(A&&... a) {{ return H{j}<C, A...>::all; }}'
        elif cx == 7: f = f'template <class C, class... A> struct H{j} {{ static constexpr int n = 0; }}; template <class C, class... A> requires requires {bound} {{ {q}; }} struct H{j}<C, A...> {{ static constexpr int n = 1; }}; template <class C, class... A> int q{j}(A&&... a) {{ return H{j}<C, A...>::n; }}'
        else: f = f'template <class C, class... A> int q{j}(A&&... a) {{ return requires {{ {q}; }}; }}'
        out.append(f)
        forms.append(j)
    run = ['int n = 3; const int cn = 4; Der der{}; Empty em; MoveOnly mo; (void)cn;']
    for j in forms:
        for _ in range(3):
            c = r.choice(['C0', 'C1', 'C2', 'C0', 'C1', 'C2'] + TARGETS)
            a = ', '.join(r.choice(ARGS) for _ in range(r.choice([0, 1, 1, 2, 2, 3])))
            run.append(f'printf("{j} %d\\n", q{j}<{c}>({a}));')
    return f'%% s{seed}\n{PRE}' + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(run) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
