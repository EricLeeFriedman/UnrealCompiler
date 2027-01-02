# operators_chosen.py SEED N: the sets of calls.py as operator functions: members (with qualifiers, of a base too), functions of the class's
# namespace, friends, of one class or two, beside what their conversion functions offer to the operators of the language. Each function's result
# says its number and what was deduced; a built-in operator's answer is 500 and its result type. Comparisons and "!=" are also asked of the
# other way round, which C++20 takes from "==" and "<=>".
# (SETS in the environment: how many sets a program has.)
import os
import random
import re
import sys

import calls

PRE = calls.PRE.replace('    template <class T> static T&& move(T&);', '    template <class F> static F obj(); template <class F> static F& ref();\n    template <class T> static T&& move(T&);', 1)
PRE += '''template <class T> struct Answer { static constexpr int value = 500000 + Tag<T>::id; }; template <int N, class... T> struct Answer<R<N, T...>> { static constexpr int value = R<N, T...>::value; };
template <class T> struct Answer<T&> { static constexpr int value = Answer<T>::value; };
'''
BINARY = ['+', '-', '*', '/', '%', '&', '|', '^', '<<', '>>', '&&', '||', ',', '->*', '=', '+=', '<<=', '&=', '[]']
COMPARE = ['==', '!=', '<', '>', '<=', '>=']
UNARY = ['-', '+', '*', '&', '!', '~', '++', '--', '->']


class Maker(calls.Maker):
    def class_param(self, k, i):
        r = self.r
        c = r.choice([f'A{k}', f'A{k}', f'B{k}', f'N{k}<T>', f'Base{k}'])
        return r.choice(['{}', 'const {}&', 'const {}&', '{}&', '{}&&', 'const {}&&']).format(c) + f' p{i}'

    def one(self, k, op, operands, member, compare):
        """One operator function for `operands` operands: its text, and its parameters."""
        r = self.r
        arity = operands - member
        params, heads, deduced, kinds = [], [], [], []
        for i in range(arity):
            first = i == 0 and not member
            how = r.random()
            if first and how < .75 or how < .25:
                text = self.class_param(k, i)
                if '<T>' in text:
                    kinds.append('T')
            elif how < .6:
                text = self.plain_param(i)
            elif how < .75:
                constraint = r.choice(['', '', r.choice(calls.CONSTRAINTS) + ' '])
                text = r.choice(['auto', 'auto&&', 'const auto&', 'auto&']).replace('auto', constraint + 'auto') + f' p{i}'
            else:
                t = r.choice(['T', 'T', 'U'])
                form = r.choice([p for p in calls.PATTERNS if '[N]' not in p])
                kinds.append(t)
                text = form.format(T=t, n=f'p{i}')
                text = text if f'p{i}' in text else f'{text} p{i}'
            params.append(text)
        for t in ('T', 'U'):
            if t in kinds:
                heads.append(f'{r.choice(calls.CONSTRAINTS) if r.random() < .2 else "class"} {t}')
                deduced.append(t)
        self.number += 1
        n = self.number
        clause = ''
        if 'T' in deduced and r.random() < .15:
            clause = ' requires ' + r.choice(['Number<T>', 'Small<T>', 'SmallNumber<T>', '(!Int<T>)', 'Number<T> && Small<T>', 'requires(T t) { t + 1; }'])
        head = f'template <{", ".join(heads)}> ' if heads else ''
        for i, p in enumerate(params):
            if 'auto' in p:
                deduced.append(f'decltype(p{i})')
        result = 'bool' if compare and r.random() < .6 else f'R<{", ".join([str(n)] + deduced)}>'
        end = ' = delete;' if r.random() < .05 else ';'
        return head, result, ', '.join(params), clause, end, n

    def set(self, k, out, asks):
        r = self.r
        self.number = 0
        kind = r.choice(['binary', 'binary', 'compare', 'compare', 'compare', 'unary'])
        ops = [r.choice(BINARY)] if kind == 'binary' else [r.choice(UNARY)] if kind == 'unary' else r.choice([['=='], ['==', '!='], ['<=>'], ['<'], ['<', '<=>'], ['==', '<=>'], ['>', '<']])
        inside_only = ops[0] in ('=', '[]', '->')
        text = {'A': [], 'B': [], 'Base': [], 'N': []}
        free = []
        seen = set()
        for _ in range(r.randint(2, 6)):
            op = r.choice(ops)
            operands = 1 if kind == 'unary' and not (op in ('++', '--') and r.random() < .3) else 2
            if kind == 'binary' and op in ('-', '+', '*', '&') and r.random() < .05:
                operands = 1
            where = r.choice(['A', 'A', 'A', 'B', 'Base', 'N']) if inside_only or r.random() < .45 else 'free'
            member = where != 'free'
            head, result, written, clause, end, n = self.one(k, op, operands, member, kind == 'compare')
            if op in ('++', '--') and operands == 2:
                if 'decltype' in result:
                    continue
                written = 'int' if member else written.split(' p1')[0].rsplit(',', 1)[0] + ', int'
            if op == '<=>' and result == 'bool':
                result = 'int'
            if head and ('T' in head and not re.search(r'\bT\b', written) or 'U' in head and not re.search(r'\bU\b', written)):
                continue
            if not member and not re.search(r'\b(A|B|N|Base)\d', written):
                continue
            quals = r.choice(['', ' const', ' const', ' const', ' const &', ' &&', ' &']) if member else ''
            deduced = 'decltype' in result
            if where == 'N':
                head, result = re.sub(r'\bT\b', 'V', head), re.sub(r'\bT\b', 'V', result)
                written, clause = re.sub(r'\bT\b(?! t\))', 'V', written), re.sub(r'\bT\b', 'V', clause)
            key = (where, op, re.sub(r' p\d', '', written), quals.replace('&', '') if member else '', head, clause)
            reference = '&' in quals
            if key[:3] + key[3:4] in {x[:3] + x[3:4] for x in seen}:
                continue
            if member and any(x[0] == where and x[1] == op and x[2] == key[2] and x[6] != reference for x in seen):
                continue
            seen.add(key + (reference,))
            friend = not member and r.random() < .3 and not head and 'auto' not in written and re.search(r'\bA\d', written)
            if deduced:
                declared = f'{head}auto operator{op}({written}){quals} -> {result}{clause}{end}  // {n}'
            else:
                declared = f'{head}{result} operator{op}({written}){quals}{clause}{end}  // {n}'
            if friend:
                text['A'].append('    friend ' + declared)
            elif member:
                text[where].append('    ' + declared)
            else:
                free.append(declared)
        conversions = {'A': [], 'B': []}
        for c in ('A', 'B'):
            for target in r.sample(['int', 'double', 'const char*', 'bool', 'int*', 'int&', f'{"BA"[c == "B"]}{k}', 'E', 'int (*)(int)', f'const {"BA"[c == "B"]}{k}&'], r.choice([0, 0, 1, 1, 2])):
                name = f'operator {target}' if '(*)' not in target else 'operator decltype(&fi)'
                conversions[c].append(f'    {r.choice(["", "", "", "explicit "])}{name}(){r.choice(["", " const", " const"])};')
        made = r.choice(['int', 'double', 'const char*', f'const A{k}&', 'S'])
        out.append(f'namespace n{k} {{\nstruct A{k}; struct B{k}; template <class T> struct N{k};')
        out.append(f'struct Base{k} {{')
        out += text['Base'] + ['};']
        based = r.random() < .5 or bool(text['Base'])
        out.append(f'struct A{k}{f" : Base{k}" if based else ""} {{')
        out += text['A'] + conversions['A'] + ([f'    A{k}(); {r.choice(["", "explicit "])}A{k}({r.choice(["int", "double", "S", "const char*"])});'] if r.random() < .3 else []) + ['};']
        out.append(f'struct B{k}{f" : A{k}" if r.random() < .25 else ""} {{')
        out += text['B'] + conversions['B'] + ([f'    B{k}(); {r.choice(["", "explicit "])}B{k}({made});'] if r.random() < .4 else []) + ['};']
        out.append(f'template <class T> struct N{k}{f" : Base{k}" if r.random() < .2 else ""} {{')
        out += text['N'] + ([f'    N{k}(); N{k}(T);'] if r.random() < .3 else []) + ['};']
        out += free + ['}']
        objects = [f'n{k}::A{k}', f'n{k}::A{k}', f'n{k}::A{k}', f'n{k}::B{k}', f'n{k}::B{k}', f'n{k}::N{k}<int>', f'n{k}::N{k}<S>', f'n{k}::Base{k}']
        asked = [o for o in ops if o != '<=>'] * 2 + (COMPARE if kind == 'compare' else [])

        def given(other, op=''):
            if other and r.random() < .5:
                a = self.argument()
                return None if a.startswith('{') and r.random() < .8 or op == ',' and a.strip('&') in ('fo', 'ft', 'Mem::o') else a if re.fullmatch(r'Z::[\w:.]+|\d+|Z::\w+\([^()]*\)|\{.*\}', a) else f'({a})'
            how = r.choice(['ref', 'ref', 'const', 'obj'])
            c = r.choice(objects)
            return f'Z::template obj<{c}>()' if how == 'obj' else f'Z::template ref<{"const " if how == "const" else ""}{c}>()'
        for _ in range(40):
            op = r.choice(asked)
            if kind == 'unary':
                a = given(False)
                asks.append(f'({a}{op})' if op in ('++', '--') and r.random() < .4 else f'({a}.operator->())' if op == '->' else f'({op}{a})')
                continue
            a, b = given(True, op), given(True, op)
            if a is None or b is None or a.startswith('{') or ('Z::template' not in a and 'Z::template' not in b):
                a, b = given(False), b or given(False)
            if b.startswith('{') and op not in ('=', '+=', '<<=', '&=', '[]'):
                b = given(False)
            asks.append(f'({a}[{b}])' if op == '[]' else f'({a} {op} {b})')

    def program(self):
        out = []
        asks = []
        for k in range(int(os.environ.get('SETS', '1'))):
            self.set(k, out, asks)
        text = PRE + '\n'.join(out) + '\n'
        for k, ask in enumerate(asks):
            text += f'template <class Z> constexpr int q{k}() {{ if constexpr (requires {{ {ask}; }}) return Answer<decltype({ask})>::value; else return 0; }}\n'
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
