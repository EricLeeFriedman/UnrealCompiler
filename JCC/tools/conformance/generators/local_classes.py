# local_classes.py SEED COUNT: classes written in function templates, in members of class templates and in generic lambdas, that use what is around
# them: type parameters and packs, constants and static variables of the function, other local classes and enumerations; with bases, virtual functions,
# conversions, lambdas in their members. They are returned by value, held in a template, given to a template or called through a base.
#
# Left out, as clang 20 does not take them: "using X = T; X own = X(2);" in a class of a generic lambda (clang never ends), decltype of the lambda's
# parameter in such a class, an object of such a class made in a lambda inside the lambda (clang crashes),
# a T and a U that differ in "template <class T> auto g() { return []<class U>(U x) {...}; }" (clang reads T as U in the members' initializers),
# nor an enumeration there (an enumerator whose value depends on U is read as if sizeof(U) were not known, in the members' initializers),
# and in any lambda of a template an enumerator with no value of its own (it reads as 1 in the members' initializers).
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
using size_t = decltype(sizeof(0));
template <class T> struct H { T t; };
template <class... T> struct Pack { static constexpr int count = sizeof...(T); static constexpr int size = (int(sizeof(T)) + ... + 0); };
template <class T> struct Shape { virtual int area(int k) const = 0; virtual ~Shape() {} T held{}; int twice() const { return 2 * area(1); } };
template <class D> struct Crtp { int call(int k) const { return static_cast<const D*>(this)->value(k); } };
template <class T> int ask(const T& t) { if constexpr (requires { t.value(1); }) return t.value(1); else return -1; }
template <class T> int shaped(const Shape<T>& s) { return s.area(3) + s.twice(); }
template <class T, class... A> T make(A... a) { return T{a...}; }
template <class F, class... A> auto pass(F f, A... a) { return f(a...); }
'''


class Gen:
    def __init__(self, r):
        self.r = r

    def members(self, k, types, pack, ints, statics):
        """What class L`k` can hold beside its "value": a list of texts, and the terms they add to it."""
        r = self.r
        t = r.choice(types)
        options = [
            ('int m%d = %s;' % (k, r.choice(ints)), 'm%d' % k),
            ('static int st(int x) { return x * %s + %d; }' % (r.choice(ints), k), 'st(k)'),
            ('enum E { e0 = %d, e1 = int(sizeof(%s)) + %s, e2 };' % (k, t, r.choice(ints)), 'e2 * 3 + e0'),
            ('using X = %s; X own{%d};' % (t, k + 2), 'int(own) * int(sizeof(X))'),
            ('int arr[sizeof(%s) + 1] = {%d, %s};' % (t, k, r.choice(ints)), 'arr[1] + int(sizeof(arr))'),
            ('struct In { %s i; int get() const { return int(i) + %s; } } in{%d};' % (t, r.choice(ints), k + 1), 'in.get()'),
            ('operator %s() const { return %s(%d); }' % (r.choice(['int', 'int', 'long long']), 'int', k + 5), ''),
            ('int lam(int x) const { return [this, x] { return x * %d + int(sizeof(*this)); }(); }' % (k + 2), 'lam(k)'),
            ('int gen(int x) const { return [=](auto y) { return int(y) * x + %s; }(%s(3)); }' % (r.choice(ints), t), 'gen(k)'),
        ]
        if pack:
            options += [
                ('int pk() const { return ((int(sizeof(%s)) * 3) + ... + %s); }' % (pack, r.choice(ints)), 'pk()'),
                ('using Q = Pack<%s..., %s>;' % (pack, t), 'Q::count * 5 + Q::size'),
                ('int many[sizeof...(%s) + 1] = {int(sizeof(%s))...};' % (pack, pack), 'many[0] + int(sizeof(many))'),
                ('static int fp(%s... a) { return (int(a) + ... + 1); }' % pack, 'int(sizeof(fp(%s{}...)))' % pack),
            ]
        if statics:
            options += [('int bump() const { return %s += k; } int k = %d;' % (statics, k + 1), 'bump()')]
        chosen = r.sample(options, r.randint(1, 4))
        return chosen

    def body(self, types, pack, in_lambda, enums=True):
        """Statements of a function that declare one to three local classes and return one in some way; what the caller reads of it."""
        r = self.r
        text = []
        ints = ['3', '7'] + ['int(sizeof...(%s))' % pack] * bool(pack)
        if r.random() < .6:
            text.append('constexpr int c0 = int(sizeof(%s)) * 2 + 1;' % r.choice(types))
            ints += ['c0', 'c0']
        if enums and r.random() < .3:
            text.append('enum { ea = int(sizeof(%s)) + 20, eb%s };' % (r.choice(types), ' = 31' if in_lambda else ''))
            ints += ['eb']
        statics = ''
        if r.random() < .3:
            text.append('static int sv = %s;' % r.choice(ints))
            statics = 'sv'
        count = r.randint(1, 3)
        for k in range(count):
            bases, extra, terms = [], '', []
            if r.random() < .3:
                bases.append('Shape<%s>' % r.choice(types))
                extra += ' int area(int k) const override { return k * %s + int(sizeof(this->held)); }' % r.choice(ints)
            if r.random() < .3:
                bases.append('Crtp<L%d>' % k)
            if k and r.random() < .5:
                bases.append('H<L%d>' % r.randrange(k))
                terms.append('ask(this->t)')
            for member, term in self.members(k, types, pack, ints, statics):
                extra += ' ' + member
                if term:
                    terms.append(term)
            if k and r.random() < .3:
                j = r.randrange(k)
                extra += ' L%d other%d{};' % (j, j)
                terms.append('other%d.value(k)' % j)
            text.append('struct L%d%s {%s int value(int k) const { return %s; } };' % (k, ' : ' + ', '.join(bases) if bases else '', extra, ' + '.join(terms) or 'k'))
            self.bases = bases
        last = 'L%d' % (count - 1)
        ways = ['return %s{};' % last, '%s l{}; return l;' % last, 'return H<%s>{}.t;' % last, 'return make<%s>();' % last]
        if not in_lambda:
            ways += ['return [] { return %s{}; }();' % last, 'auto f = [](const auto& l) { return l; }; return f(%s{});' % last]
        text.append(r.choice(ways))
        reads = ['%s.value(2)', 'ask(%s)', 'int(sizeof(%s))']
        if any(b.startswith('Shape') for b in self.bases):
            reads += ['shaped(%s)'] * 2
        if any(b.startswith('Crtp') for b in self.bases):
            reads += ['%s.call(4)'] * 2
        return ' '.join(text), reads

    def program(self):
        r = self.r
        text, asks = PRE, []
        for k in range(3):
            pack = 'A' if r.random() < .6 else ''
            n = r.randint(0, 3)
            args = ', '.join(r.choice(['1', "'c'", '2LL', '(short)4']) for _ in range(n))
            own = r.choice(['int', 'char', 'long long', 'short'])
            kind = r.randint(0, 3)
            if kind == 0:
                types = ['T', 'int', 'T']
                body, reads = self.body(types, pack, kind >= 2)
                text += 'template <class T%s> auto f%d(%s) { %s }\n' % (', class... A' if pack else '', k, 'A... a' if pack else '', body)
                call = 'f%d<%s>(%s)' % (k, own, args if pack else '')
            elif kind == 1:
                types = ['T', 'U', 'T']
                body, reads = self.body(types, pack, kind >= 2)
                text += 'template <class T%s> struct C%d { T own{}; template <class U> %sauto f(U u) { %s } };\n' % (', class... A' if pack else '', k, r.choice(['', 'static ']), body)
                call = 'C%d<%s>{}.f(%s)' % (k, own + (''.join(', ' + r.choice(['int', 'char', 'long long']) for _ in range(n)) if pack else ''), r.choice(['1', "'c'", '2LL']))
            elif kind == 2:
                types = ['T', 'U', 'T']
                body, reads = self.body(types, '', True, False)
                text += 'template <class T> auto g%d() { return []<class U>(U x) { %s }; }\n' % (k, body)
                own, arg = r.choice([('int', '1'), ('char', "'c'"), ('long long', '2LL')])
                call = 'g%d<%s>()(%s)' % (k, own, arg)
            else:
                types = ['int', 'T', 'T']
                body, reads = self.body(types, pack, kind >= 2)
                text += 'inline constexpr auto h%d = []<class T%s>(T t%s) { %s };\n' % (k, ', class... A' if pack else '', ', A... a' if pack else '', body)
                call = 'h%d(%s%s)' % (k, r.choice(['1', "'c'", '2LL']), ', ' + args if pack and args else '')
            asks += [read % call for read in r.sample(reads, min(3, len(reads)))] + ['pass([](auto l) { return l.value(5); }, %s)' % call]
        return text + 'int run() {\n' + ''.join('    printf("%%d\\n", %s);\n' % a for a in asks) + '    return 0;\n}'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('local_classes %d %d' % (seed, i))).program())
