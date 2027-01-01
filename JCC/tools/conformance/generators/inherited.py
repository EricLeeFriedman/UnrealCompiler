# inherited.py SEED COUNT: classes that inherit their bases' constructors ("using B::B;"), over several levels, from two bases, from a virtual
# one and in templates: constructors with arguments by value, defaults, explicit(...), constraints, packs, lists, an ellipsis, deleted or
# protected ones, beside constructors of the class's own. Each way to make an object tells which ran, in which order members are made, and what
# is copied and destroyed on the way.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
namespace std { template <class E> class initializer_list { const E* b; decltype(sizeof(0)) n; public: constexpr decltype(sizeof(0)) size() const { return n; } constexpr const E* begin() const { return b; } constexpr const E* end() const { return b + n; } }; }
inline unsigned h = 7; inline int live = 0; inline void ev(int k, int v) { h = h * 31 + k * 7 + v; } inline int next(int k) { ev(20, k); return k; }
struct M { int m; M(int x = 3) : m(x) { ev(1, x); ++live; } M(const M& o) : m(o.m + 1) { ev(2, m); ++live; } M(M&& o) : m(o.m + 2) { o.m = 0; ev(3, m); ++live; } ~M() { ev(4, m); --live; } };
struct O { int m; explicit O(int x) : m(x) { ev(5, x); } O(O&& o) : m(o.m + 2) { o.m = 0; ev(6, m); } ~O() { ev(7, m); } };
struct P { int m; double d; }; struct W { int w; operator int() const { ev(8, w); return w; } operator M() const { ev(9, w); return M(w); } };
enum class E : short { e = 4 };
'''
ARGS = ['', '1', 'M(4)', 'lm', 'cm', 'O(5)', '2.5', '"ab"', '1, 2', 'M(4), 3', 'lm, lm', "'c'", 'P{1, 2}', 'w', 'E::e', '1, 2, 3', '1, 2.5, 6', '&li', 'nullptr', '{1, 2}', 'li', 'O(5), 7', '3L', '{}', 'M(1), O(2)', '1, lm']
CTORS = [  # (parameters, what to add up, template head, the kind a class has once)
    ('int a', 'a', ''), ('int a, int b = next(6)', 'a + b * 2', ''), ('M a', 'a.m', ''), ('const M& a', 'a.m + 1', ''), ('M&& a', 'a.m + 2', ''), ('M a, int b = 9', 'a.m + b', ''), ('M a, M b', 'a.m * 3 + b.m', ''),
    ('double a', 'static_cast<int>(a * 2)', ''), ('const char* a', '(a ? a[0] : 5)', ''), ('std::initializer_list<int> a', 'static_cast<int>(a.size()) + 40', ''), ('T* a', 'a ? static_cast<int>(sizeof(T)) : 1', 'template <class T> '),
    ('T a, R... b', 'static_cast<int>(sizeof(T) + sizeof...(R) * 10)', 'template <class T, class... R> requires (sizeof...(R) == 2) '), ('O a', 'a.m', ''), ('O a, int b', 'a.m + b', ''), ('P a', 'a.m + static_cast<int>(a.d)', ''),
    ('T&& a', 'static_cast<int>(sizeof(T)) + 60', 'template <class T> requires (sizeof(T) == 2) '), ('E a', 'static_cast<int>(a) + 30', ''), ('int a, int b, ...', 'a * b', ''), ('long a', 'static_cast<int>(a) + 70', ''),
    ('T a, M b = M(8)', 'b.m + static_cast<int>(sizeof(a))', 'template <class T> '), ('short a', 'a + 90', ''), ('int& a', 'a + 80', ''), ('const P& a, int b = next(3)', 'a.m + b', ''),
]


class Gen:
    def __init__(self, seed):
        self.r = random.Random(seed)

    def constructors(self, c, n, first):
        """`n` constructors of class c, whose bases and members are made by `first`"""
        r, o = self.r, []
        for params, value, head in r.sample(CTORS, n):
            number = self.number = self.number + 1
            how = r.choice(['', '', '', '', 'explicit ', 'explicit ', 'explicit(sizeof(int) == 4) ', 'explicit(sizeof(%s) < 4) ' % ('T' if head else 'char')])
            if params[:5] == 'const' and params[6:10] == 'char': how = ''  # (clang takes an explicit one beside an inherited "template <class T> B(T*)" for "D d = p;")
            end = ' noexcept' if r.random() < .15 else ''
            body = ' = delete;' if r.random() < .08 else ' : %s { v = %s; ev(%d, v); }' % (first, value, number) if first else ' { v = %s; ev(%d, v); }' % (value, number)
            text = '%s%s%s(%s)%s%s' % (head, how, c, params, end, body)
            o.append('protected: %s public:' % text if r.random() < .08 else text)
        return o

    def shared(self, bases, b):
        return any(b[0] in self.above.get(o[0], set()) or o[0] in self.above.get(b[0], set()) or self.above.get(o[0], set()) & self.above.get(b[0], set()) for o in bases if o is not b)

    def members(self, i):
        r = self.r
        return [r.choice(['M m%d{%d};', 'M m%d = %d;', 'int m%d = next(%d);', 'O m%d{%d};', 'const int m%d = %d;', 'M m%d[2] = {%d};', 'int m%d = this->v + %d;']) % (10 * i + k, 10 + i + k) for k in range(r.choice([0, 0, 1, 1, 2]))]

    def program(self):
        r = self.r
        self.number = 30
        self.above = {}  # the bases of each class, and theirs
        classes, names = [], []
        for i in range(r.randint(2, 3)):
            c = 'B%d' % i
            body = self.constructors(c, r.randint(2, 5), '')
            body = [b.replace(' { v', ' { this->v', 1) for b in body]
            body.append('%s() { this->v = 5; ev(21, 5); }' % c)  # (without one, clang says only in the body of an inherited constructor that it is deleted)
            if r.random() < .5: body.append('~%s() { ev(22, v); }' % c)
            if r.random() < .15: body.append('virtual int f() { return v; }')
            tail = ''.join(' ' + m for m in self.members(i + 1) if 'this' not in m)
            if r.random() < .3:
                classes.append('template <class X> struct T%d { int v; X x{};%s %s };' % (i, tail, ' '.join(body).replace('%s(' % c, 'T%d(' % i)))
                classes.append('using %s = T%d<%s>;' % (c, i, r.choice(['int', 'char', 'M'])))
                names.append((c, 'T%d' % i))
            else:
                classes.append('struct %s { int v;%s %s };' % (c, tail, ' '.join(body)))
                names.append((c, c))
        tests = []
        for i in range(r.randint(3, 5)):
            c = 'D%d' % i
            bases = r.sample(names, r.choice([1, 1, 1, 2]))
            if len(bases) > 1 and self.shared(bases, bases[0]): bases = bases[:1]  # (not a base that is there a second time)
            virtual = [r.random() < .2 for _ in bases]
            self.above[c] = {b[0] for b in bases}.union(*(self.above.get(b[0], set()) for b in bases))
            uses = [b for b in bases if r.random() < .9] or bases[:1]
            below = ', '.join(('virtual ' if v else '') + b[0] for b, v in zip(bases, virtual))
            body = ['using %s::%s;' % u for u in uses]
            if r.random() < .5: body.insert(0, 'int v = %d;' % (100 + i))
            else: body.insert(0, 'using %s::v;' % bases[0][0])
            body += self.members(i + 4)
            own = [x for x in self.constructors(c, r.choice([0, 0, 0, 1, 2]), '')] if 'int v' in body[0] else []
            if own and r.random() < .5: own.append('%s() { ev(23, 1); }' % c)
            body += own
            if r.random() < .3: body.append('~%s() { ev(24, %d); }' % (c, i))
            if r.random() < .25:
                classes.append('template <class X> struct U%d : %s { %s };' % (i, below, ' '.join(body).replace('%s(' % c, 'U%d(' % i)))
                classes.append('using %s = U%d<%s>;' % (c, i, r.choice(['int', 'M'])))
                names.append((c, 'U%d' % i))
            else:
                classes.append('struct %s : %s { %s };' % (c, below, ' '.join(body)))
                names.append((c, c))
            tests.append(c)
        out = [PRE] + classes
        out.append('inline void told(const char* how) { printf("%s%u/%d ", how, h % 100000, live); h = 7; }')
        out.append('template <class T> struct Agg { T t; int k; }; template <class T> int by(T t) { return t.v; } template <class T> int cr(const T& t) { return t.v; }')
        out.append('template <class T> void ways() { M lm(1); const M cm(2); W w{3}; int li = 4; (void)lm, (void)cm, (void)w, (void)li; h = 7;')
        ways = [('T x(%s); ev(40, x.v);', 'T(%s)', 'a'), ('T x{%s}; ev(41, x.v);', 'T{%s}', 'b'), ('ev(42, by<T>({%s}));', 'by<T>({%s})', 'c'), ('T* p = new T(%s); ev(43, p->v); delete p;', 'new T(%s)', 'd'),
                ('ev(44, cr<T>({%s}));', 'cr<T>({%s})', 'e'), ('Agg<T> g{{%s}, 1}; ev(45, g.t.v);', 'Agg<T>{{%s}, 1}', 'f'), ('ev(46, by<T>(%s));', 'by<T>(%s)', 'g'), ('T x = %s; ev(47, x.v);', 'cr<T>(%s)', 'i')]
        for a in ARGS:
            out.append('    printf("| %s: ");' % a.replace('"', '').replace('%', ''))
            for run, asked, name in r.sample(ways, 4):
                if name in 'agid' and a == '' or name in 'gi' and (',' in a and a[0] != '{' and a[0] != 'P' or a == ''): continue
                if name in 'adgi' and a in ('{1, 2}', '{}') and name == 'i': continue
                out.append('    if constexpr (requires { %s; }) { { %s } told("%s"); } else printf("- ");' % (asked % a, run % a, name))
        out.append('    printf("%d%d%d%d%d%d\\n", __is_constructible(T), __is_constructible(T, int), __is_nothrow_constructible(T, int), __is_constructible(T, M), __is_convertible_to(int, T), __is_trivially_constructible(T, double)); }')
        out.append('int run() { %s return live; }' % ' '.join('printf("%s: "); ways<%s>();' % (t, t) for t in tests))
        return '\n'.join(out)


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for k in range(first, first + count): print('%%%% s%d\n%s' % (k, Gen(k).program()))
