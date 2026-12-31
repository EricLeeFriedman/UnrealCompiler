# c_programs.py SEED COUNT: random C programs: designated initializers (nested, overridden, ranges, unions, bit-fields), compound literals,
# variable-length arrays as locals and parameters, flexible array members, functions with old-style definitions and without prototypes,
# _Generic, enumerations and characters that are ints, static data with addresses, structs by value, goto, computed goto, switches that
# jump into loops, statement expressions, typeof, variable argument lists, complex and atomic numbers, tentative definitions, strings in
# arrays, and arithmetic on numbers of every type.
import random
import sys

R = random.Random(int(sys.argv[1]))
COUNT = int(sys.argv[2])

PRE = '''// C
int printf(const char*, ...);
typedef __builtin_va_list va_list;
#define KIND(x) _Generic((x), _Bool: 1, char: 2, signed char: 3, unsigned char: 4, short: 5, unsigned short: 6, int: 7, unsigned: 8, long: 9, unsigned long: 10, long long: 11, unsigned long long: 12, float: 13, double: 14, long double: 15, void*: 16, const void*: 17, char*: 18, const char*: 19, int*: 20, const int*: 21, unsigned short*: 22, unsigned*: 23, default: 0)
#define SHOW(x) printf("%d:%lld ", KIND(x), (long long)(x))
'''
NUMBERS = ['_Bool', 'char', 'signed char', 'unsigned char', 'short', 'unsigned short', 'int', 'unsigned', 'long', 'unsigned long', 'long long', 'unsigned long long']
FLOATS = ['float', 'double', 'long double']
WIDTH = {'_Bool': 1, 'char': 7, 'signed char': 7, 'unsigned char': 8, 'short': 15, 'unsigned short': 16, 'int': 31, 'unsigned': 32, 'long': 31, 'unsigned long': 32, 'long long': 63, 'unsigned long long': 64}


class Program:
    def __init__(self):
        self.structs = []   # (name, kind, [(member, type, dimension, bits)])
        self.enums = []
        self.top = []
        self.globals = []   # (name, type) numbers that can be assigned
        self.functions = []  # (name, result, [parameter types], old)
        self.count = 0

    def name(self, stem):
        self.count += 1
        return f'{stem}{self.count}'

    # ---- types
    def number(self):
        if self.enums and R.random() < .1: return 'enum ' + R.choice(self.enums)[0]
        return R.choice(FLOATS) if R.random() < .12 else R.choice(NUMBERS)

    def make_enum(self):
        n = self.name('E')
        items = []
        for i in range(R.randrange(1, 5)):
            items.append((self.name('k'), R.choice([None, None, R.randrange(-5, 300), -1, 70000])))
        self.enums.append((n, [i[0] for i in items]))
        self.top.append(f'enum {n} {{ ' + ', '.join(a + (f' = {v}' if v is not None else '') for a, v in items) + R.choice(['', ',']) + ' };')

    def make_struct(self):
        n = self.name('T')
        kind = 'union' if R.random() < .2 else 'struct'
        members = []
        text = ''
        for i in range(R.randrange(1, 6)):
            m = self.name('m')
            k = R.random()
            if k < .2 and self.structs:
                s = R.choice(self.structs)
                dim = R.choice([0, 0, 2, 3])
                members.append((m, s, dim, 0))
                text += f' {s[1]} {s[0]} {m}{f"[{dim}]" if dim else ""};'
            elif k < .4:
                t = R.choice(['int', 'unsigned', 'unsigned char', 'long long', 'unsigned long long', 'short', '_Bool'])
                bits = R.randrange(1, min(WIDTH[t] + 1, 40) + 1) if t != '_Bool' else 1
                bits = min(bits, WIDTH[t] + (0 if t.startswith('unsigned') or t == '_Bool' else 1))
                members.append((m, t, 0, bits))
                text += f' {t} {m} : {bits};' + (f' {t} : {R.choice([0, 0, 3])};' if R.random() < .2 and t != '_Bool' else '')
            elif k < .5:
                # An unnamed struct or union: its members are the struct's own.
                a, b = self.name('m'), self.name('m')
                t, v = R.choice(NUMBERS), R.choice(NUMBERS)
                inner = R.choice(['struct', 'union'])
                members.append((a, t, 0, 0))
                if inner == 'struct': members.append((b, v, 0, 0))
                text += f' {inner} {{ {t} {a}; {v} {b}; }};'
            elif k < .65:
                t = self.number()
                dim = R.randrange(1, 5)
                members.append((m, t, dim, 0))
                text += f' {t} {m}[{dim}];'
            elif k < .72:
                members.append((m, '*', 0, 0))
                text += f' const int* {m};'
            else:
                t = self.number()
                members.append((m, t, 0, 0))
                text += f' {R.choice(["", "", "_Alignas(8) ", "volatile "])}{t} {m};'
        s = (n, kind, members)
        self.structs.append(s)
        self.top.append(f'{kind} {n} {{{text} }};')
        # (Prints what an initializer made: of a union its first member.)
        lines = []
        for m, t, dim, bits in members[:1] if kind == 'union' else members:
            for e in ([f'[{i}]' for i in range(dim)] if dim else ['']):
                if isinstance(t, tuple): lines.append(f'show_{t[0]}(&p->{m}{e});')
                elif t == '*': lines.append(f'printf("%d ", p->{m} ? *p->{m} : -99);')
                else: lines.append(f'printf("%lld ", (long long)(p->{m}{e} * 1));' if t in FLOATS else f'printf("%lld ", (long long)p->{m}{e});')
        self.top.append(f'static void show_{n}(const {kind} {n}* p) {{ {" ".join(lines)} }}')

    # ---- constants and initializers
    def constant(self, t=None):
        k = R.randrange(12)
        if k == 0 and self.enums: return R.choice(R.choice(self.enums)[1])
        if k == 1: return R.choice(["'a'", "'\\n'", "'\\xff'", "L'b'", "'\\0'", "u'c'"])
        if k == 2: return f'sizeof({R.choice(["int", "char[5]", "long double", "void*"])})'
        if k == 3: return f'(int){R.randrange(-9, 9)}.75'
        if k == 4: return f'({R.randrange(-9, 9)} {R.choice(["+", "-", "*", "|", "<", "=="])} {R.randrange(0, 9)})'
        if k == 5: return f'({R.choice([0, 1])} ? {R.randrange(20)} : {R.randrange(20)}u)'
        if k == 6: return f'{R.randrange(0, 1 << 31)}'
        if k == 7: return f'(char){R.randrange(0, 300)}'
        return str(R.randrange(-20, 200))

    def value(self, t, static, depth):
        if t == '*': return R.choice(['0', '&shared[1]', 'shared', 'shared + 2', '(const int[]){7, 8, 9}' if not static else '&shared[0]'])
        if isinstance(t, tuple):
            if not static and depth > 0 and R.random() < .25: return self.literal(t, depth - 1)
            return self.braces(t, static, depth)
        c = self.constant() if static or R.random() < .7 else self.expression(1)
        return c if R.random() < .95 else '{' + c + '}'

    def braces(self, s, static, depth):
        n, kind, members = s
        items = []
        chosen = [m for m in members if R.random() < .7]
        if kind == 'union': chosen = members[:1] if R.random() < .8 else []
        designated = R.random() < .6
        if not designated:
            chosen = members[:len(chosen)]
            if kind == 'union': chosen = members[:1]
        elif R.random() < .4 and kind == 'struct': R.shuffle(chosen)
        for m, t, dim, bits in chosen:
            if dim:
                form = R.randrange(4)
                if form == 0: v = '{' + ', '.join(self.value(t, static, depth) for _ in range(R.randrange(1, dim + 1))) + '}'
                elif form == 1: v = '{' + ', '.join(f'[{R.randrange(dim)}] = {self.value(t, True, depth)}' for _ in range(R.randrange(1, dim + 1))) + '}'
                elif form == 2: v = '{' + f'[0 ... {dim - 1}] = {self.value(t, True, depth)}' + '}'
                elif designated:
                    # ("x.a[1] = 3" in the list, going on with the next element.)
                    i = R.randrange(dim)
                    items.append(f'.{m}[{i}] = {self.value(t, static, depth)}')
                    continue
                else: v = '{0}'
            else:
                v = self.value(t, static, depth)
            items.append(f'.{m} = {v}' if designated else v)
        if not items: return R.choice(['{0}', '{}'])
        return '{' + ', '.join(items) + R.choice(['', ',']) + '}'

    def literal(self, s, depth):
        return f'({s[1]} {s[0]}){self.braces(s, False, depth)}'

    # ---- expressions, of numbers
    def leaf(self):
        k = R.random()
        if self.locals and k < .6: return R.choice(self.locals)
        if self.globals and k < .8: return R.choice(self.globals)[0]
        return self.constant()

    def expression(self, depth):
        if depth <= 0 or R.random() < .15: return self.leaf()
        a = self.expression(depth - 1)
        k = R.randrange(22)
        if k < 6:
            b = self.expression(depth - 1)
            op = R.choice(['+', '-', '*'])
            return f'((unsigned long long)({a}) {op} ({b}))' if R.random() < .6 else f'((short)({a}) {op} (signed char)({b}))'
        if k < 8: return f'(({a}) {R.choice(["<", ">", "<=", ">=", "==", "!=", "&&", "||"])} ({self.expression(depth - 1)}))'
        if k < 10: return f'((unsigned)({a}) {R.choice(["&", "|", "^"])} (int)({self.expression(depth - 1)}))'
        if k == 10: return f'((unsigned)({a}) {R.choice(["<<", ">>"])} ((int)({self.leaf()}) & 15))'
        if k == 11: return f'((int)(short)({a}) {R.choice(["/", "%"])} ((int)({self.leaf()}) & 7 | 1))'
        if k == 12: return f'({a} ? {self.expression(depth - 1)} : {self.expression(depth - 1)})'
        if k == 13: return f'({R.choice(["!", "!!"])}({a}))'
        if k == 14: return f'({R.choice(["~", "-", "+"])}(unsigned short)({a}))'
        if k == 15: return f'(({R.choice(NUMBERS)})(int)({a}))'
        if k == 16: return f'(({a}), {self.expression(depth - 1)})'
        if k == 17: return f'sizeof(+({a}))'
        if k == 18: return f'KIND({a})'
        if k == 19: return f'({{ __typeof__(+({a})) q = {a}; q; }})'
        if k == 20 and self.functions:
            f = R.choice(self.functions)
            return f'{f[0]}({", ".join(self.argument(t, depth - 1) for t in f[2])})'
        return f'({a})'

    # (Converted, as a function without a prototype takes what it is given.)
    def argument(self, t, depth):
        if isinstance(t, tuple): return self.literal(t, 0)
        return f'({t})(int)({self.expression(min(depth, 1))})'

    # ---- statements
    def statement(self, depth, pad):
        if R.random() < .3: return f'{pad}{{ {self.snippet(pad)} }}\n'
        k = R.randrange(20)
        t = self.number()
        if k < 5 or depth <= 0:
            if k < 3 and self.assignable:
                v = R.choice(self.assignable)
                op = R.choice(['=', '=', '+=', '-=', '*=', '|=', '^=', '&=', '<<=', '>>=', '/=', '%='])
                if v[1] in FLOATS or v[1].startswith('enum'): op = '='
                e = self.expression(2)
                if op in ('<<=', '>>='): return f'{pad}{v[0]} {op} (int)({e}) & 3;\n' if v[1].startswith('u') else f'{pad}{v[0]} = (int)({e}) & 77;\n'
                if op in ('/=', '%='): return f'{pad}{v[0]} {op} ((int)({e}) & 15) + 1;\n'
                if op in ('+=', '-=', '*=') and not v[1].startswith('u'): return f'{pad}{v[0]} {op} (signed char)({e}) & 3;\n' if v[1] in ('short', 'char', 'signed char') else f'{pad}{v[0]} ^= (short)({e});\n'
                return f'{pad}{v[0]} {op} (int)(short)({e});\n'
            if k == 3 and self.assignable:
                v = R.choice([a for a in self.assignable] )
                return f'{pad}SHOW({v[0]} = (signed char)({self.expression(1)}));\n'
            return f'{pad}SHOW({self.expression(3)});\n'
        if k < 8:
            n = self.name('v')
            text = f'{pad}{R.choice(["", "", "static ", "register ", "volatile ", "const ", "auto "])}'
            e = self.constant() if 'static' in text else f'(int)({self.expression(2)})'
            text += f'{t} {n} = {e};\n'
            self.locals.append(n)
            if 'const' not in text.split('=')[0]: self.assignable.append((n, t))
            return text
        if k < 11 and self.structs:
            s = R.choice(self.structs)
            n = self.name('s')
            form = R.randrange(4)
            head = f'{s[1]} {s[0]}'
            if form == 0: text = f'{pad}{R.choice(["", "static "])}'; text += f'{head} {n} = {self.braces(s, "static" in text, 1)};\n'
            elif form == 1: text = f'{pad}{head} {n} = {self.literal(s, 1)};\n'
            elif form == 2: text = f'{pad}{head} {n}; {n} = {self.literal(s, 1)};\n'
            else: text = f'{pad}{head} {n} = *&{self.literal(s, 1)};\n'
            text += f'{pad}show_{s[0]}(&{n});\n'
            for m, mt, dim, bits in s[2]:
                if s[1] == 'struct' and not dim and mt in NUMBERS and R.random() < .5:
                    self.locals.append(f'{n}.{m}')
                    self.assignable.append((f'{n}.{m}', mt if not bits else 'unsigned' if mt.startswith('u') else 'bits'))
            if R.random() < .3: text += f'{pad}show_{s[0]}(&{self.literal(s, 1)});\n'
            return text
        if k < 13:
            n, i, z = self.name('a'), self.name('i'), self.name('z')
            t = R.choice(NUMBERS)
            size = R.randrange(1, 6)
            dims = R.choice(['', '', '[2]'])
            at = '[1]' if dims else ''
            text = f'{pad}int {z} = {size}; {t} {n}[{R.choice([z, z + " + 1", str(size)])}]{dims};\n'
            text += f'{pad}for (int {i} = 0; {i} < {z}; ++{i}) {{ {n}[{i}]{at} = {i} * 3 + ({self.expression(1)} ? 1 : 0); }}\n'
            text += f'{pad}SHOW(sizeof {n}); SHOW({n}[{z} - 1]{at}); SHOW(*({n}{" " if not dims else "[0]"}{" + 0" if not dims else " + 1"}));\n' if not dims else f'{pad}SHOW(sizeof {n}); SHOW(sizeof {n}[0]); SHOW({n}[{z} - 1]{at});\n'
            if not dims and t == 'int': text += f'{pad}SHOW(total({z}, {n})); SHOW(rows(1, {z}, &{n}));\n' if f'[{z}]' in text else ''
            return text
        if k < 15:
            c = self.name('c')
            mark = len(self.locals), len(self.assignable)
            body = ''.join(self.statement(depth - 1, pad + '    ') for _ in range(R.randrange(1, 4)))
            del self.locals[mark[0]:], self.assignable[mark[1]:]
            n = R.randrange(1, 4)
            tail = R.choice(['', '', f'{pad}    if ({c} == 1) continue;\n', f'{pad}    if ({c} == 1) break;\n'])
            if R.random() < .5: return f'{pad}for (int {c} = 0; {c} < {n}; {c}++) {{\n{body}{tail}{pad}}}\n'
            return f'{pad}{{ int {c} = {n}; do {{\n{body}{tail}{pad}}} while ({c}-- > 0); }}\n'
        if k < 17:
            mark = len(self.locals), len(self.assignable)
            a = ''.join(self.statement(depth - 1, pad + '    ') for _ in range(R.randrange(1, 3)))
            del self.locals[mark[0]:], self.assignable[mark[1]:]
            b = ''.join(self.statement(depth - 1, pad + '    ') for _ in range(R.randrange(1, 3)))
            del self.locals[mark[0]:], self.assignable[mark[1]:]
            return f'{pad}if ({self.expression(2)}) {{\n{a}{pad}}} else {{\n{b}{pad}}}\n'
        if k == 17:
            mark = len(self.locals), len(self.assignable)
            text = f'{pad}switch ((int)({self.expression(2)}) & 7) {{\n'
            cases = R.sample(range(8), R.randrange(1, 5))
            for c in cases:
                label = f'case {c}: ' if R.random() < .7 or c > 5 or c + 1 in cases or c + 2 in cases else f'case {c} ... {c}: '
                inner = f'SHOW({self.expression(1)});'
                text += f'{pad}{label}{inner}{R.choice([" break;", "", " break;"])}\n'
            if R.random() < .7: text += f'{pad}default: SHOW({self.expression(1)});\n'
            del self.locals[mark[0]:], self.assignable[mark[1]:]
            return text + f'{pad}}}\n'
        if k == 18:
            # A switch into a loop.
            n = self.name('n')
            return f'{pad}{{ int {n} = (int)({self.expression(1)}) & 7; int r = 3; switch ({n} & 3) {{ case 0: do {{ SHOW({n}); case 3: SHOW({n} + 1); case 2: {n} += 5; case 1: SHOW(r); }} while (--r > 0); }} }}\n'
        l, n = self.name('L'), self.name('n')
        if R.random() < .5: return f'{pad}{{ int {n} = 0; {l}: SHOW({n}); if (++{n} < 3) goto {l}; }}\n'
        return f'{pad}{{ static void* const {n}[] = {{&&{l}a, &&{l}b, &&{l}c}}; goto *{n}[((unsigned)({self.expression(1)})) % 3]; {l}a: SHOW(1); {l}b: SHOW(2); {l}c: SHOW(3); }}\n'

    # ---- one part of the language each, with random numbers and types
    def snippet(self, pad):
        t, u, a, b, c = R.choice(NUMBERS), self.number(), self.name('a'), self.name('b'), self.name('c')
        n, m = R.randrange(1, 5), R.randrange(2, 5)
        e = f'(int)({self.expression(1)})'
        small = f'(1 + (3 & (int)({self.expression(1)})))'
        s = R.choice(self.structs) if self.structs else None
        k = R.randrange(26)
        if k == 0:   # typedefs of arrays of a variable length, evaluated once
            return f'int {a} = {n}; typedef {t} {b}[{a}++][{m}]; {b} {c}; SHOW(sizeof({b})); SHOW(sizeof {c}); {a} = 9; SHOW(sizeof *{c}); SHOW(sizeof({b}) / sizeof({c}[0][0])); SHOW({a}); {c}[{n - 1}][1] = 7; SHOW((*{c})[{(n - 1) * m + 1}]);'
        if k == 1:   # pointers to them
            return f'int {a} = {m}; {t} {b}[{n}][{a}]; {t} (*{c})[{a}] = {b}; for (int i = 0; i < {n} * {a}; ++i) (*{b})[i] = i & 1; SHOW(({c} + {n} - 1)[0][{a} - 1]); SHOW((char*)({c} + 1) - (char*){c}); SHOW(&{b}[{n}] - {c}); {c} += {n}; SHOW({c} - {b}); SHOW({c}[-1][0]);'
        if k == 2:
            return f'int {a} = {n}; SHOW(sizeof({t}[{a}++ + 1])); SHOW({a}); SHOW(sizeof(int(*)[{a}++])); SHOW({a}); SHOW(_Alignof({t}[3])); SHOW(sizeof({t}[{a}][2]) / sizeof({t}[{a}]));'
        if k == 3:   # a flexible array member
            f = self.name('F')
            self.top.append(f'struct {f} {{ {t} n; {u} d[]; }}; {R.choice(["", "static "])}struct {f} {a} = {{{n & 1}, {{1, 2, {m}}}}};')
            return f'SHOW(sizeof(struct {f})); SHOW({a}.n); SHOW({a}.d[0]); SHOW({a}.d[2]); SHOW((char*){a}.d - (char*)&{a});'
        if k == 4:   # strings in arrays, too long by the zero
            q, w = R.choice([('char', ''), ('unsigned char', ''), ('signed char', ''), ('unsigned short', 'L'), ('unsigned short', 'u'), ('unsigned', 'U'), ('char', 'u8')])
            text = R.choice(['"abc"', '("abc")' if not w else '"abc"', '{"abc"}', '"a" "b\\0c"', '"\\x41z"', '"\\u00e9"'])
            text = text if not w else text.replace('"', w + '"', 1)
            dim = R.choice(['', '', '3', '7'])
            st = R.choice(['', 'static '])
            return f'{st}{q} {a}[{dim}] = {text}; SHOW(sizeof {a}); for (int i = 0; i < sizeof {a} / sizeof *{a}; ++i) SHOW({a}[i]);'
        if k == 5:   # arrays of strings, and a list with designators in both dimensions
            return f'static const char* const {a}[] = {{[{m}] = "x{n}", [1] = "yy", "zz"}}; SHOW(sizeof {a} / sizeof *{a}); for (int i = 0; i <= {m}; ++i) printf("%s ", {a}[i] ? {a}[i] : "-"); {t} {b}[][3] = {{1, 0, 1, [{n}][1] = 1, 1, 1}}; SHOW(sizeof {b}); for (int i = 0; i < sizeof {b} / sizeof **{b}; ++i) SHOW((*{b})[i]);'
        if k == 6:   # numbers of any type through "..."
            f = self.name('w')
            kinds = [R.choice(['int', 'unsigned', 'long long', 'double', 'char*'] + ([s] if s else [])) for _ in range(R.randrange(1, 5))]
            reads = ''.join(f'show_{x[0]}(&(({x[1]} {x[0]}[]){{va_arg(l, {x[1]} {x[0]})}})[0]); ' if isinstance(x, tuple) else 'printf("%s ", va_arg(l, char*)); ' if x == 'char*' else f'SHOW(va_arg(l, {x})); ' for x in kinds)
            reads = reads.replace('va_arg', '__builtin_va_arg')
            self.top.append(f'static int {f}(int n, ...) {{ va_list l, k; __builtin_va_start(l, n); __builtin_va_copy(k, l); {reads}__builtin_va_end(l); __builtin_va_end(k); return n; }}')
            given = [f'({x[1]} {x[0]}){self.braces(x, False, 0)}' if isinstance(x, tuple) else f'"s{n}"' if x == 'char*' else R.choice([f'(float){n}.5f', '2.25']) if x == 'double' else R.choice(["'c'", '(short)-3', '(_Bool)5', '-7']) if x == 'int' else f'({x}){self.constant()}' for x in kinds]
            return f'SHOW({f}({n}, {", ".join(given)}));'
        if k == 7:   # old-style parameters are passed as they are promoted
            f = self.name('o')
            x, y, z = R.choice(['char', 'short', 'unsigned char', '_Bool', 'unsigned short', 'signed char']), R.choice(['float', 'double']), R.choice(['long long', 'int', 'unsigned'])
            self.top.append(f'static {R.choice([t, "int"])} {f}(p, q, r) {x} p; {z} r; {y} q; {{ p += 1; q *= 2; SHOW(p); SHOW(q * 4); SHOW(r); return p + q + r; }}' if R.random() < .7 else f'int {f}(p, q, r) {x} p, *r; {y} q; {{ p++; SHOW(*r); return p + q; }}')
            last = f'({z}){n}' if '*r' not in self.top[-1] else f'({x}[]){{{n}}}'
            return f'SHOW({f}(({x}){m}, {R.choice(["(float)1.5f", "2.5"])}, {last}));'
        if k == 8:   # complex numbers
            f = R.choice(['float', 'double'])
            return f'_Complex {f} {a} = {n} + {m}.0i; {a} *= {a}; {a} {R.choice(["+=", "-=", "*="])} {n}; _Complex double {b} = ~{a}; SHOW(__real__ {b}); SHOW(__imag__ {b}); SHOW({a} == {b}); SHOW(sizeof {a}); __imag__ {a} = 3; SHOW(__imag__({a} + {b}) * 2); SHOW(!{a}); SHOW(({t}){a} != 0);'
        if k == 9:   # atomics (not _Bool: clang adds to one as to a byte, and it holds 5 then)
            v = R.choice(['int', 'unsigned char', 'long long', 'short', 'unsigned'])
            return f'{R.choice(["", "static "])}_Atomic {v} {a} = {n}; {a} += {m}; SHOW({a}); SHOW({a}++); SHOW(++{a}); SHOW({a} {R.choice(["|=", "&=", "^=", "-=", "*="])} {m}); {v} {b} = {a}; SHOW({b}); SHOW({a} = 1); SHOW(sizeof {a});'
        if k == 10 and s:   # members of values: of an assignment, a call, a choice, a list
            f = self.name('h')
            self.top.append(f'static {s[1]} {s[0]} {f}({s[1]} {s[0]} p) {{ return p; }}')
            return f'{s[1]} {s[0]} {a} = {self.braces(s, False, 1)}, {b} = {{0}}; show_{s[0]}(&{a}); {b} = {f}({a}); show_{s[0]}(&{b}); {c}: ; {s[1]} {s[0]} {c} = {e} ? {a} : {f}({b}); show_{s[0]}(&{c}); {a} = {b} = {self.literal(s, 1)}; show_{s[0]}(&{a}); {b} = (SHOW(1), {f}({f}({a}))); show_{s[0]}(&{b}); {b} = ({{ {s[1]} {s[0]} q = {a}; q; }}); show_{s[0]}(&{b});'
        if k == 11 and s and s[1] == 'struct':   # a bit-field or number of a struct, changed in place
            ms = [x for x in s[2] if x[1] in NUMBERS and not x[2]]
            if ms:
                x = R.choice(ms)
                text = f'{s[1]} {s[0]} {a} = {self.braces(s, False, 1)}, *{b} = &{a}; '
                for _ in range(4):
                    text += R.choice([f'SHOW({b}->{x[0]} = {e});', f'SHOW({b}->{x[0]} |= {n});', f'SHOW({b}->{x[0]} ^= {m});', f'SHOW({b}->{x[0]} &= {e});', f'SHOW(+{b}->{x[0]});', f'SHOW(~{b}->{x[0]} & 255);', f'SHOW({b}->{x[0]} < -1);', f'SHOW(-{b}->{x[0]} / 2);', f'SHOW(({a}.{x[0]} ? {a}.{x[0]} : {n}));', f'SHOW({b}->{x[0]} >> 1);', f'{b}->{x[0]} = 0; SHOW({b}->{x[0]}++); SHOW({b}->{x[0]}--);']) + ' '
                return text + f'show_{s[0]}({b});'
        if k == 12:  # GNU's "x ?: y", choices of pointers and of void
            return f'SHOW({e} ?: {m}); const int* {a} = {e} & 1 ? shared + {n - 1} : 0; SHOW({a} ? *{a} : -1); void* {b} = {e} ? (void*)0 : (int*)&shared[1]; SHOW({b} == 0); SHOW(({e} ? (void*)&shared[1] : (int*)0) != 0); {e} ? (void)SHOW(1) : (void)SHOW(2); SHOW(({e} ? 1.5f : {m}) * 2);'
        if k == 13:  # definitions that are only tentative
            q = R.choice(NUMBERS)
            self.top.append(f'{q} {a}[]; extern {q} {a}[{m}]; static {q} {b}; static {q} {b}; int {c}(void) {{ {a}[1] = 1; {b} = 1; return sizeof {a}; }} {q} {a}[{m}]; static {q} {b} = {n & 1};')
            return f'SHOW({b}); SHOW({c}()); SHOW({a}[1]); SHOW({a}[0]); SHOW({b});'
        if k == 14 and s:  # compound literals with static storage, and pointers into them
            f = self.name('q')
            self.top.append(f'static {s[1]} {s[0]}* {f} = &({s[1]} {s[0]}){self.braces(s, True, 1)}; static int* {a} = &((int[]){{1, [3] = {n}, {m}}})[3]; static {t} {b}[] = ({t}[]){{1, 0, [{m}] = 1}}; static const char* {c} = "abcdef" + {n};')
            return f'show_{s[0]}({f}); SHOW({a}[0]); SHOW({a}[1]); SHOW({a}[-1]); SHOW(sizeof {b}); SHOW({b}[{m}]); printf("%s ", {c});'
        if k == 15:  # a literal in a loop is made anew each time round
            return f'{t}* {a}[2] = {{0}}; for (int i = 0; i < 2; ++i) {{ {a}[i] = ({t}[3]){{i, i + 1}}; {a}[i][2] += 1; SHOW({a}[i][0]); SHOW({a}[i][1]); SHOW({a}[i][2]); }}'
        if k == 16:  # pointers as numbers and back
            q = R.choice(['int', 'short', 'unsigned long long', 'char'])
            return f'{q} {a}[5] = {{1, 2, 3, 4, 5}}, *{b} = {a} + {n}; SHOW({b} - {a}); SHOW(*{b}--); SHOW(*--{b} ); SHOW({b} < {a} + 1); SHOW((unsigned long long){b} - (unsigned long long){a}); void* {c} = {b}; SHOW(*({q}*){c}); SHOW((char*)({c} + 1) - (char*){c}); SHOW(sizeof(void)); SHOW(({b} + 1)[0]); SHOW(1[{a}]); SHOW(!{b});' if n > 1 else 'SHOW(sizeof(int(*)(void)));'
        if k == 17:  # functions through pointers of several spellings
            f = self.name('d')
            self.top.append(f'static {t} {f}({u} x) {{ return x != 0; }} static {t} (*{a}[])({u}) = {{{f}, &{f}, *{f}}};')
            return f'SHOW({a}[{n % 3}]({e})); SHOW((*{a}[0])(0)); SHOW((***{f})(1)); SHOW({a}[1] == {f}); {t} (*{b})() = ({t}(*)()){a}[2]; SHOW({b} != 0); SHOW(sizeof {f}(1));'
        if k == 18:  # switches on wide and narrow values, ranges
            v = R.choice(['long long', 'unsigned long long', 'signed char', 'unsigned char', 'short', '_Bool'])
            return f'{v} {a} = {R.choice([e, "-1", "200", "0x100000001ll"])}; switch ({a}) {{ case -128 ... -1: SHOW(1); case 0: SHOW(2); break; {"case 0x100000001ll: SHOW(3); break; " if "long" in v else ""}case 1 ... 9: SHOW(4); default: SHOW(5); }}' if v != '_Bool' else f'_Bool {a} = {e}; switch ({a}) {{ case 0: SHOW(1); break; case 1: SHOW(2); }}'
        if k == 19:  # block-scope declarations of things of the file
            self.top.insert(1, f'static int {b}_f(int); extern {t} {c};')
            self.top.append(f'static int {b}_f(int x) {{ return x * {m}; }} {t} {c} = {n & 1};')
            return f'{{ int {c} = 5; {{ extern {t} {c}; SHOW({c}); int {b}_f(int); SHOW({b}_f({n})); }} SHOW({c}); }}'
        if k == 20:  # labels, declared per block
            return f'int {a} = 0; for (int i = 0; i < 2; ++i) {{ __label__ again; again: SHOW({a}); if (++{a} % {m}) goto again; }}'
        if k == 21:  # numbers of odd spellings, and the types of literals
            spelled = ['KIND("a")', 'KIND(L"a")', 'KIND(u8"a")', 'KIND(__func__)', "KIND(U'a')", "KIND(L'a')", 'KIND(1.0f)', 'KIND(1l)', 'KIND(0x80000000)', 'KIND(2147483648)', 'KIND(1ull)', 'KIND(sizeof 1)', 'KIND(&shared[1] - shared)', 'KIND(shared)',
                       '0x1.8p3', '1e3', '0x7fffffff', '0x80000000', '0xffffffff', '4294967296', '0x8000000000000000', '2147483648', '037777777777', '0b1011', '1ull << 40', '-2147483648', '.5f * 4', '1.0L', '10i64', '5ui8', '0xFFui64', '1u - 2', '-1 < 0u', '(char)-1 < 0', '0xffffffffu + 1', '-7 / 2', '-7 % 4', '-7 >> 1', '~0u >> 1']
            return ' '.join(f'SHOW({R.choice(spelled)});' for _ in range(4))
        if k == 22:  # __typeof__ and the type of an expression
            return f'__typeof__({e} + (short)1) {a} = {m}; SHOW({a}); __typeof__(&{a}) {b} = &{a}; SHOW(*{b}); __typeof__({t}[{n}]) {c} = {{1}}; SHOW(sizeof {c}); SHOW({c}[{n - 1}]); __auto_type {a}_x = (unsigned char){n}; SHOW({a}_x); SHOW(_Generic({e}, default: 1, {t}*: 2)); SHOW(__builtin_types_compatible_p({t}, {R.choice(NUMBERS)})); SHOW(__builtin_choose_expr({n} > 2, 1u, 2.5));'
        if k == 23:  # a union read through another member
            return f'union {{ {t} x; unsigned char b[8]; struct {{ unsigned lo : {n + 3}, hi : {m + 5}; }}; }} {a} = {{.b = {{1, 0, {n}}}}}; SHOW({a}.x != 0); SHOW({a}.lo); SHOW({a}.hi); {a}.hi = {m}; SHOW({a}.b[0]); SHOW({a}.b[1]); SHOW(sizeof {a});'
        if k == 24:  # thread-local and static, packed and aligned
            return f'static _Thread_local {t} {a} = {n & 1}; SHOW({a}); {a} ^= 1; SHOW({a}); struct __attribute__((packed)) {{ char a; {t} b; int c : {n}; double d; }} {b} = {{1, 1, -1, 2.5}}; SHOW(sizeof {b}); SHOW({b}.b); SHOW({b}.c); SHOW({b}.d * 2); _Alignas(32) char {c} = 3; SHOW((unsigned long long)&{c} % 32); SHOW(_Alignof(__typeof__({b})));'
        # "static" and "const" in the brackets of a parameter, and an array's length from another parameter.
        f = self.name('r')
        self.top.append(f'static int {f}(int n, {t} a[static const {n}], int m, {t} b[n][m], {t} c[*const]) {{ SHOW(sizeof a); SHOW(sizeof b[0]); SHOW((char*)&b[1][1] - (char*)b); return a[0] + b[1][1] + (c != 0); }}'.replace('[*const]', '[const]'))
        return f'{t} {a}[3][{m}] = {{{{1}}, {{0, 1}}}}; SHOW({f}(3, {a}[0], {m}, {a}, *{a}));'

    def body(self, count):
        return ''.join(self.statement(2, '    ') for _ in range(count))

    def function(self):
        n = self.name('f')
        result = self.number()
        types = [self.number() if R.random() < .75 or not self.structs else R.choice(self.structs) for _ in range(R.randrange(0, 4))]
        old = R.random() < .3
        names = [self.name('p') for _ in types]
        spell = [t if isinstance(t, str) else f'{t[1]} {t[0]}' for t in types]
        self.locals = [a for a, t in zip(names, types) if isinstance(t, str)]
        self.assignable = [(a, t) for a, t in zip(names, types) if isinstance(t, str)]
        inner = self.body(R.randrange(1, 4))
        shown = ''.join(f'    show_{t[0]}(&{a});\n' for a, t in zip(names, types) if not isinstance(t, str))
        end = f'    return (signed char)({self.expression(2)});\n'
        if old:
            head = f'{result} {n}({", ".join(names)})' + ''.join(f' {t} {a};' for a, t in zip(names, spell))
            if R.random() < .5: self.top.append(f'{result} {n}();')
        else:
            head = f'{R.choice(["", "static ", "static inline "])}{result} {n}({", ".join(f"{t} {a}" for a, t in zip(names, spell)) or "void"})'
        self.top.append(f'{head} {{\n{shown}{inner}{end}}}')
        self.functions.append((n, result, types))

    def make(self):
        self.locals, self.assignable = [], []
        self.top.append('static const int shared[4] = {11, 22, 33, 44};')
        self.top.append('static int total(int n, int a[n]) { int s = 0; for (int i = 0; i < n; ++i) s += a[i]; return s; }')
        self.top.append('static int rows(int n, int m, int (*a)[m]) { int s = 0; for (int i = 0; i < n; ++i) for (int k = 0; k < m; ++k) s += a[i][k] * (int)(sizeof *a / sizeof(int)); return s; }')
        for _ in range(R.randrange(0, 3)): self.make_enum()
        for _ in range(R.randrange(1, 5)): self.make_struct()
        shown = []
        for _ in range(R.randrange(1, 5)):
            n = self.name('g')
            if R.random() < .5:
                t = self.number()
                self.top.append(R.choice([f'{t} {n} = {self.constant()};', f'static {t} {n} = {self.constant()};', f'{t} {n};\n{t} {n} = {self.constant()};\n{t} {n};', f'extern {t} {n}; {t} {n};']))
                self.globals.append((n, t))
            else:
                s = R.choice(self.structs)
                dim = R.choice([0, 0, 1, 3])
                v = self.braces(s, True, 1)
                if dim: v = '{' + ', '.join(R.choice([f'[{R.randrange(dim)}] = ', '[0] = ', '']) + self.braces(s, True, 1) if i == 0 else f'[{R.randrange(dim)}] = ' + self.braces(s, True, 1) for i in range(R.randrange(1, 4))) + '}'
                self.top.append(f'{R.choice(["", "static ", "const "])}{s[1]} {s[0]} {n}{f"[{dim}]" if dim else ""} = {v};')
                shown += [f'    show_{s[0]}(&{n}{f"[{i}]" if dim else ""});\n' for i in range(max(dim, 1))]
        for _ in range(R.randrange(1, 4)): self.function()
        self.locals, self.assignable = [], []
        inner = self.body(R.randrange(4, 9))
        ends = ''.join(f'    SHOW({n});\n' for n, t in self.globals)
        return PRE + '\n'.join(self.top) + f'\nint run(void) {{\n{"".join(shown)}{inner}{ends}    return 0;\n}}\n'


for number in range(COUNT):
    print(f'%% {number}')
    print(Program().make(), end='')
