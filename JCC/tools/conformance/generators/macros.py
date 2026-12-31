# macros.py SEED COUNT: random macros as engine headers write them (arguments stringised and pasted, "__VA_ARGS__" with
# and without a comma before it, "__VA_OPT__", counting arguments, macros that expand to macro names, rescanning, lists
# of declarations applied to a macro, __COUNTER__, __LINE__, push_macro): what each use expands to is stringised or
# run, so both compilers print it.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;
static u64 h = 1469598103934665603ull;
__declspec(noinline) void mix(u64 x) { h = (h ^ x) * 1099511628211ull; }
void text(const char* s) { while (*s) mix((u64)(unsigned char)*s++); mix(0); printf("|"); }
#define STR_(...) #__VA_ARGS__
#define S(...) STR_(__VA_ARGS__)'''


def case(rng, i):
    num = lambda: str(rng.randint(0, 9))
    p = f'M{i}_'
    words = ['alpha', 'b', f'x{i}', '7', '+', '-', '->', '::', '<', '>', '.', '...', '"q\\"s"', "'c'", '(1, 2)', '[3]', '{4}', '1.5e+3', '0x1F', '==', '&&']
    tok = lambda: rng.choice(words)
    some = lambda lo=0, hi=3: ', '.join(' '.join(tok() for _ in range(rng.randint(1, 3))) if rng.random() < .8 else '' for _ in range(rng.randint(lo, hi)))
    defs = [
        f'#define {p}EMPTY', f'#define {p}ID(x) x', f'#define {p}FIRST(a, ...) a', f'#define {p}REST(a, ...) __VA_ARGS__',
        f'#define {p}CAT_(a, b) a##b', f'#define {p}CAT(a, b) {p}CAT_(a, b)',
        f'#define {p}COUNT_(_0, _1, _2, _3, _4, _5, n, ...) n', f'#define {p}COUNT(...) {p}ID({p}COUNT_(__VA_ARGS__, 6, 5, 4, 3, 2, 1))',
        f'#define {p}SWALLOW(a, ...) a, ##__VA_ARGS__', f'#define {p}NOPASTE(a, ...) a, __VA_ARGS__',
        f'#define {p}OPT(a, ...) a __VA_OPT__(, __VA_ARGS__)', f'#define {p}OPTS(...) #__VA_ARGS__ __VA_OPT__("y")',
        f'#define {p}APPLY(m, ...) m(__VA_ARGS__)', f'#define {p}TWO(a, b) b a', f'#define {p}VA(...) {p}APPLY({p}TWO, __VA_ARGS__)',
        f'#define {p}FWD(...) {p}ID({p}TWO(__VA_ARGS__))', f'#define {p}SELF {p}SELF + 1', f'#define {p}PING(x) x {p}PONG', f'#define {p}PONG(x) x {p}PING',
        f'#define {p}PREFIX_{num()} pasted', f'#define {p}STRBOTH(a) #a S(a)', f'#define {p}GLUE(a, b, c) a##b##c',
        f'#define {p}EACH_1(m, a) m(a)', f'#define {p}EACH_2(m, a, ...) m(a) {p}EACH_1(m, __VA_ARGS__)', f'#define {p}EACH_3(m, a, ...) m(a) {p}EACH_2(m, __VA_ARGS__)',
        f'#define {p}EACH(m, ...) {p}CAT({p}EACH_, {p}COUNT(__VA_ARGS__))(m, __VA_ARGS__)',
        f'#define {p}FIELD(n) int n = __LINE__ % 10 + {num()};', f'#define {p}ADD(n) + s.n',
        f'#define {p}LIST(op) op(a) op(b) op(c)',
        f'#define {p}V {num()}',
    ]
    fixed = lambda n: ', '.join(' '.join(tok() for _ in range(rng.randint(1, 2))).replace('(1, 2)', '(1)') if rng.random() < .8 else '' for _ in range(n))
    one = lambda: rng.choice(['alpha', 'b', '7', f'x{i}', f'{p}V', f'{p}EMPTY', f'{p}ID(z)', '__LINE__', 'L', '.', '+'])
    shows = [
        lambda: f'{p}FIRST({some(1)}, t)', lambda: f'{p}REST({some(1)}, t)', lambda: f'{p}COUNT({fixed(rng.randint(1, 5))})',
        lambda: f'{p}SWALLOW({one()})', lambda: f'{p}SWALLOW({one()}, {some(1)})', lambda: f'{p}NOPASTE({one()})', lambda: f'{p}NOPASTE({one()}, {some()})',
        lambda: f'{p}OPT({one()})', lambda: f'{p}OPT({one()}, {some(1)})', lambda: f'{p}OPT({one()}, {p}EMPTY)', lambda: f'{p}OPTS({some()})', lambda: f'{p}OPTS()',
        lambda: f'{p}VA({one()}, {one()})', lambda: f'{p}FWD({one()}, {one()})', lambda: f'{p}SELF', lambda: f'{p}PING(1)(2)(3)',
        lambda: f'{p}CAT({p}PREFIX_, {num()})', lambda: f'{p}CAT_({p}V, {num()})', lambda: f'{p}CAT({p}V, {num()})',
        lambda: f'{p}GLUE({rng.choice(["x", "", "1"])}, {rng.choice(["y", "", "2"])}, {rng.choice(["z", "", "3"])})',
        lambda: f'{p}APPLY({p}ID, {one()})', lambda: f'{p}EACH({p}ID, {fixed(rng.randint(1, 3))})',
        lambda: f'{p}ID  (  {one()}   {one()}  )', lambda: f'{p}APPLY({p}FIRST, {one()}, {one()})',
        lambda: f'{p}CAT(<, <) {p}CAT(-, >) {p}CAT(1, .5) {p}CAT(.,5)',
    ]
    ops = [f'text(S({rng.choice(shows)()}));' for _ in range(rng.randint(6, 16))]
    ops += [f'text({p}STRBOTH({p}V));', f'text({p}STRBOTH(  a   "s"  {one()} ));', f'text(S(__COUNTER__ __COUNTER__)); mix({p}CAT(__COUNTER__, 0));',
            f'{{ struct T {{ {p}LIST({p}FIELD) }} s; mix(0 {p}LIST({p}ADD)); }}', f'mix({p}V);',
            f'\n#pragma push_macro("{p}V")\n#undef {p}V\n#define {p}V {num()}0\n    mix({p}V); text(S({p}V));\n#pragma pop_macro("{p}V")\n    mix({p}V);',
            f'\n#if {p}COUNT(a, b, c) == 3 && defined({p}SELF) && !defined({p}NO) && {p}V + 0 < {num()}\n    mix(1);\n#elif {p}V * 2 >= {num()} || {p}CAT({p}, V) == 0\n    mix(2);\n#else\n    mix(3);\n#endif',
            f'mix(sizeof(S({p}EACH({p}ID, {fixed(3)}))));']
    rng.shuffle(ops)
    return '\n'.join(defs + [f'int run() {{', f'    printf("case {i}: ");'] + [f'    {o}' for o in ops] + ['    printf("%llu\\n", h); return (int)(h % 120); }'])


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    print(PRE)
    for i in range(count):
        print(f'%% u{i}')
        print(case(random.Random(seed * 1000 + i), i))


main()
