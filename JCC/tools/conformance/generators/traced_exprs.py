# traced_exprs.py SEED COUNT: the random expressions of noexcept_exprs.py run, where each constructor, destructor, operator, conversion and
# function says that it is called and what it is called on: which ones run, in which order, and when the temporaries end. Each is run again with
# an exception thrown from one of the first calls it makes: what is made by then is ended.
import random, sys
from noexcept_exprs import Gen

PRE = '''extern "C" int printf(const char*, ...);
int calls, last;
inline int end(int what, int on) { if (++calls < 4000) printf("%d:%d ", what, on); return 1; }
inline int say(int what, int on) { end(what, on); if (last > 0 && --last == 0) throw what; return 1; }
template <class F> void run_one(int which, F f) {
    for (int k = 0; k < 9; k += 1 + k / 3) {
        calls = 0; last = k; printf("%d/%d: ", which, k);
        try { f(); } catch (int what) { printf("caught %d", what); }
        printf("\\n");
    }
}
template <class T> T& ref() noexcept { static T object(7, 0); object.again(); return object; }
template <> bool& ref<bool>() noexcept { static bool b; b = !b; return b; }
template <> int& ref<int>() noexcept { static int n; n = 1; return n; }
template <class T> T&& val() noexcept { static T object(8, 0); object.again(); return static_cast<T&&>(object); }
template <class T> const T& cref() noexcept { static const T object(9, 0); return object; }
int loud(int n = 0) { say(1, n); return n + 3; }
int quiet(int n = 0) noexcept { end(2, n); return n + 4; }
int given(int n = loud()) noexcept { end(3, n); return n; }
template <class T> int sized(T) noexcept(sizeof(T) == 4) { return end(4, sizeof(T)); }
using Loud = int (*)(int);
using Quiet = int (*)(int) noexcept;
template <> Loud& ref<Loud>() noexcept { static Loud f = [](int n) { return n + 1; }; return f; }
template <> Quiet& ref<Quiet>() noexcept { static Quiet f = [](int n) noexcept { return n + 2; }; return f; }
'''


class Run(Gen):
    def cls(self, i):
        r, c, have = self.r, f'C{i}', self.classes
        base = r.choice(have) if have and r.random() < .3 else None
        member = r.choice(have) if have and r.random() < .45 else None
        k = [100 * (i + 1)]

        def s(on='v'):
            k[0] += 1
            return f'say({k[0]}, {on});'
        parts = ([base] if base else []) + (['m'] if member else [])
        init = lambda of: ''.join((' : ' if j == 0 else ', ') + f'{p}({of(p)})' for j, p in enumerate(parts + (['v'] if of('v') else [])))
        o = [f'{member} m;'] if member else []
        o += [r.choice(['int v = 1;', 'int v = quiet();', 'int v = loud();', 'long long pad = 5; int v = 2;']), 'mutable long long far[2] = {1, 2};' if r.random() < .8 else 'mutable long long far[1] = {3};']
        o.append('void again() { v = v % 1000; }')
        o.append(f'{c}() {{ {s()} }}')
        o.append(f'{c}(int n, int){init(lambda p: "n" if p == "v" else "n, 0")} {{}}')
        o.append(f'{c}(int n){init(lambda p: "n")} {{ {s()} }}')
        for head, of in ((f'{c}(const {c}& o)', 'const'), (f'{c}({c}&& o)', 'move')):
            if r.random() < .3: o.append(head.replace(' o)', ')') + ' = default;')
            else: o.append(head + init(lambda p: ('o.v + 1' if of == 'const' else 'o.v + 2') if p == 'v' else 'o' + ('.m' if p == 'm' else '') if of == 'const' or p != 'm' else f'static_cast<{member}&&>(o.m)') + f' {{ {s()} {"o.v = -1;" if of == "move" else ""} }}')
        for head in (f'{c}& operator=(const {c}& o)', f'{c}& operator=({c}&& o)'):
            if r.random() < .3: o.append(head.replace(' o)', ')') + ' = default;')
            else: o.append(f'{head} {{ {s()} v = o.v + {k[0] % 7}; return *this; }}')
        if r.random() < .75: o.append(f'~{c}() {{ {s().replace("say", "end")} }}')
        ref = lambda e: f'{{ {s()} {e} }}'
        o += [f'{c} operator+(const {c}& o) const {ref(f"return {c}((v + o.v) % 1000);")}', f'{c}& operator+=(int n) {ref("v += n % 1000; return *this;")}', f'{c}& operator++() {ref("++v; return *this;")}',
              f'{c} operator++(int) {ref(f"{c} old(*this); ++v; return old;")}', f'bool operator!() const {ref("return v & 1;")}', f'int& operator[](int n) {ref("v += n & 3; return v;")}',
              f'int operator()(int n = {r.choice(["1", "loud()", "quiet()"])}) {ref("return n % 1000 + v;")}', f'explicit operator bool() const {ref("return !(v & 1);")}', f'operator long long*() const {ref("return far;")}',
              f'int f() {ref("return v;")}', f'int f(int n) const {ref("return v - n % 1000;")}', f'static int s() {{ {s("0")} return 5; }}', f'int take({c} o) {ref("return o.v + v;")}', f'int look(const {c}& o) const {ref("return o.v * 2 + v;")}',
              f'{c} make() const {ref(r.choice([f"return {c}(v + 1);", f"{c} a(v); {c} b(3); if (v & 2) return b; return a;", f"{c} a(*this); return a;"]))}',
              f'template <class T> int t(T) {{ {s("sizeof(T)")} return sizeof(T); }}', f'friend bool operator==(const {c}& a, const {c}& b) {{ {s("a.v")} return a.v == b.v; }}', f'friend {c} operator-(const {c}& a) {{ {s("a.v")} return {c}(-a.v); }}']
        to = r.choice(have + [c]) if have else c
        if to == c: o.append(f'{c}* operator->() const {ref(f"return const_cast<{c}*>(this);")}')
        elif r.random() < .7: o.append(f'{to}* operator->() const {ref(f"return &ref<{to}>();")}')
        else: o.append(f'{to} operator->() const {ref(f"return {to}(v);")}')
        o.append(f'{c}& operator*() const {ref(f"return const_cast<{c}&>(*this);")}')
        have.append(c)
        return f'struct {c}{" : " + base if base else ""} {{ {" ".join(o)} }};'


def program(seed):
    r = random.Random(seed)
    g = Run(r)
    classes = [g.cls(i) for i in range(4)]
    out, uses = [], []
    for i in range(40):
        number = r.random() < .6
        c = r.choice(g.classes)
        e = g.num() if number else g.obj(c, 0)
        if 'delete &' in e or 'new ' in e: continue
        text = e
        if r.random() < .25: out.append(f'template <class {c}> auto q{i}() {{ return int({e}{"" if number else ".v"}); }}'); e, number = f'q{i}<{c}>()', True
        uses.append(f'  run_one({i}, [] {{ ' + (f'printf("= %d\\n", int({e}));' if number else r.choice([f'{{ {c} x = {e}; printf("= %d ", x.v); }} printf("\\n");', f'{{ const {c}& x = {e}; printf("= %d ", x.v); }} printf("\\n");', f'printf("= %d\\n", {e}.v);'])) + f' }});  // {text[:60]}')
    return f'%% s{seed}\n{PRE}' + '\n'.join(classes + out) + '\nint run() {\n' + '\n'.join(uses) + '\n  return 0;\n}\n'


if __name__ == '__main__':
    first, count = int(sys.argv[1]), int(sys.argv[2])
    for s in range(first, first + count): print(program(s), end='')
