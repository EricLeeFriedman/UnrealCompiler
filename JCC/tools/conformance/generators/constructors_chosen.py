# constructors_chosen.py SEED N: the sets of calls.py as constructors, and as allocation functions of a class: explicit ones, lists, inherited
# ones and classes that convert to the class too, each asked for with "F(...)", "F{...}", a parameter, a cast and "new". A constructor has no
# result whose type would tell it: each is noexcept or not by a bit of its number, and the class is a template over which bit, so that six
# questions of noexcept tell which one is chosen and with which arguments of its template.
# (SETS in the environment: how many sets a program has.)
import os
import random
import re
import sys

import calls

BITS = 6

PRE = calls.PRE.replace('    template <class T> static T&& move(T&);', '    template <class F> static F obj() noexcept; template <class F> static F& ref() noexcept; static void* place;\n    template <class T> static T&& move(T&);', 1)
for old, new in [('M(int); M(const char*);', 'M(int) noexcept; M(const char*) noexcept;'), ('explicit X(int); X(double); X(const X&); X(X&&);', 'explicit X(int) noexcept; X(double) noexcept; X(const X&) noexcept; X(X&&) noexcept;'),
                 ('L(std::initializer_list<int>); L(int, int); L();', 'L(std::initializer_list<int>) noexcept; L(int, int) noexcept; L() noexcept;'),
                 ('static T&& move(T&);', 'static T&& move(T&) noexcept;'), ('static const T& as_const(T&);', 'static const T& as_const(T&) noexcept;'), ('static T val(const T&);', 'static T val(const T&) noexcept;')]:
    assert old in PRE, old
    PRE = PRE.replace(old, new)
PRE = re.sub(r'(operator [^();{}]*\(\)(?: const)?);', r'\1 noexcept;', PRE)
PRE += '''void* operator new(decltype(sizeof 0), void*) noexcept;
template <int B, class T> inline constexpr bool bit = (((T::value / 1000 % 8) | (T::value % 1000 % 8) << 3) >> B & 1) != 0;
template <class F> void take(F) noexcept; template <class F> void take_ref(const F&) noexcept; template <class F> void take_moved(F&&) noexcept; template <class F> using Same = F;
'''


class Maker(calls.Maker):
    def declared(self, name, arity, before, first=''):
        head, result, written, clause, trailing, _ = self.function('f', arity)
        if trailing:
            result = trailing[4:]
        params = ', '.join(x for x in (first, written) if x)
        end = ' = delete;' if self.r.random() < .07 else ';'
        return (head, written, clause), f'{head}{before}{name}({params}) noexcept(bit<B, {result}>){clause}{end}  // {self.number}', [p for p in calls.split(written) if p != '...']

    def some(self, name, arity, count, shapes, seen, allocates):
        lines = []
        for _ in range(count):
            before = 'static void* ' if allocates else self.r.choice(['', '', '', 'explicit '])
            key, text, shape = self.declared(name, arity, before, 'decltype(sizeof 0)' if allocates else '')
            if key in seen or (not key[0] and not key[2] and any(key[1] == k[1] for k in seen)):
                continue
            seen.add(key)
            shapes.append(shape)
            lines.append('    ' + text)
        return lines

    def set(self, k, out, asks):
        r = self.r
        self.number = 0
        allocates = r.random() < .2
        arity = r.choice([1, 1, 1, 1, 2, 2, 3])
        shapes, seen = [], set()
        inherits = r.random() < .3
        name = 'operator new' if allocates else f'F{k}'
        if inherits:
            base = self.some('operator new' if allocates else f'B{k}', arity, r.randint(2, 4), shapes, seen, allocates)
            own = self.some(name, arity, r.randint(0, 3), shapes, set() if r.random() < .5 else seen, allocates)
            out.append(f'template <int B> struct B{k} {{')
            out += base
            out.append(f'}};\ntemplate <int B> struct F{k} : B{k}<B> {{\n    using B{k}<B>::{name.replace("F", "B")};')
            out += own
        else:
            out.append(f'template <int B> struct F{k} {{')
            out += self.some(name, arity, r.randint(3, 6), shapes, seen, allocates)
        out.append('};')
        shapes = shapes or [['int']]
        converts = not allocates and r.random() < .3
        if converts:
            out.append(f'template <int B> struct H{k} {{')
            for target in r.sample([f'F{k}<B>', f'const F{k}<B>&', f'F{k}<B>&&', f'F{k}<B>&', 'int', 'double', 'const char*'], r.choice([1, 1, 2])):
                self.number += 1
                explicit = r.choice(['', '', '', 'explicit '])
                out.append(f'    {explicit}operator {target}(){r.choice(["", " const"])} noexcept(bit<B, R<{self.number}>>);  // {self.number}')
            out.append('};')
        for _ in range(40):
            args = []
            for param in r.choice(shapes):
                args += [self.fitting(param) for _ in range(r.choice([0, 1, 1, 2]) if '...' in param else 1)]
            if args and r.random() < .06:
                args.pop()
            elif r.random() < .06:
                args.append(self.argument())
            if converts and r.random() < .35:
                args = [r.choice([f'Z::template ref<H{k}<B>>()', f'Z::template ref<const H{k}<B>>()', f'Z::template obj<H{k}<B>>()', f'{{Z::template ref<H{k}<B>>()}}'])]
            elif not allocates and r.random() < .06:
                args = [r.choice([f'Z::template ref<F{k}<B>>()', f'Z::template ref<const F{k}<B>>()', f'Z::template obj<F{k}<B>>()', f'{{Z::template ref<F{k}<B>>()}}'])]
            given = ', '.join(args)
            f = f'F{k}<B>'
            if allocates:
                asks.append(f'new ({given}) {f}' if args else f'new {f}')
                continue
            forms = [f'{f}({given})', f'{f}({given})', f'{f}{{{given}}}', f'{f}{{{given}}}', f'take<{f}>({{{given}}})', f'take_ref<{f}>({{{given}}})', f'new (Z::place) {f}({given})', f'new (Z::place) {f}{{{given}}}', f'{f}({{{given}}})']
            if len(args) == 1:
                forms += [f'take<{f}>({given})', f'take<{f}>({given})', f'take_ref<{f}>({given})', f'take_moved<{f}>({given})']
                if not given.startswith('{'):
                    forms += [f'static_cast<{f}>({given})', f'({f})({given})', f'static_cast<const {f}&>({given})']
            asks.append(r.choice(forms))

    def program(self):
        out, asks = [], []
        for k in range(int(os.environ.get('SETS', '12'))):
            self.set(k, out, asks)
        text = PRE + '\n'.join(out) + '\n'
        for k, ask in enumerate(asks):
            text += f'template <class Z, int B> constexpr int p{k}() {{ if constexpr (requires {{ {ask}; }}) return noexcept({ask}) ? 3 : 2; else return 0; }}\n'
            text += f'template <class Z> constexpr int q{k}() {{ if constexpr (p{k}<Z, 0>() == 0) return 0; else return 64' + ''.join(f' + ((p{k}<Z, {b}>() & 1) << {b})' for b in range(BITS)) + '; }\n'
        text += '\n'.join(f'extern const int a{k} = q{k}<All>();' for k in range(len(asks))) + '\n'
        text += 'int run() {\n'
        for k in range(0, len(asks), 10):
            text += f'    printf("{k}:' + ' %d' * len(asks[k:k + 10]) + '\\n", ' + ', '.join(f'a{j}' for j in range(k, min(k + 10, len(asks)))) + ');\n'
        return text + '    return 0;\n}'


if __name__ == '__main__':
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    for i in range(count):
        print(f'%% {seed}_{i}')
        print(Maker(random.Random(f'{seed}/{i}')).program())
