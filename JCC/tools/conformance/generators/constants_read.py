# constants_read.py SEED COUNT: constexpr objects, arrays, pointers and numbers of a function (plain, a template or a lambda's) that lambdas and
# members of local classes read whole, in part, by reference, by address or not at all. Printed: what is read, and the sizes of the closures,
# which tell what was captured.
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
struct P { int a; short b; constexpr int sum() const { return a * 3 + b; } };
struct Q { P p; int v[3]; double d; const char* s; P w[2]; constexpr int first() const { return v[0]; } };
enum class E : char { x = 3, y };
template <class F> constexpr int size(const F&) { return int(sizeof(F)); }
int by_ref(const int& r) { return r + 1; }
int by_value(int r) { return r + 2; }
double of_double(const double& r) { return r + 1; }
template <class T> int any(const T& t) { return int(sizeof(t)); }
int of_p(P p) { return p.a - p.b; }
int of_p_ref(const P& p) { return p.a + p.b; }
'''


class Gen:
    def __init__(self, r):
        self.r = r
        self.near = set()  # (names of the function that a member of a local class may not read)

    def constant(self, k, dep):
        """A constant named c`k`: its declaration, and expressions that read it, each an int."""
        r = self.r
        n = [r.randint(1, 9) for _ in range(6)]
        d = r.choice(['int(sizeof(T))', str(n[0])]) if dep else str(n[0])
        c = 'c%d' % k
        kind = r.randint(0, 9)
        if kind <= 1:
            return 'constexpr P %s{%s, %d};' % (c, d, n[1]), [
                c + '.a', c + '.b', '(%s).a' % c, 'by_ref(%s.a)' % c, 'by_value(%s.a)' % c, 'by_ref(%s.b)' % c, c + '.sum()', 'of_p(%s)' % c,
                'of_p_ref(%s)' % c, '*&%s.a' % c, 'int(sizeof(%s))' % c, '(i ? %s.a : %s.b)' % (c, c), '(%s.a, 1)' % c, 'any(%s.a)' % c, '-%s.a' % c,
                '[&]{ const int& z = %s.a; return z; }()' % c, '[=]{ return %s.a; }()' % c, '(&%s)->a' % c, 'int(%s.b)' % c, 'int{%s.b}' % c]
        if kind <= 3:
            return 'constexpr Q %s{{%s, %d}, {%d, 2, 3}, %d.5, "abcd", {{5, 6}, {7, %d}}};' % (c, d, n[1], n[2], n[3], n[4]), [
                c + '.p.a', c + '.v[1]', c + '.v[i]', c + '.w[1].b', c + '.w[i & 1].a', 'int(%s.d)' % c, c + '.s[i]', c + '.first()', c + '.p.sum()',
                'by_ref(%s.v[i])' % c, 'of_p(%s.w[1])' % c, '*%s.v' % c, 'int(of_double(%s.d))' % c, '%s.v[%s.v[1]]' % (c, c), 'int(sizeof(%s.w))' % c,
                'int(%s.d * 2)' % c, '[=](auto j) { return %s.v[j] + 1; }(i)' % c, 'by_value(%s.v[2])' % c, '%s.w[1].sum()' % c]
        if kind <= 5:
            return 'constexpr int %s[] = {%s, %d, %d, %d};' % (c, d, n[1], n[2], n[3]), [
                c + '[1]', c + '[i]', '*%s' % c, 'by_ref(%s[2])' % c, 'by_value(%s[2])' % c, '[=]{ int t = 0; for (int x : %s) t += x; return t; }()' % c,
                'int(sizeof(%s))' % c, '%s[%s[1] & 3]' % (c, c), '(%s + 1)[1]' % c, '(%s)[2]' % c, '(i > 0 ? %s[1] : %s[2])' % (c, c), 'any(%s)' % c]
        if kind == 6:
            return 'constexpr double %s = %d.25;' % (c, n[0]), ['int(%s * 4)' % c, 'int(of_double(%s))' % c, '(%s > 3 ? 1 : 2)' % c, 'int(%s)' % c, 'any(%s)' % c,
                                                                'int(*&%s)' % c, '[=]{ return int(%s + 1); }()' % c]
        if kind == 7:
            return 'constexpr const char* %s = "hello%d";' % (c, n[0]), [c + '[1]', c + '[i]', '*%s' % c, 'any(%s)' % c, '(%s + 1)[1]' % c, '(%s != nullptr)' % c]
        if kind == 8:
            return 'constexpr E %s = E::%s;' % (c, r.choice('xy')), ['int(%s)' % c, '(%s == E::x)' % c, 'any(%s)' % c, '[=]{ return int(%s); }()' % c]
        return '%s int %s = %s;' % (r.choice(['const', 'constexpr']), c, d), [c, 'by_ref(%s)' % c, 'by_value(%s)' % c, '%s * i' % c, 'any(%s)' % c, '(%s, 2)' % c, '-%s' % c,
                                                                             '[=](auto j) { return j + %s; }(i)' % c]

    def body(self, dep):
        r = self.r
        text, reads = '', []
        self.near = set()
        for k in range(r.randint(1, 3)):
            decl, some = self.constant(k, dep)
            text += decl + ' '
            reads += r.sample(some, min(len(some), 3))
        text += 'int out = 0; '
        for k in range(r.randint(1, 3)):
            expr = ' + '.join(r.sample(reads, min(len(reads), r.randint(1, 3))))
            mode = r.choice(['=', '=', '&', '=, &out'])
            param = r.choice(['int i', 'int i', 'auto i'])
            shape = r.randint(0, 4)
            if shape <= 2:
                if r.random() < .25:
                    body = 'if (i) { return %s; } return 0;' % expr
                elif r.random() < .25:
                    body = 'int z = %s; return z + i;' % expr
                else:
                    body = 'return %s;' % expr
                text += 'auto l%d = [%s](%s) -> int { %s }; out = out * 7 + l%d(1); printf("%%d ", size(l%d)); ' % (k, mode, param, body, k, k)
            elif shape == 3:
                text += 'auto l%d = [%s](%s) { return [=] { return int(%s); }; }; out = out * 7 + l%d(1)(); printf("%%d %%d ", size(l%d), size(l%d(1))); ' % (k, mode, param, expr, k, k, k)
            else:
                part = [e for e in reads if '&' not in e.replace('& 1', '').replace('& 3', '') and 'by_ref' not in e and 'any' not in e and 'of_' not in e and 'sum' not in e and
                        'first' not in e and '*c' not in e and ', ' not in e and 'for' not in e and '+ 1)[' not in e and
                        not any(name in e for name in self.near)]
                part = ' + '.join(r.sample(part, min(len(part), 2))) or '1'
                text += 'struct L%d { int m(int i) const { return %s; } int q = 2; }; out = out * 7 + L%d{}.m(1); ' % (k, part, k)
        return text + 'printf("%d\\n", out); return out;'

    def program(self):
        r = self.r
        text, asks = PRE, []
        for k in range(4):
            kind = r.randint(0, 2)
            if kind == 0:
                text += 'int f%d() { %s }\n' % (k, self.body(False))
                asks.append('f%d()' % k)
            elif kind == 1:
                text += 'template <class T> int f%d() { %s }\n' % (k, self.body(True))
                asks += ['f%d<int>()' % k, 'f%d<char>()' % k]
            else:
                text += 'int f%d() { return [](auto) { %s }(1); }\n' % (k, self.body(False))
                asks.append('f%d()' % k)
        return text + 'int run() {\n' + ''.join('    %s;\n' % a for a in asks) + '    return 0;\n}'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('constants_read %d %d' % (seed, i))).program())
