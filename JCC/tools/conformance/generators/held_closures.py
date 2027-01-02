# held_closures.py SEED COUNT: lambdas written in functions, members and other lambdas, two or three deep, that capture what those take (packs,
# several of them, and single parameters, by every kind of capture) and are returned: alone, or held in a class whose argument is the closure's
# type. Each is called with the rest, and the innermost sums all there is, each by a factor of its own.
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> struct H { T t; };
template <class T> H(T) -> H<T>;
template <class T, class U> struct P { U u; T t; };
template <class T> struct O { bool on; union { char c; T t; }; O(const T& x) : on(true), t(x) {} O(const O& o) : on(o.on), t(o.t) {} ~O() { t.~T(); } };
template <class... T> struct L {};
struct D { static inline int alive = 0; int k; D(int k) : k(k) { ++alive; } D(const D& o) : k(o.k) { ++alive; } ~D() { --alive; } operator int() const { return k; } };
'''


class Gen:
    def __init__(self, r):
        self.r = r

    def value(self):
        n = self.r.randint(1, 9)
        return self.r.choice([str(n), str(n), 'D(%d)' % n, "char(%d)" % n, '%dLL' % n])

    def held(self, name):
        """How closure `name` is returned, and what comes after the call for it."""
        return self.r.choice([(name, ''), ('H<decltype(%s)>{%s}' % (name, name), '.t'), ('H{%s}' % name, '.t'), ('P<decltype(%s), char>{1, %s}' % (name, name), '.t'),
                              ('O<decltype(%s)>(%s)' % (name, name), '.t')])

    def sum(self, known):
        parts = ['0']
        for k, (name, pack) in enumerate(known):
            factor = 10 ** (k % 6) + k
            parts.append('((int(%s) * %d) + ... + 0)' % (name, factor) if pack else 'int(%s) * %d' % (name, factor))
        return ' + '.join(parts)

    def captures(self, known, member):
        r = self.r
        kind = r.randint(0, 3)
        this = ', *this' if member else ''
        if kind <= 1 or not known:
            return '=' + this, known
        if kind == 2:
            return ', '.join([n + ('...' if p else '') for n, p in known]) + this, known
        made = [(n + 'c', p) for n, p in known]
        return ', '.join('%s%s = %s' % ('...' if p else '', m, n) for (m, p), (n, _) in zip(made, known)) + this, made

    def level(self, depth, known, member):
        """A lambda at `depth` and the arguments each call of it and of what it returns is given: (text, calls)."""
        r = self.r
        capture, seen = self.captures(known, member)
        params, args, own = [], [], []
        for i in range(r.randint(0, 2)):
            name = 'p%d%d' % (depth, i)
            pack = i == 1 and r.random() < .6 or i == 0 and r.random() < .1
            if pack:
                params.append('auto... ' + name)
                args += [self.value() for _ in range(r.randint(0, 3))]
                own.append((name, True))
                break
            params.append(r.choice(['auto ', 'auto ', 'int ', 'const auto& ']) + name)
            args.append(self.value())
            own.append((name, False))
        seen = seen + own
        head = '[%s](%s)' % (capture, ', '.join(params))
        if depth == self.deepest:
            return '%s { return %s%s; }' % (head, self.sum(seen), ' + m' if member else ''), ['(%s)' % ', '.join(args)]
        inner, calls = self.level(depth + 1, seen, False if not member else member)
        made, after = self.held('g%d' % depth)
        calls = ['(%s)%s' % (', '.join(args), after)] + calls
        if r.random() < .3 and made.startswith('g'):
            return '%s { return %s; }' % (head, inner), calls
        return '%s { auto g%d = %s; return %s; }' % (head, depth, inner, made), calls

    def program(self):
        r = self.r
        text, asks = PRE, []
        for k in range(3):
            self.deepest = r.choice([1, 1, 2, 2, 3])
            member = r.random() < .3
            packs = r.choice([0, 1, 1, 1, 2])
            heads, params, args, known = [], [], [], []
            if r.random() < .4:
                heads.append('class S')
                params.append('S s')
                args.append(self.value())
                known.append(('s', False))
            counts = [r.randint(0, 3) for _ in range(packs)]
            values = [[self.value() for _ in range(n)] for n in counts]
            if packs == 2:
                params.insert(0, 'L<A0...>')
                args.insert(0, 'L<%s>{}' % ', '.join('D' if v[0] == 'D' else 'char' if v[0] == 'c' else 'long long' if v.endswith('LL') else 'int' for v in values[0]))
            for i in range(packs):
                heads.append('class... A%d' % i)
                params.append('A%d... a%d' % (i, i))
                args += values[i]
                known.append(('a%d' % i, True))
            inner, calls = self.level(1, known, member)
            made, after = self.held('g')
            fn = 'auto f%d(%s)%s { auto g = %s; return %s; }' % (k, ', '.join(params), ' const' if member else '', inner, made)
            if heads:
                fn = 'template <%s> ' % ', '.join(heads) + fn
            call = 'f%d(%s)%s%s' % (k, ', '.join(args), after, ''.join(calls))
            if member:
                templated = r.random() < .5
                fn = '%sstruct M%d { int m; %s };' % ('template <class Q> ' if templated else '', k, fn)
                call = 'M%d%s{7}.%s' % (k, '<char>' if templated else '', call)
            text += fn + '\n'
            asks.append(call)
        text += 'int run() {\n' + ''.join('    printf("%%d\\n", %s);\n' % a for a in asks) + '    printf("alive %d\\n", D::alive);\n    return 0;\n}'
        return text


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('held_closures %d %d' % (seed, i))).program())
