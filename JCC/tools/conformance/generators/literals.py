# literals.py SEED COUNT: string and character literals: every prefix, escapes, universal names, raw strings, literals joined together, letters beyond
# ASCII, several characters in quotes, kept in arrays, pointers, members and template arguments, read by macros and by literal operators; numbers
# in every base with digit separators and suffixes. run() prints each unit of each.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
template <class T, unsigned long long N> void show(const char* name, const T (&s)[N]) { printf("%s %d %d:", name, int(sizeof(T)), int(N)); for (unsigned long long i = 0; i < N; ++i) printf(" %x", unsigned(s[i])); printf("\\n"); }
template <class T> void units(const char* name, const T* s, int n) { printf("%s:", name); for (int i = 0; i < n; ++i) printf(" %x", unsigned(s[i])); printf("\\n"); }
template <class T> struct Is { static constexpr int id = 0; };
template <> struct Is<char> { static constexpr int id = 1; }; template <> struct Is<wchar_t> { static constexpr int id = 2; }; template <> struct Is<char8_t> { static constexpr int id = 3; };
template <> struct Is<char16_t> { static constexpr int id = 4; }; template <> struct Is<char32_t> { static constexpr int id = 5; }; template <> struct Is<int> { static constexpr int id = 6; };
template <> struct Is<unsigned> { static constexpr int id = 7; }; template <> struct Is<long> { static constexpr int id = 8; }; template <> struct Is<unsigned long> { static constexpr int id = 9; };
template <> struct Is<long long> { static constexpr int id = 10; }; template <> struct Is<unsigned long long> { static constexpr int id = 11; }; template <> struct Is<float> { static constexpr int id = 12; };
template <> struct Is<double> { static constexpr int id = 13; }; template <> struct Is<long double> { static constexpr int id = 14; };
template <class T> void number(const char* name, T v) { printf("%s %d %llx\\n", name, Is<T>::id, (unsigned long long)v); }
template <class T> void real(const char* name, T v) { double d = (double)v; printf("%s %d %llx\\n", name, Is<T>::id, __builtin_bit_cast(unsigned long long, d)); }
template <unsigned long long N> struct Fix { char16_t s[N] = {}; template <class T> constexpr Fix(const T (&a)[N]) { for (unsigned long long i = 0; i < N; ++i) s[i] = char16_t(a[i]); } };
template <Fix F> int hash() { int h = 7; for (char16_t c : F.s) h = h * 31 % 1000003 + c; return h; }
constexpr unsigned long long operator""_n(const char* s, unsigned long long n) { unsigned long long h = n; for (unsigned long long i = 0; i < n; ++i) h = h * 33 + (unsigned char)s[i]; return h; }
constexpr unsigned long long operator""_n(const wchar_t* s, unsigned long long n) { unsigned long long h = n + 1; for (unsigned long long i = 0; i < n; ++i) h = h * 33 + s[i]; return h; }
constexpr unsigned long long operator""_n(const char8_t* s, unsigned long long n) { unsigned long long h = n + 2; for (unsigned long long i = 0; i < n; ++i) h = h * 33 + s[i]; return h; }
constexpr unsigned long long operator""_n(const char16_t* s, unsigned long long n) { unsigned long long h = n + 3; for (unsigned long long i = 0; i < n; ++i) h = h * 33 + s[i]; return h; }
constexpr unsigned long long operator""_n(const char32_t* s, unsigned long long n) { unsigned long long h = n + 4; for (unsigned long long i = 0; i < n; ++i) h = h * 33 + s[i]; return h; }
constexpr unsigned long long operator""_c(char c) { return (unsigned char)c + 1000; }
constexpr unsigned long long operator""_c(wchar_t c) { return c + 2000; }
template <char... C> constexpr unsigned long long operator""_d() { unsigned long long h = sizeof...(C); ((h = h * 33 + C), ...); return h; }
#define STR(x) #x
#define STR2(x) STR(x)
#define WIDE2(x) L##x
#define WIDE(x) WIDE2(x)
'''
TYPES = {'': 'char', 'L': 'wchar_t', 'u8': 'char8_t', 'u': 'char16_t', 'U': 'char32_t'}


class Gen:
    def __init__(self, r): self.r = r

    def piece(self, prefix):
        """Some characters of an ordinary literal."""
        r = self.r
        k = r.randrange(16)
        if k < 5: return ''.join(r.choice('abcxyzABC019 _-+*/%?!.,;:(){}[]<>=&|^~#@$`\'') for _ in range(r.randint(1, 5)))
        if k == 5: return r.choice(['\\n', '\\t', '\\\\', '\\"', "\\'", '\\a', '\\b', '\\f', '\\v', '\\r', '\\?', '\\e', '\\d', '\\.'])
        if k == 6: return '\\' + r.choice(['0', '7', '12', '101', '177', '0001', '18', '78'])
        if k == 7: return '\\x' + r.choice(['1', '41', '7f', '0', '00041', 'e']) + r.choice('gz -')
        if k == 8: return '\\x' + {'': 'ff', 'u8': '80', 'L': r.choice(['ff', 'fffe', 'd800']), 'u': 'ffff', 'U': r.choice(['ffffffff', '110000', '12345'])}[prefix] + 'g'
        if k == 9: return r.choice(['\\u00e9', '\\u20ac', '\\U0001F600', '\\u4e2d', '\\U00010000', '\\uffff', '\\u00A0'])
        if k == 10: return r.choice(['é', '€', '😀', '中文', 'ß', '\u00a0', 'Ω', '\u200b'])
        if k == 11: return r.choice(['??=', '??/', '//', '/*', '*/', '%d', '\\\n', 'a\\\nb'])
        if k == 12: return r.choice(['\\x{41}', '\\o{101}', '\\u{e9}', '\\u{1F600}'])
        return r.choice(['a', '0', 'f', ''])

    def one(self, prefix):
        r = self.r
        if r.random() < .25:
            d = r.choice(['', 'x', 'ab', '-', '_)'.replace(')', '')])
            body = ''.join(r.choice(['a', '\\', '"', '\n', '\\n', ')', '(', ')"x', 'é', '\\u00e9', '/*', '#', '??/', '\t', ' ']) for _ in range(r.randint(0, 6)))
            if ')' + d + '"' not in body + ')' + d + '"'[:0]: return f'{prefix}R"{d}({body}){d}"'
        return prefix + '"' + ''.join(self.piece(prefix) for _ in range(r.randint(0, 4))) + '"'

    def string(self, prefix):
        """One literal or several joined, of which any may have the prefix."""
        r = self.r
        n = r.choice([1, 1, 1, 2, 2, 3])
        has = r.randrange(n)
        return r.choice([' ', '', '\n    ', ' /* " */ ']).join(self.one(prefix if i == has or r.random() < .5 else '') for i in range(n))

    def char(self, prefix):
        r = self.r
        if prefix == '' and r.random() < .3: return "'" + ''.join(r.choice(['a', 'b', 'Z', '\\0', '\\n', '\\xff', '\\377', '1']) for _ in range(r.randint(2, 4))) + "'"
        wide = {'': [], 'u8': [], 'L': ['é', '€', '\\u20ac', '\\xfffe', '中'], 'u': ['é', '€', '\\u20ac', '\\xffff'], 'U': ['é', '😀', '\\U0001F600', '\\xffffffff']}[prefix]
        return prefix + "'" + r.choice(['a', '"', "\\'", '\\\\', '\\n', '\\0', '\\x7f', '\\101', '?', '\\?', '\\e', '\\w'] + wide + ([] if prefix == 'u8' else ['\\xff', '\\377'])) + "'"

    def integer(self):
        r = self.r
        base = r.choice(['', '0', '0x', '0X', '0b', '0B'])
        v = r.choice([r.randrange(10), r.randrange(1000), 2**31 - 1, 2**31, 2**32 - 1, 2**32, 2**63 - 1, 2**63, 2**64 - 1, r.randrange(2**64), r.randrange(2**31), r.randrange(2**33)])
        suffix = r.choice(['', '', '', 'u', 'U', 'l', 'L', 'll', 'LL', 'ul', 'lu', 'ULL', 'llu', 'i64', 'ui64', 'i32', 'ui32', 'I64', 'LLU', 'Lu'])
        if base == '' and v >= 2**63 and 'u' not in suffix.lower(): v >>= 1
        if suffix.lower() in ('i32', 'ui32'): v &= 2**31 - 1
        if suffix.lower() == 'i64': v &= 2**63 - 1
        t = {'': str(v), '0': '%o' % v, '0x': '%x' % v, '0X': '%X' % v, '0b': bin(v)[2:], '0B': bin(v)[2:]}[base]
        if r.random() < .4: t = ''.join(c + ("'" if i + 1 < len(t) and r.random() < .3 else '') for i, c in enumerate(t))
        return base + t + suffix

    def floating(self):
        r = self.r
        suffix = r.choice(['', '', 'f', 'F', 'l', 'L'])
        digits = lambda n: ''.join(r.choice('0123456789') for _ in range(r.randint(1, n)))
        if r.random() < .3:
            h = lambda n: ''.join(r.choice('0123456789abcdefABCDEF') for _ in range(r.randint(1, n)))
            return f'0x{r.choice([h(8), h(20), "1"])}{r.choice(["", ".", "." + h(9), "." + h(16)])}p{r.choice(["", "-", "+"])}{r.choice([0, 1, 10, 30, 52, 60])}{suffix}'
        e = r.choice(['', '', f'e{r.choice(["", "-", "+"])}{r.randrange(30)}'])
        if suffix.lower() != 'f' and r.random() < .2: e = f'E{r.choice(["-", ""])}{r.randrange(40, 280)}'
        m = r.choice([digits(8) + '.' + digits(18), digits(5) + '.', '.' + digits(20), digits(25) + '.0', "1'000.5", '9007199254740993.0', '16777217.0', '0.1'])
        return m + e + suffix


def program(seed):
    r = random.Random(seed)
    g = Gen(r)
    out, run = [], []
    for i in range(40):
        k = r.randrange(14)
        prefix = r.choice(list(TYPES))
        T = TYPES[prefix]
        s = g.string(prefix)
        n = f'"{i}"'
        if k < 3: run.append(f'show({n}, {s});')
        elif k == 3: out.append(f'const {T} a{i}[] = {r.choice([s, "{" + s + "}", "(" + s + ")"])};'); run.append(f'show({n}, a{i});')
        elif k == 4: out.append(f'{r.choice(["", "static ", "constexpr "])}{T} a{i}[70] = {s};'); run.append(f'show({n}, a{i});')
        elif k == 5: out.append(f'const {T}* const p{i}[] = {{{s}, {g.string(prefix)}}};\nconst int n{i}[] = {{sizeof({s}) / sizeof({T})}};'); run.append(f'units({n}, p{i}[0], n{i}[0]);')
        elif k == 6: out.append(f'struct S{i} {{ int k; {T} s[40]; const {T}* p = {s}; }} s{i} = {{1, {s}}};'); run.append(f'show({n}, s{i}.s); units({n}, s{i}.p, sizeof({s}) / sizeof({T}));')
        elif k == 7: run.append(f'{{ {T} b[]{{{s}}}; b[0] += 1; show({n}, b); static const {T} c[][50] = {{{s}, {g.string(prefix)}}}; show({n}, c[1]); }}')
        elif k == 8: run.append(f'printf("%d %d\\n", {i}, hash<{s}>());')
        elif k == 9: run.append(f'printf("%d %llx\\n", {i}, ({g.one(prefix)}_n));')
        elif k == 10: run.append(f'show({n}, STR({g.one(r.choice(list(TYPES))).replace(chr(92) + chr(10), "")})); show({n}, WIDE({g.one("")}));' if r.random() < .6 else f'show({n}, STR2({g.integer()} {g.char(prefix)} + {g.floating()}));')
        elif k == 11: run.append(f'number({n}, {g.char(prefix)}); number({n}, {g.char("")}); constexpr auto c{i} = {g.char(prefix)}; number({n}, +c{i}); number({n}, {r.choice(["", "L"])}{r.choice(["%sa%s" % (chr(39), chr(39)), "%s%sx7e%s" % (chr(39), chr(92), chr(39))])}_c);')
        elif k == 12: run.append(f'number({n}, {g.integer()}); number({n}, {g.integer()}); printf("%llx\\n", {r.choice(["12_d", "0x1fA_d", "1.5e3_d", "0b1_d", "1" + chr(39) + "0_d"])});')
        else: run.append(f'real({n}, {g.floating()}); real({n}, {g.floating()}); constexpr auto f{i} = {g.floating()}; real({n}, f{i});')
    return f'%% s{seed}\n{PRE}' + '\n'.join(out) + '\nint run() {\n  ' + '\n  '.join(run) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
