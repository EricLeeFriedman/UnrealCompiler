# concept_order.py SEED N: random programs of overloads and partial specializations ordered by their constraints
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> struct Box { using type = T; T t; };
template <class T> using Id = typename Box<T>::type;
template <class T, class U> constexpr bool is_same = false;
template <class T> constexpr bool is_same<T, T> = true;
'''
TYPES = ['int', 'char', 'double', 'short', 'int*', 'Box<int>', 'Box<char>']
VALUES = {'int': '1', 'char': "'a'", 'double': '2.5', 'short': '(short)3', 'int*': '(int*)0', 'Box<int>': 'Box<int>()', 'Box<char>': 'Box<char>()'}


class Program:
    def __init__(self, r):
        self.r = r
        self.out = []
        self.runs = []
        self.concepts = []  # (name, parameters, how many of them have defaults, the namespace)
        self.inside = None

    def pick(self, *what):
        return self.r.choice(what)

    def atom(self, names):
        t = self.r.choice(names)
        return self.pick(f'(sizeof({t}) >= {self.pick(1, 2, 4, 8)})', f'(sizeof({t}) <= {self.pick(1, 2, 4, 8)})', f'__is_class({t})', f'!is_same<{t}, {self.r.choice(TYPES)}>',
                         f'is_same<{t}, {self.r.choice(TYPES)}>', 'true', f'requires({t} v) {{ v + 1; }}', f'requires {{ typename {t}::type; }}')

    def argument(self, names):
        t = self.r.choice(names)
        return self.pick(t, t, t, t, f'Id<{t}>', f'Box<{t}>')

    def concept_id(self, names, first=None):
        """A concept with its arguments; with `first`, as it stands before a parameter, whose place is left out"""
        name, count, defaults, where = self.r.choice(self.concepts)
        given = count - self.r.randint(0, defaults)
        written = name if where in (None, self.inside, 'Used') else self.pick(name, f'{where}::{name}') if where == 'Open' else f'{where}::{name}'
        if first is not None:
            rest = [self.argument(names) for _ in range(given - 1)] if names else []
            if len(rest) < count - defaults - 1:
                return None
            return written + (f'<{", ".join(rest)}>' if rest else '')
        return f'{written}<{", ".join(self.argument(names) for _ in range(given))}>'

    def constraint(self, names, depth=0, raw=True):
        k = self.r.random()
        if not self.concepts or (raw and k < .12):
            return self.atom(names)
        if k < .55 or depth > 1:
            return self.concept_id(names)
        if k < .75:
            return ' && '.join(self.operand(names, depth, raw) for _ in range(self.pick(2, 2, 3)))
        if k < .9:
            return ' || '.join(self.operand(names, depth, raw) for _ in range(2))
        if k < .95:
            return f'!{self.concept_id(names)}'
        return f'requires {{ requires {self.constraint(names, depth + 1, raw)}; }}'

    def operand(self, names, depth, raw):
        c = self.constraint(names, depth + 1, raw)
        return f'({c})' if '||' in c or '&&' in c or c.startswith('!') else c

    def clause(self, names):
        c = self.constraint(names)
        return c if c[0].isalpha() and '&&' not in c and '||' not in c and not c.startswith('requires') and self.r.random() < .8 else f'({c})'

    def concept(self, i):
        count = self.pick(1, 1, 1, 2)
        defaults = 1 if count == 2 and self.r.random() < .5 else 0
        names = ['T', 'U'][:count]
        default = self.pick(' = T', ' = Id<T>', ' = Box<Id<T>>', ' = int') if defaults else ''
        head = 'class T' + (f', class U{default}' if count == 2 else '')
        name = self.pick('C', 'Is', 'Has') + str(i)
        text = f'template <{head}> concept {name} = {self.constraint(names)};'
        where = self.pick(None, None, 'Far', 'Open', 'Used')
        self.out.append(text if where is None else f'namespace {where} {{ {text} }}')
        if where == 'Open':
            self.out.append('using namespace Open;')
        if where == 'Used':
            self.out.append(f'using Used::{name};')
        self.concepts.append((name, count, defaults, where))

    def head(self, params):
        """The head of a template of `params` type parameters, some of them written with a concept, and its clause"""
        names = []
        words = []
        for i in range(params):
            c = self.concept_id(names, first=True) if self.r.random() < .4 else None
            if c is not None and not names and '<' in c:
                c = None
            names.append('TU'[i])
            words.append(f'{c or "class"} {names[-1]}')
        clause = f' requires {self.clause(names)}' if self.r.random() < .6 else ''
        return f'template <{", ".join(words)}>{clause}', names

    def wrap(self, call, args):
        names = ', '.join(f'auto {n}' for n, _ in args)
        return f'[]({names}) {{ if constexpr (requires {{ {call}; }}) return {call}; else return -1; }}({", ".join(v for _, v in args)})'

    def functions(self, q):
        params = self.pick(1, 1, 2)
        form = self.pick('{}', '{}', 'const {}&', '{}*', 'Box<{}>')
        for k in range(self.r.randint(2, 4)):
            if self.r.random() < .15 and form == '{}':
                c = [self.concept_id([], first=True) for _ in range(params)]
                self.out.append(f'constexpr int f{q}({", ".join((x or "") + " auto" for x in c)}) {{ return {k + 1}; }}')
                continue
            head, names = self.head(params)
            back = f' requires {self.clause(names)}' if self.r.random() < .25 else ''
            self.out.append(f'{head} constexpr int f{q}({", ".join(form.format(n) for n in names)}){back} {{ return {k + 1}; }}')
        for _ in range(4):
            types = [self.r.choice(TYPES) for _ in range(params)]
            args = [(f'a{i}', f'({t}*)0' if form == '{}*' else f'Box<{t}>()' if form == 'Box<{}>' else VALUES[t]) for i, t in enumerate(types)]
            self.runs.append(self.wrap(f'f{q}({", ".join(n for n, _ in args)})', args))

    def specializations(self, q):
        params = self.pick(1, 1, 2)
        variable = self.r.random() < .4
        heads = ', '.join(f'class {n}' for n in 'TU'[:params])
        form = self.pick('{}', '{}', '{}*', 'Box<{}>')
        self.out.append(f'template <{heads}> constexpr int v{q} = 0;' if variable else f'template <{heads}> struct S{q} {{ static constexpr int v = 0; }};')
        for k in range(self.r.randint(2, 3)):
            head, names = self.head(params)
            if form == '{}' and head == f'template <{heads}>':
                continue
            args = ', '.join(form.format(n) for n in names)
            self.out.append(f'{head} constexpr int v{q}<{args}> = {k + 1};' if variable else f'{head} struct S{q}<{args}> {{ static constexpr int v = {k + 1}; }};')
        for _ in range(4):
            args = ', '.join(form.format(self.r.choice(TYPES)) for _ in range(params))
            self.runs.append(f'ask{q}<{args}>(0)')
        value = f'v{q}<{", ".join("TU"[:params])}>' if variable else f'S{q}<{", ".join("TU"[:params])}>::v'
        self.out.append(f'template <{heads}> constexpr int ask{q}(int) requires requires {{ {value}; }} {{ return {value}; }} template <{heads}> constexpr int ask{q}(...) {{ return -1; }}')

    def members(self, q):
        """Functions and constructors of a class template that differ in their clauses alone"""
        body = []
        many = self.r.randint(2, 4)
        for k in range(many):
            body.append(f'constexpr int m() const requires {self.clause(["T"])} {{ return {k + 1}; }}')
        for k in range(self.r.randint(0, 3)):
            body.append(f'constexpr M{q}(int) requires {self.clause(["T"])} : n({k + 1}) {{}}')
        self.out.append(f'template <class T> struct M{q} {{ int n = 0; constexpr M{q}() {{}} {" ".join(body)} }};')
        for _ in range(3):
            t = self.r.choice(TYPES)
            self.runs.append(self.wrap('m.m()', [('m', f'M{q}<{t}>()')]))
            self.runs.append(self.wrap('decltype(m)(1).n', [('m', f'M{q}<{t}>()')]))

    def text(self):
        for i in range(self.r.randint(3, 7)):
            self.concept(i)
        for q in range(self.r.randint(4, 6)):
            self.pick(self.functions, self.functions, self.specializations, self.members)(q)
        prints = '\n'.join(f'    printf("%d ", {x});' for x in self.runs)
        return PRE + '\n'.join(self.out) + f'\nint run() {{\n{prints}\n    printf("\\n");\n    return 0;\n}}\n'


if __name__ == '__main__':
    seed, n = int(sys.argv[1]), int(sys.argv[2])
    for i in range(n):
        print(f'%% {seed}_{i}')
        print(Program(random.Random(seed * 1000 + i)).text())
