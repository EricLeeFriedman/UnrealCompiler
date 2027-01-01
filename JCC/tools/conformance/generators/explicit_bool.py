# explicit_bool.py SEED COUNT: constructors, conversion functions and deduction guides with explicit(bool), beside ones with and without explicit:
# which one each kind of initialization takes, by a number each gives, and what the traits say of it.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T, class U> constexpr bool same = false; template <class T> constexpr bool same<T, T> = true;
template <class T> constexpr bool small = sizeof(T) < 4; template <class T> concept Big = sizeof(T) >= 4; template <class F, class T> constexpr bool conv = __is_convertible(F, T);
enum Color { red, green }; enum class Kind { a, b }; struct Empty {}; struct Num { int n; constexpr operator int() const { return n; } };
'''
ARGS = ['3', "'c'", '2.5', '4ll', 'true', 'green', 'Kind::b', 'Empty{}', 'Num{6}', '"s"', 'nullptr', '(short)7', '1.5f', '5u']
TYPES = ['int', 'char', 'double', 'long long', 'bool', 'Color', 'Kind', 'Empty', 'Num', 'const char*', 'short', 'float', 'unsigned']


def condition(r, names):
    t = r.choice(names + ['int', 'char']) if names else r.choice(TYPES)
    return r.choice([f'small<{t}>', f'!small<{t}>', f'sizeof({t}) == 8', f'same<{t}, int>', f'!same<{t}, double>', f'conv<{t}, int>', f'!conv<{t}, long long>', f'Big<{t}>', f'requires({t} x) {{ x + 1; }}', f'!__is_class({t})',
                     f'noexcept({t}()) && small<{t}>', 'true', 'false', '1', 'N > 2', 'N % 2', '!N', f'same<{t}, X>', f'conv<{t}, X> && !small<X>'])


def explicitness(r, names):
    x = r.random()
    return '' if x < .25 else 'explicit ' if x < .4 else f'explicit({condition(r, names)}) '


def program(seed):
    r = random.Random(seed)
    out, run, classes = [], [], []
    for i in range(4):
        c, body, seen = f'C{i}', [], set()
        for k in range(r.randint(2, 6)):
            kind, tag = r.randrange(6), 10 * (k + 1)
            if kind == 0:
                t = r.choice(TYPES + ['X'])
                if (t,) in seen or t == 'X' and seen & {('int',), ('char',), ('short',)}: continue
                seen.add((t,)); body.append(f'{explicitness(r, [])}constexpr {c}({t}) : v({tag}) {{}}')
            elif kind == 1:
                key = ('T', k)
                need = r.choice(['', f' requires (small<T>)', ' requires Big<T>', ' requires (!Big<T>)'])
                # (Not one without a clause beside one with: clang gives both one name.)
                if ('T', need) in seen or any(k[0] == 'T' and (k[1] == '' or need == '') for k in seen if len(k) == 2): continue
                seen.add(('T', need)); body.append(f'template <class T>{need} {explicitness(r, ["T"])}constexpr {c}(T) : v({tag} + int(sizeof(T))) {{}}')
            elif kind == 2:
                if '2' in seen: continue
                seen.add('2'); body.append(f'template <class T, class U> {explicitness(r, ["T", "U"])}constexpr {c}(T, U) : v({tag} + int(sizeof(T)) * 3 + int(sizeof(U))) {{}}')
            elif kind == 3:
                t, u = r.choice(TYPES), r.choice(TYPES)
                if (t, u) in seen: continue
                seen.add((t, u)); body.append(f'{explicitness(r, [])}constexpr {c}({t}, {u}) : v({tag}) {{}}')
            elif kind == 4:
                if '0' in seen: continue
                seen.add('0'); body.append(f'{explicitness(r, [])}constexpr {c}() : v({tag}) {{}}')
            else:
                if '...' in seen: continue
                seen.add('...'); body.append(f'template <class... T> requires (sizeof...(T) {r.choice(["> 2", "== 3", "!= 1"])}) explicit({r.choice(["sizeof...(T) == 3", "(small<T> && ...)", "(small<T> || ...)", "N > 1"])}) constexpr {c}(T...) : v({tag} + int(sizeof...(T))) {{}}')
        for k in range(r.randint(0, 3)):
            t = r.choice(['int', 'bool', 'double', 'const char*', 'Empty', 'T'])
            if 'op' + t in seen: continue
            seen.add('op' + t)
            value = {'const char*': '""', 'Empty': '{}', 'T': 'T{}', 'bool': 'v > 30'}.get(t, 'v')
            head = 'template <class T> requires (sizeof(T) == 2) ' if t == 'T' else ''
            body.append(f'{head}{explicitness(r, ["T"] if t == "T" else [])}constexpr operator {t}() const {{ return {value}; }}')
        out.append(f'template <class X, int N> struct {c} {{ int v; {" ".join(body)} }};')
        classes.append(f'{c}<{r.choice(["int", "char", "double"])}, {r.randint(0, 4)}>')
    g = [f'template <class T> {explicitness(r, ["T"]).replace("X", "T").replace("N >", "3 >").replace("N %", "3 %").replace("!N", "!3")}Guided(T) -> Guided<T*>;', f'{explicitness(r, []).replace("X", "int").replace("N >", "3 >").replace("N %", "3 %").replace("!N", "!3")}Guided(char) -> Guided<short>;', f'template <class T, class U> {explicitness(r, ["T", "U"]).replace("X", "T").replace("N >", "3 >").replace("N %", "3 %").replace("!N", "!3")}Guided(T, U) -> Guided<U>;']
    out.append('template <class T> struct Guided { int v; template <class U> constexpr Guided(U) : v(int(sizeof(T))) {} template <class U, class V> constexpr Guided(U, V) : v(100 + int(sizeof(T))) {} };\n' + '\n'.join(r.sample(g, r.randint(1, 3))))
    out.append('''template <class C, class... A> void tell(const char* n, A... a) {
  printf("%s", n);
  if constexpr (requires { C(a...); }) printf(" p%d", C(a...).v); if constexpr (requires { C{a...}; }) printf(" b%d", C{a...}.v);
  if constexpr (requires(void (*f)(C)) { f({a...}); }) { C c = {a...}; printf(" l%d", c.v); }
  if constexpr (requires { new C(a...); }) printf(" n"); if constexpr (requires { static_cast<C>((a, ...)); }) printf(" s%d", static_cast<C>((a, ...)).v);
  if constexpr (sizeof...(A) == 1) { if constexpr (requires(void (*f)(C)) { f(a...); }) { C c = (a, ...); printf(" c%d", c.v); auto g = [](A... x) -> C { return (x, ...); }; printf(" r%d", g(a...).v); } printf(" %d", int((conv<A, C> && ...))); }
  printf(" %d\\n", int(__is_constructible(C, A...)));
}
template <class C, class T> void to(const C& c) {
  printf("to %d %d", int(conv<C, T>), int(__is_constructible(T, C)));
  if constexpr (requires { T(c); }) printf(" p"); if constexpr (requires { T{c}; }) printf(" b"); if constexpr (requires(void (*f)(T)) { f(c); }) printf(" c"); if constexpr (requires(void (*f)(T)) { f({c}); }) printf(" l"); if constexpr (requires { c ? 1 : 2; }) printf(" t%d", c ? 1 : 2);
  if constexpr (requires { c + 1; }) printf(" +%d", int(sizeof(c + 1))); if constexpr (requires { !c; }) printf(" !%d", int(!c)); if constexpr (requires { c == c; }) printf(" ="); if constexpr (requires { static_cast<T>(c); }) printf(" s");
  printf("\\n");
}
template <class C, class T> void made(auto x) { if constexpr (requires { C(x); }) to<C, T>(C(x)); }
void take(...) { printf("any\\n"); }''')
    for i in range(4):
        out.append(f'template <class X, int N> void take(C{i}<X, N>) {{ printf("take{i}\\n"); }} struct Hold{i} {{ {classes[i]} c; }};')
    for c in classes:
        for a in r.sample(ARGS, 6): run.append(f'tell<{c}>({("%r" % a).replace(chr(34), "").join([chr(34)] * 2) if chr(34) not in a else chr(34) + "str" + chr(34)}, {a});')
        for _ in range(3): run.append(f'tell<{c}>("two", {r.choice(ARGS)}, {r.choice(ARGS)});')
        run.append(f'tell<{c}>("none"); tell<{c}>("three", 1, {r.choice(ARGS)}, {r.choice(ARGS)}); tell<{c}>("four", 1, 2, 3, {r.choice(ARGS)});')
        for d in r.sample(classes + ['int', 'bool', 'double', 'short', 'const char*', 'Empty'], 5): run.append(f'made<{c}, {d}>(1);')
    for i, a in enumerate(r.sample(ARGS, 5)):
        run.append(f'[](auto a) {{ if constexpr (requires {{ Guided(a); }}) printf("g%d ", Guided(a).v); if constexpr (requires {{ Guided{{a, 1}}; }}) printf("h%d ", Guided{{a, 1}}.v); printf("{i}\\n"); }}({a});')
    for a in r.sample([x for x in ARGS if '"' not in x], 4):
        for i in range(2): run.append(f'[](auto a) {{ if constexpr (requires {{ Hold{i}{{a}}; }}) printf("hold %d\\n", Hold{i}{{a}}.c.v); if constexpr (requires(int k) {{ k ? a : {classes[i]}(a); }}) printf("cond %d\\n", int(sizeof(true ? a : {classes[i]}(a)))); }}({a});')
    return f'%% s{seed}\n{PRE}' + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(run) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
