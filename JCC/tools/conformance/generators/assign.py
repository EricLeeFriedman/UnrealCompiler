# Random class chains: operator= by value, by reference or given at each level, conversions through __super,
# "&K::operator=", "->*" of classes.
import random, sys
seed, count = int(sys.argv[1]), int(sys.argv[2])
for case in range(count):
    r = random.Random(seed * 100000 + case)
    n = r.randint(2, 4)
    print('%%%% s%d_%d' % (seed, case))
    print('static int trace = 0;')
    virtual_base = False
    for i in range(n):
        base = '' if i == 0 else ' : %sB%d' % ('virtual ' if virtual_base and i == 1 else '', i - 1)
        extra = ' , Side%d' % i if i and r.random() < 0.2 else ''
        if extra:
            print('struct Side%d { int s%d = %d; };' % (i, i, r.randint(1, 9)))
        print('struct B%d%s%s {' % (i, base, extra))
        print('    int m%d = %d;' % (i, r.randint(1, 9)))
        if r.random() < 0.2:
            print('    int& self() { return m%d; }' % i)
        kind = r.choice(['value', 'ref', 'move', 'none', 'none', 'int'])
        if kind == 'value':
            print('    B%d& operator=(B%d o) { trace = trace * 7 + %d; m%d = o.m%d + 1; return *this; }' % (i, i, i + 1, i, i))
        elif kind == 'ref':
            print('    B%d& operator=(const B%d& o) { trace = trace * 7 + %d; m%d = o.m%d + 2; return *this; }' % (i, i, i + 2, i, i))
        elif kind == 'move':
            print('    B%d& operator=(const B%d& o) { trace = trace * 5 + %d; m%d = o.m%d + 3; return *this; }' % (i, i, i + 3, i, i))
            print('    B%d& operator=(B%d&& o) { trace = trace * 5 + %d; m%d = o.m%d + 4; return *this; }' % (i, i, i + 4, i, i))
        elif kind == 'int':
            print('    B%d& operator=(int v) { trace = trace * 3 + %d; m%d = v; return *this; }' % (i, i + 1, i))
        if i == 0:
            print('    operator int() const { return m0 * 3 + 1; }')
        elif r.random() < 0.6:
            sup = r.choice(['__super::operator int()', 'B%d::operator int()' % (i - 1), 'static_cast<const B%d&>(*this).operator int()' % (i - 1)])
            print('    operator int() const { return %s * 2 + m%d; }' % (sup, i))
        print('};')
    top = n - 1
    print('struct P { B%d* p; int& operator->*(int B%d::*pm) { return p->*pm; } };' % (top, top))
    print('struct C { B%d* p; operator B%d*() const { return p; } };' % (top, top))
    # (What converts to a class derived from the top one, or from one of its bases.)
    print('struct D : B%d { D() { this->m0 = %d; } };' % (top, r.randint(30, 60)))
    print('struct WL { D d; operator D&() { return d; } };')
    print('struct WC { D d; operator const D&() const { return d; } };')
    print('struct WR { D d; operator D&&() { return static_cast<D&&>(d); } };')
    print('struct WV { operator D() const { trace = trace * 3 + 2; return D(); } };')
    print('template <class A, class M> concept Arrow = requires(A a, M m) { a->*m; };')
    print('int run() {')
    print('    B%d x{}; B%d y{};' % (top, top))
    for i in range(n):
        print('    y.m%d = %d;' % (i, r.randint(10, 30)))
    print('    int r = 0;')
    for step in range(r.randint(3, 7)):
        k = r.choice(['copy', 'move', 'ptr', 'ptrmove', 'conv', 'arrow', 'ask', 'chain', 'from', 'from', 'base'])
        if k == 'from':
            w = r.choice(['WL', 'WC', 'WR', 'WV'])
            lhs = r.choice(['x', 'static_cast<B%d&>(x)' % r.randrange(n), '(&x)->operator='])
            rhs = r.choice(['w%d', 'static_cast<%s&&>(w%%d)' % w, '%s()' % w]) 
            rhs = rhs % step if '%d' in rhs else rhs
            if lhs.endswith('operator='):
                print('    { %s w%d; %s(%s); }' % (w, step, lhs, rhs))
            else:
                print('    { %s w%d; %s = %s; }' % (w, step, lhs, rhs))
        elif k == 'base':
            i = r.randrange(n)
            src = r.choice(['y', 'static_cast<B%d&&>(y)' % top, 'D()', 'B%d(y)' % i])
            print('    static_cast<B%d&>(x) = %s;' % (i, src))
        elif k == 'copy':
            print('    x = y;')
        elif k == 'move':
            print('    x = static_cast<B%d&&>(y);' % top)
        elif k == 'ptr':
            print('    { B%d& (B%d::*f%d)(const B%d&) = &B%d::operator=; (x.*f%d)(y); }' % (top, top, step, top, top, step))
        elif k == 'ptrmove':
            print('    { auto f%d = static_cast<B%d& (B%d::*)(const B%d&)>(&B%d::operator=); (x.*f%d)(y); }' % (step, top, top, top, top, step))
        elif k == 'conv':
            print('    r = r * 11 + static_cast<int>(%s);' % r.choice(['x', 'y']))
        elif k == 'arrow':
            i = r.randrange(n)
            how = r.choice(['P{&x}', 'C{&x}'])
            print('    { int B%d::*pm%d = &B%d::m%d; auto w%d = %s; r = r * 13 + (w%d->*pm%d); }' % (top, step, top, i, step, how, step, step))
        elif k == 'ask':
            a = r.choice(['P', 'C', 'B%d*' % top, 'B%d' % top, 'int'])
            m = r.choice(['int B%d::*' % top, 'int'])
            print('    r = r * 2 + Arrow<%s, %s>;' % (a, m))
        else:
            i = r.randrange(n)
            print('    static_cast<B%d&>(x).m%d += y.m%d;' % (i, i, i))
    for i in range(n):
        print('    r = r * 31 + static_cast<B%d&>(x).m%d;' % (i, i))
    print('    int t = trace; trace = 0;')
    print('    return r * 17 + t;')
    print('}')
