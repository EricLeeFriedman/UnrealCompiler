# several_bases.py SEED COUNT: classes made from two to four bases that are instances of the same templates, whose functions, operators and
# constructors using-declarations bring together, one by one ("using B<int>::f;") or as a pack ("using T::f...;"): which base's is called, on
# which part of the object, and what "T::v", "this->T::v" and casts to a base name. In a constant and as the program runs.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<int N> inline constexpr int constant = N;  // (which only a constant can be given to)
constexpr int mix(int a, int b) { return static_cast<int>((a * 31u + b * 7u + 3u) % 100003u); }
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, static_cast<int>(t))), ...); return r; }
template<class T> inline constexpr int id = 1; template<> inline constexpr int id<char> = 2; template<> inline constexpr int id<short> = 3; template<> inline constexpr int id<int> = 4;
template<> inline constexpr int id<long long> = 5; template<> inline constexpr int id<double> = 6; template<class T> inline constexpr int id<T*> = 10 + id<T>;
enum class E { e0, e1 }; template<> inline constexpr int id<E> = 7; struct K { int k = 4; }; template<> inline constexpr int id<K> = 8;
'''
TYPES = {'char': "'c'", 'short': 'static_cast<short>(4)', 'int': '5', 'long long': '6LL', 'double': '7.5', 'int*': 'static_cast<int*>(nullptr)', 'char*': 'static_cast<char*>(nullptr)', 'E': 'E::e1', 'K': 'K{}'}


class Gen:
    def __init__(self, r):
        self.r, self.k = r, 0

    def id(self, c):
        self.k += 1
        return '%s%d' % (c, self.k)

    # A class template of one type: each function's body tells the class it is of and reads the object it is called on.
    def base(self):
        r = self.r
        n = self.id('B')
        self.ctors[n] = r.random() < .6
        self.has[n] = []

        def body(name):
            m = []
            told = 'v * %d + id<N> * %d' % (r.randint(2, 9), r.randint(20, 90))
            a = r.choice(['N', 'N', 'const N&', 'N&&']) if name != 'operator()' else 'N'
            if name == 'f':
                m.append('constexpr int f(%s) const { return %s; }' % (a, told))
                if r.random() < .4: m.append('constexpr int f(%s) { ++v; return %s + 1; }' % (a, told))
            if name == 'g': m.append('constexpr int g(N a, int b = id<N>) { v += b; return %s + b; }' % told)
            if name == 'h': m.append('template<class V> constexpr int h(N, V x) const { return %s + id<V>; }' % told)
            if name == 'operator()': m.append('constexpr int operator()(%s) %s{ return %s; }' % (a, self.call, told))
            if name == 'operator+': m.append('constexpr int operator+(%s) const { return %s; }' % (a, told))
            if name == 'operator[]': m.append('constexpr int& operator[](%s) { return v; }' % a)
            if name == 'u': m.append('static constexpr int u(N) { return id<N> * 3; }')
            if name == 'w': m.append('constexpr int w(N x) { return p(x) + 1; } constexpr virtual int p(N) const { return %s; }' % told)
            self.has[n].append(name)
            return ' '.join(m)
        fs = r.sample(['f', 'f', 'g', 'h', 'operator()', 'operator+', 'operator[]', 'u', 'w'], r.randint(2, 5))
        fs = [body(f) for f in dict.fromkeys(fs)]
        c = 'constexpr %s() = default; constexpr %s%s(N) : v(id<N> * 100) {} ' % (n, r.choice(['', 'explicit ']), n) if self.ctors[n] else ''
        s = 'template<class N> struct %s { int v = id<N>; %s%s };' % (n, c, ' '.join(fs))
        if r.random() < .3:
            s += ' template<class O> struct %s<O*> { using N = O*; int o = 9; int v = id<N> + 50; %s%s };' % (n, c, ' '.join(fs))
        return n, s

    def use(self, c, names, obj):
        r = self.r
        bases = self.bases[c]
        out = []
        for _ in range(r.randint(2, 6)):
            b, t = r.choice(bases)
            f = r.choice(names) if names else 'v'
            whole = '%s<%s>' % (b, t)
            if f != 'v' and f not in self.has[b]: f = 'v'
            a = TYPES[t]
            q = r.random() < .2
            if f == 'v':
                out.append('%s.%s::v' % (obj, whole) if r.random() < .5 else r.choice(['static_cast<%s&>(%s).v' % (whole, obj), 'static_cast<%s*>(&%s)->v' % (whole, obj), '(%s.*(&%s::v))' % (obj, whole)]))
            elif f in 'fgw': out.append('%s.%s%s(%s)' % (obj, whole + '::' if q else '', f, a))
            elif f == 'h': out.append('%s.h(%s, %s)' % (obj, a, r.choice(list(TYPES.values()))))
            elif f == 'operator()': out.append('%s(%s)' % (obj, a))
            elif f == 'operator+': out.append('(%s + %s)' % (obj, a))
            elif f == 'operator[]': out.append('(%s[%s] += 3)' % (obj, a))
            elif f == 'u': out.append(r.choice(['%s.u(%s)' % (obj, a), '%s::u(%s)' % (c, a)]))
        return out

    def case(self):
        r = self.r
        self.bases, self.has, self.ctors, self.call = {}, {}, {}, r.choice(['const ', ''])
        out, uses = [], []
        temps = []
        for _ in range(r.choice([1, 1, 2])):
            n, s = self.base()
            temps.append(n)
            out.append(s)
        for _ in range(r.randint(2, 3)):
            c = self.id('S')
            ts = r.sample(list(TYPES), r.randint(2, 4))
            bs = [(r.choice(temps), t) for t in ts]
            common = [f for f in self.has[bs[0][0]] if all(f in self.has[b] for b, _ in bs)]
            all_ctors = all(self.ctors[b] for b, _ in bs)
            inherit = all_ctors and r.random() < .7
            self.bases[c] = bs
            members = 'int own = %d; ' % r.randint(1, 9)
            pack = r.random() < .6
            whole = ['%s<%s>' % b for b in bs]
            if pack:
                using = ''.join('using T::%s...; ' % f for f in common)
                fold = r.choice(['(T::v + ... + 0)', '(this->T::v + ... + 0)', '((*this).T::v + ... + 0)', '(static_cast<const T&>(*this).v + ... + 0)', '(static_cast<const T*>(this)->v + ... + 0)', 'sum(T::v...)'])
                members += 'constexpr int all() const { return %s; } constexpr void set() { %s; } ' % (fold, r.choice(['((T::v += 2), ...)', '((this->T::v *= 3), ...)', '(++static_cast<T&>(*this).v, ...)']))
                head = 'template<class... T> struct %s_ : T... { ' % c
                make = 'using %s = %s_<%s>;' % (c, c, ', '.join(whole))
                if inherit and len(set(b for b, _ in bs)) == 1:
                    b = bs[0][0]
                    head = 'template<class... N> struct %s_ : %s<N>... { using %s<N>::%s...; ' % (c, b, b, b)
                    using = ''.join('using %s<N>::%s...; ' % (b, f) for f in common)
                    members = 'int own = 3; constexpr int all() const { return (%s<N>::v + ... + 0); } constexpr void set() { ((%s<N>::v += 2), ...); } ' % (b, b)
                    make = 'using %s = %s_<%s>;' % (c, c, ', '.join(ts))
                else: inherit = False
            else:
                tmpl = r.random() < .5
                names = ['A%d' % i for i in range(len(bs))] if tmpl else whole
                using = ''.join('using %s::%s; ' % (n, f) for f in common for n in names)
                if inherit and not tmpl: using += ''.join('using %s::%s; ' % (w, b) for w, (b, _) in zip(whole, bs))
                else: inherit = False
                q = r.choice(['%s::v', 'this->%s::v', '(*this).%s::v', 'static_cast<const %s&>(*this).v', 'static_cast<const %s*>(this)->v'])
                members += 'constexpr int all() const { return %s; } constexpr void set() { %s += 5; } ' % (' + '.join('%d * %s' % (i + 2, q % n) for i, n in enumerate(names)), r.choice(['%s::v', 'this->%s::v']) % r.choice(names))
                head = ('template<%s> ' % ', '.join('class ' + n for n in names) if tmpl else '') + 'struct %s%s : %s { ' % (c, '_' if tmpl else '', ', '.join(names))
                make = 'using %s = %s_<%s>;' % (c, c, ', '.join(whole)) if tmpl else ''
            r1 = head + using + members + '};'
            out.append(r1 + ' ' + make)
            f = self.id('f')
            init = '%s s(%s);' % (c, TYPES[r.choice(ts)]) if inherit and r.random() < .7 else '%s s;' % c
            s = '  %s int t = s.own;\n' % init
            for _ in range(r.randint(2, 4)):
                s += ''.join('  t = sum(t, %s);\n' % u for u in self.use(c, common, 's'))
                if r.random() < .5: s += '  s.set(); t = sum(t, s.all());\n'
            if r.random() < .4:
                d = self.id('D')
                out.append('struct %s : %s { %sint z = 1; constexpr int mine() { return %s; } };' % (d, c, ''.join('using %s::%s; ' % (c, f_) for f_ in common), 'all() + z'))
                self.bases[d] = bs
                s += '  %s d; t = sum(t, d.mine());\n' % d + ''.join('  t = sum(t, %s);\n' % u for u in self.use(d, common, 'd'))
            out.append('constexpr int %s(bool b) {\n%s  return sum(t, s.all());\n}' % (f, s))
            both = ['printf("%%d ", constant<(%s(true))>);' % f, 'printf("%%d ", %s(false));' % f]
            if r.random() < .5: both.reverse()
            uses += both
        return PRE + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(uses) + '\n  printf("\\n"); return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('sb%d.%d' % (seed, i))).case())
