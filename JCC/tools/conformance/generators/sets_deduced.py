# sets_deduced.py SEED N: what a function template deduces, or does not, from arguments of which some name several functions, a function
# template or members: templates of one to three parameters of every form (by value, by reference, pointers to functions and members, packs
# last, twice and in the middle, types nothing is deduced from, defaults), alone and overloaded, called with and without template arguments.
# Each line is one call, asked in "requires" and made where it is valid: whether it is, which template takes it and what it deduced.
import random, re, sys

PRE = r'''extern "C" int printf(const char*, ...);
struct S { int v; S(int x = 1) : v(x) {} }; struct D : S { D(int x = 2) : S(x) {} }; enum class E { a = 3, b };
template <class... T> struct Xp { }; inline int number; inline S object;
template <class T> struct Id { using type = T; };
template <class T> struct Tag { static const int id = sizeof(T); }; template <> struct Tag<double> { static const int id = 13; }; template <> struct Tag<void> { static const int id = 0; };
template <> struct Tag<decltype(nullptr)> { static const int id = 17; }; template <> struct Tag<E> { static const int id = 19; }; template <> struct Tag<D> { static const int id = 23; };
template <class T> struct Tag<T*> { static const int id = 29 + 3 * Tag<T>::id; }; template <class T> struct Tag<const T> { static const int id = 31 + Tag<T>::id; };
template <class T> struct Tag<T&> { static const int id = 37 + 5 * Tag<T>::id; }; template <class T> struct Tag<T&&> { static const int id = 41 + 7 * Tag<T>::id; };
template <class... T> struct Tags { static const int id = 1; }; template <class T, class... U> struct Tags<T, U...> { static const int id = (Tag<T>::id + 11 * Tags<U...>::id) % 9973; };
template <class... T> struct Tag<Xp<T...>> { static const int id = 43 + Tags<T...>::id; };
template <class R, class... A> struct Tag<R(A...)> { static const int id = (47 + Tags<R, A...>::id) % 9973; }; template <class R, class... A> struct Tag<R(A...) noexcept> { static const int id = (48 + Tags<R, A...>::id) % 9973; };
template <class R, class C, class... A> struct Tag<R (C::*)(A...)> { static const int id = (53 + Tags<R, A...>::id) % 9973; }; template <class T, class C> struct Tag<T C::*> { static const int id = (59 + Tag<T>::id) % 9973; };
'''
TYPES = ['int', 'int', 'char', 'double', 'S', 'E', 'int*', 'bool']
GIVEN = ['1', '1', "'a'", '2.5', 'nullptr', 'S{}', 'D{}', 'E::a', 'Xp<>{}', 'Xp<int>{}', 'Xp<int, char>{}', 'Xp<void (*)(int)>{}', 'Xp<int, void (*)(char)>{}', 'true']


class Maker:
    def __init__(self, r):
        self.r = r
        self.names = []  # what names a set, as an argument

    def type(self):
        return self.r.choice(TYPES)

    def functions(self):
        r = self.r
        out = []
        for i in range(r.randint(3, 5)):
            name = f'f{i}'
            kind = r.choice(['functions', 'functions', 'template', 'template', 'both', 'one', 'templates'])
            seen = set()
            for k in range({'functions': r.randint(2, 3), 'one': 1, 'both': 1}.get(kind, 0)):
                params = ', '.join(self.type() for _ in range(r.choice([1, 1, 1, 2, 0])))
                if params in seen:
                    continue
                seen.add(params)
                out.append(f'inline {r.choice(["void", "void", "int"])} {name}({params}){r.choice(["", "", "", " noexcept"])} {{ }}')
                if out[-1].startswith('inline int'):
                    out[-1] = out[-1].replace('{ }', '{ return 0; }')
            forms = [('class T', 'void', 'T'), ('class T', 'void', 'T*'), ('class T', 'T', 'T'), ('class T', 'void', 'T, int'), ('class... T', 'void', 'T...'), ('class T = int', 'void', ''),
                     ('class T, class U = char', 'void', 'T'), ('class R, class T', 'R', 'T'), ('class T', 'void', 'const T&')]
            for head, ret, params in r.sample(forms, {'template': 1, 'both': 1, 'templates': 2}.get(kind, 0)):
                out.append(f'template <{head}> {ret} {name}({params}) {{ {"return " + ret + "();" if ret != "void" else ""} }}')
            self.names += [name, name, '&' + name, f'({name})', f'{name}<int>', f'&{name}<char>'] if kind not in ('functions', 'one') else [name, name, '&' + name, f'(&{name})']
        members = []
        for i in range(r.randint(1, 2)):
            name = f'm{i}'
            for params in r.sample(['int', 'char', '', 'int, int'], r.randint(1, 3)):
                members.append(f'{r.choice(["static ", "", ""])}void {name}({params}) {{ }}')
            if r.random() < .4:
                members.append(f'template <class T> {r.choice(["static ", ""])}void {name}(T, T) {{ }}')
            self.names += [f'&C::{name}']
        out.append('struct C { ' + ' '.join(members) + ' };')
        return out

    def param(self, types, packs):
        r = self.r
        t = r.choice(types) if types else None
        one = [f'{t}', f'{t}', f'const {t}&', f'{t}&&', f'{t}*', f'void (*)({t})', f'void (*)({t})', f'{t} (*)({t})', f'{t} (*)(int)', f'typename Id<{t}>::type', f'typename Id<void (*)({t})>::type', f'void (C::*)({t})',
               f'{t} C::*', f'void (&)({t})', f'Xp<{t}>', f'void (*)({t}, int)'] if t else []
        plain = ['int', 'void (*)(int)', 'void (*)(char)', 'const S&', 'bool', 'void (C::*)(int)', 'double']
        return r.choice(one if one and r.random() < .8 else plain)

    def template(self, name, number):
        r = self.r
        types = ['T', 'U'][:r.choice([0, 1, 1, 1, 2])]
        pack = r.random() < .45 or not types
        params = [self.param(types, pack) for _ in range(r.randint(0 if pack else 1, 2))]
        if pack:
            form = r.choice(['P...', 'P...', 'P...', 'P&&...', 'const P&...', 'void (*...)(P)', 'P*...', 'void (*)(P...)', 'Xp<P...>', 'typename Id<P>::type...', 'void (C::*)(P...)'])
            forms = [form] if r.random() < .75 else [form, r.choice(['P...', 'Xp<P...>'])]
            for form in forms:
                params.insert(len(params) if r.random() < .75 else r.randrange(len(params) + 1), form)
        head = ', '.join([f'class {t}' + (f' = {r.choice(["int", "void (*)(int)"])}' if r.random() < .12 else '') for t in types] + (['class... P'] if pack else []))
        # (A parameter with a default before one with none is no template: the defaults go to the end.)
        if ' = ' in head and not head.split(', ')[-1 if not pack else -2].count(' = '):
            head = head.replace(' = int', '').replace(' = void (*)(int)', '')
        written = ', '.join(params)
        if r.random() < .08 and not (pack and params[-1].endswith('...')):
            written += ', ...' if written else '...'
        tags = [f'Tag<{t}>::id' for t in types] + (['Tags<P...>::id'] if pack else [])
        return f'template <{head}> static int {name}({written}) {{ return {number} * 10000 + ({" + 3 * ".join(tags)}) % 9973; }}', params

    def argument(self, form):
        r = self.r
        if r.random() < .12:
            return r.choice(self.names + GIVEN)
        if '(C::*' in form:
            return r.choice([n for n in self.names if 'C::' in n])
        if '(*' in form or '(&)' in form:
            return r.choice([n for n in self.names if 'C::' not in n])
        if 'Xp' in form:
            return r.choice([g for g in GIVEN if 'Xp' in g])
        if '*' in form:
            return r.choice(['&number', 'nullptr', '&object'])
        return r.choice(self.names) if r.random() < .25 else r.choice(GIVEN)

    def program(self):
        r = self.r
        out = self.functions()
        takers = []
        calls = []
        number = 0
        declared = set()
        for i in range(r.randint(8, 12)):
            name = f'w{i}'
            shapes = []
            for _ in range(r.choice([1, 1, 1, 2, 2, 3])):
                number += 1
                text, shape = self.template(name, number)
                # (Not one that differs in its defaults only: a second declaration of the same.)
                key = name + re.sub(r' = [^,>]*', '', text.split(' static ')[0]) + ', '.join(shape) + str(', ...)' in text or '(...)' in text)
                if key in declared:
                    continue
                declared.add(key)
                takers.append(text)
                shapes.append(shape)
            if r.random() < .15:
                number += 1
                params = r.choice(['void (*)(int)', 'int, void (*)(int)', '...', 'int', 'void (*)(char), int'])
                takers.append(f'static int {name}({params}) {{ return {number} * 10000; }}')
            for _ in range(9):
                args = []
                for form in r.choice(shapes):
                    args += [self.argument(form) for _ in range(r.choice([1, 1, 2, 0]) if form.endswith('...') else 1)]
                if r.random() < .1:
                    args.append(r.choice(GIVEN))
                given = r.choice([''] * 7 + ['<int>', '<void (*)(int)>', '<int, char>'])
                # (Clang takes no "&f<char>" for the "void (*)(P...)" of a template whose pack P is told in part, though it takes "&f"
                # and a function that is none of a template: no rule, and left out.)
                if any('<' in a and not a.endswith('{}') for a in args):
                    given = ''
                calls.append(f'{name}{given}({", ".join(args)})')
        out.append('struct W { ' + '\n  '.join(takers) + ' };')
        lines = []
        for k, call in enumerate(calls):
            keyword = 'template ' if '<' in call.split('(')[0] else ''
            out.append(f'template <class Q> int c{k}() {{ if constexpr (requires {{ Q::{keyword}{call}; }}) return Q::{keyword}{call}; else return -1; }}')
            lines.append(f'printf("{k}:%d ", c{k}<W>());')
        out.append('int run() {')
        for k in range(0, len(lines), 8):
            out.append('  ' + ' '.join(lines[k:k + 8]))
        out.append('  return 0; }')
        return PRE + '\n'.join(out)


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% {seed}_{i}')
        print(Maker(random.Random(f'{seed}/{i}')).program())
