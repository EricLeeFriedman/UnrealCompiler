# base_members.py SEED N: random class hierarchies whose classes have members of the same names as their bases (data members, member
# functions, operators, conversion functions), and a constexpr function that names them through references, pointers and casts to
# the bases. The function is run while compiling and when the program runs: both must give what clang gives.
import random, sys

seed, count = int(sys.argv[1]), int(sys.argv[2])
NAMES = ['v', 'w', 'x']


class Program:
    def __init__(self, r):
        self.r, self.out, self.members = r, [], 0
        self.bases, self.around, self.data, self.functions = [], [], [], []
        for i in range(r.randint(2, 5)):
            self.add_class(i)

    def chance(self, p):
        return self.r.random() < p

    def add_class(self, i):
        bases = []
        for j in range(i):
            apart = all(j not in self.around[q] and q not in self.around[j] and not self.around[q] & self.around[j] for q in bases)
            if self.chance(0.5) and apart:
                bases.append(j)
        if i and not bases:
            bases = [i - 1]
        around = {i}
        for j in bases:
            around |= self.around[j]
        own = [m for m in NAMES if self.chance(0.6)]
        body, functions = '', []
        for m in own:
            self.members += 1
            body += f' int {m} = {self.members};'
        written = [(0.6, 'get', lambda m: f'constexpr int get() const {{ return {m} * 3 + {i}; }}'),
                   (0.4, 'call', lambda m: f'constexpr int operator()(int k) const {{ return {m} + k; }}'),
                   (0.4, 'number', lambda m: f'constexpr operator int() const {{ return {m} * 5; }}'),
                   (0.4, 'add', lambda m: f'constexpr C{i}& operator+=(int k) {{ {m} += k; return *this; }}'),
                   (0.4, 'self', lambda m: f'constexpr C{i}& self() {{ return *this; }}'),
                   (0.3, 'index', lambda m: f'constexpr int& operator[](int) {{ return {m}; }}')]
        for p, name, text in written:
            if own and self.chance(p):
                functions.append(name)
                body += ' ' + text(self.r.choice(own))
        self.bases.append(bases)
        self.around.append(around)
        self.data.append(own)
        self.functions.append(functions)
        self.out.append(f'struct C{i}' + (' : ' + ', '.join(f'C{j}' for j in bases) if bases else '') + ' {' + body + ' };')

    def found(self, table, i, name):
        """the classes that `name` is found in, looked up in class i"""
        if name in table[i]:
            return {i}
        classes = set()
        for j in self.bases[i]:
            classes |= self.found(table, j, name)
        return classes

    def named(self, i, name):
        return len(self.found(self.functions, i, name)) == 1

    def object(self):
        """an expression that names an object, and its class"""
        r = self.r
        text, i = r.choice(self.variables)
        while self.chance(0.4):
            q = r.random()
            bases = [j for j in self.around[i] if j != i]
            if q < 0.5 and bases:
                i = r.choice(bases)
                text = r.choice([f'static_cast<C{i}&>({text})', f'(*static_cast<C{i}*>(&{text}))'])
            elif q < 0.7 and self.named(i, 'self'):
                i = next(iter(self.found(self.functions, i, 'self')))
                text += '.self()'
            elif q < 0.8:
                text = f'(true ? {text} : {text})'
            elif q < 0.9:
                text = f'id({text})'
        return text, i

    def use(self, text, i):
        forms = [f'over({text}, 1)', f'M({text}).n', f'm({text})']
        for name in NAMES:
            if len(self.found(self.data, i, name)) == 1:
                forms += [f'{text}.{name}', f'++{text}.{name}']
        for name, form in (('get', f'{text}.get()'), ('call', f'{text}(2)'), ('number', f'int({text})'), ('number', f'({text} + 1)'),
                           ('index', f'{text}[0]'), ('add', f'(({text} += 3), 1)')):
            if self.named(i, name):
                forms.append(form)
        return self.r.choice(forms)

    def write(self):
        r, last = self.r, len(self.bases) - 1
        for i in range(last + 1):
            self.out.append(f'constexpr int over(const C{i}&, int k) {{ return {i} * 10 + k; }}')
        self.out += ['struct M {', '    int n;'] + [f'    constexpr M(const C{i}&) : n({i + 1}) {{}}' for i in range(last + 1)] + ['};']
        self.out += ['constexpr int m(M x) { return x.n; }', 'template <class T> constexpr T& id(T& t) { return t; }',
                     'constexpr unsigned f() {', '    unsigned s = 0;', f'    C{last} o;']
        self.variables = [('o', last)]
        for k in range(r.randint(4, 12)):
            q, (text, i) = r.random(), self.object()
            if q < 0.35:
                j = r.choice(sorted(self.around[i]))
                self.out.append(r.choice([f'    C{j}& r{k} = {text};', f'    C{j}& r{k} = {text};', f'    C{j} r{k} = {text};',
                                          f'    C{j}* p{k} = &{text};\n    C{j}& r{k} = *p{k};']))
                self.variables.append((f'r{k}', j))
            elif q < 0.45:
                self.out.append(f'    auto{r.choice(["&", ""])} r{k} = {text};')
                self.variables.append((f'r{k}', i))
            else:
                self.out.append(f'    s = s * 7 + {self.use(text, i)};')
        self.out += ['    return s;', '}', 'constexpr unsigned constant = f();', 'unsigned when_run() { return f(); }',
                     'int run() {', '    printf("%u %u\\n", constant, when_run());', '    return constant == when_run();', '}']
        return '\n'.join(self.out)


for k in range(count):
    print(f'%% {seed}_{k}')
    print('extern "C" int printf(const char*, ...);')
    print(Program(random.Random(seed * 1000 + k)).write())
