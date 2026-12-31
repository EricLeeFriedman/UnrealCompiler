# unset_members.py SEED COUNT: variables of classes that may leave a member without a value: whether they are made by a constant or when the program starts,
# which is_constant_evaluated() tells, and what is read of them before that.
import random, sys
seed, count = int(sys.argv[1]), int(sys.argv[2]); R = random.Random(seed)
PRE = '''extern "C" int printf(const char*, ...);
constexpr int ic(int n) { return __builtin_is_constant_evaluated() ? n : -n; }
struct E {};
'''
# (What a base or a member leaves without a value in an object whose constructor's body does something is not told: no such bodies here.)
for case in range(count):
    n = [0]
    def num(): n[0] += 1; return n[0]
    out = [PRE]; names = []; show = {}; given = {}
    for k in range(R.randint(2, 5)):
        c = f'C{k}'; fields = []; shown = []; unset = []; nested = False
        base = ''
        if names and R.random() < .3: nested = True; b = R.choice(names); base = b; shown += [f'.{b}::' + x[1:] if x.count('.') == 1 else x for x in show[b] if x.count('.') == 1 and '::' not in x]
        for i in range(R.randint(1, 4)):
            m = R.randint(0, 11); f = f'{"abcd"[i]}{k}'
            if m < 4: fields.append(f'int {f} = ic({num()});'); shown.append('.' + f)
            elif m < 6: fields.append(R.choice([f'int {f};', f'int* {f};', f'double {f};', f'char {f}[3];', f'short {f} : 5;'])); unset.append((f, fields[-1]))
            elif m == 6: fields.append(R.choice(['int : 4;', f'E {f};', f'union {{ int {f}; char u{f}; }};', f'int {f}[2] = {{}};', f'int {f}{{}};']))
            elif m == 7: fields.append(f'int {f}[2] = {{ic({num()}), 3}};'); shown.append(f'.{f}[0]')
            elif names:
                nested = True; t = R.choice(names); z = R.choice(['', '', '[2]', '{}']); fields.append(f'{t} {f}{z};'); shown += [f'.{f}{"[1]" if z == "[2]" else ""}{x}' for x in show[t][:2]]
        style = R.randint(0, 6); ctor = ''
        init = [f'{f}{R.choice(["()", "{}"])}' for f, d in unset if R.random() < .4]
        body = ' '.join(f'{f}[0] = 1;' + (f' {f}[1] = {f}[2] = 2;' if R.random() < .5 else '') if '[3]' in d else f'{f} = {{}};' for f, d in unset if R.random() < .3 and not nested)
        head = (' : ' + ', '.join(init)) if init else ''
        args = ''
        if style == 1: ctor = f'constexpr {c}(){head} {{ {body} }}'
        if style == 2: ctor = f'constexpr {c}() = default;'
        if style == 3: ctor = f'constexpr {c}(int q){head} {{ {body} }} constexpr {c}() : {c}(1) {{}}'
        if style == 4: ctor = f'{c}() = default; constexpr {c}(int){head} {{ {body} }}'; args = '(5)'
        out.append(f'struct {c}{" : " + base if base else ""} {{ {" ".join(fields)} {ctor} }};')
        names.append(c); show[c] = shown; given[c] = args
    vs = []; run = []; decl = []
    for i in range(R.randint(3, 7)):
        t = R.choice(names); a = given[t]; v = f'v{i}'; w = R.randint(0, 8); arr = R.random() < .25
        ini = R.choice(['', '', '', a, a, '{}', f' = {t}()']) if not arr else R.choice(['', '', '', '{}', ' = {}'])
        d = f'{t} {v}{"[2]" if arr else ""}{ini};'; q = v + ('[1]' if arr else '')
        if w < 4: decl.append(R.choice(['', 'static ', 'inline ']) + d);
        elif w == 4: decl.append(f'struct H{i} {{ static inline {d} }};'); q = f'H{i}::{q}'
        elif w == 5: decl.append(f'template <class T> struct H{i} {{ static inline {d} }};'); q = f'H{i}<int>::{q}'
        elif w == 6: decl.append(f'template <class T> {d}'); q = f'{v}<int>' + ('[1]' if arr else '')
        else: run.append(f'static {d}')
        for x in show[t]: run.append(f'printf("%d ", {q}{x});')
    out += decl
    print(f'%% l{case}'); print('\n'.join(out)); print('int run() {\n  ' + '\n  '.join(run) + '\n  return 0;\n}')
