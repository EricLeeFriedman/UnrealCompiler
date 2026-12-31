# seh.py SEED COUNT: random structured exception handling: __try with __except and __finally, nested, in loops, switches,
# templates, lambdas and member functions; filters that read the code and call functions; __leave, return, break, continue
# and goto out of protected blocks; faults of the processor and C++ exceptions raised below them, through frames that have
# destructors. Every step adds to a hash that run() returns. Half of the programs are two files, linked with clang's
# object of one of them both ways.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
extern "C" unsigned long _exception_code(void);
extern "C" void* _exception_info(void);
extern "C" int _abnormal_termination(void);
void note(int x);
struct Info { unsigned long* record; void* context; };
struct D { int v; D(int a) : v(a) { note(a); } ~D() { note(v + 1000); } };
struct Big { int e[6]; };
'''
# (With two files these are declared in both and defined in the first.)
DECLARATIONS = '''extern unsigned h;
extern int budget;
extern volatile int zero;
void note(int x);
void fail(int kind);
void may(int k);
void held(int k);
int filter(unsigned long code, int want);
int see(void* p, int want);
'''
DEFINITIONS = '''unsigned h = 0;
int budget = 0;
void note(int x) { h = h * 131 + static_cast<unsigned>(x) + 1; }
int* volatile nowhere = nullptr;
volatile int zero = 0;
__declspec(noinline) void fail(int kind) {
    note(kind + 100);
    if (kind == 0) *nowhere = 1;
    else if (kind == 1) note(7 / zero);
    else if (kind == 2) throw 11;
    else throw D(kind);
}
__declspec(noinline) void may(int k) {
    if (--budget == 0) fail(k % 3);
}
__declspec(noinline) void held(int k) {
    D d(k);
    may(k);
    D e(k + 1);
    may(k + 1);
}
__declspec(noinline) int filter(unsigned long code, int want) {
    note(static_cast<int>(code & 0xffff) + want);
    if (want == 0) return 1;
    if (want == 1) return code == 0xC0000005u;
    if (want == 2) return code == 0xC0000094u;
    if (want == 3) return code == 0xE06D7363u;
    return 0;
}
__declspec(noinline) int see(void* p, int want) {
    Info* info = static_cast<Info*>(p);
    return filter(info->record[0] & 0xffffffffu, want);
}
'''


class Gen:
    def __init__(s, r, tag):
        s.r = r
        s.tag = tag
        s.labels = 0

    def num(s):
        return s.r.randrange(1, 90)

    def step(s):
        r = s.r
        return r.choice([f'note({s.num()});', f'may({s.num()});', f'may({s.num()});', f'held({s.num()});', 'x = x * 3 + 1; note(x);',
                         f'x += {s.num()}; may(x);', f'b.e[{r.randrange(6)}] += x; note(b.e[{r.randrange(6)}]);', f'y = x + {s.num()};', 'note(y);'])

    def filter_expr(s):
        r = s.r
        want = r.choice([0, 0, 0, 1, 2, 3, 4])
        return r.choice([f'filter(_exception_code(), {want})', f'see(_exception_info(), {want})', '1',
                         f'(note(x + y), filter(_exception_code(), {want}))', f'x > {s.num()} ? 1 : filter(_exception_code(), {want})',
                         f'(may({s.num()}), filter(_exception_code(), {want}))'])

    def block(s, depth, loop, in_try, in_finally):
        out = []
        for _ in range(s.r.randrange(1, 4)):
            out += s.stmt(depth, loop, in_try, in_finally)
        return out

    def body(s, lines):
        return ['{'] + ['    ' + l for l in lines] + ['}']

    def stmt(s, depth, loop, in_try, in_finally):
        r = s.r
        if depth >= 3 or r.random() < 0.4:
            return [s.step()]
        kind = r.choice(['except', 'except', 'finally', 'finally', 'both', 'loop', 'jump', 'switch', 'if'])
        if kind == 'except':
            handler = [r.choice(['note(static_cast<int>(_exception_code() & 0xffff));', f'note(x + {s.num()});'])] + s.block(depth + 1, loop, in_try, in_finally)
            return ['__try'] + s.body(s.block(depth + 1, loop, in_try + 1, in_finally) + ['zero = 0;']) + [f'__except ({s.filter_expr()})'] + s.body(handler)
        if kind == 'finally':
            last = ['note(_abnormal_termination() + 40);'] + s.block(depth + 1, False, 0, True)
            return ['__try'] + s.body(s.block(depth + 1, loop, in_try + 1, in_finally) + ['zero = 0;']) + ['__finally'] + s.body(last)
        if kind == 'both':
            inner = ['__try'] + s.body(s.block(depth + 1, loop, in_try + 1, in_finally) + ['zero = 0;']) + ['__finally'] + s.body([f'note(y + {s.num()}); y += x;'])
            return ['__try'] + s.body(inner) + [f'__except ({s.filter_expr()})'] + s.body([f'note({s.num()});'])
        if kind == 'loop':
            v = f'i{depth}{s.num()}'
            return [f'for (int {v} = 0; {v} < {r.randrange(1, 4)}; ++{v})'] + s.body([f'x += {v};'] + s.block(depth + 1, True, in_try, in_finally))
        if kind == 'switch':
            v = f'k{depth}{s.num()}'
            out = [f'switch (x % 3)', '{']
            for c in range(3):
                out += [f'case {c}:'] + ['    ' + l for l in s.body(s.block(depth + 1, loop, in_try, in_finally))] + ([] if r.random() < 0.3 else ['    break;'])
            return out + ['default: break;', '}']
        if kind == 'if':
            return [f'if (x % {r.randrange(2, 5)} == 0)'] + s.body(s.block(depth + 1, loop, in_try, in_finally)) + ['else'] + s.body(s.block(depth + 1, loop, in_try, in_finally))
        # (A jump out of a __finally is what no program should do: left out.)
        # (And one through two blocks calls one "__finally" right after the other, which is the case above again.)
        if in_finally or in_try > 1:
            return [s.step()]
        jumps = ['return x + y;', f'return {s.num()};', 'return (may(x), x);']
        if loop:
            jumps += ['break;', 'continue;'] * 2
        if in_try:
            jumps += ['__leave;'] * 3
        return [f'if (x % {r.randrange(2, 5)} == 0) {r.choice(jumps)}']

    def function(s, i, callee):
        r = s.r
        name = f'f{s.tag}_{i}'
        lines = ['int y = 1;', 'Big b = {{1, 2, 3, 4, 5, 6}};']
        for _ in range(r.randrange(1, 4)):
            lines += s.stmt(0, False, 0, False)
            if callee and r.random() < 0.6:
                call = f'x += {callee}(x + {s.num()});'
                if r.random() < 0.7:
                    lines += ['__try'] + s.body([call, 'zero = 0;']) + (['__finally'] + s.body(['note(_abnormal_termination() + 60); note(y);']) if r.random() < 0.5
                                                           else [f'__except ({s.filter_expr()})'] + s.body(['note(y + x);']))
                else:
                    lines.append(call)
        lines.append(f'return x + y + b.e[{r.randrange(6)}];')
        shape = r.choice(['plain', 'plain', 'template', 'member', 'lambda'])
        if shape == 'template':
            return ['template <int N> __declspec(noinline) int ' + name + 't(int x)'] + s.body(lines) + [f'int {name}(int x) {{ return {name}t<{s.num()}>(x); }}'], name
        if shape == 'member':
            return [f'struct S{name} {{', '    int m;', '    __declspec(noinline) int go(int x)'] + ['    ' + l for l in s.body(['x += m;'] + lines)] + [
                '};', f'int {name}(int x) {{ S{name} o{{{s.num()}}}; return o.go(x); }}'], name
        if shape == 'lambda':
            return [f'int {name}(int a)', '{', f'    int c = {s.num()};', '    auto l = [&c](int x)'] + ['    ' + t for t in s.body(['x += c; ++c;'] + lines)][:-1] + [
                '    };', '    return l(a) + c;', '}'], name
        return [f'int {name}(int x)'] + s.body(lines), name


def case(seed, i):
    r = random.Random(seed * 1000 + i)
    g = Gen(r, i)
    made, callee = [], None
    for k in range(r.randrange(2, 5)):
        one, callee = g.function(k, callee)
        made.append((one, callee))
    lines = [line for one, _ in made for line in one] + ['int run() {', '    for (int at = 1; at < 40; at += 1) {', '        budget = at;',
              f'        __try {{ note({callee}(at)); }}', '        __except (filter(_exception_code(), 0)) { note(5); }', '    }',
              '    return static_cast<int>(h % 100000007);', '}']
    # (A call right before a protected range has its return address where the range begins, and LLVM's tables count it
    # as inside: clang's own code then runs the "__finally" for it, or runs one twice. A store between the two keeps them
    # apart: before each "__try", and at each one's end, where its "__finally" is called.)
    def text(part):
        out = []
        for line in part:
            if line.strip() == '__try':
                out.append(line.replace('__try', 'zero = 0;'))
            out.append(line)
        return '\n'.join(out)
    if r.random() < 0.5:
        return DECLARATIONS + DEFINITIONS + text(lines)
    # Two files: the first functions and what all of them use in one, the rest and run() in the other, so that exceptions
    # and faults pass between frames that clang compiled and frames that ours did.
    cut = r.randrange(1, len(made))
    first = [line for one, _ in made[:cut] for line in one]
    second = lines[len(first):]
    shared = DECLARATIONS + ''.join(f'int {name}(int x);\n' for _, name in made[:cut])
    main = 'int main() { int r = run(); printf("\\nrun() gave %d\\n", r); return 0; }'
    return '\n'.join([shared + '%%A', DEFINITIONS + text(first), '%%B', text(second), main])


seed, count = int(sys.argv[1]), int(sys.argv[2])
print(PRE, end='')
for i in range(count):
    print(f'%% s{seed}_{i}')
    print(case(seed, i))
