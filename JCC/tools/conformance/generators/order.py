# order.py SEED COUNT: the order things happen in, C++23. Which operand of an expression is evaluated first, what is called before what (a
# call's object and arguments, "<<", "=", "+=", "[]", "->*", "new", braced lists, overloaded operators used as operators), how long a
# temporary lives in every kind of statement (the range of a range-for, a condition, an initializer, a reference to a part of one), and what is
# made in place instead of copied. Every step prints.
import random, sys

PRE = '''// C++23
extern "C" int printf(const char*, ...); extern "C" void* malloc(decltype(sizeof 0)); extern "C" void free(void*);
using size_t = decltype(sizeof 0);
inline void* operator new(size_t n, const char* tag) { printf("new%s ", tag); return malloc(n); }
inline void operator delete(void* p, const char* tag) { printf("delete%s ", tag); free(p); }
struct L {
    int v;
    L(int n) : v(n) { printf("+%d ", v); }
    L(const L& o) : v(o.v + 1000) { printf("c%d ", v); }
    L(L&& o) : v(o.v + 2000) { printf("m%d ", v); }
    ~L() { printf("-%d ", v); }
    L& operator=(const L& o) { printf("%d=%d ", v, o.v); v = o.v; return *this; }
    L& operator+=(const L& o) { printf("%d+=%d ", v, o.v); v += o.v; return *this; }
    L& operator<<(const L& o) { printf("%d<<%d ", v, o.v); return *this; }
    L& operator>>(int n) { printf("%d>>%d ", v, n); return *this; }
    L& operator[](const L& o) { printf("%d[%d] ", v, o.v); return *this; }
    L& operator->*(const L& o) { printf("%d->*%d ", v, o.v); return *this; }
    L operator+(const L& o) const { printf("%d+%d ", v, o.v); return L(v + o.v); }
    L operator()(L a, L b) const { printf("%d(%d,%d) ", v, a.v, b.v); return L(v + 1); }
    L& with(const L& a, int n = 0) { printf("%d.with%d,%d ", v, a.v, n); return *this; }
    const L& self() const { return *this; }
    explicit operator bool() const { printf("?%d ", v); return v & 1; }
    const int* begin() const { printf("begin%d ", v); return &v; }
    const int* end() const { printf("end%d ", v); return &v + 1; }
};
inline L make(int n) { printf("make%d ", n); return L(n); }
inline L made(L a) { printf("made%d ", a.v); return a; }
inline int f(int n) { printf("f%d ", n); return n; }
inline int two(int a, int b) { printf("two%d,%d ", a, b); return a + b; }
inline int by(L a, L b) { printf("by%d,%d ", a.v, b.v); return a.v; }
inline int see(const L& a, const L& b = L(900)) { printf("see%d,%d ", a.v, b.v); return a.v + b.v; }
struct Box { L item; int n; const L& get() const { return item; } };
inline Box box(int n) { printf("box%d ", n); return Box{L(n), n}; }
struct Ref { const L& r; int n; };
struct Pair { L a; L b; };
struct Dflt { L a = make(801); int n = see(a); L b = L(n); };
struct Arr { L items[2]; const L* begin() const { return items; } const L* end() const { return items + 2; } };
inline Arr arr(const L& a) { printf("arr%d ", a.v); return Arr{{L(a.v + 1), L(a.v + 2)}}; }
int data[8];
inline int* at(int n) { printf("at%d ", n); return data; }
'''


class Gen:
    def __init__(self, seed):
        self.r, self.n = random.Random(seed), 0

    def num(self):
        self.n += 1
        return self.n

    # An expression that is a prvalue or xvalue L.
    def obj(self, d=0):
        r, n = self.r, self.num
        flat = [lambda: f'L({n()})', lambda: f'make({n()})', lambda: f'make(f({n()}))']
        deep = [lambda: f'made({self.obj(d + 1)})', lambda: f'({self.obj(d + 1)} + {self.obj(d + 1)})', lambda: f'{self.obj(d + 1)}({self.obj(d + 1)}, {self.obj(d + 1)})',
                lambda: f'box({n()}).item', lambda: f'(f({n()}) & 1 ? {self.obj(d + 1)} : {self.obj(d + 1)})', lambda: f'Pair{{{self.obj(d + 1)}, {self.obj(d + 1)}}}.{r.choice("ab")}',
                lambda: f'(f({n()}), {self.obj(d + 1)})', lambda: f'L({self.number(d + 1)})']
        return r.choice(flat if d > 2 else flat + deep)()

    # An lvalue L that lasts to the end of the full expression or longer.
    def lv(self, d=0):
        r = self.r
        flat = [lambda: 'x', lambda: 'y', lambda: 'z']
        deep = [lambda: f'{self.lv(d + 1)}.with({self.obj(d + 1)})', lambda: f'{self.lv(d + 1)}.with({self.obj(d + 1)}, {self.number(d + 1)})', lambda: f'{self.lv(d + 1)}[{self.obj(d + 1)}]',
                lambda: f'({self.lv(d + 1)} << {self.obj(d + 1)})', lambda: f'({self.lv(d + 1)} >> {self.number(d + 1)})', lambda: f'({self.lv(d + 1)} ->* {self.obj(d + 1)})',
                lambda: f'({self.lv(d + 1)} = {self.obj(d + 1)})', lambda: f'({self.lv(d + 1)} += {self.lv(d + 1)})', lambda: f'(f({self.num()}) & 1 ? {self.lv(d + 1)} : {self.lv(d + 1)})']
        return r.choice(flat if d > 2 else flat + deep)()

    def number(self, d=0):
        r, n = self.r, self.num
        flat = [lambda: f'f({n()})', lambda: str(n())]
        deep = [lambda: f'two({self.number(d + 1)}, {self.number(d + 1)})', lambda: f'by({self.obj(d + 1)}, {self.obj(d + 1)})', lambda: f'see({self.obj(d + 1)})', lambda: f'see({self.obj(d + 1)}, {self.obj(d + 1)})',
                lambda: f'at({self.number(d + 1)})[f({n()}) & 7]', lambda: f'(at({n()})[f({n()}) & 7] = {self.number(d + 1)})', lambda: f'(at({n()})[f({n()}) & 7] += {self.number(d + 1)})',
                lambda: f'(at({n()})[f({n()}) & 7] << (f({n()}) & 3))', lambda: f'({self.obj(d + 1)}.v + {self.obj(d + 1)}.v)', lambda: f'(see({self.obj(d + 1)}) && see({self.obj(d + 1)}))',
                lambda: f'(f({n()}) > {n()} || see({self.obj(d + 1)}))', lambda: f'int{{{self.number(d + 1)}}}', lambda: f'(&two == 0 ? f : f)({self.number(d + 1)})']
        return r.choice(flat if d > 2 else flat + deep)()

    def statement(self, d=0):
        r, n = self.r, self.num
        k = f'k{n()}'
        inner = lambda: self.statement(d + 1) if d < 2 else f'{self.lv()};'
        kinds = [
            lambda: f'{self.lv()};',
            lambda: f'{self.lv()} = {self.obj()};',
            lambda: f'printf("=%d ", {self.number()});',
            lambda: f'{{ L {k} = {self.obj()}; printf("have%d ", {k}.v); }}',
            lambda: f'{{ const L& {k} = {self.obj()}; printf("ref%d ", {k}.v); {inner()} }}',
            lambda: f'{{ L&& {k} = {self.obj()}; printf("rref%d ", {k}.v); {inner()} }}',
            lambda: f'{{ const L& {k} = box({n()}).item; printf("part%d ", {k}.v); {inner()} }}',
            lambda: f'{{ const L& {k} = {self.obj()}.self(); printf("ran "); {inner()} }}',
            lambda: f'{{ Ref {k}{{{self.obj()}, {self.number()}}}; printf("agg%d ", {k}.r.v); {inner()} }}',
            lambda: f'{{ Pair {k}{{{self.obj()}, {self.obj()}}}; printf("pair%d%d ", {k}.a.v, {k}.b.v); }}',
            lambda: f'{{ auto [{k}a, {k}b] = Pair{{{self.obj()}, {self.obj()}}}; printf("bind%d%d ", {k}a.v, {k}b.v); {inner()} }}',
            lambda: f'{{ const auto& [{k}a, {k}b] = box({n()}); printf("cbind%d%d ", {k}a.v, {k}b); {inner()} }}',
            lambda: f'if (L {k} = {self.obj()}; see({self.obj()}) & 1) {{ {inner()} }} else {{ printf("else%d ", {k}.v); }}',
            lambda: f'if (see({self.obj()}) & 1) {{ {inner()} }} else {{ printf("else "); }}',
            lambda: f'if (auto {k} = {self.obj()}) {{ printf("yes "); }} else {{ printf("no%d ", {k}.v); }}',
            lambda: f'switch (L {k} = {self.obj()}; see({k}, {self.obj()}) % 3) {{ case 0: printf("zero "); break; case 1: {{ {inner()} }} break; default: printf("other "); }}',
            lambda: f'for (int {k} = 0; {k} < 2 && see({self.obj()}); ++{k}, {self.lv()}) {{ if ({k} == {r.randint(0, 3)}) continue; {inner()} }}',
            lambda: f'{{ int {k} = 0; while (L w = L({k} < 2 ? 1 : 0)) {{ if (++{k} > 2) break; {inner()} if (f({k}) == {r.randint(1, 3)}) continue; }} }}',
            lambda: f'{{ int {k} = 0; do {{ {inner()} }} while (see({self.obj()}) && ++{k} < 2); }}',
            lambda: f'for (int {k} : {self.obj()}.self()) {{ printf("r%d ", {k}); {inner()} }}',
            lambda: f'for (int {k} : box({n()}).get()) {{ printf("r%d ", {k}); {inner()} }}',
            lambda: f'for (const L& {k} : arr({self.obj()})) {{ printf("r%d ", {k}.v); if (f({n()}) & 1) break; }}',
            lambda: f'for (L {k} : arr(made({self.obj()}).self())) {{ printf("r%d ", {k}.v); }}',
            lambda: f'for (L t = {self.obj()}; int {k} : box({n()}).get()) {{ printf("r%d%d ", {k}, t.v); }}',
            lambda: f'{{ L* {k} = new L({self.number()}); {inner()} delete {k}; }}',
            lambda: f'{{ Pair* {k} = new ("{n()}") Pair{{{self.obj()}, {self.obj()}}}; printf("heap%d ", {k}->a.v); {k}->~Pair(); ::operator delete({k}, ""); }}',
            lambda: f'{{ L* {k} = new L[{r.randint(2, 3)}]{{{self.obj()}, {self.obj()}{", 7" if False else ""}{", " + self.obj() if False else ""}}}; delete[] {k}; }}' if False else f'{{ L* {k} = new L[2]{{{self.obj()}, {self.obj()}}}; {inner()} delete[] {k}; }}',
            lambda: f'{{ L {k}[3] = {{{self.obj()}, {self.obj()}, {self.obj()}}}; {inner()} }}',
            lambda: f'{{ Dflt {k}; printf("dflt%d ", {k}.b.v); }}',
            lambda: f'{{ auto g = [a = {self.obj()}, b = {self.number()}](L c) {{ printf("in%d%d%d ", a.v, b, c.v); return a; }}; g({self.obj()}); {inner()} }}',
            lambda: f'{{ auto g = [&]() -> L {{ {inner()} if (f({n()}) & 1) return {self.obj()}; L local = {self.obj()}; return local; }}; L {k} = g(); printf("got%d ", {k}.v); }}',
            lambda: f'try {{ L {k} = {self.obj()}; if (see({self.obj()}) & 1) throw {self.obj()}; {inner()} }} catch (const L& e) {{ printf("caught%d ", e.v); }}',
            lambda: f'{{ static L s{k} = {self.obj()}; s{k}.with({self.obj()}); }}',
        ]
        return r.choice(kinds)()


def program(seed):
    g = Gen(seed)
    functions, calls = [], []
    for i in range(g.r.randint(5, 8)):
        body = '\n'.join('    ' + g.statement() + ' printf("; ");' for _ in range(g.r.randint(3, 6)))
        functions.append(f'void part{i}(L& x, L& y, L& z) {{\n{body}\n}}\n')
        calls.append(f'    printf("\\npart{i}: "); part{i}(x, y, z);')
    return (PRE + ''.join(functions) + 'int run() {\n    L x(1), y(2), z(3);\n' + '\n'.join(calls) +
            '\n    int sum = x.v + y.v + z.v; for (int d : data) sum = sum * 31 + d;\n    return sum & 127;\n}\n')


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% o{seed}_{i}\n{program(seed * 100000 + i)}')
