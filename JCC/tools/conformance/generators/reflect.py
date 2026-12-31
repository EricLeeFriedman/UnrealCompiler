# reflect.py SEED COUNT: reflection as engines generate it, across two files: a CRTP base that registers each class by a
# static object, tables of member pointers and offsets built by macros, thunks that call a function through a table, a
# StaticClass() of a local static that links to its parent's, and a lookup and call by name from the other file.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;'''

COMMON = '''inline bool same(const char* a, const char* b) { while (*a && *a == *b) { ++a; ++b; } return *a == *b; }
struct Object;
using Thunk = void (*)(Object*, void*);
struct Property { const char* name; u64 offset; u64 size; Property* next; };
struct Function { const char* name; Thunk thunk; int Object::* tag; Function* next; };
struct Class {
    const char* name; Class* super; u64 size; Object* (*make)();
    Property* props = nullptr; Function* funcs = nullptr; Class* next = nullptr;
    Function* find(const char* n) const { for (const Class* c = this; c; c = c->super) for (Function* f = c->funcs; f; f = f->next) if (same(f->name, n)) return f; return nullptr; }
    bool child_of(const Class* o) const { for (const Class* c = this; c; c = c->super) if (c == o) return true; return false; }
};
inline Class*& registry() { static Class* head = nullptr; return head; }
struct Object {
    int id = 0;
    virtual Class* cls() const { return static_class(); }
    virtual ~Object() = default;
    static Class* static_class() { static Class c{"Object", nullptr, sizeof(Object), [] { return new Object(); }}; return &c; }
};
template <class T, class Super> struct Registered : Super {
    using Parent = Super;
    static Class* static_class() {
        static Class c{T::class_name, Super::static_class(), sizeof(T), []() -> Object* { return new T(); }};
        static bool once = (T::describe(&c), c.next = registry(), registry() = &c, true);
        (void)once;
        return &c;
    }
    Class* cls() const override { return static_class(); }
};
template <class T> struct AutoRegister { AutoRegister() { T::static_class(); } };
template <class C, class R, class... A> struct Invoker;
template <class C, class R> struct Invoker<C, R> { template <R (C::*F)()> static void thunk(Object* o, void* p) { *static_cast<R*>(p) = (static_cast<C*>(o)->*F)(); } };
template <class C, class R, class A> struct Invoker<C, R, A> { template <R (C::*F)(A)> static void thunk(Object* o, void* p) { R* r = static_cast<R*>(p); *r = (static_cast<C*>(o)->*F)(static_cast<A>(*r)); } };
template <class C> C* cast(Object* o) { return o && o->cls()->child_of(C::static_class()) ? static_cast<C*>(o) : nullptr; }
#define PROP(C, m) { static Property p{#m, __builtin_offsetof(C, m), sizeof(C::m), c->props}; c->props = &p; }
#define FUNC(C, m, R, ...) { static Function f{#m, &Invoker<C, R __VA_OPT__(,) __VA_ARGS__>::template thunk<&C::m>, &C::id, c->funcs}; c->funcs = &f; }'''


def case(rng, i):
    ns = f'R{i}'
    num = lambda: rng.randint(1, 9)
    n = rng.randint(2, 4)
    classes, parents, funcs, decls, bodies = [], [], [], [], []
    for k in range(n):
        name = f'C{k}'
        parent = rng.choice(['Object'] + classes)
        classes.append(name)
        parents.append(parent)
        t = rng.choice(['int', 'short', 'long long', 'float', 'unsigned char'])
        virt = 'virtual ' if rng.random() < .6 else ''
        over = [p for p in parents[:-1]]
        decls.append(f'struct {name} : Registered<{name}, {parent}> {{\n    static constexpr const char* class_name = "{name}";\n'
                     f'    {t} f{k} = {num()}; char pad{k}[{num()}] = {{}};\n    {virt}int get{k}();\n    int add{k}(int x);\n    {t} echo{k}({t} x);\n'
                     f'    virtual int shared() {{ return {num()} + id; }}\n    static void describe(Class* c);\n}};')
        bodies.append(f'int {name}::get{k}() {{ return (int)f{k} * {num()} + id; }}\nint {name}::add{k}(int x) {{ id += x; return (int)(f{k} += ({t}){num()}) + id; }}\n'
                      f'{t} {name}::echo{k}({t} x) {{ return ({t})(x + f{k}); }}\n'
                      f'void {name}::describe(Class* c) {{ PROP({name}, f{k}) PROP({name}, pad{k}) FUNC({name}, get{k}, int) FUNC({name}, add{k}, int, int) FUNC({name}, echo{k}, {t}, {t}) FUNC({name}, shared, int) }}\n'
                      f'static AutoRegister<{name}> reg{k};')
        funcs.append(t)
    use = [f'int call_b(const char* cn, const char* fn, int arg);']
    b_calls = [f'int call_b(const char* cn, const char* fn, int arg) {{\n    for (Class* c = registry(); c; c = c->next) if (same(c->name, cn)) {{\n'
               '        Object* o = c->make(); o->id = 3; Function* f = c->find(fn); long long r = arg; int out = -1;\n'
               '        if (f) { f->thunk(o, &r); out = (int)r + o->*(f->tag); }\n        delete o; return out; }\n    return -2; }']
    run = ['int run() {', f'    u64 h = 14695981039346656037ull; using namespace {ns};', '    auto mix = [&h](u64 x) { h = (h ^ x) * 1099511628211ull; };']
    for _ in range(rng.randint(6, 12)):
        k = rng.randrange(n)
        j = rng.randrange(n)
        fn = rng.choice([f'get{j}', f'add{j}', f'echo{j}', 'shared', 'none'])
        # (An int result fills half of the eight bytes it is given; echo of a narrow type, less.)
        arg = 0 if fn.startswith(('get', 'shared', 'none')) else num()
        if fn.startswith('echo') and funcs[j] == 'float':
            continue
        run.append(f'    {{ int r = {ns}::call_b("C{k}", "{fn}", {arg}); mix((u64)r); }}')
    for k in range(n):
        run.append(f'    {{ Object* o = C{k}::static_class()->make(); mix(o->cls()->size); mix(o->cls()->super->size); mix(cast<C{rng.randrange(n)}>(o) != nullptr); '
                   f'for (const Class* c = o->cls(); c; c = c->super) for (Property* p = c->props; p; p = p->next) mix(p->offset * 100 + p->size); delete o; }}')
    run += ['    printf("%llu\\n", h);', '    return (int)(h % 120);', '}', 'int main() { return run(); }']
    a = [f'namespace {ns} {{', COMMON] + decls + bodies + b_calls + ['}']
    b = [f'namespace {ns} {{', COMMON] + decls + use + ['}'] + run
    return '\n'.join(['%%A'] + a + ['%%B'] + b)


def main():
    seed, count = int(sys.argv[1]), int(sys.argv[2])
    print(PRE)
    for i in range(count):
        print(f'%% u{i}')
        print(case(random.Random(seed * 1000 + i), i))


main()
