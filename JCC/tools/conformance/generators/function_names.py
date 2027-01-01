# function_names.py SEED COUNT: the strings a function has of its own name: __func__, __FUNCTION__, __FUNCSIG__, __PRETTY_FUNCTION__, __FUNCDNAME__ and
# __builtin_FUNCTION, in functions, members, constructors, operators, conversion functions, lambdas, local classes and templates with type,
# number, pointer, enumerator, class and template arguments of every shape, in named, inline and unnamed namespaces.
import random, re, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T> using Id = T;
template <class T> struct Box { T v; };
template <class T, int N = 3> struct Arr { T v[N]; template <class U> struct In {}; };
template <class... T> struct Pack {};
template <template <class> class C> struct Tpl {};
template <auto V> struct Val {};
struct Plain { int m; int f(int); struct Nested { enum class Deep { x, y }; }; };
union Un { int a; float b; };
enum Old { old_a, old_b = 7 };
enum class New : unsigned char { n0, n1 };
namespace ns { struct In {}; enum class E { e0 }; inline namespace v1 { struct Inl {}; template <class T> struct InlT {}; } namespace { struct Hid {}; } }
namespace { struct Anon {}; }
struct Lit { int a; char b; constexpr bool operator==(const Lit&) const = default; };
int global; int func(int) { return 0; }
typedef int Int; using Alias = Box<Old>; template <class T> using BoxOf = Box<T*>;
inline void say(const char* k, const char* s) { printf("%s ", k); for (; *s; ++s) { printf("%c", *s); if (s[0] == '?' && s[1] == 'A' && s[2] == '0') s += 11; } printf("\\n"); }
inline const char* caller(const char* s = __builtin_FUNCTION()) { return s; }
inline const char* signature(const char* s = __builtin_FUNCSIG()) { return s; }
'''


class Gen:
    def __init__(self, r): self.r = r

    def type(self, d=0):
        r = self.r
        t = lambda: self.type(d + 1)
        k = r.randrange(30) if d < 3 else r.randrange(12)
        if k < 4: return r.choice(['int', 'unsigned', 'char', 'signed char', 'unsigned char', 'short', 'unsigned short', 'long', 'unsigned long', 'long long', 'unsigned long long', 'bool', 'float', 'double',
                                   'long double', 'wchar_t', 'char8_t', 'char16_t', 'char32_t', 'decltype(nullptr)', '__int64', '__int8'])
        if k < 7: return r.choice(['Plain', 'Un', 'Old', 'New', 'ns::In', 'ns::E', 'ns::Inl', 'ns::Hid', 'Anon', 'Plain::Nested', 'Plain::Nested::Deep', 'Lit'])
        if k < 9: return r.choice(['Int', 'Alias', 'BoxOf<int>', 'ns::InlT<int>', 'Tpl<Box>', 'Tpl<BoxOf>'])
        if k < 12: return r.choice(['const int', 'volatile char', 'const Plain', 'const volatile long'])
        if k < 15: return self.ptr(d + 1)
        if k == 15: return f'{self.obj(d + 1)}* const'
        if k == 16: return f'{self.obj(d + 1)}&'
        if k == 17: return f'{self.obj(d + 1)}&&'
        if k < 20: return f'Box<{self.obj(d + 1)}>'
        if k == 20: return f'Arr<{self.obj(d + 1)}, {r.choice(["1", "2", "0x10", "sizeof(int)"])}>::In<{t()}>' if r.random() < .5 else f'Arr<{t()}>'
        if k == 21: return f'Pack<{", ".join(t() for _ in range(r.randrange(4)))}>'
        if k == 22: return f'Val<{self.value()}>'
        if k == 23: return f'{self.obj(d + 1)} (*)({", ".join(self.obj(d + 1) for _ in range(r.randrange(3)))}{r.choice(["", "", ", ..."])}){r.choice(["", " noexcept"])}'.replace('(, ...', '(...')
        if k == 24: return f'{self.obj(d + 1)}({", ".join(self.obj(d + 1) for _ in range(r.randrange(3)))}){r.choice(["", " noexcept", " const", " &"]) if d and False else ""}'
        if k == 25: return f'{self.obj(d + 1)}[{r.randint(1, 9)}]' + r.choice(['', '[2]'])
        if k == 26: return f'{self.obj(d + 1)} (&)[{r.randint(1, 9)}]'
        if k == 27: return f'{self.obj(d + 1)} Plain::*'
        if k == 28: return f'{self.obj(d + 1)} (Plain::*)({self.obj(d + 1)}){r.choice(["", " const", " &", " const noexcept", " volatile"])}'
        return f'{self.obj(d + 1)} (*)[{r.randint(1, 9)}]'

    def obj(self, d):
        """An object type with no declarator after the name, which may be returned, referred to, and an element."""
        for _ in range(20):
            t = self.type(d)
            if t[-1] not in '&])' and '](' not in t and not t.endswith((' noexcept', ' &', ')', ' volatile')) and '(&)' not in t: break
        else: return 'int'
        return t if re.fullmatch(r'[\w ]+(::\w+)*\**|\w+<.*>', t) and '(' not in t else f'Id<{t}>'

    def ptr(self, d=1):
        return self.obj(d) + '*'

    def value(self):
        r = self.r
        return r.choice(['0', '-5', "'a'", "'\\n'", 'true', '7u', '-1ll', '18446744073709551615ull', 'old_b', '(Old)3', 'New::n1', '(New)9', 'ns::E::e0', '&global', '&func', 'nullptr', '&Plain::m', '&Plain::f', 'Lit{1, 2}', 'Lit{}',
                         "L'x'", "u8'c'", '1.5', 'Plain::Nested::Deep::y', '(short)3', '(unsigned char)200', "char(-1)", '&Lit::b'])

    def says(self, tag, mangled=True):
        r = self.r
        s = f'say("{tag}f", __func__); say("{tag}F", __FUNCTION__); say("{tag}S", __FUNCSIG__); say("{tag}P", __PRETTY_FUNCTION__);'
        if mangled and r.random() < .4: s += f' say("{tag}D", __FUNCDNAME__);'
        if r.random() < .3: s += f' say("{tag}c", caller()); say("{tag}s", signature()); printf("%d\\n", int(sizeof(__FUNCSIG__) + sizeof(__func__)));'
        if r.random() < .2: s += f' {{ constexpr const char* c = __FUNCSIG__; constexpr char d = c[3]; static_assert(__PRETTY_FUNCTION__[0] != 0); printf("%c\\n", d); }}'
        return s

    def item(self, i):
        """What is declared, and how it is called."""
        r = self.r
        k = r.randrange(20)
        says = self.says(f'{i}', k not in (9, 19))
        cc = r.choice(['', '', '', '__cdecl '])
        if k < 5:
            d = r.choice(["", "", "T* = nullptr", "const Box<T>* = nullptr", "int = 0"])
            return f'template <class T> {r.choice(["void", "auto", "static void", "inline void", "__forceinline void"])} {cc}t{i}({d}){r.choice(["", " noexcept"])} {{ {says} }}', f't{i}<{self.type() if "*" not in d else self.obj(1)}>();'
        if k == 5: return f'template <auto V> void v{i}() {{ {says} }}', f'v{i}<{self.value()}>();'
        if k == 6: return f'template <class... T> int p{i}(T*...) {{ {says} return 0; }}', f'p{i}({", ".join(f"({self.ptr()})nullptr" for _ in range(r.randrange(4)))});'
        if k == 7: return f'template <class T> struct M{i} {{ M{i}() {{ {says} }} ~M{i}() {{ {self.says(f"{i}~")} }} static void s() {{ {self.says(f"{i}s")} }} template <class U> void u(U* = nullptr) const {{ {self.says(f"{i}u")} }} }};', f'{{ M{i}<{self.type()}> m; m.s(); m.template u<{self.obj(1)}>(); }}'
        if k == 8: return f'struct O{i} {{ int operator()(int) const {{ {says} return 1; }} operator {r.choice(["int", "const char*", "Box<int>", "bool"])}() {{ {self.says(f"{i}c")} return {{}}; }} O{i}& operator+=(int) & {{ {self.says(f"{i}+")} return *this; }} bool operator==(const O{i}&) const noexcept {{ {self.says(f"{i}=")} return true; }} }};', f'{{ O{i} o; o(1); (void)(o == o); o += 1; }}'
        if k == 9: return '', f'{{ auto l = []{r.choice(["()", "(auto... a)", "() noexcept", "() mutable -> int", "(int = 1)"])} {{ {says} return 0; }}; l(); }}'
        if k == 10: return f'namespace n{i} {{ namespace {{ void hid(int = 0) {{ {says} }} }} inline namespace w {{ void inl({self.ptr()} = nullptr) {{ {self.says(f"{i}i")} }} }} void go() {{ hid(); inl(); }} }}', f'n{i}::go();'
        if k == 11: return f'void l{i}() {{ struct Loc {{ void f() {{ {says} }} static void g({self.ptr()} = nullptr) {{ {self.says(f"{i}g")} }} }}; Loc().f(); Loc::g(); }}', f'l{i}();'
        if k == 12: return f'template <template <class> class C, class T = C<int>> void c{i}() {{ {says} }}', f'c{i}<{r.choice(["Box", "BoxOf", "ns::InlT", "ns::v1::InlT"])}>();'
        if k == 13: return f'static {self.obj(1)}* {cc}f{i}({self.ptr()} = nullptr, const {self.obj(1)}* = nullptr) {{ {says} return nullptr; }}', f'f{i}();'
        if k == 14: return f'template <class T, T V> void tv{i}() {{ {says} }}', f'tv{i}<{r.choice(["int, 3", "char, 65", "Old, old_b", "const int*, &global", "bool, true", "unsigned char, 250", "long long, -1", "New, New::n0", "int Plain::*, nullptr", "char, 0"])}>();'
        if k == 15: return f'template <class T> requires (sizeof(T) > 0) void rq{i}() {{ {says} }} template <class T, class U> auto tr{i}(T t, U) -> decltype(t) {{ {self.says(f"{i}r")} return t; }}', f'rq{i}<{self.obj(1)}>(); tr{i}(1, \'c\');'
        if k == 16: return f'extern "C" void ec{i}(int) {{ {says} }}', f'ec{i}(1);'
        if k == 17: return f'template <class T> struct Sp{i}; template <class T> struct Sp{i}<T*> {{ static void f() {{ {says} }} }}; template <> struct Sp{i}<int> {{ static void f() {{ {self.says(f"{i}x")} }} }};', f'Sp{i}<int>::f(); Sp{i}<{self.ptr()}>::f();'
        if k == 18: return f'struct Fr{i} {{ friend void fr{i}(Fr{i}) {{ {says} }} virtual void v(int) volatile {{ {self.says(f"{i}v")} }} void r() && {{ {self.says(f"{i}r")} }} }};', f'fr{i}(Fr{i}()); Fr{i}().v(1); Fr{i}().r();'
        return f'template <class T> void la{i}() {{ auto l = [](auto x) {{ {says} struct In {{ void f() {{ {self.says(f"{i}n", False)} }} }}; In().f(); }}; l(T()); }}', f'la{i}<{r.choice(["int", "Plain", "Box<char>"])}>();'


def program(seed):
    r = random.Random(seed)
    g = Gen(r)
    out, run = zip(*(g.item(i) for i in range(14)))
    return f'%% s{seed}\n{PRE}' + '\n'.join(x for x in out if x) + '\nint run() {\n  ' + '\n  '.join(run) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
