# unwinding.py SEED COUNT: objects that are half made when an exception leaves their constructor: classes with bases, virtual bases, members, arrays,
# default member initializers, constructors that call others or hold a function try block, inherited ones, aggregates and classes with an operator
# new of their own, made in every way there is. Each is made again with the exception thrown at its first, second, ... step: what was made is
# ended, in the other order, the memory is given back, and a static variable is tried again.
import random, sys

PRE = '''extern "C" int printf(const char*, ...); extern "C" void* malloc(decltype(sizeof 0)); extern "C" void free(void*);
using size_t = decltype(sizeof 0);
inline void* operator new(size_t, void* p) noexcept { return p; } inline void operator delete(void*, void*) noexcept {}
struct Pool {}; inline void* operator new(size_t n, Pool, int k) { printf("new%d ", k); return malloc(n); } inline void operator delete(void* p, Pool, int k) { printf("del%d ", k); free(p); }
int steps, stop;
inline void step(char what, int v) { printf("%c%d ", what, v); if (++steps == stop) { printf("! "); throw steps; } }
struct L { int v; L() : v(77) { step('0', 0); } L(int n) : v(n) { step('+', n); } L(const L& o) : v(o.v + 1000) { step('c', v); } L(L&& o) : v(o.v + 2000) { step('m', v); } ~L() { printf("-%d ", v); } L& operator=(const L& o) { step('=', o.v); v = o.v; return *this; } operator int() const { return v; } };
inline int f(int n) { step('f', n); return n + 1; } inline int by(L a, L b) { step('b', a.v + b.v); return a.v; } inline int see(const L& a) { step('s', a.v); return a.v; }
struct P { int n; P(int k) : n(k) { step('p', k); } };
template <class F> void each(int which, F g) { for (stop = 1; stop < 26; ++stop) { steps = 0; printf("%d/%d: ", which, stop); try { g(); printf("done"); } catch (int k) { printf("caught %d", k); } catch (const L& l) { printf("L %d", l.v); } printf("\\n"); if (steps < stop) break; } }
'''


class Gen:
    def __init__(self, seed):
        self.r, self.n, self.classes, self.kinds, self.slots, self.virtual, self.shares = random.Random(seed), 0, [], {}, {}, {}, set()

    def num(self):
        self.n += 1
        return self.n

    def number(self, names=()):
        r = self.r
        return r.choice([lambda: str(self.num()), lambda: str(self.num()), lambda: f'f({self.num()})', lambda: f'see(L({self.num()}))', lambda: f'by(L({self.num()}), {self.num()})',
                         lambda: f'L({self.num()}).v', lambda: f'(f({self.num()}) ? see({self.num()}) : 0)', lambda: r.choice(list(names) or ['3']) + ' + ' + str(self.num())])()

    def value(self, t, names=()):
        """An initializer in parentheses or braces for an object of class t."""
        k = self.kinds.get(t, 'L')
        if k == 'aggregate': return '{' + ', '.join(self.number(names) for _ in range(self.r.randint(0, self.slots[t]))) + '}'
        if k == 'none': return '{}'
        return f'({self.number(names)})'

    def cls(self, i):
        r, c = self.r, f'C{i}'
        pick = lambda: r.choice(self.classes) if self.classes and r.random() < .45 else 'L'
        if r.random() < .22:
            members = [pick() for _ in range(r.randint(1, 4))]
            text = []
            for k, m in enumerate(members):
                given = self.value(m)
                if self.kinds.get(m, 'L') in ('aggregate', 'none'): text.append(f'{m} m{k}{r.choice(["", "{}"])};')
                else:
                    text.append(f'{m} m{k}{r.choice(["{" + given[1:-1] + "}", " = " + m + given])};')
            # (Only leading members that a number makes are given one.)
            lead = 0
            for m in members:
                if self.kinds.get(m, 'L') not in ('L', 'int'): break
                lead += 1
            self.slots[c], self.kinds[c] = lead, 'aggregate'
            self.classes.append(c)
            return f'struct {c} {{ {" ".join(text)} }};'
        bases = []
        for _ in range(r.choice([0, 0, 1, 1, 2])):
            b = pick()
            # (A class is a virtual base everywhere or nowhere: both in one class could not be named.)
            how = self.virtual.setdefault(b, r.choice(['', '', '', 'virtual ']))
            if b not in [x[1] for x in bases]: bases.append((how, b))
        members = [(pick(), f'm{k}', r.choice([0, 0, 0, 2, 3])) for k in range(r.randint(0, 3))]
        init = []
        for how, b in bases: init.append(f'{b}{self.value(b, ("n",))}')
        decls = []
        for m, name, count in members:
            arg = lambda: (lambda g: g if g[0] == '{' else m + g)(self.value(m, ('n',)))
            if count:
                items = '{' + ', '.join(arg() for _ in range(count)) + '}'
                if r.random() < .5: decls.append(f'{m} {name}[{count}]{items.replace("n +", "4 +")};')
                else: decls.append(f'{m} {name}[{count}];'), init.append(f'{name}{items}')
            elif r.random() < .3:
                given = self.value(m, ('5',))
                decls.append(f'{m} {name}{given if given[0] == "{" else " = " + m + given};')
                if r.random() < .3: init.append(f'{name}{self.value(m, ("n",))}')
            else: decls.append(f'{m} {name};'), init.append(f'{name}{self.value(m, ("n",))}')
        local = [f'step(\'B\', {self.num()});', f'L a({self.number(("n",))}); step(\'B\', a);', '', f'see({self.num()});', f'for (L a({self.num()}); a.v % 3; ++a.v) step(\'o\', a);', f'{{ L a({self.num()}); }} L b({self.num()});']
        head = ' : ' + ', '.join(init) if init else ''
        out = decls
        kind = r.random()
        if any(how or b in self.shares for how, b in bases): self.shares.add(c)
        if kind < .2:
            out.append(f'{c}(int n) try{head} {{ {r.choice(local)} }} catch (int k) {{ printf("T%d ", k); {r.choice(["", "throw;", "L h(99); throw k + 100;", "throw L(98);"])} }}')
        elif kind < .45 and c not in self.shares:
            # (Not with a virtual base: where the body throws, clang ends that too, at the wrong place, though a class derived from it made it.)
            out.append(f'{c}(int n, char){head} {{ {r.choice(local)} }} {c}(int n) : {c}({self.number(("n",))}, {r.choice(["0", "char(f(1))"])}) {{ {r.choice(local)} }}')
        else: out.append(f'{c}(int n){head} {{ {r.choice(local)} }}')
        if r.random() < .4: out.append(f'{r.choice(["", "virtual "])}~{c}() {{ printf("~{i} "); }}')
        if r.random() < .25: out.append(f'static void* operator new(size_t n) {{ printf("N{i} "); return malloc(n); }} static void operator delete(void* p{r.choice(["", ", size_t"])}) {{ printf("D{i} "); free(p); }}')
        self.kinds[c] = 'int'
        self.classes.append(c)
        text = f'struct {c}{" : " if bases else ""}{", ".join(h + b for h, b in bases)} {{ {" ".join(out)} }};'
        if r.random() < .25:
            text += f' struct I{i} : {c} {{ using {c}::{c}; L extra{{{self.number()}}}; {r.choice(["", "~I%d() { printf(%s); }" % (i, chr(34) + "~I " + chr(34))])} }};'
            self.classes.append(f'I{i}')
            self.kinds[f'I{i}'] = 'int'
        return text

    def use(self, c):
        r = self.r
        v = lambda: self.value(c)
        made = lambda: c + v()
        each = [lambda: f'{c} a{v()}; step(\'u\', 1);', lambda: f'L x({self.num()}); {c} a[2] = {{{made()}, {made()}}}; step(\'u\', 2);',
                lambda: f'{c}* p = new {made()}; L x({self.num()}); delete p;', lambda: f'{c}* p = new {c}[2]{{{made()}, {made()}}}; delete[] p;', lambda: f'{c}* p = ::new (Pool(), f({self.num()})) {made()}; p->~{c}(); free(p);',
                lambda: f'alignas(16) static char room[2048]; static_assert(sizeof({c}) <= 2048); auto* p = ::new (room) {made()}; p->~{c}();', lambda: f'const {c}& a = {made()}; step(\'u\', 3); {c}&& b = {made()};',
                lambda: f'auto g = [](const {c}&, L x, int k) {{ step(\'g\', x.v + k); }}; g({made()}, {self.num()}, {self.number()});', lambda: f'auto g = []({c}, L) {{ step(\'g\', 1); }}; g({made()}, {self.num()});',
                lambda: f'auto g = [](int n) {{ L x(n); return {made()}; }}; auto a = g({self.num()}); step(\'u\', 4);', lambda: f'auto g = [a = {made()}, x = L({self.num()})] {{ return x.v; }}; step(\'u\', g());',
                lambda: f'struct Two {{ {c} a; L b{{{self.num()}}}; {c} c = {made()}; }}; Two t{{{made()}}}; step(\'u\', t.b);', lambda: f'bool k = f({self.num()}); {c} a = k ? {made()} : {made()}; step(\'u\', 5);',
                lambda: f'for (int i = 0; i < 2; ++i) {{ {c} a{v()}; if (i) continue; L x({self.num()}); }}', lambda: f'try {{ {c} a{v()}; throw {made() if r.random() < .5 else "L(5)"}; }} catch (const {c}&) {{ step(\'h\', 1); }}',
                lambda: f'struct T {{ static void go() {{ static {c} a{v()}; static L x({self.num()}); step(\'u\', 6); }} }}; for (int i = 0; i < 2; ++i) {{ try {{ T::go(); }} catch (int k) {{ printf("s%d ", k); }} }}',
                lambda: f'{c} a{v()}; try {{ {c} b{v()}; step(\'u\', 7); }} catch (int k) {{ L h({self.num()}); printf("i%d ", k); }} step(\'u\', 8);',
                lambda: f'int got = ({made()}, see({self.num()})); step(\'u\', got);', lambda: f'switch ({c} a{v()}; f({self.num()}) % 2) {{ case 0: {{ L x({self.num()}); break; }} default: step(\'u\', 9); }}']
        return r.choice(each)()


def program(seed):
    g = Gen(seed)
    out = [g.cls(i) for i in range(g.r.randint(3, 6))]
    runs = [f'each({k}, [] {{ {g.use(g.r.choice(g.classes[-4:]))} }});' for k in range(7)]
    return f'%% s{seed}\n{PRE}' + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(runs) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
