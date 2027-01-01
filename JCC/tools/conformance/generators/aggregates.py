# aggregates.py SEED COUNT: aggregates whose default member initializers name members before them, "this" and member functions, with bases,
# arrays, references, pointers and lambdas among the members; made in member functions of the same class too, whose own object is another. In a
# constant and as the program runs.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<int N> inline constexpr int constant = N;  // (which only a constant can be given to)
constexpr int mix(int a, int b) { return static_cast<int>((a * 31u + b * 7u + 3u) % 100003u); }
constexpr int twice(int x) { return x * 2; } constexpr int less(int x) { return x - 1; }
struct Made { int m; constexpr Made(int x) : m(x + 1) {} constexpr int get() const { return m; } };
'''


class Gen:
    def __init__(self, r):
        self.r, self.k, self.classes = r, 0, []

    def id(self, c):
        self.k += 1
        return '%s%d' % (c, self.k)

    # An int, of the members in `names` (each an int expression in the class).
    def num(self, names, d=0):
        r = self.r
        if names and r.random() < .7:
            n = r.choice(names)
            if r.random() < .2 and n[0] not in '*(' and not n.startswith('static_cast'): n = 'this->' + n
        else: n = str(r.randint(1, 9))
        if d < 2 and r.random() < .35: return '(%s %s %s)' % (n, r.choice('+-*'), self.num(names, d + 1))
        return n

    def cls(self):
        r = self.r
        c = self.id('A')
        T = r.random() < .3
        names, out, lead = [], [], 0
        base = r.choice(self.classes) if self.classes and r.random() < .35 else None
        uses = ['me()']
        fs = ['constexpr int me() const { return %s; }']
        if base and base['same']: base = None
        if base: names += ['%s::%s' % (base['name'], base['first'])] if r.random() < .5 else [base['first']]
        first = self.id('a')
        plain = r.random() < .6
        out.append('int %s%s;' % (first, '' if plain else ' = %d' % r.randint(1, 9)))
        names.append(first)
        shown = [first]
        if r.random() < .5:
            g = self.id('g')
            out.append('constexpr int %s(int x) const { return x + %s; }' % (g, first))
            fs.append('')
            names.append('%s(%d)' % (g, r.randint(1, 5)))
        for _ in range(r.randint(2, 6)):
            n, k = self.id('m'), r.random()
            v = self.num(names)
            if k < .28:
                form = r.choice(['int %s = %s;', 'int %s{%s};', 'short %s = static_cast<short>(%s);', 'long long %s = %s;', 'unsigned %s : 9 = %s;', 'const int %s = %s;'])
                if 'unsigned' in form: v = '(%s) & 255' % v
                out.append(form % (n, v)); at = 'static_cast<int>(%s)' % n
            elif k < .4:
                out.append('int %s[%d] = {%s, %s};' % (n, r.randint(2, 4), v, self.num(names))); at = '%s[%d]' % (n, r.randint(0, 1))
            elif k < .5:
                out.append(r.choice(['Made %s = %s;', 'Made %s{%s};']) % (n, v)); at = n + r.choice(['.m', '.get()'])
            elif k < .62 and [x for x in self.classes if x['lead']]:
                x = r.choice([x for x in self.classes if x['lead']])
                out.append(r.choice(['%s %s = {%s};', '%s %s{%s};']) % (x['name'], n, v)); at = '%s.%s' % (n, r.choice([x['first'], 'me()']))
            elif k < .72:
                cap = r.choice(['this', 'this', '&', '=', 'q = %s' % self.num(names)])
                body = 'q * 3' if cap[0] == 'q' else self.num(names)
                out.append(r.choice(['int %s = [%s] { return %s; }();', 'int %s{[%s]() -> int { return %s; }()};']) % (n, cap, body)); at = n
            elif k < .8:
                out.append('int (*%s)(int) = %s;' % (n, r.choice(['twice', 'less', '&twice', '[](int x) { return x + 5; }']))); at = '%s(%d)' % (n, r.randint(1, 9))
            elif k < .86:
                out.append('const int& %s = %s;' % (n, first)); at = n; self.reads = True
            elif k < .92:
                out.append('const int* %s = &%s;' % (n, first)); at = '*' + n
            elif k < .96:
                out.append('int %s::*%s = &%s::%s;' % (c, n, c, first)); at = '(this->*%s)' % n
            else:
                out.append('bool %s = %s > %s;' % (n, v, self.num(names))); at = 'static_cast<int>(%s)' % n
            names.append(at); shown.append(at)
        total = shown[0]
        for s in shown[1:]: total = 'mix(%s, %s)' % (total, s)
        fs[0] = fs[0] % total
        # Made in a member function: its own members, not this object's.
        inside = ''
        if r.random() < .7 and not base:
            o = self.id('o')
            how = r.choice(['%s %s{%s};' % (c, o, self.num([first])), '%s %s = {%s};' % (c, o, self.num([first])), 'auto %s = %s{%s};' % (o, c, self.num([first])), '%s %s{.%s = %s};' % (c, o, first, self.num([first]))])
            inside = ' constexpr int other() const { %s return %s.me() + %s; }' % (how, o, first)
            uses.append('other()')
        s = 'struct %s%s { %s %s%s };' % (c, ' : ' + base['name'] if base else '', ' '.join(out), ' '.join(f for f in fs if f), inside)
        self.classes.append(dict(name=c, first=first, lead=not base, uses=uses, base=base, same=False, refs='&' in ' '.join(out) and ('const int&' in ' '.join(out) or 'const int*' in ' '.join(out))))
        return s

    def make(self, x):
        r = self.r
        v = str(r.randint(1, 9))
        if x['base']: return '{%s, %s}' % (self.make(x['base']), v)
        return '{%s}' % v if r.random() < .7 else '{.%s = %s}' % (x['first'], v)

    def case(self):
        r = self.r
        out = [self.cls() for _ in range(r.randint(2, 4))]
        uses = []
        for _ in range(2):
            f, s = self.id('f'), '  int t = 1;\n'
            for _ in range(r.randint(2, 4)):
                x, v = r.choice(self.classes), self.id('v')
                u = r.choice(x['uses'])
                k = r.random()
                if k < .4: s += '  %s %s%s; t = mix(t, %s.%s);\n' % (x['name'], v, self.make(x), v, u)
                elif k < .55: s += '  t = mix(t, %s%s.%s);\n' % (x['name'], self.make(x), u)
                elif k < .7: s += '  { %s %s[2] = {%s, %s}; t = mix(t, %s[0].%s); t = mix(t, %s[1].%s); }\n' % (x['name'], v, self.make(x), self.make(x), v, u, v, u)
                elif k < .8: s += '  t = mix(t, [] { %s %s%s; return %s.%s; }());\n' % (x['name'], v, self.make(x), v, u)
                elif k < .9: s += '  { struct L { int z = 2; %s w%s; int y = w.%s + z; } l; t = mix(t, l.y); }\n' % (x['name'], self.make(x), u)
                else: s += '  { const %s& %s = %s%s; t = mix(t, %s.%s); }\n' % (x['name'], v, x['name'], self.make(x), v, u)
            out.append('constexpr int %s(bool b) {\n%s  return b ? t : t + 1;\n}' % (f, s))
            both = ['printf("%%d ", constant<(%s(true))>);' % f, 'printf("%%d ", %s(false));' % f]
            if r.random() < .5: both.reverse()
            uses += both
        for i, x in enumerate(self.classes):
            if r.random() < .5:
                g = self.id('w')
                out.append('%s%s %s%s;' % (r.choice(['', 'constexpr ', 'const ', 'static ']), x['name'], g, self.make(x)))
                uses.append('printf("%%d ", %s.%s);' % (g, r.choice(x['uses'])))
        return PRE + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(uses) + '\n  printf("\\n"); return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('ag%d.%d' % (seed, i))).case())
