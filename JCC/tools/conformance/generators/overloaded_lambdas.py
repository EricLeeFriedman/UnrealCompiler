# overloaded_lambdas.py SEED COUNT: objects of classes derived from several lambdas, "struct Ov : T... { using T::operator()...; }": which lambda a
# call chooses, or which operator(), a template or not, of a class beside them, by a number each returns, and whether the call is well-formed at all, by conversions, partial ordering and constraints.
import random, re, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class... T> struct Ov : T... { using T::operator()...; }; template <class... T> Ov(T...) -> Ov<T...>;
template <class... F> struct Rec; template <class F> struct Rec<F> : F { Rec(F f) : F(f) {} using F::operator(); };
template <class F, class... R> struct Rec<F, R...> : F, Rec<R...> { Rec(F f, R... r) : F(f), Rec<R...>(r...) {} using F::operator(); using Rec<R...>::operator(); };
template <class... F> Rec(F...) -> Rec<F...>;
template <class T> T&& mv(T& t) { return static_cast<T&&>(t); } template <class T, class U> concept Same = __is_same(T, U);
template <class T> concept Small = sizeof(T) <= 4; template <class T> concept Number = __is_arithmetic(T); template <class T> concept Whole = Number<T> && __is_integral(T); template <class T> concept Little = Whole<T> && Small<T>;
struct Base { int b = 1; }; struct Derived : Base { int d = 2; }; struct Last : Derived {}; enum Color : short { red }; enum class Kind { a };
struct ToInt { operator int() const { return 4; } }; struct OfInt { int n; OfInt(int k) : n(k) {} }; template <class T> struct Box { T v; }; template <class T, int N> struct Arr { T v[N]; };
template <class T> constexpr int size_of() { if constexpr (requires { sizeof(T); }) return sizeof(T); else return 90; } inline int twice(int x) { return x * 2; } inline char letter(char c, int) { return c; }
template <class O, class... A> void tell(const char* n, O&& o, A&&... a) {
  if constexpr (requires { static_cast<O&&>(o)(static_cast<A&&>(a)...); }) printf("%s %d\\n", n, int(static_cast<O&&>(o)(static_cast<A&&>(a)...))); else printf("%s -\\n", n);
}
'''
PLAIN = ['int', 'char', 'double', 'long', 'short', 'bool', 'unsigned', 'float', 'int&', 'const int&', 'int&&', 'const double&', 'const Base&', 'Base&', 'Base&&', 'const Derived&', 'Derived&', 'Base', 'Derived',
         'int*', 'const int*', 'void*', 'const void*', 'Base*', 'const Base*', 'Derived*', 'Color', 'Kind', 'ToInt', 'OfInt', 'const OfInt&', 'const char*', 'const char (&)[3]', 'int (*)(int)', 'decltype(nullptr)', 'Box<int>', 'const Box<int>&', 'Arr<int, 3>', 'long long', 'unsigned char']
AUTO = ['auto', 'auto', 'auto&', 'const auto&', 'auto&&', 'auto*', 'const auto*', 'auto**', 'auto* const&', 'const auto', 'auto*&', 'Whole auto', 'Little auto', 'Small auto', 'Number auto', 'Small auto&', 'Number auto&&', 'const Whole auto&', 'Same<int> auto', 'auto (&)[3]', 'auto (*)(int)']
OWN = ['T', 'T', 'T&', 'const T&', 'T&&', 'T*', 'const T*', 'T**', 'Box<T>', 'const Box<T>&', 'Box<T*>', 'Arr<T, 3>', 'Arr<T, N>', 'Arr<int, N>', 'T (&)[3]', 'T (&)[N]', 'T (*)(int)', 'T (*)(U)', 'U', 'Box<T>*', 'Arr<Box<T>, N>&']
ARGS = ['1', 'i', 'ci', 'mv(i)', "'c'", '2.5', '1.5f', '3l', '4ll', '5u', 'true', 's', 'base', 'derived', 'last', 'cderived', 'mv(derived)', '&i', '&ci', '&p', '&derived', '&last', 'p', 'cp', 'nullptr', 'red', 'Kind::a', 'ToInt{}', 'OfInt{2}', '"ab"', 'arr', '&twice', '&letter', 'box', 'mv(box)', 'boxp',
        'a3', 'a5', 'ab', '&box', 'uc']


def named(t, n):
    """Parameter `n` of type `t`, whose declarator may have a place for the name."""
    for hole in ('(&)', '(*)'):
        if hole in t: return t.replace(hole, hole[:-1] + n + ')')
    return f'{t} {n}'


def one(r, k, arity, want_mutable):
    """A lambda returning a number that tells it and what it deduced."""
    kind = r.random()
    names = ['x', 'y', 'z'][:arity]
    if kind < .4: types = [r.choice(PLAIN) for _ in names]
    elif kind < .7: types = [r.choice(AUTO if r.random() < .75 else PLAIN) for _ in names]
    else: types = [r.choice(OWN if r.random() < .8 else PLAIN + AUTO) for _ in names]
    text = ' '.join(types)
    words = set(re.findall(r'\w+', text))
    own = [x for x in ('T', 'U', 'N') if x in words]
    need = ''
    head = ''
    value = str((k + 1) * 1000)
    if own:
        parts = []
        for o in own:
            if o == 'N': parts.append('int N')
            else: parts.append(f'{r.choice(["class", "class", "class", "class", "Small", "Whole", "Number"])} {o}')
        head = '<' + ', '.join(parts) + '>'
        value += ''.join(f' + size_of<{o}>()' for o in own if o != 'N' and not any(f'{o} (*)' in t for t in types)) + (' + N * 10' if 'N' in own else '')
        if 'T' in own and r.random() < .25: head += f' requires {r.choice(["Small<T>", "Whole<T>", "Little<T>", "(sizeof(T) < 3)", "Number<T> && Small<T>"])}'
    params = ', '.join(r.choice([named(t, n), named(t, n), t]) for t, n in zip(types, names))
    x = r.random()
    if x < .06: params += (', ' if params else '') + '...'
    elif x < .12: params += (', ' if params else '') + r.choice(['auto... rest', 'auto&&...'])
    elif x < .17: params += (', ' if params else '') + 'int = 7'
    after = ''
    if r.random() < want_mutable: after = ' mutable'
    if 'auto' in params and ' x' in params and r.random() < .15: after += f' requires (sizeof(x) {r.choice(["<", ">", "=="])} 4)'
    # (Without a capture, one that is mutable is called on a const object through the pointer it converts to, which clang does not do
    # for one with "..." and we do not for parameters of class types.)
    capture = 'w = 0' if after.startswith(' mutable') else ''
    return f'[{capture}]{head}({params}){after} {{ return {value}; }}'


def functor(r, name, k, arity):
    """A class with one to three operator()s of its own, made as the lambdas are."""
    functions, seen = [], set()
    for j in range(r.choice([1, 2, 2, 3])):
        text = one(r, k, arity if r.random() < .9 else r.randint(0, 2), .15).replace('return ', f'return {j + 1}00000 + ')
        head, params, after, body = re.match(r'\[[^]]*\](<.*?>(?: requires (?:\(sizeof\(T\) < 3\)|[^(]*))?)?(\((?:[^()]|\((?:[^()]|\([^()]*\))*\))*\))([^{]*)(\{.*)$', text).groups()
        # (Two that differ in nothing but how the template's parameters are written are one function, twice.)
        alike = re.sub(r'\b(auto|T|U|[xyz]|const|rest|Small|Whole|Number|Little)\b|= 7', '', params).replace(' ', '')
        if alike in seen: continue
        seen.add(alike)
        quals = after.replace(' mutable', '') if ' mutable' in after else ' const' + after
        functions.append(f'{"template " + head + " " if head else ""}int operator(){params}{quals} {body}')
    return f'struct {name} {{ ' + ' '.join(functions) + ' };'


def program(seed):
    r = random.Random(seed)
    more = random.Random(seed * 7 + 1)  # (apart, so that a seed's lambdas stay what they were)
    out = []
    for g in range(4):
        arity = r.choice([1, 1, 1, 2, 2, 0]) if g else 1
        lambdas = [one(r, k, arity if r.random() < .9 else r.randint(0, 2), .15 if g % 2 else 0) for k in range(r.randint(2, 4))]
        made = r.choice(['Ov', 'Ov', 'Rec'])
        for k in range(len(lambdas)):
            if more.random() < .25:
                out.append(functor(more, f'F{g}{k}', k, arity))
                lambdas[k] = f'F{g}{k}{{}}'
        body = ['int i = 3; const int ci = 4; int* p = &i; const int* cp = &ci; short s = 2; unsigned char uc = 3; Base base; Derived derived; Last last; const Derived cderived; int arr[3] = {}; Box<int> box{1}; Box<int*> boxp{&i}; Arr<int, 3> a3{}; Arr<int, 5> a5{}; Arr<Box<char>, 2> ab{};',
                f'auto o = {made}{{{", ".join(lambdas)}}}; const auto& co = o;']
        for n in range(14 if arity else 2):
            given = [r.choice(ARGS) for _ in range(arity if r.random() < .93 else arity + 1)]
            obj = r.choice(['o', 'o', 'o', 'co', 'mv(o)'])
            body.append(f'tell("{g}.{n}", {obj}{"".join(", " + a for a in given)});')
        template = r.random() < .3
        out.append(('template <class Q> ' if template else '') + f'void group{g}() {{\n  ' + '\n  '.join(body) + '\n}')
        out.append(f'void call{g}() {{ group{g}{"<int>" if template else ""}(); }}')
    return f'%% s{seed}\n{PRE}' + '\n'.join(out) + '\nint run() { ' + ' '.join(f'call{g}();' for g in range(4)) + ' return 0; }\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
