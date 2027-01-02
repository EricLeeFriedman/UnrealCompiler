# members_brought.py SEED COUNT: members and member templates that using-declarations bring from one or two bases, beside the class's own, in
# class templates: parameters that name the classes' own arguments, packs, requires-clauses and concepts that ask about those, static members
# and const ones. Which one a call takes, or that it is ambiguous or takes none, is the answer.
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> concept big = sizeof(T) > 2;
template <class T> concept big4 = big<T> && (sizeof(T) < 5);
template <class T> struct W { T t; };
template <class T> struct Id { using type = T; };
template <class T> T&& dv();
template <int V> struct N { static constexpr int v = V; };
'''
PARAMS = ['T', 'const T&', 'T&&', 'T*', 'W<T>', 'const W<T>&', 'const A&', 'A', 'W<A>', 'const W<A>&', 'typename Id<A>::type', 'A*', 'U', 'const U&', 'U*', 'int']
LAST = ['...', 'X...', 'const X&...', 'W<X>...']
ARGS = ['int', 'char', 'long long', 'W<int>']


class Gen:
    def __init__(self, r):
        self.r = r

    def clause(self, names):
        """What a requires-clause asks, of the function's parameters `names` or of the class's."""
        options = [form % n for n in names for form in ('big<%s>', 'big4<%s>', '(sizeof(%s) > 2)')] + ['big<A>', '(sizeof(A) == 4)', 'big<W<A>>', 'big<int>']
        return ' && '.join(self.r.sample(options, self.r.choice([1, 1, 2])))

    def member(self, number, before):
        r = self.r
        params = [r.choice(PARAMS) for _ in range(r.randint(1, 3))]
        if r.random() < .25:
            params[-1] = r.choice(LAST)
        listed = ', '.join(params)
        key = listed.replace('typename Id<A>::type', 'A').replace('...', '.')
        if key in before:
            return ''
        before.add(key)
        heads = [r.choice(['class ', 'class ', 'class ', 'big ', 'big4 ']) + n for n in 'TU' if n in listed]
        names = [h.split()[-1] for h in heads]
        if 'X' in listed:
            heads.append(r.choice(['class... ', 'class... ', 'big... ']) + 'X')
        leading = trailing = ''
        if r.random() < .45:
            if heads and r.random() < .5:
                leading = ' requires ' + self.clause(names)
            else:
                trailing = ' requires ' + self.clause(names)
        static, const = r.choice([('static ', ''), ('', ''), ('', ' const')])
        head = 'template <%s>%s ' % (', '.join(heads), leading) if heads else ''
        return '    %s%sN<%d> f(%s)%s%s;\n' % (head, static, number, listed, const, trailing)

    def program(self):
        r = self.r
        text = PRE
        bases = []
        for b in range(r.randint(1, 2)):
            before = set()
            text += 'template <class A> struct B%d {\n%s};\n' % (b, ''.join(self.member((b + 1) * 10 + i, before) for i in range(r.randint(1, 2))))
            bases.append('B%d<%s>' % (b, r.choice(['A', 'A', 'A', 'W<A>', 'int'])))
        before = set()
        own = ''.join(self.member(i + 1, before) for i in range(r.randint(1, 3)))
        text += 'template <class A> struct D : %s {\n%s%s};\n' % (', '.join(bases), ''.join('    using %s::f;\n' % b for b in bases), own)
        arg = r.choice(ARGS)
        given = ['1', "'c'", '2LL', 'W<int>{}', 'W<char>{}', 'dv<%s>()', 'dv<const %s&>()', 'dv<%s&>()', 'dv<W<%s>>()', 'dv<%s*>()', 'dv<const char*>()']
        count = 12
        for k in range(count):
            args = ', '.join(g % arg if '%s' in g else g for g in (r.choice(given) for _ in range(r.randint(1, 3))))
            call = '%s(%s)' % (r.choice(['dv<Q&>().f', 'dv<Q&>().f', 'dv<const Q&>().f', 'Q::f']), args)
            text += 'template <class Q> constexpr int q%d() { if constexpr (requires { %s; }) return decltype(%s)::v; else return 0; }\n' % (k, call, call)
        calls = ', '.join('q%d<D<%s>>()' % (k, arg) for k in range(count))
        return text + 'int run() {\n    printf("%s\\n", %s);\n    return 0;\n}' % (' '.join(['%d'] * count), calls)


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('members_brought %d %d' % (seed, i))).program())
