# bitfields.py SEED N: bit-fields of integers, bool and enumerations through assignments, compound assignments, ++, --,
# conditional and comma expressions, references to the result, comparisons and overload choice
import random, sys

seed = int(sys.argv[1])
N = int(sys.argv[2])


def gen(R):
    o = ['extern "C" int printf(const char*, ...);',
         'enum E { e0, e1, e2, e3, e7 = 7 };', 'enum class C : unsigned char { c0, c1, c2, c3 };', 'enum F : signed char { fn = -3, f0 = 0, f3 = 3 };',
         'static int pick(int) { return 1; }', 'static int pick(unsigned) { return 2; }', 'static int pick(long long) { return 3; }',
         'static int pick(bool) { return 4; }', 'static int pick(E) { return 5; }',
         'static int pick(unsigned long long) { return 6; }', 'static int pick(char) { return 7; }', 'static int pick(short) { return 8; }',
         'static int pick(signed char) { return 9; }', 'static int pick(unsigned char) { return 10; }', 'static int pick(F) { return 11; }']
    fields = []
    o.append('struct S {')
    for i in range(R.randrange(4, 9)):
        t = R.choice(['int', 'unsigned', 'bool', 'E', 'C', 'F', 'long long', 'unsigned long long', 'short', 'unsigned char', 'char', 'signed char'])
        w = {'bool': 1, 'E': R.choice([3, 4, 8]), 'C': R.choice([2, 3, 8]), 'F': R.choice([3, 4, 8])}.get(t)
        if w is None:
            most = {'short': 16, 'unsigned char': 8, 'char': 8, 'signed char': 8, 'long long': 64, 'unsigned long long': 64}.get(t, 32)
            w = R.choice([1, 2, 3, 7, most - 1, most, R.randrange(1, most + 1)])
        fields.append((f'f{i}', t, w))
        if R.random() < 0.15:
            o.append('    int : 0;')
        o.append(f'    {t} f{i} : {w};')
    o.append('};')
    o.append('int run() {')
    o.append('    S s{}; S q{}; long long sum = 0;')

    def value(t):
        if t == 'bool':
            return R.choice(['true', 'false', '2', 'sum & 1'])
        if t == 'E':
            return R.choice(['e0', 'e3', 'e7', 'static_cast<E>(sum & 7)'])
        if t == 'C':
            return R.choice(['C::c1', 'C::c3', 'static_cast<C>(sum & 3)'])
        if t == 'F':
            return R.choice(['fn', 'f3', 'static_cast<F>((sum & 3) - 1)'])
        return R.choice(['1', '-1', '5', '127', '128', '255', '-128', '65537', '2147483647', '-5000000000LL', 'sum', 'static_cast<int>(sum) * 3'])

    for _ in range(30):
        n, t, w = R.choice(fields)
        same = [f for f in fields if f[1] == t]
        m = R.choice(same)[0]
        a = f's.{n}'
        number = t not in ('bool', 'E', 'C', 'F')
        ops = ['assign', 'chain', 'cond', 'comma', 'compare', 'read']
        if number:
            ops += ['compound', 'compound', 'inc', 'shift', 'pick', 'mixed']
        if t == 'bool':
            ops += ['boolop', 'pick']
        if t in ('E', 'F'):
            ops += ['pick', 'arith']
        op = R.choice(ops)
        if op == 'assign':
            line = f'sum += static_cast<long long>({a} = static_cast<{t}>({value(t)}));'
        elif op == 'chain':
            line = f'q.{m} = {a} = static_cast<{t}>({value(t)}); sum += static_cast<long long>(q.{m});'
        elif op == 'cond':
            line = f'{a} = (sum & 1) ? q.{m} : static_cast<{t}>({value(t)}); sum += static_cast<long long>({a});'
        elif op == 'comma':
            line = f'(q.{m} = static_cast<{t}>({value(t)}), {a}) = q.{m}; sum += static_cast<long long>({a});'
        elif op == 'compare':
            line = f'sum += ({a} == q.{m}) + ({a} < static_cast<{t}>({value(t)})) * 2;'
        elif op == 'read':
            line = f'{{ const auto& r = {a}; auto c = {a}; {a} = static_cast<{t}>({value(t)}); sum += static_cast<long long>(r) * 5 + static_cast<long long>(c) + static_cast<long long>(sizeof(c)); }}'
        elif op == 'compound':
            o2 = R.choice(['+=', '-=', '*=', '&=', '|=', '^='])
            v = R.choice(['1', '3', '-2', '100'])
            line = f'sum += ({a} {o2} {v}) + 0;'
        elif op == 'inc':
            line = R.choice([f'sum += ++{a};', f'sum += {a}++;', f'sum += --{a};', f'sum += {a}--;', f'sum += ++++{a};', f'--{a} += 2; sum += {a};', f'(++{a}) = 3; sum += {a};'])
        elif op == 'shift':
            line = f'{a} {R.choice([">>=", "%=", "/="])} {R.choice([1, 3, 2])}; sum += {a};'
        elif op == 'pick':
            line = f'sum += pick({a}) + pick({a} = {a}) * 10' + (f' + pick(+{a}) * 100 + pick({a} + 0) * 1000;' if t != 'bool' else ';')
        elif op == 'mixed':
            line = f'sum += ({a} < -1) + ({a} - 100 < 0) * 2 + ({a} * -1 > 0) * 4; sum += static_cast<long long>({a} >> 1) + static_cast<long long>(~{a});'
        elif op == 'boolop':
            line = f'{a} |= (sum & 4) != 0; {a} ^= true; {a} &= {a}; sum += {a} + {a} * 2;'
        else:
            line = f'sum += {a} + q.{m} * 2; sum += {a} < 2;'
        o.append('    ' + line)
        o.append('    printf("%lld ", sum); sum %= 100003;')
    o.append('    return static_cast<int>(sum);\n}')
    return o


for case in range(N):
    print(f'%% bits{seed}_{case}')
    print('\n'.join(gen(random.Random(seed * 1000 + case))))
