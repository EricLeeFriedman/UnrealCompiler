#!/usr/bin/env python3
"""braces.py SEED N: random programs that make structs, arrays, unions and what is nested in them from lists in braces.

Members are numbers, pointers, strings, arrays of one and two dimensions, bit-fields, classes with constructors that say when they run, other
such structs, anonymous unions and structs, and bases. The lists leave out braces, end early, name members (".a = 1") and give whole objects.
Each program prints every member, and the order in which values are asked for and objects made and destroyed. In half of them one value
after another is thrown, which ends what was made so far. The uses clang refuses are
taken out before the program is printed (clang++ on PATH is asked).
"""
import random
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

PRE = '''extern "C" int printf(const char*, ...);
inline void* operator new(decltype(sizeof(0)), void* p) noexcept { return p; }
int next_value, stop; int nx() { printf("n%d ", next_value + 1); if (++next_value == stop) throw next_value; return next_value; }
struct Tr { int v; Tr(int x = 77) : v(x) { printf("+%d ", v); } Tr(const Tr& o) : v(o.v + 1000) { printf("c%d ", v); } ~Tr() { printf("-%d ", v); } };
struct Two { int a, b; Two(int x, int y) : a(x), b(y) {} Two(const Two&) = default; };
struct Ex { int v; explicit Ex(int x) : v(x) {} Ex() : v(55) {} };
struct Cv { int v; operator int() const { return v; } operator Tr() const { return Tr(v + 5); } };
struct Emp {}; enum En { e0, e1, e2 }; enum class Sc : short { s0, s1 = 7 };
static int gi = 41; static const char* str = "xyz";
void p(int x) { printf("%d ", x); } void p(double x) { printf("%d. ", (int)(x * 4)); } void p(bool x) { printf(x ? "t " : "f "); } void p(char x) { printf("c%d ", x); }
void p(const int* x) { printf(x ? "&%d " : "null ", x ? *x : 0); } void p(const Tr& x) { printf("T%d ", x.v); } void p(const Two& x) { printf("%d/%d ", x.a, x.b); }
void p(const Ex& x) { printf("X%d ", x.v); } void p(const Emp&) { printf("_ "); } void p(En x) { printf("e%d ", (int)x); } void p(Sc x) { printf("s%d ", (int)x); }
void p(const Cv& x) { printf("V%d ", x.v); } void p(unsigned x) { printf("%u ", x); } void p(short x) { printf("h%d ", x); }
template <class T> struct Text { static const bool is = false; }; template <> struct Text<const char*> { static const bool is = true; };
template <class T> requires Text<T>::is void p(const T& x) { printf("%s ", x ? x : "none"); }
template <class T, decltype(sizeof(0)) N> void p(const T (&x)[N]) { printf("[ "); for (auto& y : x) p(y); printf("] "); }
template <class T> struct Gone { T* t; ~Gone() { t->~T(); } }; template <class T> T& ref(T&& t) { return t; }
'''


class Program:
    def __init__(self, r):
        self.r = r
        self.out = []
        self.structs = {}  # name: (members, bases, whether it is a union); a member is (name, type, default)
        self.uses = []

    def scalar(self):
        return self.r.choice(['int'] * 6 + ['char', 'short', 'unsigned', 'double', 'bool', 'En', 'Sc', 'const int*', 'const char*'])

    def type(self, depth=0):
        r, x = self.r, self.r.random()
        if x < .42:
            return self.scalar()
        if x < .55:
            return r.choice(['Tr', 'Tr', 'Tr', 'Two', 'Ex', 'Emp', 'Cv'])
        if x < .8 and self.structs:
            return r.choice(list(self.structs))
        if x < .85:
            return ('char', r.randint(2, 5))
        if depth < 2:
            return (self.type(depth + 1), r.choice([1, 2, 2, 3]))
        return 'int'

    def declared(self, t, name):
        dims = ''
        while isinstance(t, tuple):
            dims += f'[{t[1]}]'
            t = t[0]
        return f'{t} {name}{dims}'

    def struct(self, k):
        r = self.r
        name = f'A{k}'
        union = r.random() < .07
        template = not union and r.random() < .12
        bases = [] if union or r.random() < .7 or not self.structs else r.sample(list(self.structs) + ['Emp', 'Tr'], r.choice([1, 1, 2]))
        bases = [b for b in bases if b in ('Emp', 'Tr') or not self.structs[b][2]]
        members = []
        text = ''
        prints = ''.join(f'p(static_cast<const {b}&>(x)); ' for b in bases)
        for i in range(r.choice([1, 2, 2, 3, 3, 4])):
            m, t = f'm{k}_{i}', self.type()
            x = r.random()
            if not union and x < .06:
                w = r.randint(3, 7)
                members.append((m, 'int', None, True))
                text += f'int {m} : {w}; ' + ('int : 0; ' if r.random() < .3 else '')
                prints += f'p((int)x.{m}); '
                continue
            if not union and x < .1:
                a, b = self.scalar(), self.scalar()
                members.append((m, a, None, False))
                text += f'union {{ {a} {m}; {b} {m}u; }}; '
                prints += f'p(x.{m}); '
                continue
            default = None
            if x > .82 and not isinstance(t, tuple) and (not union or i == 0):
                default = r.choice([f' = {self.whole(t)}', '{' + self.whole(t) + '}']) if t not in self.structs else ' = ' + self.braces(t)
                if i and members[0][1] == 'int' and t == 'int' and r.random() < .5:
                    default = f' = {members[0][0]} + 2'
            members.append((m, t, default, False))
            text += self.declared('T' if template and t == 'int' else t, m) + (default or '') + '; '
            if not union or i == 0:
                prints += f'p(x.{m}); '
        inherits = f' : {", ".join(bases)}' if bases else ''
        if template:
            self.out.append(f'template <class T> struct Q{k}{inherits} {{ {text}}}; using {name} = Q{k}<int>;')
        else:
            self.out.append(f'{"union" if union else "struct"} {name}{inherits} {{ {text}}};')
        self.structs[name] = (members, bases, union)
        self.out.append(f'void p(const {name}& x) {{ printf("{{ "); {prints}printf("}} "); }} {name} make_{name}() {{ printf("m "); return {self.made(name)}; }}')

    def made(self, name):
        """What `make_NAME` returns, which does not call itself"""
        for _ in range(9):
            v = self.braces(name)
            if f'make_{name}(' not in v:
                return v
        return '{}'

    def number(self):
        return self.r.choice(['nx()', 'nx()', 'nx()', str(self.r.randint(1, 60)), 'gi', 'gi + 1'])

    def whole(self, t):
        """An expression that makes a `t`"""
        r = self.r
        if t in ('char', 'short'):
            return r.choice([f'({t}){self.number()}', str(r.randint(1, 60)), "'q'"])
        if t == 'unsigned':
            return r.choice([f'(unsigned){self.number()}', '7u', '9'])
        if t == 'double':
            return r.choice(['1.5', '2', f'(double){self.number()}', 'nx() / 4.0'])
        return {'int': r.choice([self.number(), self.number(), self.number(), 'Cv{6}', "'a'", 'true', 'e2']), 'bool': r.choice(['true', 'false', 'gi > 3', '!nx()']), 'En': r.choice(['e1', 'e2', '(En)1']), 'Sc': 'Sc::s1',
                'const int*': r.choice(['&gi', 'nullptr', '0']), 'const char*': r.choice(['"lit"', 'str', 'nullptr']),
                'Tr': r.choice([self.number(), f'Tr({self.number()})', f'Tr{{{self.number()}}}', 'Cv{8}']), 'Two': f'Two({self.number()}, {self.number()})',
                'Ex': f'Ex({self.number()})', 'Emp': 'Emp()', 'Cv': f'Cv{{{self.number()}}}'}.get(t) or r.choice([f'make_{t}()', t + self.braces(t)])

    def parts(self, t):
        if isinstance(t, tuple):
            return [(None, t[0])] * t[1]
        members, bases, union = self.structs[t]
        named = [(m, x) for m, x, _, _ in members]
        return [(None, b) for b in bases] + (named[:1] if union else named)

    def braces(self, t):
        """A list in braces that makes a `t`"""
        r = self.r
        if not isinstance(t, tuple) and t not in self.structs:
            if t == 'Two':
                return f'{{{self.number()}, {self.number()}}}'
            if t in ('Emp', 'Tr') and r.random() < .5 or r.random() < .1:
                return '{}'
            return '{}' if t == 'Emp' else f'{{{self.whole(t)}}}'
        if isinstance(t, tuple) and t[0] == 'char' and r.random() < .6:
            s = '"' + 'abcdefg'[:r.randint(0, t[1] - 1)] + '"'
            return r.choice([s, '{' + s + '}'])
        parts = self.parts(t)
        if not isinstance(t, tuple) and not self.structs[t][1] and r.random() < .2:
            some = sorted(r.sample(range(len(parts)), r.randint(1, len(parts))))
            return '{' + ', '.join(f'.{parts[i][0]}' + (' = ' + self.one(parts[i][1], False)[0] if r.random() < .8 else self.braces(parts[i][1])) for i in some) + '}'
        count = len(parts) if r.random() < .7 else r.randint(0, len(parts))
        out = []
        for i in range(count):
            out += self.one(parts[i][1], r.random() < .45, i + 1 == count)
        return '{' + ', '.join(out) + (',' if out and r.random() < .05 else '') + '}'

    def one(self, t, bare, last=False):
        """The initializers of one part, a `t`: several where it is `bare` of its braces"""
        r = self.r
        nested = isinstance(t, tuple) or t in self.structs
        if not nested:
            return [self.whole(t)] if r.random() < .8 and t != 'Two' else [self.braces(t)]
        if isinstance(t, tuple) and t[0] == 'char' and r.random() < .7:
            return ['"' + 'abcdefg'[:r.randint(0, t[1] - 1)] + '"']
        if not bare:
            return [self.whole(t)] if not isinstance(t, tuple) and r.random() < .25 else [self.braces(t)]
        parts = self.parts(t)
        count = r.randint(1, len(parts)) if last and r.random() < .4 and parts else len(parts)
        out = []
        for i in range(count):
            out += self.one(parts[i][1], r.random() < .7, last and i + 1 == count)
        return out or ['{}']

    def use(self, i):
        r = self.r
        t = r.choice(list(self.structs)) if r.random() < .8 else (self.type(1), r.randint(1, 3))
        if isinstance(t, tuple) and t[0] == 'char':
            t = ('int', 2)
        v = self.braces(t)
        array = isinstance(t, tuple)
        name = self.declared(t, 'x')
        end = 'printf("\\n");'
        x = r.random()
        if x < .22:
            return f'static void u{i}() {{ {name}{r.choice([" = ", ""])}{v}; p(x); {end} }}', f'u{i}();'
        if x < .3:
            return f'static void u{i}() {{ static {name} = {v}; p(x); {end} }}', f'u{i}(); u{i}();'
        if x < .4:
            return f'{self.declared(t, f"x{i}")} = {v};', f'p(x{i}); {end}'
        if x < .47 and array:
            n = re.sub(r'\[\d+\]', '[]', name, count=1)
            return f'static void u{i}() {{ {n} = {v}; printf("%d ", (int)sizeof(x)); p(x); {end} }}', f'u{i}();'
        if x < .55:
            n = self.declared(t, 'x')
            return f'struct H{i} {{ int before; {n}; int after; H{i}() : before(nx()), x{v}, after(nx()) {{}} }};', f'{{ H{i} h; p(h.before); p(h.x); p(h.after); {end} }}'
        if x < .6:
            return f'struct H{i} {{ int before = nx(); {name} = {v}; int after = nx(); }};', f'{{ H{i} h; p(h.before); p(h.x); p(h.after); H{i} k{{3}}; p(k.x); {end} }}'
        if x < .65:
            return f'template <class T> static void u{i}(T y) {{ {name} = {v.replace("gi", "y")}; p(x); {end} }}', f'u{i}(5);'
        if array:
            t0 = 'using X = ' + self.declared(t, '') + ';'
            if x < .85:
                return f'static void u{i}() {{ {t0} p(X{v}); {end} }}'.replace('using X = ', 'typedef ').replace(self.declared(t, '') + ';', self.declared(t, 'X') + ';'), f'u{i}();'
            return f'static void u{i}() {{ const {name} = {v}; p(x); {end} }}', f'u{i}();'
        if x < .69:
            return f'template <class T> static void u{i}() {{ T x = {v}; p(x); p(T{self.braces(t)}); {end} }}', f'u{i}<{t}>();'
        if x < .74:
            return f'static {t} u{i}() {{ return {v}; }}', f'p(u{i}()); {end}'
        if x < .79:
            return f'static void u{i}({t} x, int n) {{ p(x); p(n); }}', f'u{i}({v}, gi); {end}'
        if x < .84:
            return f'static void u{i}(const {t}& x) {{ p(x); }}', f'u{i}({v}); {end}'
        if x < .88:
            return f'static void u{i}() {{ alignas({t}) char at[sizeof({t})]; {t}* x = new (at) {t}{v}; Gone<{t}> g{{x}}; p(*x); {end} }}', f'u{i}();'
        if x < .92:
            inside = v[1:-1]
            if re.fullmatch(r'\w*(\(\))?', inside):  # (else a function is declared)
                inside = f'({inside or t + "()"})'
            if re.match(r'(Tr|Ex|Two|Emp|Sc|En)\(', inside):  # (as a function is by "A x(Ex(f()));")
                inside = '{}' if inside.startswith('Emp') else f'{inside[:2]}{{1}}' if inside[0] in 'TE' and inside[1] != 'w' else inside
            return f'static void u{i}() {{ {t} x({inside}); p(x); {end} }}', f'u{i}();'
        if x < .96:
            return f'static void u{i}() {{ auto l = [x = {t}{v}, n = nx()] {{ p(x); p(n); }}; l(); {end} }}', f'u{i}();'
        return f'static void u{i}() {{ {t} x = {self.braces(t)}; p(x); x = {v}; p(x); {end} }}', f'u{i}();'

    def build(self):
        for k in range(self.r.randint(3, 6)):
            self.struct(k)
        self.uses = [self.use(i) for i in range(12)]
        if self.r.random() < .5:  # (each again and again, with the first, second, ... value asked for thrown)
            self.uses = [(a, f'for (stop = 1; stop < 7; ++stop) try {{ next_value = 0; {b} }} catch (int) {{ printf("!\\n"); }}') for a, b in self.uses[:6]]
        return self


def valid(program):
    """The program without the structs' and the uses' errors, or None where a struct is wrong"""
    uses = program.uses
    for _ in range(8):
        head = PRE.rstrip('\n').split('\n') + program.out
        text = '\n'.join(head + [a for a, _ in uses] + ['int run() { ' + ' '.join(b for _, b in uses) + ' return 0; }'])
        e = subprocess.run(['clang++', '-target', 'x86_64-pc-windows-msvc', '-std=c++20', '-Wno-everything', '-Werror=c++11-narrowing', '-ferror-limit=0', '-fsyntax-only', '-x', 'c++', '-'], input=text, capture_output=True, text=True)
        if e.returncode == 0:
            return text
        bad = {int(m.group(1)) - len(head) - 1 for m in re.finditer(r'^<stdin>:(\d+):\d+: (?:fatal )?error', e.stderr, re.M)}
        if any(n < 0 for n in bad) or not bad:
            return None
        if bad == {len(uses)}:  # (in run itself: by the column)
            line = text.split('\n')[-1]
            columns = [int(m.group(1)) for m in re.finditer(r'^<stdin>:\d+:(\d+): (?:fatal )?error', e.stderr, re.M)]
            at, bad = 14, set()
            for i, (_, b) in enumerate(uses):
                if any(at <= c <= at + len(b) + 1 for c in columns):
                    bad.add(i)
                at += len(b) + 1
        uses = [u for i, u in enumerate(uses) if i not in bad]
        if not uses:
            return None
    return None


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])

    def one(i):
        for t in range(12):
            text = valid(Program(random.Random(seed * 100003 + i * 20 + t)).build())
            if text:
                return text
        return None

    with ThreadPoolExecutor(4) as e:
        for i, text in enumerate(e.map(one, range(count))):
            if text:
                print(f'%% {seed}_{i}')
                print(text)


if __name__ == '__main__':
    main()
