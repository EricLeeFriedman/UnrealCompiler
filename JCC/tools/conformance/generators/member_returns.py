# member_returns.py SEED COUNT: pointers to members of every size (a class with one base, several, a virtual one, or known only later; data and
# functions) given and returned between two files: by functions, static and non-static member functions, virtual ones called through either
# base, lambdas, function pointers and pointers to member functions. MSVC returns a large one through a hidden pointer, and where "this" stands
# beside it differs from a class's.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
struct Late; struct L0 { int a = 1; int f(int n) { return a + n; } }; struct L1 { int b = 2; int g(int n) { return b * 10 + n; } };
struct One : L0 { int c = 3; int h(int n) { return c * 100 + n; } }; struct Two : L0, L1 { int d = 4; int h(int n) { return d * 100 + n; } };
struct Vir : virtual L0 { int e = 5; int h(int n) { return e * 100 + n; } };
'''
LATE = 'struct Late : L0, L1 { int d = 6; int h(int n) { return d * 1000 + n; } };\n'

# (class, a data member, a function of "int (int)")
CLASSES = [('L0', 'a', 'f'), ('One', 'c', 'h'), ('Two', 'd', 'h'), ('Vir', 'e', 'h'), ('Late', 'd', 'h')]


def program(seed):
    r = random.Random(seed)
    kinds = []
    for _ in range(r.randint(2, 4)):
        c, field, fn = r.choice(CLASSES)
        data = r.random() < .35
        kinds.append((c, f'int {c}::*' if data else f'int ({c}::*)(int)', f'&{c}::{field}' if data else f'&{c}::{fn}', data))
    types, common, a, b = [], [], [], []
    for i, (c, spelled, value, data) in enumerate(kinds):
        types.append(f'using P{i} = {spelled.replace("::*)", "::*)") if data else spelled};' if data else f'using P{i} = int ({c}::*)(int);')
        use = (lambda p, o: f'({o}.*{p})') if data else (lambda p, o: f'({o}.*{p})({r.randint(1, 9)})')
        extra = r.choice(['', ', int k', ', double k', ', int k, int l, int m, int n'])
        args = {'': '', ', int k': ', 7', ', double k': ', 2.5', ', int k, int l, int m, int n': ', 7, 8, 9, 10'}[extra]
        plus = {'': '', ', int k': ' + k', ', double k': ' + int(k)', ', int k, int l, int m, int n': ' + k + l * 2 + m * 3 + n * 4'}[extra]
        common.append(f'struct B{i} {{ int x = {i + 3}; virtual P{i} vget(P{i} p{extra}); virtual int vput(P{i} p{extra}); }};')
        common.append(f'struct C{i} {{ int y = {i + 5}; virtual int other() {{ return y; }} virtual P{i} vsecond(int n); }};')
        common.append(f'struct D{i} : B{i}, C{i} {{ P{i} vget(P{i} p{extra}) override; P{i} vsecond(int n) override; int z = 9; P{i} kept; P{i} get(P{i} p{extra}); static P{i} sget(P{i} p{extra}); }};')
        decls = f'P{i} make{i}(P{i} p{extra}); int take{i}(int n, P{i} p, P{i} q); Keep<P{i}> boxed{i}(P{i} p);'
        common.append(decls)
        null = 'nullptr'
        a.append(f'P{i} B{i}::vget(P{i} p{extra}) {{ return x{plus} > 0 ? p : {null}; }} int B{i}::vput(P{i} p{extra}) {{ {c} o; return p ? {use("p", "o")} + x{plus} : -1; }}')
        a.append(f'P{i} C{i}::vsecond(int n) {{ return n + y > 0 ? {value} : {null}; }}')
        a.append(f'P{i} D{i}::vget(P{i} p{extra}) {{ return z{plus} > 0 ? p : {null}; }} P{i} D{i}::vsecond(int n) {{ return n + z > 0 ? {value} : {null}; }}')
        a.append(f'P{i} D{i}::get(P{i} p{extra}) {{ kept = p; return z{plus} > 0 ? kept : {null}; }} P{i} D{i}::sget(P{i} p{extra}) {{ return p; }}')
        a.append(f'P{i} make{i}(P{i} p{extra}) {{ return p; }} int take{i}(int n, P{i} p, P{i} q) {{ {c} o; return (p == q) * 1000 + (q ? {use("q", "o")} : 0) + n; }}')
        a.append(f'Keep<P{i}> boxed{i}(P{i} p) {{ return {{{i}, p, 2}}; }}')
        pre = f'{{ {c} o; D{i} d; B{i}* pb = &d; C{i}* pc = &d; B{i} plain; P{i} v = {value}; '
        show = lambda e: f'{{ P{i} got = {e}; printf("%d ", got ? {use("got", "o")} : -7); }} '
        calls = [
            show(f'make{i}(v{args})'), show(f'd.get(v{args})'), show(f'D{i}::sget(v{args})'), show(f'pb->vget(v{args})'),
            show(f'plain.vget(v{args})'), show(f'd.vget(v{args})'), show(f'pc->vsecond({i})'), show(f'd.vsecond({i})'),
            f'printf("%d ", pb->vput(v{args})); ', f'printf("%d %d ", take{i}({i}, v, v), take{i}({i}, nullptr, v)); ',
            f'{{ auto m = &D{i}::get; ' + show(f'(d.*m)(v{args})') + '} ',
            # (Not a pointer to a virtual function that returns a large one: clang-cl's thunk for that takes the hidden pointer for "this", and crashes.)
            f'{{ auto* m = &make{i}; ' + show(f'm(v{args})') + '} ',
            f'{{ auto l = [v](int n) {{ return n ? v : P{i}(nullptr); }}; ' + show('l(1)') + show('l(0)') + '} ',
            f'{{ auto l = [&](P{i} p) -> P{i} {{ return d.get(p{args}); }}; ' + show('l(v)') + '} ',
            f'{{ auto k = boxed{i}(v); printf("%d %d %d ", k.c, k.s, k.p ? {use("k.p", "o")} : -7); }} ',
        ]
        r.shuffle(calls)
        b.append('  ' + pre + ''.join(calls[:r.randint(7, len(calls))]) + 'printf("\\n"); }')
    head = PRE + 'template <class T> struct Keep { char c; T p; short s; };\n'
    late_decl = any(k[0] == 'Late' for k in kinds)
    # (Where every pointer type to Late is written before the class is complete, its size is the largest there is.)
    body = head + '\n'.join(types) + '\n' + (LATE if late_decl else '') + '\n'.join(common)
    return f'%% s{seed}\n{body}\n%%A\n' + '\n'.join(a) + '\n%%B\nint main() {\n' + '\n'.join(b) + '\n  return 0;\n}\n'


first, count = int(sys.argv[1]), int(sys.argv[2])
for s in range(first, first + count): print(program(s), end='')
