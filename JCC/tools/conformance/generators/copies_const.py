# copies_const.py SEED COUNT: what a lambda sees what it captured as: const or not, copied, referred to, made by an init capture or a copy of
# *this, in lambdas in lambdas that are mutable or not. Every use tells whether it is const: members with and without const, overloaded
# functions and operators, conversions, references, pointers and bindings declared from it, loops over it. Each function is called as the
# program runs and in a constant.
import random, sys

PRE = r'''
extern "C" int printf(const char*, ...);
template<int N> inline constexpr int constant = N;  // (which only a constant can be given to)
template<class T> inline constexpr int kind = 1; template<class T> inline constexpr int kind<const T> = 10 + kind<T>; template<class T> inline constexpr int kind<T&> = 100 + kind<T>;
template<class T> inline constexpr int kind<T&&> = 200 + kind<T>; template<class T> inline constexpr int kind<T*> = 400 + kind<T>;
constexpr int mix(int a, int b) { return (a * 31 + b * 7 + 3) % 100003; }
template<class... T> constexpr int sum(const T&... t) { int r = 7; ((r = mix(r, static_cast<int>(t))), ...); return r; }
template<class T> constexpr int h(T&) { return 1; } template<class T> constexpr int h(const T&) { return 2; } template<class T> constexpr int h(T*) { return 3; } template<class T> constexpr int h(const T*) { return 4; }
struct Q { int n; int d[2] = {4, 5}; mutable int m = 6; constexpr int get() { return 11; } constexpr int get() const { return 12; } template<class T> constexpr int tget(T) { return 13; } template<class T> constexpr int tget(T) const { return 14; }
  constexpr int operator()(int) { return 15; } constexpr int operator()(int) const { return 16; } constexpr int operator[](int) & { return 17; } constexpr int operator[](int) const& { return 18; }
  constexpr operator int() { return 19; } constexpr operator int() const { return 20; } constexpr int operator+(int) { return 21; } constexpr int operator+(int) const { return 22; } constexpr int operator-() { return 23; } constexpr int operator-() const { return 24; }
  constexpr int* begin() { return d; } constexpr const int* begin() const { return d + 1; } constexpr int* end() { return d + 2; } constexpr const int* end() const { return d + 2; } constexpr Q* operator->() { return this; } constexpr const Q* operator->() const { return this; } };
constexpr int free(Q&) { return 31; } constexpr int free(const Q&) { return 32; } constexpr int free(int&) { return 33; } constexpr int free(const int&) { return 34; }
constexpr int operator%(Q&, int) { return 35; } constexpr int operator%(const Q&, int) { return 36; }
struct W { int i; int j[2]; };
'''


class Gen:
    def __init__(self, r):
        self.r, self.k = r, 0

    def id(self, c):
        self.k += 1
        return '%s%d' % (c, self.k)

    # Statements that add to `t` what `x` of type `ty` is seen as.
    def use(self, x, ty, depth=0):
        r = self.r
        v = self.id('v')
        any_ = ['t = sum(t, h(%s));' % x, 't = sum(t, kind<decltype((%s))>);' % x, 't = sum(t, h(&%s));' % x, 't = sum(t, kind<decltype(&%s)>);' % x, 't = sum(t, kind<decltype(%s)>);' % x]
        if depth < 2:
            any_ += ['{ auto& %s = %s; %s }' % (v, x, self.use(v, ty, depth + 1)), '{ auto&& %s = %s; %s }' % (v, x, self.use(v, ty, depth + 1)), '{ decltype(auto) %s = (%s); %s }' % (v, x, self.use(v, ty, depth + 1)),
                     '{ auto* %s = &%s; %s }' % (v, x, self.use('(*%s)' % v, ty, depth + 1)), '{ auto& %s = t > 5 ? %s : %s; %s }' % (v, x, x, self.use(v, ty, depth + 1)),
                     '{ auto %s = %s; %s }' % (v, x, self.use(v, ty, depth + 1)) if ty != 'arr' else 't = sum(t, %s[1]);' % x]
        own = {'int': ['t = sum(t, free(%s));' % x, 't = sum(t, %s);' % x],
               'Q': ['t = sum(t, %s);' % e.replace('@', x) for e in ('@.get()', '@.tget(1)', '@(1)', '@[1]', 'static_cast<int>(@)', '@ + 1', '-@', '@->get()', 'free(@)', '@ % 2', 'h(@.n)', 'h(@.m)', 'h(@.d)', 'h(@.d[1])', 'kind<decltype(@.get())>', '@.operator->()->get()')] +
                    ['for (auto& %s : %s) t = sum(t, %s, h(%s));' % (v, x, v, v), 'for (int %s : %s) t = sum(t, %s);' % (v, x, v), '{ int %s = %s; t = sum(t, %s); }' % (v, x, v), 'if (%s) t = sum(t, 3);' % x],
               'arr': ['for (auto& %s : %s) t = sum(t, %s, h(%s));' % (v, x, v, v), 't = sum(t, h(%s[1]));' % x, 't = sum(t, h(%s + 0));' % x, '{ auto& [%sa, %sb] = %s; t = sum(t, h(%sa), free(%sb)); }' % (v, v, x, v, v), '{ auto* %s = %s; t = sum(t, h(*%s)); }' % (v, x, v)],
               'W': ['t = sum(t, h(%s.i));' % x, 't = sum(t, h(%s.j[1]));' % x, '{ auto& [%sa, %sb] = %s; t = sum(t, h(%sa), h(%sb[0]), free(%sa)); }' % (v, v, x, v, v, v), 'for (auto& %s : %s.j) t = sum(t, h(%s));' % (v, x, v)]}[ty]
        return r.choice(any_ + own * 2)

    # A lambda called where it is written, in a place where `have` (name, type) is seen; `this_` whether a class's members are.
    def lam(self, have, depth, this_):
        r = self.r
        form = r.random()
        caps, inner, seen_this = [], [], this_
        if form < .25: caps, inner = ['='], list(have)
        elif form < .45: caps, inner = ['&'], list(have)
        else:
            for x, ty in have:
                if r.random() < .75: caps.append(r.choice(['', '', '&']) + x); inner.append((x, ty))
        if this_:
            if caps[:1] in (['='], ['&']) and r.random() < .5: pass
            elif r.random() < .8 or caps[:1] in (['='], ['&']):
                star = r.random() < .5
                caps.append('*this' if star else 'this')
            else: seen_this = False
        for x, ty in list(inner):
            if ty != 'arr' and r.random() < .25:
                y = self.id('y')
                caps.append('%s%s = %s' % (r.choice(['', '&']), y, x))
                inner.append((y, ty))
        auto = r.random() < .3
        s = '{ auto fn = [%s](%s)%s { int t = 0; ' % (', '.join(caps), 'auto z9' if auto else r.choice(['', 'int']), r.choice(['', '', ' mutable']))
        for _ in range(r.randint(1, 4)):
            if seen_this and r.random() < .5:
                x, ty = r.choice([('i', 'int'), ('q', 'Q'), ('w', 'W'), ('this->q', 'Q'), ('(*this).i', 'int'), ('own', None), ('this->own', None)])
                s += 't = sum(t, %s()); ' % x if ty is None else self.use(x, ty) + ' '
            elif inner: s += self.use(*r.choice(inner)) + ' '
        if depth < 3 and r.random() < .7: s += self.lam(inner, depth + 1, seen_this) + ' '
        return s + 'return t; }; t = sum(t, fn(%s)); }' % ('1' if auto or ') mutable' in s and '(int)' in s.split('{ int t')[0] or '(int)' in s.split('{ int t')[0] else '')

    def case(self):
        r = self.r
        out, uses = [], []
        for _ in range(3):
            f = self.id('f')
            have = r.sample([('a', 'int'), ('b', 'Q'), ('c', 'arr'), ('e', 'W'), ('u', 'Q')], r.randint(1, 4))
            tmpl = r.random() < .4
            param = '%s b' % ('T' if tmpl else 'Q')
            body = 'int t = 0; %sint c[2] = {a, 3}; %sW e = {a, {1, 2}}; const Q u = {a}; ' % (r.choice(['', '', 'const ']), r.choice(['', '', 'const ']))
            member = r.random() < .5
            for _ in range(2): body += self.lam(have, 0, member) + ' '
            head = ('template<class T> ' if tmpl else '') + 'constexpr int %s(int a, %s)' % (f, param)
            if member:
                m = self.id('M')
                const = r.choice(['', '', ' const'])
                out.append('struct %s { int i; Q q; W w; constexpr int own() { return 41; } constexpr int own() const { return 42; } %s%s { %sreturn t; } };' % (m, head, const, body))
                call = '%s{1, {2}, {3, {4, 5}}}.%s(3, Q{4})' % (m, f)
            else:
                out.append('%s { %sreturn t; }' % (head, body))
                call = '%s(3, Q{4})' % f
            both = ['printf("%%d ", constant<(%s)>);' % call, 'printf("%%d ", %s);' % call]
            if r.random() < .5: both.reverse()
            uses += both[:r.choice([1, 2, 2])]
        return PRE + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(uses) + '\n  printf("\\n"); return 0;\n}\n'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print('%%%% %d_%d' % (seed, i))
        print(Gen(random.Random('cc%d.%d' % (seed, i))).case())
