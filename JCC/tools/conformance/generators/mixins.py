# mixins.py SEED COUNT: class templates made of policies and mixins. Variadic bases, CRTP, hidden friends, static members of templates, members and
# member templates defined outside their classes, nested classes and aliases of bases, partial specializations that derive from the primary's
# instances, conversions and operators that come from a base; asked by value through objects, references to bases, pointers and generic functions.
import random
import sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> struct Tag { using type = T; static constexpr int id = int(sizeof(T)) * 3 + 1; };
template <class... T> struct List { static constexpr int count = sizeof...(T); };
struct Empty {};
template <class T> int show(const T& t) { if constexpr (requires { t.name(); }) return t.name(); else return -int(sizeof(T)); }
'''


class Gen:
    def __init__(self, r):
        self.r = r
        self.names = []

    def mixin(self, k):
        """A mixin M`k`<D, T>: CRTP over D, a parameter T. What it gives: a function m`k`(x), and some others."""
        r = self.r
        members, outside, gives = [], [], ['m%d(%%s)' % k]
        name = 'M%d' % k
        head = 'template <class D, class T>'
        body = r.choice(['self().base() + x * int(sizeof(T))', 'D::scale * x + %d' % k, 'self().base() * %d + Tag<T>::id + x' % (k + 2),
                         'x + typename D::number(%d)' % (k + 300), 'count_() + x'])
        if 'count_' in body:
            members.append('static int count_() { static int n = %d; return ++n; }' % k)
        style = r.randint(0, 3)
        if style == 0:
            members.append('int m%d(int x) const { return %s; }' % (k, body))
        elif style == 1:
            members.append('int m%d(int x) const;' % k)
            outside.append('%s int %s<D, T>::m%d(int x) const { return %s; }' % (head, name, k, body))
        elif style == 2:
            members.append('template <class U> int m%d(U x) const;' % k)
            outside.append('%s template <class U> int %s<D, T>::m%d(U x) const { return %s + int(sizeof(U)); }' % (head, name, k, body))
        else:
            members.append('auto m%d(auto x) const { return %s; }' % (k, body))
        members.append('const D& self() const { return static_cast<const D&>(*this); }')
        if r.random() < .4:
            members.append('friend int hid%d(const D& d, int x) { return d.base() - x * %d; }' % (k, k + 2))
            gives.append('hid%d(@, %%s)' % k)
        if r.random() < .3:
            members.append('friend int operator%s(const D& d, Tag<T>) { return d.base() * %d; }' % ('+-*/%'[k % 5], k + 5))
            gives.append('(@ %s Tag<%s>{})' % ('+-*/%'[k % 5], '$'))
        if r.random() < .4:
            members.append('static inline int sv%d = Tag<T>::id + D::scale;' % k if r.random() < .5 else 'static int sv%d;' % k)
            if 'inline' not in members[-1]:
                outside.append('%s int %s<D, T>::sv%d = int(sizeof(T)) * %d;' % (head, name, k, k + 4))
            gives.append('(@.sv%d += %%s)' % k)
        if r.random() < .3:
            members.append('struct In%d { T t; int get() const; D* up = nullptr; };' % k)
            outside.append('%s int %s<D, T>::In%d::get() const { return int(t) + %d + D::scale; }' % (head, name, k, k))
            gives.append('~In%d{%s}.get()' % (k, r.choice(['1', '2'])))
        if r.random() < .3:
            members.append('operator Tag<List<T, D>>() const { return {}; }' if r.random() < .3 else 'explicit operator bool() const { return self().base() > %d; }' % r.randint(0, 20))
            if 'explicit' in members[-1]:
                gives.append('(@ ? 5 : 6)')
        if r.random() < .25:
            members.append('enum : %s { en%d = %d + int(sizeof(T)) };' % (r.choice(['int', 'char', 'short']), k, k))
            gives.append('int(@.en%d)' % k)
        if r.random() < .25:
            members.append('template <int N, class U = T> static constexpr int tv%d = N * int(sizeof(U)) + Tag<T>::id;' % k)
            gives.append('@.template tv%d<%d>' % (k, r.randint(1, 4)))
        if r.random() < .25:
            members.append('template <class U> struct Re%d { using type = %s<D, U>; static int v() { return int(sizeof(U)) * 2; } };' % (k, name) + '\n    template <class U> struct Re%d<U*> : Re%d<U> { static int w() { return %d; } };' % (k, k, k))
            gives.append('~template Re%d<short*>::v()' % k)
        r.shuffle(members)
        text = '%s struct %s%s {\n    %s\n};\n%s' % (head, name, r.choice(['', '', ' : Empty']), '\n    '.join(members), ''.join(o + '\n' for o in outside))
        return text, gives

    def program(self):
        r = self.r
        count = r.randint(2, 4)
        text, gives = PRE, []
        for k in range(count):
            t, g = self.mixin(k)
            text += t
            gives.append(g)
        tys = ['int', 'char', 'long long', 'short', 'unsigned char']
        asks = []
        # The classes made of them: written out, variadic over templates, or a template of their own.
        for c in range(r.randint(2, 3)):
            used = sorted(r.sample(range(count), r.randint(1, count)))
            r.shuffle(used)
            own = r.choice(tys)
            number = r.choice(tys)
            inside = 'static constexpr int scale = %d; using number = %s; int b = %d; int base() const { return b; } int name() const { return %d; }' % (r.randint(1, 5), number, r.randint(1, 30), c + 40)
            name = 'C%d' % c
            kind = r.randint(0, 3)
            brings = ''
            args = {}
            if kind == 0:
                args = {k: r.choice(tys) for k in used}
                text += 'struct %s : %s { %s };\n' % (name, ', '.join('M%d<%s, %s>' % (k, name, args[k]) for k in used), inside)
                self_type = name
            elif kind == 1:
                args = {k: own for k in used}
                text += 'template <class T> struct %s : %s { %s };\n' % (name, ', '.join('M%d<%s<T>, T>' % (k, name) for k in used), inside)
                self_type = '%s<%s>' % (name, own)
            elif kind == 2:
                args = {k: own for k in used}
                text += 'template <class T, template <class, class> class... M> struct %s : M<%s<T, M...>, T>... { %s };\n' % (name, name, inside)
                self_type = '%s<%s, %s>' % (name, own, ', '.join('M%d' % k for k in used))
            else:
                args = {k: own for k in used}
                text += 'template <class T, int N> struct %s;\ntemplate <class T> struct %s<T, 0> : %s { %s };\n' % (
                    name, name, ', '.join('M%d<%s<T, 0>, T>' % (k, name) for k in used), inside)
                text += 'template <class T, int N> struct %s : %s<T, N - 1> { int name() const { return N + %s<T, N - 1>::name(); } };\n' % (name, name, name)
                self_type = '%s<%s, %d>' % (name, own, r.randint(0, 2))
            text += 'inline %s o%d%s;\n' % (self_type, c, '{}' if r.random() < .5 else '')
            for k in r.sample(used, len(used)):
                for give in r.sample(gives[k], min(len(gives[k]), 3)):
                    arg = r.choice(['1', "'b'", '2', '(short)3'])
                    give = give.replace('%s', arg).replace('$', args[k])
                    obj = r.choice(['o%d' % c, '(*&o%d)' % c, '%s{}' % self_type])
                    if '.sv' in give:
                        obj = 'o%d' % c
                    if give.startswith('~template'):
                        ask = 'decltype(o%d)::%s' % (c, give[1:])
                    elif give.startswith('~'):
                        ask = 'typename decltype(o%d)::%s' % (c, give[1:]) if r.random() < .5 else 'decltype(o%d)::%s' % (c, give[1:])
                    elif '@' in give:
                        ask = give.replace('@', obj)
                    elif r.random() < .3:
                        ask = '[](const auto& o) { return o.%s; }(%s)' % (give, obj)
                    else:
                        ask = '%s.%s' % (obj, give)
                    asks.append(ask)
            asks += ['show(o%d)' % c, 'int(sizeof(o%d))' % c]
        return text + 'int run() {\n' + ''.join('    printf("%%d\\n", int(%s));\n' % a for a in asks) + '    return 0;\n}'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('mixins %d %d' % (seed, i))).program())
