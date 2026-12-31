# dll.py SEED COUNT: two files as two modules are written: one defines classes, functions and variables as
# __declspec(dllexport), the other declares them dllimport and uses them. Inline members, implicit copies, static data
# members and local statics, virtual functions and bases, explicitly instantiated templates, and classes derived from
# imported ones, linked with clang's object of either side.
import random, sys

PRE = '''extern "C" int printf(const char*, ...);
typedef unsigned long long u64;
inline void* operator new(u64, void* p) noexcept { return p; }
'''


def case(seed, i):
    r = random.Random(seed * 1000 + i)

    def num():
        return r.randrange(1, 90)

    ns = f'c{i}'
    header, defs, uses, derived = [], [], [], []
    header.append('void mix(u64 x);')
    header.append(f'struct API Part {{ int p; Part() : p({num()}) {{ mix(p); }} Part(const Part& o) : p(o.p + 1) {{ mix(p); }} Part& operator=(const Part& o) {{ p = o.p + 2; mix(p); return *this; }} ~Part() {{ mix(p + 100); }} }};')
    virtual_base = r.random() < 0.35
    header.append(f'struct API Base {{ int b = {num()}; static int count; static const int fixed = {num()}; static inline int shared = {num()};'
                  f' virtual int id() const; virtual int twice(int x) const {{ return x * 2 + b; }} virtual ~Base(); }};')
    inherit = 'virtual Base' if virtual_base else 'Base'
    members = [f'int w = {num()}; Part part;', 'Widget();', f'int get(int x) const;', f'static int made(int x);',
               f'int inl(int x) {{ static int calls = {num()}; calls += x; return calls + w; }}', 'int id() const override;',
               r.choice(['', 'Widget(const Widget&) = default;', 'Widget(const Widget& o);']),
               r.choice(['', 'Widget& operator=(const Widget&) = default;', 'Widget& operator=(const Widget& o);']),
               r.choice(['', f'int twice(int x) const override {{ return x * 3 + w; }}', 'int twice(int x) const override;']),
               r.choice(['', 'Part take(Part a) const;', 'Part take(Part a) const { a.p += w; return a; }']),
               r.choice(['', f'constexpr static int ten[3] = {{{num()}, {num()}, {num()}}};']),
               r.choice(['', 'int operator+(int x) const { return x + w; }', 'int operator+(int x) const;'])]
    header.append(f'class API Widget : public {inherit} {{ public: {" ".join(members)} }};')
    header.append(f'extern API int counter; extern API int table[4]; extern API const int limit; API int free_one(int x); API Widget make(int x); API Base* create(int x);')
    header.append(f'API inline int twice_inline(int x) {{ static int at = {num()}; return ++at + x; }}')
    header.append(f'template <class T> struct Box {{ T v; Box(T x) : v(x) {{}} T read() const {{ return v + T({num()}); }} int tag() const; static int made; }};')
    header.append('template <class T> int Box<T>::tag() const { return sizeof(T) + (int)v; }')
    header.append(f'template <class T> int Box<T>::made = {num()};')

    defs += ['u64 h = 1469598103934665603ull;', 'void mix(u64 x) { h = (h ^ x) * 1099511628211ull; }',
             f'int Base::count = {num()};', 'int Base::id() const { return b + 1; }', 'Base::~Base() { mix(b + 7); }',
             f'Widget::Widget() {{ ++count; mix(w); }}', f'int Widget::get(int x) const {{ return x + w + b; }}',
             f'int Widget::made(int x) {{ return x + count + shared; }}', 'int Widget::id() const { return w + b; }']
    body = ' '.join(members)
    if 'Widget(const Widget& o);' in body:
        defs.append('Widget::Widget(const Widget& o) : Base(o), w(o.w + 5), part(o.part) { mix(w); }')
    if 'operator=(const Widget& o);' in body:
        defs.append('Widget& Widget::operator=(const Widget& o) { w = o.w + 9; part = o.part; mix(w); return *this; }')
    if 'int twice(int x) const override;' in body:
        defs.append('int Widget::twice(int x) const { return x * 5 - w; }')
    if 'Part take(Part a) const;' in body:
        defs.append('Part Widget::take(Part a) const { a.p += w * 2; return a; }')
    if 'int operator+(int x) const;' in body:
        defs.append('int Widget::operator+(int x) const { return x * w; }')
    defs += [f'int counter = {num()};', f'int table[4] = {{{num()}, {num()}, {num()}, {num()}}};', f'extern const int limit = {num()};',
             'int free_one(int x) { return x + counter; }', 'Widget make(int x) { Widget w; w.w += x; return w; }',
             'Base* create(int x) { Widget* w = new Widget(); w->b += x; return w; }', 'template struct __declspec(dllexport) Box<int>;',
             'template struct __declspec(dllexport) Box<short>;']
    # Exported classes of exported or plain templates, operator new and delete of its own, abstract bases, defaults.
    header.append(f'template <class T> struct API Held {{ T t = T({num()}); virtual T value() const {{ return t + T(1); }} virtual ~Held() {{ mix((u64)t); }} }};')
    header.append(f'struct API Pooled : Held<int> {{ int q = {num()}; static void* operator new(u64 n); static void operator delete(void* p, u64 n); int value() const override; }};')
    header.append('struct API Face { virtual int face() const = 0; virtual ~Face() = default; };')
    header.append(f'struct API Both : Held<short>, Face {{ int z = {num()}; int face() const override; }};')
    header.append(f'struct API Plain {{ int a = {num()}; int c[3] = {{{num()}, {num()}}}; }};')
    header.append('API Face* face_of(int x);')
    defs += ['extern "C" void* malloc(u64);', 'extern "C" void free(void*);', 'void* Pooled::operator new(u64 n) { mix(n); return malloc(n); }',
             'void Pooled::operator delete(void* p, u64 n) { mix(n + 1); free(p); }', 'int Pooled::value() const { return t + q; }',
             'int Both::face() const { return t + z; }', 'Face* face_of(int x) { Both* b = new Both(); b->z += x; return b; }']
    ops_of_these = [f'{{ Pooled* p = new Pooled(); mix(p->value()); delete p; }}', f'{{ Held<int>* p = new Pooled(); mix(p->value()); delete p; }}',
                    f'{{ Both b; mix(b.face() + b.value()); }}', f'{{ Face* f = face_of({num()}); mix(f->face()); delete f; }}',
                    '{ Held<short> s; mix(s.value()); }', '{ Plain a, b = a; b = a; mix(b.a + b.c[0] + b.c[1]); }',
                    '{ Both* b = new Both[2]; mix(b[1].face()); delete[] b; }']
    uses += ['extern template struct __declspec(dllimport) Box<int>;', 'extern template struct __declspec(dllimport) Box<short>;']
    derive = r.choice(['Widget', 'Base', 'none'])
    if derive != 'none':
        derived.append(f'struct Mine : {derive} {{ int m = {num()}; int id() const override {{ return {derive}::id() + m; }} int twice(int x) const override {{ return {derive}::twice(x) - m; }} }};')

    ops = [f'mix(free_one({num()}));', f'mix(counter += {num()});', f'mix(table[{r.randrange(4)}]++);', 'mix(limit);', f'mix(Base::count += 2);', 'mix(Base::fixed);',
           f'mix(Base::shared += {num()});', f'mix(twice_inline({num()}));', 'mix(w.w + w.b);', f'mix(w.get({num()}));', f'mix(Widget::made({num()}));',
           f'mix(w.inl({num()}));', 'mix(w.id());', f'mix(static_cast<Base&>(w).twice({num()}));', '{ Widget c = w; mix(c.w + c.part.p); }',
           '{ Widget c; c = w; mix(c.w + c.part.p); }', f'{{ Widget c = make({num()}); mix(c.w); }}', f'{{ Base* p = create({num()}); mix(p->id() + p->twice(3)); delete p; }}',
           f'{{ Box<int> x({num()}); mix(x.read() + x.tag() + Box<int>::made++); }}', f'{{ Box<short> x((short){num()}); mix(x.read() + x.tag()); }}',
           f'{{ int (Widget::*f)(int) const = &Widget::get; mix((w.*f)({num()})); }}', f'{{ int (*f)(int) = &free_one; mix(f({num()})); mix(f == &free_one); }}',
           f'{{ int* q = &counter; mix(*q); mix(q == &counter); }}', '{ Widget* p = new Widget(w); mix(p->w); delete p; }',
           '{ Widget a[2]; mix(a[1].w); }', '{ Base* p = new Widget(); delete p; }']
    if 'take(' in body:
        ops += [f'{{ Part a; mix(w.take(a).p); }}'] * 2
    if 'ten[3]' in body:
        ops += [f'mix(Widget::ten[{r.randrange(3)}]);'] * 2
    if 'operator+' in body:
        ops += [f'mix(w + {num()});'] * 2
    if derive != 'none':
        ops += [f'{{ Mine mine; Base& as = mine; mix(as.id() + as.twice({num()})); }}', '{ Base* p = new Mine(); mix(p->id()); delete p; }'] * 2

    ops += ops_of_these
    run = ['int run() {', '    {', '        Widget w;'] + ['        ' + r.choice(ops) for _ in range(r.randrange(6, 20))] + [
        '    }', '    return (int)((h ^ (h >> 32)) & 0x7fffffff);', '}', 'int main() { int r = run(); printf("\\nrun() gave %d\\n", r); return 0; }']
    text = '\n'.join(header)
    return '\n'.join(['%%A', '#define API __declspec(dllexport)', 'extern u64 h;', text] + defs +
                     ['%%B', '#define API __declspec(dllimport)', 'extern u64 h;', text] + uses + derived + run)


seed, count = int(sys.argv[1]), int(sys.argv[2])
print(PRE, end='')
for i in range(count):
    print(f'%% s{seed}_{i}')
    print(case(seed, i))
