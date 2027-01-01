# constant_memory.py SEED COUNT: memory taken and given back in constant expressions: new and delete of numbers, classes, arrays and arrays of arrays, with and
# without initializers, containers that grow, lists, trees, owning pointers, objects deleted through a base with a virtual destructor, std::allocator's
# construct_at and destroy_at; each function computed once as a constant and once as the program runs, and both printed.
import random, sys

PRE = '''extern "C" int printf(const char*, ...); using size_t = decltype(sizeof 0);
namespace std { template <class T> struct allocator { using value_type = T; constexpr allocator() = default; constexpr T* allocate(size_t n) { return static_cast<T*>(::operator new(n * sizeof(T))); } constexpr void deallocate(T* p, size_t) { ::operator delete(p); } };
template <class T, class... A> constexpr T* construct_at(T* p, A&&... a) { return ::new (static_cast<void*>(p)) T(static_cast<A&&>(a)...); } template <class T> constexpr void destroy_at(T* p) { p->~T(); } }
void* operator new(size_t, void* p) noexcept; void operator delete(void*) noexcept; void operator delete(void*, size_t) noexcept;
struct Log { unsigned h = 7; int live = 0; constexpr void put(int v) { h = (h * 31 + unsigned(v)) % 1000003; } };
struct Pt { int x, y = 5; constexpr int sum() const { return x * 10 + y; } };
struct Ob { Log* l; int v; constexpr Ob(Log* log, int n) : l(log), v(n) { l->put(n); ++l->live; } constexpr Ob(const Ob& o) : l(o.l), v(o.v + 1) { l->put(v * 3); ++l->live; } constexpr Ob(Ob&& o) noexcept : l(o.l), v(o.v) { o.v = -1; l->put(v * 5); ++l->live; } constexpr Ob& operator=(const Ob& o) { v = o.v + 2; l->put(v * 7); return *this; } constexpr Ob& operator=(Ob&& o) { v = o.v; o.v = -2; l->put(v * 11); return *this; } constexpr ~Ob() { l->put(v * 13); --l->live; } constexpr int sum() const { return v; } };
struct Dn { int a = 3; unsigned char b; constexpr Dn() : b(9) {} constexpr Dn(int n) : a(n), b(n * 2) {} constexpr int sum() const { return a * 2 + b; } };
struct Sh { Log* l; constexpr Sh(Log* log) : l(log) {} constexpr virtual ~Sh() { l->put(1); } constexpr virtual int area() const = 0; }; struct Sq : Sh { int s; constexpr Sq(Log* l, int n) : Sh(l), s(n) {} constexpr ~Sq() override { l->put(s); } constexpr int area() const override { return s * s; } };
struct Re : Sq { int* t; constexpr Re(Log* l, int n) : Sq(l, n), t(new int[3]{n, n + 1}) {} constexpr ~Re() override { l->put(t[1] + t[2]); delete[] t; } constexpr int area() const override { return s * t[1]; } }; struct Side { int k = 4; constexpr virtual ~Side() {} constexpr virtual int w() const { return k; } }; struct Bo : Side, Re { constexpr Bo(Log* l, int n) : Re(l, n) { k = n * 2; } constexpr int w() const override { return k + area(); } };
template <class T> constexpr int val(const T& t) { if constexpr (requires { t.sum(); }) return t.sum(); else return int(t); }
template <class T> struct Own { T* p = nullptr; constexpr Own() = default; constexpr explicit Own(T* q) : p(q) {} constexpr Own(Own&& o) noexcept : p(o.p) { o.p = nullptr; } constexpr Own& operator=(Own&& o) noexcept { T* q = o.p; o.p = nullptr; delete p; p = q; return *this; } constexpr ~Own() { delete p; } constexpr T& operator*() const { return *p; } constexpr T* operator->() const { return p; } constexpr explicit operator bool() const { return p != nullptr; } };
template <class T> struct Vec { std::allocator<T> a; T* d = nullptr; int n = 0, c = 0; constexpr Vec() = default; constexpr Vec(const Vec& o) { for (int i = 0; i < o.n; ++i) add(o.d[i]); } constexpr Vec(Vec&& o) noexcept : d(o.d), n(o.n), c(o.c) { o.d = nullptr; o.n = o.c = 0; } constexpr ~Vec() { clear(); if (d) a.deallocate(d, size_t(c)); } constexpr void clear() { while (n) std::destroy_at(d + --n); }
  constexpr void grow() { const int m = c ? c * 2 : 1; T* e = a.allocate(size_t(m)); for (int i = 0; i < n; ++i) { std::construct_at(e + i, static_cast<T&&>(d[i])); std::destroy_at(&d[i]); } if (d) a.deallocate(d, size_t(c)); d = e; c = m; } template <class... A> constexpr T& add(A&&... x) { if (n == c) grow(); return *std::construct_at(d + n++, static_cast<A&&>(x)...); } constexpr void drop(int i) { for (; i + 1 < n; ++i) d[i] = static_cast<T&&>(d[i + 1]); std::destroy_at(d + --n); } constexpr T* begin() { return d; } constexpr T* end() { return d + n; } constexpr T& operator[](int i) { return d[i]; } };
template <class T> struct List { struct N { T v; N* next; }; N* head = nullptr; constexpr void push(T v) { head = new N{static_cast<T&&>(v), head}; } constexpr void flip() { N* out = nullptr; while (head) { N* n = head->next; head->next = out; out = head; head = n; } head = out; } constexpr T pop() { N* n = head; T v = static_cast<T&&>(n->v); head = n->next; delete n; return v; } constexpr ~List() { while (head) { N* n = head; head = n->next; delete n; } } };
struct Tree { int v; Tree* kid[2] = {}; constexpr Tree(int n) : v(n) {} constexpr ~Tree() { delete kid[0]; delete kid[1]; } constexpr void put(int n) { Tree*& k = kid[n > v]; if (k) k->put(n); else k = new Tree(n); } constexpr int walk(Log& l) const { int c = 1; if (kid[0]) c += kid[0]->walk(l); l.put(v); if (kid[1]) c += kid[1]->walk(l); return c; } };
'''


class Gen:
    def __init__(self, seed): self.r, self.n = random.Random(seed), 0

    def name(self, k): self.n += 1; return f'{k}{self.n}'

    def num(self): return self.r.choice([str(self.r.randint(0, 30)), str(self.r.randint(0, 30)), 'int(l.h % 17)', f'(l.live + {self.r.randint(1, 9)})'])

    def made(self, t):
        # An object's initializer, after its type's name.
        r = self.r
        if t == 'Ob': return f'(&l, {self.num()})'
        if t == 'Pt': return r.choice([f'{{{self.num()}}}', f'{{{self.num()}, {self.num()}}}', f'({self.num()}, {self.num()})', '{}', f'{{.x = {self.num()}}}'])
        if t == 'Dn': return r.choice(['', '()', '{}', f'({self.num()})', f'{{{self.num()}}}'])
        return r.choice([f'({t}({self.num()}))', f'{{{t}({self.num()})}}', '()', '{}'])

    def stmt(self, depth=0):
        r, x = self.r, self.r.random()
        pad = '    '
        if x < .2:
            t = r.choice(['int', 'Pt', 'Ob', 'Dn', 'short', 'double', 'long long'])
            p = self.name('p')
            tt = t if ' ' not in t else 'I64'
            use = f'l.put(val(*{p}));'
            if t not in ('Ob', 'Pt', 'Dn') and r.random() < .5: use = f'*{p} += {tt}({self.num()}); ' + use
            end = r.choice([f'delete {p};', f'{{ Own<{tt}> q({p}); l.put(val(*q)); Own<{tt}> z(static_cast<Own<{tt}>&&>(q)); l.put(!q); }}', f'{{ auto* q = {p}; {p} = nullptr; delete {p}; delete q; }}', f'{{ const {tt}* q = {p}; delete q; }}'])
            return f'{{ auto* {p} = new {"const " if "Own" not in end and "+=" not in use and r.random() < .3 else ""}{tt}{self.made(tt)}; {use} {end} }}'
        if x < .42:
            t = r.choice(['int', 'Pt', 'Ob', 'Dn', 'U8', 'I64'])
            n, p = r.randint(1, 5), self.name('a')
            if t == 'Ob': k = n; items = ', '.join(f'Ob(&l, {self.num()})' if r.random() < .6 else f'{{&l, {self.num()}}}' for _ in range(n))
            else: k = r.randint(0, n); items = ', '.join((f'{t}({self.num()})' if t != 'Pt' else f'Pt{self.made("Pt") if r.random() < .8 else "{1}"}' if False else f'{{{self.num()}}}') for _ in range(k))
            size = r.choice([str(n), str(n), f'size_t(l.live - l.live + {n})', '' if t != 'Ob' else str(n)]) if k else str(n)
            if size == '': n = k
            elif t == 'Ob': size = str(n)
            init = f'{{{items}}}' if k or r.random() < .5 or t == 'Ob' else '()'
            body = f'for (int i = 0; i < {n}; ++i) l.put(val({p}[i]));'
            extra = ''
            if r.random() < .4: extra += f' {p}[{r.randrange(n)}] = {p}[{r.randrange(n)}];'
            if r.random() < .3 and t in ('int', 'I64', 'U8'): extra += f' for ({t}* e = {p} + {n}; e != {p};) {{{{ --e; *e = {t}(*e * 3 + {self.num()}); }}}}'
            return f'{{ auto* {p} = new {t}[{size}]{init};{extra} {body} delete[] {p}; }}'
        if x < .5:
            n, m, p = r.randint(1, 3), r.randint(2, 3), self.name('g')
            t = r.choice(['int', 'Dn', 'short'])
            return f'{{ auto* {p} = new {t}[{n}][{m}]{r.choice(["{}", "()", f"{{{{{t}({self.num()})}}}}"])}; for (int i = 0; i < {n}; ++i) for (auto& e : {p}[i]) {{ e = {t}(i * 3 + {self.num()}); l.put(val(e)); }} l.put(val((*{p})[1])); delete[] {p}; }}'
        if x < .62:
            c, p = r.choice(['Sq', 'Re', 'Bo', 'Re', 'Bo']), self.name('s')
            how = r.choice([f'Sh* {p} = new {c}(&l, {self.num()}); l.put({p}->area()); delete {p};', f'Own<Sh> {p}(new {c}{{&l, {self.num()}}}); l.put({p}->area()); if (l.h % 2) {p} = Own<Sh>(new Sq(&l, {self.num()})); l.put({p}->area());',
                            f'Sh* {p}[2] = {{new {c}(&l, {self.num()}), new Re(&l, {self.num()})}}; for (Sh* q : {p}) l.put(q->area()); delete {p}[1]; delete {p}[0];',
                            f'Side* {p} = new Bo(&l, {self.num()}); l.put({p}->w()); if (auto* b = dynamic_cast<Bo*>({p})) l.put(b->area()); delete {p};', f'Side* {p} = new Bo(&l, {self.num()}); Re* q = static_cast<Bo*>({p}); l.put(q->area() + (static_cast<Bo*>(q) == {p})); delete q;'])
            return f'{{ {how} }}'
        if x < .78:
            t, p = r.choice(['int', 'Ob', 'Pt', 'Dn', 'Vec<int>', 'Own<Pt>']), self.name('v')
            arg = {'Ob': lambda: f'&l, {self.num()}', 'Pt': lambda: f'Pt{{{self.num()}}}', 'Dn': lambda: self.num(), 'int': lambda: self.num(), 'Vec<int>': lambda: '', 'Own<Pt>': lambda: f'new Pt{{{self.num()}}}'}[t]
            out = [f'Vec<{t}> {p};']
            k = r.randint(1, 5)
            for _ in range(k): out.append(f'{p}.add({arg()});')
            if t == 'Vec<int>': out.append(f'for (auto& e : {p}) for (int i = 0; i < {r.randint(1, 4)}; ++i) e.add(i * {self.num()}); for (auto& e : {p}) for (int q : e) l.put(q);')
            elif t == 'Own<Pt>': out.append(f'for (auto& e : {p}) l.put(e->sum());')
            else: out.append(f'for (auto& e : {p}) l.put(val(e));')
            if r.random() < .5 and t != 'Vec<int>': out.append(f'{p}.drop({r.randrange(k)}); l.put({p}.n * 10 + {p}.c);')
            if r.random() < .4 and t != 'Own<Pt>': out.append(f'{{ auto w = {p}; w.clear(); l.put({p}.n + w.c); }}')
            if r.random() < .3: out.append(f'{{ auto w = static_cast<Vec<{t}>&&>({p}); l.put({p}.n + w.n * 3); }}')
            return '{ ' + ' '.join(out) + ' }'
        if x < .88:
            t, p = r.choice(['int', 'Ob', 'Pt']), self.name('q')
            pushes = ' '.join(f'{p}.push({self.num() if t == "int" else "Ob(&l, " + self.num() + ")" if t == "Ob" else "{" + self.num() + "}"});' for _ in range(r.randint(1, 4)))
            return f'{{ List<{t}> {p}; {pushes} {p}.flip(); l.put(val({p}.pop())); for (auto* e = {p}.head; e; e = e->next) l.put(val(e->v)); }}'
        if x < .95 or depth > 1:
            p = self.name('t')
            return f'{{ Tree* {p} = new Tree({self.num()}); ' + ' '.join(f'{p}->put({self.num()});' for _ in range(r.randint(1, 6))) + f' l.put({p}->walk(l)); delete {p}; }}'
        inner = ' '.join(self.stmt(depth + 1) for _ in range(2))
        return f'for (int i = 0; i < {r.randint(1, 3)}; ++i) {{ {inner} }}'


def program(seed):
    g = Gen(seed)
    fns, calls = ['using U8 = unsigned char; using I64 = long long;'], []
    for k in range(6):
        body = '\n    '.join(g.stmt() for _ in range(g.r.randint(1, 4)))
        fns.append(f'constexpr unsigned go{k}() {{\n    Log l;\n    {body}\n    return l.h * 10 + unsigned(l.live);\n}}')
        calls.append(f'{{ constexpr unsigned c = go{k}(); printf("{k} %u %u\\n", go{k}(), c); }}')
    return f'%% s{seed}\n{PRE}' + '\n'.join(fns) + '\nint run() {\n    ' + '\n    '.join(calls) + '\n    return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
