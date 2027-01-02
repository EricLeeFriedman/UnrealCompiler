# references_read.py SEED COUNT: references of a function (plain, a template or a lambda's) to globals, static variables, members and elements of
# them, other references, parameters and locals, that lambdas and members of local classes name. Printed: what is read, and the sizes of the
# closures, which tell what was captured.
import random
import sys

from constants_read import PRE, Gen

GLOBALS = '''int g0 = 3; int g1 = 4; P gp{5, 6}; int ga[4] = {1, 2, 3, 4}; Q gq{{7, 8}, {9, 1, 2}, 1.5, "abcd", {{5, 6}, {7, 8}}};
const int gc = 6; constexpr P gk{2, 9}; int* const ptr = &g1; int& g_ref = g0; struct H { static P s; static inline int n = 5; int& r; }; P H::s{4, 3};
H gh{g1}; int& given() { return g1; } template <class T> T of_type = T(7); namespace { int hidden = 8; } int twice(int x) { return x * 2; }
'''


class References(Gen):
    def constant(self, k, dep):
        r = self.r
        n = r.randint(1, 9)
        c, o = 'c%d' % k, 'o%d' % k
        t = 'T' if dep and r.random() < .4 else 'int'
        kind = r.randint(0, 9)
        number = [c, '%s * i' % c, '(%s, 2)' % c, '-%s' % c, '(i ? %s : 1)' % c, 'by_ref(%s)' % c, 'by_value(%s)' % c, '*&%s' % c, 'any(%s)' % c, '[&] { return %s + 1; }()' % c,
                  '[=](auto j) { return %s + j; }(i)' % c, 'int(sizeof(%s))' % c, 'int(%s)' % c]
        part = [c + '.a', c + '.b', '(%s).a' % c, 'by_value(%s.a)' % c, c + '.sum()', 'of_p(%s)' % c, 'of_p_ref(%s)' % c, '(&%s)->a' % c, '[=] { return %s.a; }()' % c, '-%s.a' % c]
        row = [c + '[1]', c + '[i]', '*%s' % c, 'by_value(%s[2])' % c, '(%s + 1)[1]' % c, 'int(sizeof(%s))' % c, '[=] { int t = 0; for (int x : %s) t += x; return t; }()' % c]
        if kind <= 2:
            to = r.choice(['g0', 'g1', 'gp.a', 'ga[1]', 'ga[%d]' % (n % 4), 'gq.p.a', 'gq.v[2]', 'gq.w[1].a', '*ptr', 'H::s.a', 'H::n', 'gh.r', 'g_ref', 'given()', 'of_type<int>', 'hidden', '(g0)', '*&g1'])
            how = r.choice(['int& %s = %s;', 'const int& %s = %s;', 'auto& %s = %s;', 'auto&& %s = %s;', 'int& %s{%s};', 'decltype(auto) %s = (%s);'])
            return how % (c, to), number
        if kind == 3:
            how = r.choice(['P& %s = %s;', 'const P& %s = %s;', 'auto& %s = %s;'])
            return how % (c, r.choice(['gp', 'gq.p', 'gq.w[1]', 'H::s'])), part
        if kind == 4:
            return r.choice(['int (&%s)[4] = ga;', 'auto& %s = ga;', 'const auto& %s = ga;', 'auto&& %s = gq.v;', 'const int (&%s)[3] = gq.v;']) % c, row
        if kind == 5:
            own = r.choice(['static %s %s = %s(%d);' % (t, o, t, n), '%s %s = %s(%d);' % (t, o, t, n), 'static const %s %s = %s(%d);' % (t, o, t, n)])
            if not own.startswith('static'):
                self.near.add(c)
            return own + ' auto& %s = %s;' % (c, o), number
        if kind == 6:
            own = r.choice(['static P %s{%d, 2};', 'static constexpr P %s{%d, 2};', 'P %s{%d, 2};', 'P& %s = gp; (void)%d;', 'const P& %s = gk; (void)%d;']) % (o, n)
            if own.startswith('P '):
                self.near.add(c)
            if r.random() < .5:
                return own + ' auto& %s = %s;' % (c, o), part
            return own + ' auto& %s = %s.a;' % (c, o), number
        if kind == 7:
            self.near.add(c)
            return r.choice(['const int& %s = %d;' % (c, n), 'const int& %s = g0 + 1;' % c, 'int& %s = ga[g0 - 2];' % c, 'const int& %s = gc;' % c, 'const double& %s = g0;' % c]), [
                'int(%s)' % c, 'int(%s * 2)' % c, '(%s > 3 ? 1 : 2)' % c, 'any(%s)' % c]
        if kind == 8:
            return r.choice(['int (&%s)(int) = twice;', 'auto& %s = twice;', 'auto&& %s = twice;', 'int (* const& %s)(int) = twice;']) % c, ['%s(3)' % c, '%s(i)' % c, '[=] { return %s(2); }()' % c]
        return r.choice(['const char (&%s)[5] = "wxyz";', 'const auto& %s = "wxyz";', 'auto& %s = "wxyz";']) % c, [c + '[1]', c + '[i]', '*%s' % c, 'int(sizeof(%s))' % c, '(%s + 1)[1]' % c]

    def program(self):
        text = super().program()
        return text.replace(PRE, PRE + GLOBALS, 1)


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(References(random.Random('references_read %d %d' % (seed, i))).program())
