# noexcept_exprs.py SEED COUNT: "noexcept" of random expressions: operators, conversions, calls with arguments by value and default arguments,
# temporaries and their ending, members through operator->, member pointers, lambdas, casts, new and delete, of classes each function of which
# may throw or not; written where the types are known, and in templates.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> T&& val() noexcept;
template <class T> T& ref() noexcept;
template <class T> const T& cref() noexcept;
int loud(int = 0);
int quiet(int = 0) noexcept;
int given(int = loud()) noexcept;
template <class T> int sized(T) noexcept(sizeof(T) == 4);
using Loud = int (*)(int);
using Quiet = int (*)(int) noexcept;
'''


class Gen:
    def __init__(self, r):
        self.r, self.classes = r, []

    def ne(self, p=.6):
        r = self.r
        return r.choice([' noexcept', ' noexcept', ' noexcept(true)', ' noexcept(sizeof(int) == 4)']) if r.random() < p else r.choice(['', '', '', ' noexcept(false)'])

    def cls(self, i):
        r, ne, c = self.r, self.ne, f'C{i}'
        have = self.classes
        base = r.choice(have) if have and r.random() < .3 else None
        member = r.choice(have) if have and r.random() < .45 else None
        o = ['int v = %s;' % r.choice(['1', '2', 'quiet()', 'loud()']), f'{c}(){ne()};' if r.random() < .6 else f'{c}() = default;', f'{c}(int){ne()};']
        if member: o.insert(0, f'{member} m;')
        for head in (f'{c}(const {c}&)', f'{c}({c}&&)', f'{c}& operator=(const {c}&)', f'{c}& operator=({c}&&)'):
            o.append(f'{head}{ne()};' if r.random() < .5 else f'{head} = default;')
        if r.random() < .35: o.append(f'~{c}(){ne(.5)};')
        o += [f'{c} operator+(const {c}&) const{ne()};', f'{c}& operator+=(int){ne()};', f'{c}& operator++(){ne()};', f'{c} operator++(int){ne()};', f'bool operator!() const{ne()};',
              f'int& operator[](int){ne()};', f'int operator()(int = {r.choice(["1", "loud()", "quiet()"])}){ne()};', f'explicit operator bool() const{ne()};', f'operator long long*() const{ne()};',
              f'int f(){ne()};', f'int f(int) const{ne()};', f'static int s(){ne()};', f'int take({c}){ne()};', f'int look(const {c}&) const{ne()};', f'{c} make() const{ne()};',
              f'template <class T> int t(T) noexcept({r.choice(["sizeof(T) == 4", "noexcept(T())", "true"])});', f'friend bool operator==(const {c}&, const {c}&){ne()};', f'friend {c} operator-(const {c}&){ne()};']
        to = r.choice(have + [c]) if have else c
        o.append(f'{to}* operator->() const{ne()};' if r.random() < .7 or not have else f'{r.choice(have)} operator->() const{ne()};')
        o.append(f'{c}& operator*() const{ne()};')
        have.append(c)
        return f'struct {c}{" : " + base if base else ""} {{ {" ".join(o)} }};'

    def obj(self, c, d):
        """An expression of class c."""
        r = self.r
        k = r.randrange(18) if d < 3 else r.randrange(5)
        a = lambda: self.obj(c, d + 1)
        n = lambda: self.num(d + 1)
        if k < 2: return f'ref<{c}>()'
        if k == 2: return f'val<{c}>()'
        if k == 3: return f'cref<{c}>()'
        if k == 4: return r.choice([f'{c}()', f'{c}(1)', f'{c}{{}}', f'{c}{{1}}'])
        if k == 5: return f'{c}({n()})'
        if k == 6: return f'({a()} + {a()})'
        if k == 7: return f'({self.plain(c)} = {a()})'
        if k == 8: return f'({self.plain(c)} += {n()})'
        if k == 9: return r.choice([f'(++{self.plain(c)})', f'({self.plain(c)}++)', f'(-{a()})'])
        if k == 10: return f'{a()}.make()'
        if k == 11: return f'(*{a()})'
        if k == 12: return f'{c}({a()})'
        if k == 13: return f'static_cast<{r.choice([c, "const " + c + "&"])}>({a()})'
        if k == 14: return f'(ref<bool>() ? {a()} : {a()})'
        if k == 15: return f'({self.num(d + 1)}, {a()})'
        if k == 16: return f'({self.plain(c)} = {r.choice(["1", "{}", "{1}"])})'
        return f'static_cast<{c}&&>({self.plain(c)})'

    def plain(self, c):
        return f'ref<{c}>()'

    def num(self, d=0):
        """An expression of type int or bool."""
        r = self.r
        k = r.randrange(32) if d < 4 else r.randrange(4)
        c = r.choice(self.classes)
        a = lambda: self.obj(c, d + 1)
        n = lambda: self.num(d + 1)
        if k < 2: return r.choice(['1', 'ref<int>()', 'quiet()', 'loud()', 'given()', 'given(1)'])
        if k == 2: return f'{c}::s()'
        if k == 3: return r.choice([f'int(sizeof({c}{{}}))', f'int(noexcept({a()}))', 'int(sizeof(loud()))'])
        if k == 4: return f'{self.plain(c)}.f()'
        if k == 5: return f'{a()}.f({n()})'
        if k == 6: return f'{a()}.v'
        if k == 7: return f'{self.plain(c)}.take({a()})'
        if k == 8: return f'{a()}.look({a()})'
        if k == 9: return f'{self.plain(c)}.look({r.choice(["1", "{}", "{1}"])})'
        if k == 10: return f'{self.plain(c)}.take({r.choice(["1", "{}", "{1}"])})'
        if k == 11: return f'{a()}->{r.choice(["v", "f()", "s()"])}'
        if k == 12: return f'{self.plain(c)}[({n()})]'
        if k == 13: return f'{self.plain(c)}({r.choice(["", "1", n()])})'
        if k == 14: return f'int({a()} == {a()})'
        if k == 15: return f'int(!{a()})'
        if k == 16: return f'({a()} ? {n()} : {n()})'
        if k == 17: return f'int({a()} {r.choice(["&&", "||"])} {a()})'
        if k == 18: return f'int(static_cast<bool>({a()}))'
        if k == 19: return f'{self.plain(c)}.t({r.choice(["1", "(short)1", "1.0f", a()])})'
        if k == 20: return f'({self.plain(c)}.*(&{c}::look))({a()})'
        if k == 21: return f'(&{self.plain(c)})->*(&{c}::v)'.join('()')
        if k == 22: return r.choice([f'ref<Loud>()({n()})', f'ref<Quiet>()({n()})', f'(*ref<Quiet>())({n()})'])
        if k == 23: return f'sized({r.choice(["1", "(short)1", a()])})'
        if k == 24: return f'[]{r.choice([f"({c})", f"(const {c}&)", "(auto&&)", "(auto)"])}{r.choice(["", " noexcept", " mutable noexcept"])} {{ return 1; }}({a()})'
        if k == 30: return f'[x = {a()}, n = {n()}]{r.choice(["()", "() noexcept", "() mutable noexcept"])} {{ return n; }}()'
        if k == 31:
            first = r.choice([f'&x = {self.plain(c)}', f'x{{{a()}}}', f'x({a()})', f'x = [y = {a()}] {{}}'])
            return f'[{first}{r.choice(["", ", &n = ref<int>()", ", n = " + n()])}]() noexcept {{ return 1; }}()'
        if k == 25: return f'(delete &{self.plain(c)}, {n()})'
        if k == 26: return f'int(new {c}{r.choice(["", "()", "(1)", "[2]"])} != nullptr)'
        if k == 27: return f'int(*static_cast<long long*>({a()}))'
        if k == 28: return f'({n()} {r.choice(["+", "*", "<", "&&", ","])} {n()})'
        return f'{a()}.make().v'


def program(seed):
    r = random.Random(seed)
    g = Gen(r)
    classes = [g.cls(i) for i in range(4)]
    out, uses = [], []
    for i in range(70):
        e = g.num() if r.random() < .6 else g.obj(r.choice(g.classes), 0)
        if r.random() < .25:
            c = r.choice(g.classes)
            out.append(f'template <class {c}> constexpr bool q{i} = noexcept({e});')
            e, text = f'q{i}<{c}>', e
        else: e, text = f'noexcept({e})', e
        uses.append(f'  printf("%d %s\\n", int({e}), "{text}");')
    return f'%% s{seed}\n{PRE}' + '\n'.join(classes + out) + '\nint run() {\n' + '\n'.join(uses) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
