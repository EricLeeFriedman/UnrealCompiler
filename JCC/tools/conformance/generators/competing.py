# competing.py SEED COUNT: classes S with conversion functions of every kind (to T, to references to it, to its base, to a number, templates, constrained,
# explicit(...), with qualifiers) beside classes T with constructors of every kind (copies, S by each reference, templates, a std::initializer_list,
# a base's, a number): whether each way to make a T from an S is valid, and which functions it runs.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
namespace std { template <class T> class initializer_list { const T* b; const T* e; public: constexpr unsigned long long size() const { return e - b; } constexpr const T* begin() const { return b; } }; }
struct Tag {}; template <class T, class U> inline constexpr bool same = false; template <class T> inline constexpr bool same<T, T> = true; template <class T> T&& val() noexcept;
template <class T> constexpr T&& mv(T& t) { return static_cast<T&&>(t); } template <class T> constexpr const T& ac(T& t) { return t; } template <class T> concept Small = sizeof(T) <= 4; template <class T> concept Whole = __is_integral(T);
template <class T> struct Agg { T t; }; template <class T> struct Two { T t; int n; }; template <class T> int by(T t) { return t.id; } template <class T> int cr(const T& t) { return t.id; } template <class T> int rr(T&& t, int) { return t.id; }
template <class T> struct Id { using type = T; }; template <class T> using id_t = typename Id<T>::type; template <class T> int br(id_t<T>&& t) { return t.id; } template <class T> int lr(id_t<T>& t) { return t.id; }
'''


class Gen:
    def __init__(self, seed):
        self.r, self.n, self.after = random.Random(seed), 0, []

    def num(self):
        self.n += 1
        return self.n

    def explicit(self, p=.25):
        r = self.r
        if r.random() > p: return ''
        return r.choice(['explicit ', 'explicit ', 'explicit(true) ', 'explicit(false) '])

    def constructors(self, t, base, sources):
        r, out = self.r, []
        out.append('constexpr %s(Tag, int i) : %sid(i) {}' % (t, base + '(Tag{}, i), ' if base else ''))
        kinds = ['copy', 'move', 'number', 'pair', 'list', 'listT', 'listS', 'any', 'anyref', 'pack', 'constrained', 'S', 'S', 'S', 'S', 'base', 'default', 'wide', 'pointer']
        taken = set()
        for k in r.sample(kinds, r.randint(1, 5)):
            e, n = self.explicit(), self.num()
            if k == 'copy' and any('%s(const %s&)' % (t, t) in x for x in out): continue
            make = lambda params, value, e=e, head='', n=n: '%s%sconstexpr %s(%s) : id(%d%s) {}' % (head, e, t, params, n * 1000, value)
            if base: make = lambda params, value, e=e, head='', n=n: '%s%sconstexpr %s(%s) : %s(Tag{}, 1), id(%d%s) {}' % (head, e, t, params, base, n * 1000, value)
            one = {'copy': ['const %s& o' % t, ' + o.id', ''], 'move': ['%s&& o' % t, ' + o.id', ''], 'number': ['int i', ' + i', e], 'pair': ['int i, int j = 3', ' + i + j', e],
                   'list': ['std::initializer_list<int> l', ' + (int)l.size()', e], 'listT': ['std::initializer_list<%s> l' % t, ' + (int)l.size()', e],
                   'default': ['', '', e], 'wide': ['double d', ' + (int)d', e], 'pointer': ['const void* p', ' + (p != nullptr)', e]}.get(k)
            if k in ('S', 'listS'):
                s = r.choice(sources)
                form = r.choice(['%s o', 'const %s& o', '%s& o', '%s&& o', 'const %s&& o']) % s
                if (k, form) in taken: continue
                taken.add((k, form))
                one = [form, ' + o.tag', e] if k == 'S' else ['std::initializer_list<%s> l' % s, ' + (int)l.size()', e]
            elif k == 'base':
                if not base: continue
                one = [r.choice(['const %s& o', '%s&& o']) % base, ' + 7', e]
            if one:
                out.append(make(one[0], one[1], one[2]))
                if k in ('copy', 'move') and 'move' in (k,):
                    out.append('%s(const %s&) = %s;' % (t, t, r.choice(['default', 'default', 'delete']))) if not any(x.find('const %s& o' % t) >= 0 for x in out) else None
            elif k == 'any': out.append(make('U u', ' + (int)sizeof(U)', e, 'template <class U> requires (!same<U, %s>) ' % t))
            elif k == 'anyref': out.append(make('U&& u', ' + same<U, %s>' % r.choice(sources), e, 'template <class U> ' + r.choice(['', 'requires (!same<__remove_cvref(U), %s>) ' % t])))
            elif k == 'pack': out.append(make('const U&... u', ' + sizeof...(U)', e, 'template <class... U> requires (sizeof...(U) > 0) '))
            elif k == 'constrained': out.append(make('%s u' % r.choice(['const U&', 'U']), ' + (int)sizeof(U)', e, 'template <%s U> ' % r.choice(['Small', 'Whole'])))
        if not any('const %s&' % t in x for x in out): out.append('%s(const %s&) = default;' % (t, t))
        return out

    def conversions(self, s, targets):
        r, out, seen = self.r, [], set()
        for _ in range(r.randint(0, 4)):
            t, n = r.choice(targets), self.num()
            to = r.choice(['%s', '%s', '%s', 'const %s', '%s&', 'const %s&', '%s&&']) % t
            quals = r.choice(['', 'const', 'const', '&', 'const&', '&&'])
            e = self.explicit()
            kind = r.choice(['plain'] * 5 + ['number', 'template', 'constrained', 'auto'])
            if kind == 'number': to = r.choice(['int', 'double', 'bool', 'long long', 'char'])
            if kind in ('template', 'constrained'):
                if kind in seen: continue
                seen.add(kind)
                need = {'template': '', 'constrained': 'requires %s ' % r.choice(['Whole<U>', '(same<U, %s>)' % t, '(sizeof(U) >= 8)'])}[kind]
                out.append('template <class U> %s%sconstexpr operator %s() %s { if constexpr (Whole<U>) return U(%d); else if constexpr (requires { U(Tag{}, 1); }) return U(Tag{}, %d + tag); else return U(); }' % (need, e, 'U', quals, n, n * 1000))
                continue
            plain = [q for q in seen if q[0] == to]
            # (Overloads with a qualifier and without "&" cannot stand together.)
            if any(('&' in q[1]) != ('&' in quals) or q[1] == quals for q in plain): continue
            seen.add((to, quals))
            if kind == 'number': out.append('%sconstexpr operator %s() %s { return %s; }' % (e, to, quals, 'tag + %d' % n if to != 'bool' else 'true'))
            elif '&' in to: self.after.append('inline %s::operator %s() %s { static %s o(Tag{}, %d + tag); return static_cast<%s>(o); }' % (s, to, quals, t, n * 1000, to)), out.append('%soperator %s() %s;' % (e, to, quals))
            else: self.after.append('constexpr %s::operator %s() %s { return %s(Tag{}, %d + tag); }' % (s, to, quals, t, n * 1000)), out.append('%sconstexpr operator %s() %s;' % (e, to, quals))
        return out

    def program(self):
        r = self.r
        ns, nt = r.randint(2, 3), r.randint(1, 3)
        sources, targets = ['S%d' % i for i in range(ns)], ['T%d' % i for i in range(nt)]
        out = [PRE] + ['struct %s;' % x for x in sources + targets]
        bodies, late = [], []
        for i, t in enumerate(targets):
            base = targets[i - 1] if i and r.random() < .5 else ''
            bodies.append((t, base, ['int id;'] + [x for x in self.constructors(t, base, sources) if x]))
        for i, s in enumerate(sources):
            base = sources[i - 1] if i and r.random() < .35 else ''
            bodies_s = ['constexpr %s(Tag, int i) : %s {}' % (s, '%s(Tag{}, i)' % base if base else 'tag(i)')] + self.conversions(s, targets)
            out_s = 'struct %s%s { %s%s };' % (s, ' : ' + base if base else '', '' if base else 'int tag; ', ' '.join(bodies_s))
            late.append(out_s)
        text_t = ['struct %s%s { %s };' % (t, ' : ' + b if b else '', ' '.join(body)) for t, b, body in bodies]
        out += late + text_t + self.after
        out.append('template <class S, class T> void ways() { S s(Tag{}, 1); const S c(Tag{}, 2); (void)s, (void)c; int k = 0;')
        source = ['s', 'c', 'mv(s)', 'S(Tag{}, 3)', 'mv(c)']
        ways = ['by<T>(%s)', 'by<T>({%s})', 'cr<T>(%s)', 'cr<T>({%s})', 'br<T>(%s)', 'br<T>({%s})', 'lr<T>(%s)', 'T(%s).id', 'T{%s}.id', 'T({%s}).id', 'T{{%s}}.id', 'static_cast<T>(%s).id', 'static_cast<const T&>(%s).id',
                'static_cast<T&&>(%s).id', '(new T(%s))->id', '(new T{%s})->id', 'Agg<T>{%s}.t.id', 'Agg<T>{{%s}}.t.id', 'Two<T>{%s, 2}.t.id', 'Two<T>(%s, 2).t.id', '(k ? %s : val<T>()).id', 'T{%s, 4}.id', 'T(%s, 4).id',
                'by<T>({%s, 4})', 'T{%s, %s}.id', '(const T&)(%s).id', 'T{5}.id', 'by<T>(6)', 'by<T>({7})', 'by<T>({})', 'by<T>({8, 9})']
        for w in ways:
            for e in source if '%s' in w else ['']:
                x = w.replace('%s', e)
                if 'val<T>' in x: out.append('    if constexpr (requires { %s; }) printf("1 "); else printf("- ");' % x)
                else: out.append('    if constexpr (requires { %s; }) printf("%%d ", %s); else printf("- ");' % (x, x))
            out.append('    printf("| ");')
        out.append('    printf("%d %d %d %d %d\\n", __is_constructible(T, S), __is_convertible_to(S, T), __is_constructible(T, const S&), __is_convertible_to(S&, T), __is_nothrow_constructible(T, S&)); }')
        calls = ' '.join('printf("%s %s: "); ways<%s, %s>();' % (s, t, s, t) for s in sources for t in targets)
        out.append('int run() { %s return 0; }' % calls)
        return '\n'.join(out)


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for k in range(first, first + count): print('%%%% s%d\n%s' % (k, Gen(k).program()))
