# linkage.py SEED COUNT: two files that share a header of inline functions and variables, templates with static members,
# local statics (of inline functions, member functions and templates), unnamed-namespace and static things
# of the same names, and lambdas of a header used by both. Each file changes the shared state and both print it;
# the addresses of what the program has one of must be the same from both files.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;'''


def case(rng, i):
    ns = f'N{i}'
    num = lambda: rng.randint(1, 9)
    header = [f'extern u64 h_{i}; __declspec(noinline) inline void mix(u64 x) {{ h_{i} = (h_{i} ^ x) * 1099511628211ull; }}',
              f'struct Loud {{ int v; Loud(int x) : v(x) {{ }} int bump() {{ return v += {num()}; }} }};']
    addrs, uses = [], []  # addresses of the program's one object; statements either file may run
    header.append(f'inline int counter = {num()}; inline const char* const label = "lbl{num()}";')
    addrs.append('&counter'); addrs.append('&label')
    uses.append(f'mix(counter += {num()}); mix(label[{rng.randint(0, 3)}]);')
    header.append(f'inline int& tick() {{ static int t = {num()}; t += {num()}; return t; }}')
    uses.append('mix(tick());'); addrs.append('&tick()')
    header.append(f'inline Loud& shared() {{ static Loud l({num()}); return l; }}')
    uses.append('mix(shared().bump());'); addrs.append('&shared()')
    header.append(f'template <class T> struct Count {{ static inline T n = T({num()}); static T next() {{ static T k = T({num()}); k += T(1); n += k; return n; }} }};')
    for t in rng.sample(['int', 'short', 'long long', 'unsigned char', 'char'], 3):
        uses.append(f'mix((u64)Count<{t}>::next());'); addrs.append(f'&Count<{t}>::n')
    header.append(f'template <class T, int N = {num()}> T* slot() {{ static T s[2] = {{ T(N), T(N + 1) }}; s[0] += s[1]; return s; }}')
    uses.append(f'mix((u64)slot<int>()[0]); mix((u64)slot<long long, {num()}>()[0]);'); addrs.append('slot<int>()')
    header.append(f'struct Holder {{ static inline Loud item{{{num()}}}; static Holder& get() {{ static Holder g; return g; }} int made = item.bump(); '
                  f'int f() {{ static int calls = {num()}; return ++calls + made; }} }};')
    uses.append('mix(Holder::get().f()); mix(Holder::item.bump());'); addrs.append('&Holder::get()'); addrs.append('&Holder::item')
    # (No static in a lambda, and none of a template instantiated with one: ours names a closure type as cl.exe does, clang
    # as it likes, so mixed objects would not share it.)
    header.append(f'inline thread_local int per_thread = {num()}; inline int& on_thread() {{ static thread_local int t = {num()}; return ++t; }}')
    uses.append(f'mix(per_thread += {num()}); mix(on_thread());'); addrs.append('&per_thread'); addrs.append('&on_thread()')
    header.append(f'inline int both_lambdas() {{ int r = 0; auto a = [&r] {{ r += {num()}; }}; auto b = [&r](int x) {{ r = r * 3 + x; }}; a(); b({num()}); return r; }}')
    uses.append('mix(both_lambdas());')
    header.append(f'struct WithLambda {{ int (*fp)(int) = [](int x) {{ return x * {num()}; }}; }};')
    uses.append(f'{{ WithLambda w; mix(w.fp({num()})); }}')
    header.append(f'inline int defaulted(int x = tick(), int y = []{{ return {num()}; }}()) {{ return x * 100 + y; }}')
    uses.append('mix(defaulted()); mix(defaulted(3));')
    header.append(f'template <class T> inline int per_type = (int)sizeof(T) * {num()};')
    for t in rng.sample(['int', 'short', 'double', 'char'], 2):
        uses.append(f'mix(++per_type<{t}>);'); addrs.append(f'&per_type<{t}>')
    header.append(f'struct Key {{ virtual int k() const; virtual ~Key() = default; virtual int m() const {{ static int s = {num()}; return ++s; }} }};')
    uses.append('{ Key k; const Key& r = k; mix(r.k() + r.m()); }')
    header.append(f'inline int rec(int d) {{ static int depth = 0; ++depth; return d ? rec(d - 1) + depth : depth; }}')
    uses.append(f'mix(rec({rng.randint(1, 4)}));')
    addr_fn = 'const void* {name}(int i) {{ const void* a[] = {{ ' + ', '.join(f'(const void*){a}' for a in addrs) + ' }}; return a[i]; }}'

    def own(which):
        lines = [f'namespace {{ int mine = {num()}; struct Own {{ int v = {num()}; int get() {{ static int s = {num()}; return v + ++s; }} }}; }}',
                 f'static int local_of() {{ static int s = {num()}; return ++s + mine++; }}',
                 f'static int {which}() {{ Own o; mix(o.get()); mix(local_of()); ' + ' '.join(rng.sample(uses, rng.randint(4, len(uses)))) + ' return 0; }']
        return lines

    a = [f'namespace {ns} {{'] + header + [f'u64 h_{i} = 14695981039346656037ull;', 'int Key::k() const { return tick() % 7; }'] + own('work_a') + \
        [addr_fn.format(name='addr_a'), 'void run_a() { work_a(); }', '}']
    b = [f'namespace {ns} {{'] + header + ['void run_a(); const void* addr_a(int i);'] + own('work_b') + [addr_fn.format(name='addr_b'), '}']
    run = [f'int run() {{ using namespace {ns};', f'    for (int i = 0; i < {rng.randint(2, 3)}; ++i) {{ {ns}::run_a(); {ns}::work_b(); }}',
           f'    for (int i = 0; i < {len(addrs)}; ++i) if (addr_a(i) != addr_b(i)) printf("different address %d\\n", i);',
           f'    printf("%llu\\n", h_{i});', f'    return (int)(h_{i} % 120);', '}', 'int main() { return run(); }']
    return '\n'.join(['%%A'] + a + ['%%B'] + b + run)


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    print(PRE)
    for i in range(count):
        print(f'%% u{i}')
        print(case(random.Random(seed * 1000 + i), i))


main()
