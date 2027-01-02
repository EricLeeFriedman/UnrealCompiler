# defaults_kept.py SEED COUNT: default arguments and default member initializers that are more than a number: lambdas (called there, or kept), objects, other
# members and "this", earlier template parameters, static variables and counters, lists, conditionals; of functions, members, constructors, templates and
# generic lambdas, in classes and class templates, reached from aggregates, derived classes, arrays and other defaults.
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
inline int ticks = 0;
inline int tick(int k = 1) { return ticks += k; }
template <class T> struct Box { T t{}; constexpr int get() const { return int(t) + int(sizeof(T)); } };
struct Seen { int v; Seen(int a = tick(10)) : v(a) {} Seen(const Seen& o) : v(o.v + 1) {} ~Seen() { ticks += 100; } int get() const { return v; } };
template <class T> constexpr int size_of = int(sizeof(T));
template <class F> struct Fn { F f; int operator()(int x = 2) const { return f(x); } };
template <class F> Fn(F) -> Fn<F>;
'''


class Gen:
    def __init__(self, r):
        self.r = r

    def value(self, names, depth=0, generic=True):
        """An expression of type int. `names`: what it may name."""
        r = self.r
        n = r.randint(1, 9)
        some = [str(n), 'tick()', 'tick(%d)' % n, '[] { return %d; }()' % n, '[](int x = %d) { return x + 1; }()' % n, '[](auto x) { return int(sizeof(x)) + %d; }(%s)' % (n, r.choice(["'a'", '1', '2LL'])),
                'Seen().get()', 'Seen(%d).get()' % n, 'Box<char>{%d}.get()' % n, '[] { static int c = %d; return ++c; }()' % n, 'Fn{[](int x) { return x * %d; }}()' % n,
                '[] { struct L { int q = %d; int m() const { return q + 1; } }; return L{}.m(); }()' % n]
        if not generic:
            some = [one for one in some if 'auto x' not in one]  # (clang 20 refuses one in a generic lambda's default argument)
        if names:
            a = r.choice(names)
            some += [a, a, '(%s > 3 ? %s : %d)' % (a, a, n), 'int(sizeof(%s)) + %d' % (a, n)]
        if depth < 2 and r.random() < .4:
            return '%s %s %s' % (self.value(names, depth + 1, generic), r.choice('+-*'), self.value(names, depth + 1, generic))
        return r.choice(some)

    def member_value(self, names, templated):
        """One of a default member initializer, which may use "this"."""
        r = self.r
        if names and r.random() < .5:
            a = r.choice(names)
            return r.choice(['[this] { return %s + 1; }()' % a, '[&] { return this->%s * 2; }()' % a, '[this](auto k) { return %s + k; }(2)' % a, 'this->%s + 3' % a, 'twice(%s)' % a, '[=, this] { return [&] { return %s; }() + 1; }()' % a,
                             '[*this] { return %s; }()' % a if r.random() < .0 else '%s' % a])
        if templated and r.random() < .4:
            return r.choice(['size_of<T>', 'Box<T>{}.get()', '[] { return int(sizeof(T)); }()', '[](T t) { return int(t) + 1; }(T(2))', 'int(T(5))'])
        return self.value([])

    def program(self):
        r = self.r
        text, asks = PRE, []
        for k in range(3):
            templated = r.random() < .6
            inside, fields = '', []
            for j in range(r.randint(1, 4)):
                init = self.member_value(fields, templated)
                f = 'f%d' % j
                kind = r.randint(0, 5)
                if kind == 5:
                    inside += 'int %s : 9 = %s; ' % (f, init)
                elif kind == 4:
                    inside += 'int %sa[2] = {%s, %s}; int %s = %sa[1]; ' % (f, init, self.member_value(fields, templated), f, f)
                elif kind == 3:
                    inside += 'int %s{%s}; ' % (f, init)
                elif kind == 2:
                    inside += 'Seen %ss{%s}; int %s = %ss.v; ' % (f, init, f, f)
                else:
                    inside += 'int %s = %s; ' % (f, init)
                fields.append(f)
            own = ['size_of<T>', 'int(sizeof(T))'] if templated else []
            inside += 'static int twice(int x) { return x * 2; } int sum() const { return %s; } ' % ' + '.join('%s * %d' % (f, i * 2 + 1) for i, f in enumerate(fields))
            inside += 'int am(int x = %s, int y = %s) const { return x * 3 + y + f0; } ' % (self.value(own), self.value(own))
            inside += 'template <class U = %s, int N = %d> int tm(U u = U(%s), int z = int(sizeof(U)) * N) const { return int(u) + z; } ' % (r.choice(['char', 'int', 'short']), r.randint(1, 4), r.randint(1, 9))
            aggregate = r.random() < .6
            if not aggregate:
                inside += r.choice(['S%d() {} S%d(int a, int b = %s) : f0(a + b) {} ' % (k, k, self.value(own)), 'S%d(int a = %s) : f0(a) {} ' % (k, self.value(own)),
                                    'S%d(int a = %s, int b = %s) { f0 = a * b; } ' % (k, self.value(own), self.value(own))]) if 'f0 :' not in inside or True else ''
            name = 'S%d' % k
            text += '%sstruct %s { %s};\n' % ('template <class T> ' if templated else '', name, inside)
            full = '%s<%s>' % (name, r.choice(['int', 'char', 'long long'])) if templated else name
            text += 'struct D%d : %s { int d = %s; int all() const { return sum() + d; } };\n' % (k, full, r.choice(['f0 + 1', 'this->f0 * 2', '[this] { return f0; }()', 'sum()', self.value([])]))
            makes = ['%s{}' % full, '%s()' % full, '%s{%d}' % (full, r.randint(1, 9)), 'D%d{}' % k]
            for make in r.sample(makes, 3):
                asks.append(r.choice(['%s.sum()', '%s.am()', '%s.am(2)', '%s.tm()', '%s.template tm<long long>()' if False else '%s.tm(\'a\')', '[] { %s a[2]; return a[1].sum() + a[0].am(); }()' % full if False else '%s.sum()']) % make)
            asks.append('D%d{}.all()' % k)
            asks.append('[] { auto p = new %s[2]{}; int s = p[1].sum() + p[0].am(); delete[] p; return s; }()' % full)
            # functions
            params = []
            for j in range(r.randint(1, 3)):
                params.append('int p%d = %s' % (j, self.value([])))
            names = ['p%d' % j for j in range(len(params))]
            text += 'inline int fn%d(%s) { return %s; }\n' % (k, ', '.join(params), ' * 3 + '.join(names))
            text += 'template <class T, class U = %s> int ft%d(T t, U u = %s, int z = %s) { return int(t) * 5 + int(u) * 2 + z + int(sizeof(U)); }\n' % (
                r.choice(['T', 'Box<T>*' if False else 'long long', 'char']), k, r.choice(['U(3)', '[] { return U(4); }()', 'U(sizeof(T))', 'U{}', 'U(tick())']), self.value(own and ['int(sizeof(T))']))
            # (No lambda as a template parameter's default: clang 20 gives it the name of one in a default argument, and calls that.)
            text += 'inline constexpr auto gl%d = [](auto x, int y = %s) { return int(x) + y; };\n' % (k, self.value([], generic=False))
            asks += ['fn%d()' % k, 'fn%d(2)' % k, "ft%d(1)" % k, "ft%d('a', 2)" % k, 'gl%d(3)' % k]
        r.shuffle(asks)
        return text + 'int run() {\n' + ''.join('    printf("%%d\\n", %s); printf("%%d ", ticks);\n' % a for a in asks) + '    return 0;\n}'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('defaults %d %d' % (seed, i))).program())
